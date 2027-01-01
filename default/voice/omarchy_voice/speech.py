"""Speak English with a small model on this machine, which starts before the sentence is ready."""

from __future__ import annotations

import array
from contextlib import suppress
import ctypes
from ctypes import POINTER, Structure, c_bool, c_char_p, c_double, c_float, c_size_t, c_uint32, c_void_p
from functools import cache
import os
from pathlib import Path
import queue
import re
import threading
from typing import Callable, Iterator

from .language import name_as_said

SPEECH_DIR = Path("/usr/share/omarchy-voice")
SAMPLE_RATE = 24000

_HEARD = ctypes.CFUNCTYPE(c_bool, POINTER(c_float), c_size_t, c_void_p)
_VERSION_RE = re.compile(r"\b[vV]?\d+(?:\.\d+){2,}\b")


def speaks(voice: str, language: str) -> bool:
  return language.split("-")[0] in ("", "en") and (SPEECH_DIR / "voices" / f"{voice}.safetensors").is_file()


def spelled_out(text: str) -> str:
  """What the model reads wrong, written the way it is said."""
  text = re.sub(r"\bW\b", "double you", name_as_said(text))
  return _VERSION_RE.sub(lambda version: version[0].replace(".", " point "), text)


class _Result(Structure):
  _fields_ = [("frames", c_uint32), ("samples", c_size_t), ("ttfa_ms", c_double), ("total_ms", c_double)]


class _Speaker:
  def __init__(self) -> None:
    self._lib = lib = ctypes.CDLL("libptts.so")  # the loader picks the build for this processor
    for name, result, *takes in (
      ("new", c_void_p, c_char_p, c_uint32, c_char_p), ("set_voice", c_bool, c_void_p, c_char_p),
      ("speak", c_bool, c_void_p, c_char_p, _HEARD, c_void_p, POINTER(_Result)), ("last_error", c_char_p, c_void_p),
    ):
      call = getattr(lib, "ptts_" + name)
      call.restype, call.argtypes = result, takes
    self._model = lib.ptts_new(str(SPEECH_DIR).encode(), 0, b"en")
    if not self._model:
      raise RuntimeError(f"The voice did not load: {lib.ptts_last_error(None).decode()}")

  def say(self, text: str, voice: str, heard: Callable[[bytes], bool]) -> None:
    def take(samples, count, _user) -> bool:
      return heard(array.array("h", (int(max(-1.0, min(1.0, s)) * 32767) for s in samples[:count])).tobytes())

    if not (self._lib.ptts_set_voice(self._model, voice.encode())
            and self._lib.ptts_speak(self._model, spelled_out(text).encode(), _HEARD(take), None, _Result())):
      raise RuntimeError(f"The voice failed: {self._lib.ptts_last_error(self._model).decode()}")


@cache
def _fast_cores(cpus: Path = Path("/sys/devices/system/cpu")) -> set[int]:
  """Up to four of the fastest cores. On all of them, the voice takes several times the work and is no faster."""
  allowed, cores = os.sched_getaffinity(0), {}
  for cpu in allowed:
    core = cpus / f"cpu{cpu}"
    try:  # one thread of each
      cores.setdefault((core / "topology/thread_siblings_list").read_text(), (int((core / "cpufreq/cpuinfo_max_freq").read_text()), cpu))
    except OSError:  # a virtual machine doesn't say
      return allowed
  fastest = sorted(cores.values(), reverse=True)[: max(1, min(4, len(allowed) // 2))]  # the rest is for the sound
  return {cpu for speed, cpu in fastest if speed > fastest[0][0] * 0.8}


_speaker = cache(_Speaker)
_turn = threading.Lock()  # it loads once, and says one thing at a time


def stream(text: str, voice: str, cancelled: Callable[[], bool] | None = None) -> Iterator[bytes]:
  """Starts on the sound at once, and gives it as 16-bit samples as it comes."""
  sound: queue.SimpleQueue[bytes | Exception | None] = queue.SimpleQueue()

  def heard(pcm: bytes) -> bool:
    sound.put(pcm)
    return not (cancelled and cancelled())

  def work() -> None:
    try:
      with _turn:
        with suppress(OSError):  # a core can have gone since
          os.sched_setaffinity(0, _fast_cores())  # for this thread, and those the voice starts
        _speaker().say(text, voice, heard)
      sound.put(None)
    except Exception as error:
      sound.put(error)

  threading.Thread(target=work, daemon=True).start()

  def chunks() -> Iterator[bytes]:
    while (chunk := sound.get()) is not None:
      if isinstance(chunk, Exception):
        raise chunk
      yield chunk

  return chunks()


def warm(voice: str) -> None:
  """Loads the voice, so that the first thing it says doesn't wait for that."""
  stream("Hi.", voice, lambda: True)
