"""Hear with omarchy-speech, which Omarchy Dictation uses too, in this process."""

from __future__ import annotations

import ctypes
from ctypes import c_char_p, c_float, c_int
from functools import cache, lru_cache
from pathlib import Path
import re
import threading

from .client import VoiceEndpoint

LIBRARY = Path("/usr/lib/omarchy-speech/libomarchy-speech.so")
MODELS = Path("/usr/share/omarchy-speech")
LANGUAGES = frozenset("ar de el en es fr it ja ko nl pl pt vi zh".split())
ENDPOINT = VoiceEndpoint(recipe="omarchy-speech", endpoint="", api_key="", unit="active")

# An English sentence doesn't end with these, so more is coming.
_UNFINISHED_RE = re.compile(
  r"(?:[,…-]|\b(?:an?|the|and|or|but|so|because|if|when|while|than|that|which|who|of|to|in|on|at|for|from|with|by|as|into|about"
  r"|i|we|they|he|she|my|your|our|their|his|its|is|are|was|were|um|uh)[.…]*)\s*$", re.IGNORECASE,
)
# Spanish connectors and open leads that mean the speaker paused mid-thought even with a period.
_UNFINISHED_ES_RE = re.compile(
  r"(?:[,…-]|\b(?:que|y|e|o|u|de|del|al|a|en|con|por|para|sin|pero|porque|si|como|cuando|donde|mientras"
  r"|el|la|los|las|un|unos|unas|mi|mis|tu|tus|su|sus|diciendo)[.…]*)\s*$", re.IGNORECASE,
)
# In the other languages, one that is cut off often has no mark at its end.
_FINISHED_RE = re.compile(r"""(?<!\.)[.!?。！？؟;]["'”»」』)]*$""")
_ELLIPSIS_RE = re.compile(r"""(?:\.{2,}|…)["'”»」』)]*\s*$""")


def looks_complete(words: str, language: str = "en") -> bool:
  text = words.strip()
  if not text:
    return True
  if _ELLIPSIS_RE.search(text):
    return False
  base = language.split("-")[0].lower()
  if base == "en":
    return not _UNFINISHED_RE.search(text)
  if base == "es":
    return bool(_FINISHED_RE.search(text)) and not _UNFINISHED_ES_RE.search(text)
  return bool(_FINISHED_RE.search(text))


def available() -> bool:
  return LIBRARY.is_file()


def hears(language: str) -> bool:
  return language.split("-")[0] in LANGUAGES and available()


class Hearing:
  """Stands in for the voice server's client, for all but speaking."""

  endpoint = ENDPOINT
  has_turn = True
  tts_languages = ()
  language = "en"

  def __init__(self) -> None:
    self._hearing, self._detecting = threading.Lock(), threading.Lock()  # each model does one thing at a time
    self._complete: bool | None = None  # whether it was a whole sentence, once asked in a silence

  def connect(self) -> None:
    self._lib = lib = ctypes.CDLL(str(LIBRARY))
    lib.hear_afresh.restype = None
    lib.hear_load.argtypes = [c_char_p, c_char_p]
    lib.hear_voice.restype, lib.hear_voice.argtypes = c_float, [c_char_p, c_int]
    lib.hear_words.restype, lib.hear_words.argtypes = c_char_p, [c_char_p, c_int, c_char_p]
    if not lib.hear_load(bytes(MODELS / "speech.gguf"), bytes(MODELS / "silero-vad.gguf")):
      raise RuntimeError("Omi can't load what it hears with")

  def is_speech(self, pcm_s16: bytes, threshold: float = 0.5) -> bool:
    with self._detecting:
      likely = self._lib.hear_voice(pcm_s16, len(pcm_s16) // 2)
    if likely < 0:
      raise RuntimeError("Omi can't tell when someone speaks")
    if heard := likely >= threshold:
      self._complete = None
    return heard

  def reset_vad(self) -> None:
    with self._detecting:
      self._lib.hear_afresh()
    self._complete = None

  def turn_complete(self, pcm_s16: bytes, threshold: float = 0.55) -> bool:
    if self._complete is None:
      try:
        words = self.transcribe(pcm_s16)
        self._complete = looks_complete(words, self.language)
      except RuntimeError:  # the turn itself will tell
        self._complete = True
    return self._complete

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    return self._words(pcm_s16, self.language)

  @lru_cache(maxsize=1)  # a turn is the sound turn_complete just heard
  def _words(self, pcm_s16: bytes, language: str) -> str:
    with self._hearing:
      words = self._lib.hear_words(pcm_s16, len(pcm_s16) // 2, language.encode())
    if words is None:
      raise RuntimeError("Omi couldn't make out what was said")
    return words.decode(errors="replace").strip()

  def _nothing(self) -> None:
    """There is no server to let go of, and hearing is over in a moment."""

  cancel_speech = abort_all = close = _nothing


hearing = cache(Hearing)
