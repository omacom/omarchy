"""Speak English with a small model on this machine, which starts before the sentence is ready."""

from __future__ import annotations

import array
import ctypes
from ctypes import POINTER, Structure, c_bool, c_char_p, c_double, c_float, c_size_t, c_uint32, c_void_p
from functools import cache
import os
from pathlib import Path
import queue
import re
import sys
import threading
from typing import Callable, Iterator

SPEECH_DIR = Path("/usr/share/omarchy-omi-voice")
SAMPLE_RATE = 24000
_MAX_SPEECH_THREADS = 4
_SPEECH_NICE = 10
_CAPACITY_FAST_RATIO = 0.50
_FREQ_FAST_RATIO = 0.80

_HEARD = ctypes.CFUNCTYPE(c_bool, POINTER(c_float), c_size_t, c_void_p)
_NAME_RE = re.compile(r"\bomarchy\b", re.IGNORECASE)
_VERSION_RE = re.compile(r"\b\d+(?:\.\d+){2,}\b")


def _parse_cpu_list(raw: str) -> set[int]:
  cpus: set[int] = set()
  for part in raw.split(","):
    part = part.strip()
    if not part:
      continue
    try:
      if "-" in part:
        lo_s, hi_s = part.split("-", 1)
        lo, hi = int(lo_s), int(hi_s)
        if 0 <= lo <= hi and hi - lo < 4096:
          cpus.update(range(lo, hi + 1))
      else:
        cpu = int(part)
        if cpu >= 0:
          cpus.add(cpu)
    except ValueError:
      continue
  return cpus


def _read_sysfs_text(path: Path) -> str | None:
  try:
    return path.read_text(encoding="utf-8")
  except (OSError, UnicodeDecodeError):
    return None


def _read_sysfs_int(path: Path) -> int:
  text = _read_sysfs_text(path)
  if text is None:
    return 0
  try:
    val = int(text.strip())
    return val if val > 0 else 0
  except ValueError:
    return 0


def _dedupe_smt_siblings(cpus: list[int], cpu_dir: Path) -> list[int]:
  """Keep at most one logical CPU per physical core, preserving priority order."""
  picked: list[int] = []
  claimed: set[int] = set()
  for cpu in cpus:
    if cpu in claimed:
      continue
    picked.append(cpu)
    claimed.add(cpu)
    raw = _read_sysfs_text(cpu_dir / f"cpu{cpu}" / "topology" / "thread_siblings_list")
    if raw:
      claimed.update(_parse_cpu_list(raw))
  return picked


def _read_cpu_max_freq(cpu: int, cpu_dir: Path) -> int:
  cpufreq = cpu_dir / f"cpu{cpu}" / "cpufreq"
  for name in ("cpuinfo_max_freq", "scaling_max_freq"):
    val = _read_sysfs_int(cpufreq / name)
    if val > 0:
      return val
  return 0


def _worker_cpu_affinity(
  allowed: frozenset[int] | set[int] | None = None,
  sysfs_devices: Path = Path("/sys/devices"),
) -> frozenset[int] | None:
  """Pick up to 4 fast physical cores for libptts.so so Rayon avoids E/Little stragglers and leaves cores for PipeWire.

  Setting thread affinity before libptts.so initializes causes its thread pool to size itself
  from sched_getaffinity(0) without mutating process-wide environment variables.
  """
  if allowed is None:
    try:
      allowed = frozenset(os.sched_getaffinity(0))
    except (OSError, AttributeError):
      return None
  else:
    allowed = frozenset(allowed)
  if len(allowed) <= 1:
    return None

  cpu_dir = sysfs_devices / "system" / "cpu"
  caps = {cpu: _read_sysfs_int(cpu_dir / f"cpu{cpu}" / "cpu_capacity") for cpu in allowed}
  freqs = {cpu: _read_cpu_max_freq(cpu, cpu_dir) for cpu in allowed}
  ordered_all = sorted(allowed, key=lambda c: (-caps[c], -freqs[c], c))
  physical_all = _dedupe_smt_siblings(ordered_all, cpu_dir)
  budget = max(1, min(_MAX_SPEECH_THREADS, len(allowed) // 2, len(physical_all)))

  candidates: set[int] | None = None
  # 1. Intel hybrid CPUs expose exact performance cores here.
  intel_raw = _read_sysfs_text(sysfs_devices / "cpu_core" / "cpus")
  if intel_raw is not None:
    intel_p = _parse_cpu_list(intel_raw) & allowed
    if intel_p:
      candidates = intel_p

  # 2. ARM big.LITTLE / EAS kernels report microarchitectural capacity (keeps homogeneous boost cores together).
  has_caps = all(caps[c] > 0 for c in allowed)
  if candidates is None and has_caps:
    max_cap = max(caps.values())
    if min(caps.values()) < max_cap * _CAPACITY_FAST_RATIO:
      candidates = {c for c, v in caps.items() if v >= max_cap * _CAPACITY_FAST_RATIO} or set(allowed)
    else:
      candidates = set(allowed)

  # 3. Fallback when neither cpu_core nor cpu_capacity is present: exclude slow tiers below 80% of max clock.
  if candidates is None and not has_caps and all(freqs[c] > 0 for c in allowed):
    max_f = max(freqs.values())
    if min(freqs.values()) < max_f * _FREQ_FAST_RATIO:
      fast_freq = {c for c, v in freqs.items() if v >= max_f * _FREQ_FAST_RATIO}
      if fast_freq:
        candidates = fast_freq

  if candidates is None:
    candidates = set(allowed)

  ordered_candidates = sorted(candidates, key=lambda c: (-caps[c], -freqs[c], c))
  physical_candidates = _dedupe_smt_siblings(ordered_candidates, cpu_dir)
  chosen = frozenset(physical_candidates[:budget])
  if not chosen or chosen == allowed:
    return None
  return chosen


@cache
def _default_worker_affinity() -> frozenset[int] | None:
  return _worker_cpu_affinity()


def _configure_worker_thread() -> None:
  if not os.environ.get("RAYON_NUM_THREADS", "").strip():
    affinity = _default_worker_affinity()
    if affinity and hasattr(os, "sched_setaffinity"):
      try:
        os.sched_setaffinity(0, affinity)
      except OSError:
        pass
  if sys.platform == "linux" and hasattr(os, "setpriority") and hasattr(os, "getpriority") and hasattr(threading, "get_native_id"):
    try:
      tid = threading.get_native_id()
      if os.getpriority(os.PRIO_PROCESS, tid) < _SPEECH_NICE:
        os.setpriority(os.PRIO_PROCESS, tid, _SPEECH_NICE)
    except (OSError, OverflowError):
      pass


def speaks(voice: str, language: str) -> bool:
  return language.split("-")[0] in ("", "en") and (SPEECH_DIR / "voices" / f"{voice}.safetensors").is_file()


def spelled_out(text: str) -> str:
  """What the model reads wrong, written the way it is said."""
  return _VERSION_RE.sub(lambda version: version[0].replace(".", " point "), _NAME_RE.sub("Omachee", text))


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
        _configure_worker_thread()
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
