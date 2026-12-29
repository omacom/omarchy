"""Hear "Hey Omi" with a small model on this machine."""

from __future__ import annotations

import array
from collections import deque
import ctypes
from ctypes import POINTER, Structure, c_char_p, c_float, c_int32, c_void_p
from pathlib import Path
import queue
import re
import threading
from typing import Iterator

from .audio import AudioCapture

WAKE_DIR = Path("/usr/lib/omarchy-wake-word")

# The ways the model spells what it hears when someone says it.
SPELLINGS = ("▁HE Y ▁OH ▁ME", "▁HE Y ▁O M I", "▁HE Y ▁ONLY")

STREAM = "hey-omi"  # what its recording is called, which is how the bar knows that it listens
NOTICED = 0.9  # seconds it takes at most, from the end of the words, to notice them
KEPT_FRAMES = 60  # about two seconds, which is as long as it takes to say and to notice

# "Hey Omi" as speech models write it, where a sentence starts. What came before it was not for Omi.
_SAID = re.compile(r"(?:^|^.*?[.!?,])\W*(?:(?:oh|ok|okay|and|so)\W+)?h(?:ey|ei|ay|i)\W*(?:[ao]?[ou]\W?m+(?:i|y|e|id))\b[\s,.!?:;-]*", re.IGNORECASE | re.DOTALL)


def called(text: str) -> bool:
  return _SAID.match(text) is not None


def without_call(text: str) -> str:
  """What was said after "Hey Omi", if that is how it began."""
  rest = _SAID.sub("", text, count=1)
  return rest[:1].upper() + rest[1:] if rest != text else text


class _Transducer(Structure):
  _fields_ = [("encoder", c_char_p), ("decoder", c_char_p), ("joiner", c_char_p)]


class _Paraformer(Structure):
  _fields_ = [("encoder", c_char_p), ("decoder", c_char_p)]


class _Model(Structure):
  _fields_ = [
    ("transducer", _Transducer), ("paraformer", _Paraformer), ("zipformer2_ctc", c_char_p), ("tokens", c_char_p), ("num_threads", c_int32),
    ("provider", c_char_p), ("debug", c_int32), ("model_type", c_char_p), ("modeling_unit", c_char_p), ("bpe_vocab", c_char_p),
    ("tokens_buf", c_char_p), ("tokens_buf_size", c_int32), ("nemo_ctc", c_char_p), ("t_one_ctc", c_char_p), ("kaldi", c_char_p),
  ]


class _Spotter(Structure):
  _fields_ = [
    ("sample_rate", c_int32), ("feature_dim", c_int32), ("model", _Model), ("max_active_paths", c_int32), ("num_trailing_blanks", c_int32),
    ("keywords_score", c_float), ("keywords_threshold", c_float), ("keywords_file", c_char_p), ("keywords_buf", c_char_p), ("keywords_buf_size", c_int32),
  ]


class _Result(Structure):
  _fields_ = [("keyword", c_char_p), ("tokens", c_char_p), ("tokens_arr", c_void_p), ("count", c_int32), ("timestamps", POINTER(c_float)), ("start_time", c_float)]


class WakeWord:
  """Takes sound as it comes, and says how long ago "Hey Omi" began in it, in seconds."""

  def __init__(self, folder: Path = WAKE_DIR) -> None:
    ctypes.CDLL(str(folder / "libonnxruntime.so"), ctypes.RTLD_GLOBAL)
    self._lib = lib = ctypes.CDLL(str(folder / "libsherpa-onnx-c-api.so"))
    for name, result, *takes in (
      ("CreateKeywordSpotter", c_void_p, POINTER(_Spotter)), ("CreateKeywordStream", c_void_p, c_void_p),
      ("OnlineStreamAcceptWaveform", None, c_void_p, c_int32, POINTER(c_float), c_int32),
      ("IsKeywordStreamReady", c_int32, c_void_p, c_void_p), ("DecodeKeywordStream", None, c_void_p, c_void_p), ("ResetKeywordStream", None, c_void_p, c_void_p),
      ("GetKeywordResult", POINTER(_Result), c_void_p, c_void_p), ("DestroyKeywordResult", None, POINTER(_Result)),
    ):
      call = getattr(lib, "SherpaOnnx" + name)
      call.restype, call.argtypes = result, takes
    words = "".join(f"{spelling}\n" for spelling in SPELLINGS).encode()
    part = lambda name: str(folder / name).encode()
    config = _Spotter(
      sample_rate=16000, feature_dim=80, max_active_paths=4, num_trailing_blanks=1, keywords_score=2, keywords_threshold=0.05,
      keywords_buf=words, keywords_buf_size=len(words),
      model=_Model(transducer=_Transducer(part("encoder.onnx"), part("decoder.onnx"), part("joiner.onnx")), tokens=part("tokens.txt"), num_threads=1, provider=b"cpu"),
    )
    self._spotter = lib.SherpaOnnxCreateKeywordSpotter(ctypes.byref(config))
    if not self._spotter:
      raise RuntimeError("The wake word model did not load")
    self._stream = lib.SherpaOnnxCreateKeywordStream(self._spotter)

  def heard(self, pcm: bytes) -> float | None:
    """Takes the next 16-bit samples, and tells when they complete the words."""
    lib, samples = self._lib, array.array("h", pcm)
    lib.SherpaOnnxOnlineStreamAcceptWaveform(self._stream, 16000, (c_float * len(samples))(*(s / 32768 for s in samples)), len(samples))
    ago = None
    while lib.SherpaOnnxIsKeywordStreamReady(self._spotter, self._stream):
      lib.SherpaOnnxDecodeKeywordStream(self._spotter, self._stream)
      result = lib.SherpaOnnxGetKeywordResult(self._spotter, self._stream)
      if result and result.contents.keyword:
        when = result.contents.timestamps
        ago = when[result.contents.count - 1] - when[0] + NOTICED
        lib.SherpaOnnxResetKeywordStream(self._spotter, self._stream)
      lib.SherpaOnnxDestroyKeywordResult(result)
    return ago


class _Recording:
  """A microphone that is read whether or not anyone takes the frames yet."""

  def __init__(self, capture: AudioCapture, after: _Recording | None = None) -> None:
    self._capture, self._after = capture, after
    self._frames: queue.SimpleQueue[bytes | None] = queue.SimpleQueue()
    self.came = self.taken = 0
    self.upto = 0  # how much had come of the one before it when it began
    self.begun = threading.Event()
    threading.Thread(target=self._read, daemon=True).start()

  def _read(self) -> None:
    try:
      for frame in self._capture.frames():
        if self._after and not self.came:
          self.upto = self._after.came
        self._frames.put(frame)
        self.came += 1
        self.begun.set()
    finally:
      self._frames.put(None)
      self.begun.set()

  def next(self) -> bytes | None:
    self.taken += 1
    return self._frames.get()

  def stop(self) -> None:
    self._capture.request_stop()


class Listener:
  """Keeps the last two seconds of the microphone, in memory only, until "Hey Omi" is in them."""

  def __init__(self) -> None:
    self._word = WakeWord()
    self._kept: deque[bytes] = deque(maxlen=KEPT_FRAMES)
    self._recording = _Recording(AudioCapture(name=STREAM))

  def wait(self) -> bytes | None:
    """The sound "Hey Omi" may be in, or nothing where the microphone is gone."""
    waiting = bytearray()
    while (frame := self._recording.next()) is not None:
      self._kept.append(frame)
      waiting += frame
      if len(waiting) >= 6 * len(frame):  # a fifth of a second at a time costs less than each frame by itself
        ago = self._word.heard(bytes(waiting))
        if ago is not None:
          sound = b"".join(self._kept)
          for _ in range(len(self._kept) - int(ago * 32000 / len(frame))):  # what was said before it was not for Omi
            self._kept.popleft()
          return sound
        waiting.clear()
    return None

  def then(self, capture: AudioCapture) -> Iterator[bytes]:
    """The call and all that came since, up to where the capture has sound of its own, so that nothing said meanwhile is lost or heard twice."""
    old, new = self._recording, _Recording(capture, after=self._recording)
    yield from self._kept
    while not new.begun.is_set() or old.taken < new.upto:
      if (frame := old.next()) is None:
        break
      yield frame
    old.stop()
    while (frame := new.next()) is not None:
      yield frame

  def stop(self) -> None:
    self._recording.stop()
