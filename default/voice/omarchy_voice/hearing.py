"""Hear English with the speech model Omarchy Dictation comes with, in this process."""

from __future__ import annotations

import array
import ctypes
from ctypes import POINTER, Structure, byref, c_bool, c_char_p, c_float, c_int, c_int32, c_uint64, c_void_p
from functools import cache
import os
from pathlib import Path
import re
import threading

from .client import VoiceEndpoint
from .speech import SPEECH_DIR

LIBRARY = Path("/usr/lib/omarchy-dictation/libtranscribe.so")
SPEECH_MODEL = Path("/usr/share/omarchy-dictation/speech.gguf")
SPEECH_DETECTOR = SPEECH_DIR / "silero-vad.gguf"
ENDPOINT = VoiceEndpoint(recipe="omarchy-dictation", endpoint="", api_key="", unit="active")

# A sentence doesn't end with these, so more is coming.
_UNFINISHED_RE = re.compile(
  r"(?:[,…-]|\b(?:an?|the|and|or|but|so|because|if|when|while|than|that|which|who|of|to|in|on|at|for|from|with|by|as|into|about"
  r"|i|we|they|he|she|my|your|our|their|his|its|is|are|was|were|um|uh)[.…]*)\s*$", re.IGNORECASE,
)


def available() -> bool:
  return all(path.is_file() for path in (LIBRARY, SPEECH_MODEL, SPEECH_DETECTOR))


class _ModelParams(Structure):
  _fields_ = [("size", c_uint64), ("backend", c_int), ("device", c_void_p), ("no_mmap", c_bool), ("metadata_only", c_bool)]


class _SessionParams(Structure):
  _fields_ = [("size", c_uint64), ("threads", c_int), ("kv_type", c_int), ("context", c_int32)]


class _RunParams(Structure):
  _fields_ = [
    ("size", c_uint64), ("task", c_int), ("timestamps", c_int), ("punctuation", c_int), ("numbers", c_int), ("diarize", c_int),
    ("language", c_char_p), ("target_language", c_char_p), ("keep_tags", c_bool), ("family", c_void_p), ("drafts", c_int32),
    ("vocabulary", c_void_p), ("vocabulary_size", c_int32), ("prompt", c_char_p), ("prefix", c_char_p), ("style", c_int),
  ]


def _floats(pcm_s16: bytes):
  samples = array.array("h", pcm_s16)
  return (c_float * len(samples))(*(sample / 32768 for sample in samples)), len(samples)


class Hearing:
  """Stands in for the voice server's client, for all but speaking."""

  endpoint = ENDPOINT
  has_turn = True
  tts_languages = ()

  def __init__(self) -> None:
    self._hearing, self._detecting = threading.Lock(), threading.Lock()  # each model does one thing at a time
    self._complete: bool | None = None  # whether it was a whole sentence, once asked in a silence

  def connect(self) -> None:
    self._lib = lib = ctypes.CDLL(str(LIBRARY))
    lib.transcribe_status_string.restype = lib.transcribe_full_text.restype = c_char_p
    lib.transcribe_full_text.argtypes = [c_void_p]
    lib.transcribe_model_load_file.argtypes = [c_char_p, POINTER(_ModelParams), POINTER(c_void_p)]
    lib.transcribe_session_init.argtypes = [c_void_p, POINTER(_SessionParams), POINTER(c_void_p)]
    lib.transcribe_run.argtypes = [c_void_p, POINTER(c_float), c_int, POINTER(_RunParams)]
    lib.transcribe_vad_session_init.argtypes = [c_void_p, c_void_p, POINTER(c_void_p)]
    lib.transcribe_vad_stream_feed.argtypes = [c_void_p, POINTER(c_float), c_int]
    lib.transcribe_vad_stream_reset.argtypes = [c_void_p]
    lib.transcribe_vad_probs.restype, lib.transcribe_vad_probs.argtypes = POINTER(c_float), [c_void_p]
    lib.transcribe_init_backends_default()

    session = _SessionParams()
    lib.transcribe_session_params_init(byref(session))
    cores = os.cpu_count() or 1
    session.threads = 8 if cores > 9 else max(1, cores - 2)  # on every core, any other work would hold it up
    self._speech, self._detector = c_void_p(), c_void_p()
    self._check(lib.transcribe_session_init(self._load(SPEECH_MODEL), byref(session), byref(self._speech)))
    self._check(lib.transcribe_vad_session_init(self._load(SPEECH_DETECTOR), None, byref(self._detector)))

  def _load(self, path: Path) -> c_void_p:
    params, model = _ModelParams(), c_void_p()
    self._lib.transcribe_model_load_params_init(byref(params))
    params.backend = 1  # the processor
    self._check(self._lib.transcribe_model_load_file(str(path).encode(), byref(params), byref(model)))
    return model

  def _check(self, status: int) -> None:
    if status:
      raise RuntimeError(f"Omi can't hear: {self._lib.transcribe_status_string(status).decode()}")

  def is_speech(self, pcm_s16: bytes, threshold: float = 0.5) -> bool:
    with self._detecting:
      self._check(self._lib.transcribe_vad_stream_feed(self._detector, *_floats(pcm_s16)))
      heard = self._lib.transcribe_vad_probs(self._detector)[0] >= threshold
    if heard:
      self._complete = None
    return heard

  def reset_vad(self) -> None:
    with self._detecting:
      self._lib.transcribe_vad_stream_reset(self._detector)
    self._complete = None

  def turn_complete(self, pcm_s16: bytes, threshold: float = 0.55) -> bool:
    if self._complete is None:
      try:
        self._complete = not _UNFINISHED_RE.search(self.transcribe(pcm_s16))
      except RuntimeError:  # the turn itself will tell
        self._complete = True
    return self._complete

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    params = _RunParams()
    self._lib.transcribe_run_params_init(byref(params))
    params.language = b"en"
    with self._hearing:
      # Also when it was cut short, as a "yes" may have had a "but" after it.
      self._check(self._lib.transcribe_run(self._speech, *_floats(pcm_s16), byref(params)))
      return self._lib.transcribe_full_text(self._speech).decode(errors="replace").strip()

  def _nothing(self) -> None:
    """There is no server to let go of, and hearing is over in a moment."""

  cancel_speech = abort_all = close = _nothing


hearing = cache(Hearing)
