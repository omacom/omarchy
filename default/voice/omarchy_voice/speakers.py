"""Voice Match: tell the voices Omi knows from others, such as a film's, in this process.

It is a filter, not a lock: a similar voice or a recording can pass for someone's."""

from __future__ import annotations

from contextlib import contextmanager
import ctypes
from ctypes import c_char_p, c_float, c_int32, c_void_p
import fcntl
from functools import lru_cache
import json
import math
import os
from pathlib import Path
import secrets
import sys
import tempfile
import threading
import time
import unicodedata

from .audio import pcm_rms

PACKAGE = "omarchy-voice-match"
LIBRARY = Path("/usr/lib/omarchy-voice-match/libsherpa-onnx-c-api.so")
MODEL = Path("/usr/share/omarchy-voice-match/voices.onnx")
MODEL_NAME = "campplus-en-voxceleb"  # what another model says of a voice can't be compared
DIMENSIONS = 512
SAMPLE_RATE = 16000

# How alike two sounds of a voice have to be. Less is asked of short ones, as they say less about it.
LIKENESS = {"relaxed": 0.38, "normal": 0.45, "strict": 0.52}
ENOUGH_SECS = 1.5
LESS_PER_SEC = 0.16
MORE_PER_SPEAKER, MOST_FOR_SPEAKERS = 0.02, 0.06
LONGEST_SECS = 4.0  # more takes longer, and says no more

ENROLL_SECS = 1.1
ENROLL_RMS = 0.010
ENROLL_LIKENESS = 0.35
ENROLL_PATIENCE_SECS = 60.0


class _Config(ctypes.Structure):
  _fields_ = [("model", c_char_p), ("threads", c_int32), ("debug", c_int32), ("provider", c_char_p)]


def available() -> bool:
  return LIBRARY.is_file() and MODEL.is_file()


class VoicePrints:
  """Describes a voice as a list of numbers, near to those of the same voice."""

  def __init__(self) -> None:
    lib = ctypes.CDLL(str(LIBRARY))

    def function(name, result, *takes):
      call = getattr(lib, f"SherpaOnnx{name}")
      call.restype, call.argtypes = result, takes
      return call

    floats = ctypes.POINTER(c_float)
    self._stream = function("SpeakerEmbeddingExtractorCreateStream", c_void_p, c_void_p)
    self._hear = function("OnlineStreamAcceptWaveform", None, c_void_p, c_int32, floats, c_int32)
    self._finish = function("OnlineStreamInputFinished", None, c_void_p)
    self._describe = function("SpeakerEmbeddingExtractorComputeEmbedding", floats, c_void_p, c_void_p)
    self._free = function("SpeakerEmbeddingExtractorDestroyEmbedding", None, floats)
    self._close = function("DestroyOnlineStream", None, c_void_p)
    self._model = function("CreateSpeakerEmbeddingExtractor", c_void_p, ctypes.POINTER(_Config))(
      ctypes.byref(_Config(bytes(MODEL), 1, 0, b"cpu")))
    if not self._model or function("SpeakerEmbeddingExtractorDim", c_int32, c_void_p)(self._model) != DIMENSIONS:
      raise RuntimeError("Omi can't load what it tells voices apart with")

  def __call__(self, pcm_s16: bytes) -> list[float]:
    samples = memoryview(pcm_s16).cast("h")
    sound = (c_float * len(samples))(*(sample / 32768 for sample in samples))
    stream = self._stream(self._model)
    try:
      self._hear(stream, SAMPLE_RATE, sound, len(samples))
      self._finish(stream)
      found = self._describe(self._model, stream)
      if not found:
        raise RuntimeError("Omi couldn't make out whose voice it was")
      print_ = found[:DIMENSIONS]
      self._free(found)
    finally:
      self._close(stream)
    return unit(print_)


def unit(vector: list[float]) -> list[float]:
  length = math.sqrt(math.sumprod(vector, vector))
  return [x / length for x in vector] if math.isfinite(length) and length > 0 else []


def likeness(print_: list[float], takes: list[list[float]]) -> float:
  """To all of someone's takes together, or to the two it is nearest to."""
  nearest = sorted((math.sumprod(print_, take) for take in takes), reverse=True)[:2]
  together = unit([sum(values) for values in zip(*takes)])
  return max(math.sumprod(print_, together) if together else -1.0, sum(nearest) / len(nearest))


def clean_name(raw: str) -> str:
  """Without line breaks and what turns the direction of text."""
  kept = "".join(c for c in unicodedata.normalize("NFC", raw) if c.isspace() or unicodedata.category(c)[0] != "C")
  return " ".join(kept.split())[:32].strip()


def _speaker(entry: object) -> dict | None:
  """A stored speaker, or None when it can't be used. One that can't doesn't take the others with it."""
  try:
    name, takes = clean_name(entry["name"]), [unit([float(x) for x in take]) for take in entry["templates"]]
    if entry["id"] and name and takes and all(len(take) == DIMENSIONS for take in takes):
      return {"id": str(entry["id"]), "name": name, "enabled": entry.get("enabled") is not False, "templates": takes}
  except (KeyError, TypeError, ValueError, AttributeError, OverflowError):
    pass
  return None


class SpeakerStore:
  """Who Omi knows, readable by this user only. The sound of a voice is never kept, only its print."""

  def __init__(self, path: Path | None = None) -> None:
    state = os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state"
    self.path = path or Path(state, "omarchy/voice-speakers.json")

  def load(self) -> dict:
    try:
      stored = json.loads(self.path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
      stored = None
    if not isinstance(stored, dict) or stored.get("model", MODEL_NAME) != MODEL_NAME:
      stored = {}
    speakers = stored.get("speakers")
    sensitivity = stored.get("sensitivity")
    return {
      "enabled": stored.get("enabled") is True,
      "sensitivity": sensitivity if isinstance(sensitivity, str) and sensitivity in LIKENESS else "normal",
      "speakers": [speaker for entry in speakers if (speaker := _speaker(entry))] if isinstance(speakers, list) else [],
    }

  @contextmanager
  def _change(self):
    self.path.parent.mkdir(parents=True, exist_ok=True)
    with self.path.with_suffix(".lock").open("a") as lock:
      fcntl.flock(lock, fcntl.LOCK_EX)
      data = self.load()
      yield data
      # With nobody to hear, Omi hears everyone.
      data["enabled"] = data["enabled"] and any(speaker["enabled"] for speaker in data["speakers"])
      handle, name = tempfile.mkstemp(prefix=f".{self.path.name}.", dir=self.path.parent)  # with mode 0600
      try:
        with os.fdopen(handle, "w", encoding="utf-8") as file:
          json.dump({"model": MODEL_NAME, **data}, file, ensure_ascii=False)
        os.replace(name, self.path)
      except BaseException:
        os.unlink(name)
        raise

  def turn(self, on: bool) -> bool:
    """Whether it could be: with nobody to hear, Omi would hear nobody."""
    with self._change() as data:
      data["enabled"] = on and any(speaker["enabled"] for speaker in data["speakers"])
      return data["enabled"] is on

  def set_sensitivity(self, sensitivity: str) -> None:
    with self._change() as data:
      data["sensitivity"] = sensitivity

  def add(self, name: str, takes: list[list[float]]) -> None:
    with self._change() as data:
      # Someone adds the first one to have only them heard.
      data["enabled"] = data["enabled"] or not data["speakers"]
      data["speakers"].append({"id": secrets.token_hex(6), "name": name, "enabled": True, "templates": takes})

  def set_speaker_enabled(self, speaker_id: str, enabled: bool) -> bool:
    with self._change() as data:
      known = [speaker for speaker in data["speakers"] if speaker["id"] == speaker_id]
      for speaker in known:
        speaker["enabled"] = enabled
      return bool(known)

  def remove(self, speaker_id: str) -> bool:
    with self._change() as data:
      left = [speaker for speaker in data["speakers"] if speaker["id"] != speaker_id]
      known = len(left) < len(data["speakers"])
      data["speakers"] = left
      return known

  def clear(self) -> None:
    with self._change() as data:
      data.update(enabled=False, speakers=[])


class VoiceMatch:
  """Whether Omi knows the voice it hears."""

  def __init__(self, store: SpeakerStore | None = None, describe=None) -> None:
    self.store = store or SpeakerStore()
    self._describe = describe
    self._loading = threading.Lock()
    self._failed = self._closed = False
    self._known: dict = {}
    self.margin = 0.0  # how much more alike than needed the last voice was
    self.reload()

  def reload(self) -> None:
    self._failed = False  # it may have been installed since
    self._known = self.store.load()

  @property
  def status(self) -> str:
    if self._failed:
      return "failed"
    return "ready" if self._describe is not None or available() else "missing"

  @property
  def on(self) -> bool:
    """Without what tells voices apart, Omi hears everyone, as she does with this off."""
    known = self._known  # replaced as a whole, so there is nothing to wait for
    return known["enabled"] and any(speaker["enabled"] for speaker in known["speakers"]) and self.status == "ready"

  def warm(self) -> bool:
    """Load the model, which takes a moment, before there is a voice to tell."""
    with self._loading:
      if self._describe is None and not self._failed and not self._closed and available():
        try:
          self._describe = VoicePrints()
        except (OSError, AttributeError, RuntimeError) as exc:
          print(f"omarchy-voice: {exc}", file=sys.stderr)
          self._failed = True
      return self._describe is not None and not self._failed

  def close(self) -> None:
    """Wait for the model if it is loading, as Python can crash when it exits meanwhile."""
    with self._loading:
      self._closed = True

  @lru_cache(maxsize=1)  # a turn is the voice its preview was just about
  def describe(self, voice: bytes) -> list[float]:
    """The print of a voice, or an empty one when there is none to be had."""
    if not self.warm():
      return []
    try:
      return self._describe(voice[-int(LONGEST_SECS * SAMPLE_RATE) * 2:])
    except RuntimeError as exc:
      print(f"omarchy-voice: {exc}", file=sys.stderr)
      self._failed = True
      return []

  def knows(self, voice: bytes, leeway: float = 0.0) -> bool:
    """`voice` is what was said, without the silence in it. With leeway, it may be less alike."""
    known = self._known
    speakers = [speaker for speaker in known["speakers"] if speaker["enabled"]]
    print_ = self.describe(voice) if self.on and voice else []
    if not self.on:  # which it also isn't any more when that just failed
      return True
    if not print_:
      return False
    secs = len(voice) / (2 * SAMPLE_RATE)
    needed = LIKENESS[known["sensitivity"]] - LESS_PER_SEC * max(0.0, ENOUGH_SECS - secs)
    needed += min(MOST_FOR_SPEAKERS, MORE_PER_SPEAKER * (len(speakers) - 1))
    self.margin = max(likeness(print_, speaker["templates"]) for speaker in speakers) - needed
    return self.margin >= -leeway


class Enrollment:
  """Learning someone's voice, from a few sentences they read aloud."""

  def __init__(self, name: str, sentences: list[str]) -> None:
    self.name = name
    self.sentences = sentences
    self.takes: list[list[float]] = []
    self.problem = ""
    self._since = time.monotonic()

  @property
  def done(self) -> bool:
    return len(self.takes) == len(self.sentences)

  @property
  def abandoned(self) -> bool:
    return time.monotonic() - self._since > ENROLL_PATIENCE_SECS

  def hear(self, match: VoiceMatch, voice: bytes) -> None:
    self.problem = ""
    if len(voice) < ENROLL_SECS * SAMPLE_RATE * 2:
      self.problem = "short"
    elif pcm_rms(voice) < ENROLL_RMS:
      self.problem = "quiet"
    elif not (print_ := match.describe(voice)):
      self.problem = "failed"
    elif self.takes and likeness(print_, self.takes) < ENROLL_LIKENESS:
      self.problem = "different"
      if len(self.takes) == 1:  # the first may have been someone else, so it is the next that has to match
        self.takes = [print_]
    else:
      self.takes.append(print_)
      self._since = time.monotonic()

  def shown(self) -> dict:
    step = min(len(self.takes), len(self.sentences) - 1)
    return {
      "name": self.name, "step": step + 1, "steps": len(self.sentences),
      "sentence": self.sentences[step], "problem": self.problem,
    }
