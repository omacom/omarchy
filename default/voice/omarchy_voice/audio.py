"""PipeWire full-duplex audio capture, interruptible playback, and WebRTC AEC."""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import subprocess
import threading
import time
from typing import Iterator

AEC_SOURCE_NAME = "omarchy_voice_aec_source"
AEC_SINK_NAME = "omarchy_voice_aec_sink"


def has_webrtc_aec() -> bool:
  return Path("/usr/lib/pipewire-0.3/libpipewire-module-echo-cancel.so").exists() and (
    Path("/usr/lib/spa-0.2/aec/libspa-aec-webrtc.so").exists()
  )


def is_headphone_output() -> bool:
  """Return True when the default sink is headphones/headset/Bluetooth (safe for full-duplex barge-in)."""
  if not shutil.which("pactl"):
    return False
  proc = subprocess.run(["pactl", "get-default-sink"], capture_output=True, text=True, check=False)
  if proc.returncode != 0:
    return False
  sink = proc.stdout.strip().lower()
  if not sink:
    return False
  return any(tok in sink for tok in ("headphone", "headset", "bluez", "earbud", "airpod"))


class PipeWireAEC:
  """Manages a temporary PipeWire WebRTC echo-cancel virtual sink/source pair.

  Loaded only for the duration of an active voice session so there is zero
  idle audio graph overhead when voice mode is off.
  """

  def __init__(self, enabled: bool = True, state_dir: Path | None = None) -> None:
    self.enabled = enabled
    self.state_dir = state_dir
    self.module_id: str | None = None
    self.active = False

  @property
  def capture_target(self) -> str | None:
    return AEC_SOURCE_NAME if self.active else None

  @property
  def playback_target(self) -> str | None:
    return AEC_SINK_NAME if self.active else None

  def _module_file(self) -> Path | None:
    return (self.state_dir / "aec.module") if self.state_dir else None

  @staticmethod
  def _is_our_aec_module(mod_id: str) -> bool:
    """Verify a PipeWire Pulse module ID still belongs to our AEC instance before unloading."""
    if not mod_id.isdigit() or not shutil.which("pactl"):
      return False
    proc = subprocess.run(["pactl", "list", "short", "modules"], capture_output=True, text=True, check=False)
    if proc.returncode != 0:
      return False
    for line in proc.stdout.splitlines():
      parts = line.split("\t")
      if len(parts) >= 3 and parts[0].strip() == mod_id:
        return parts[1].strip() == "module-echo-cancel" and AEC_SOURCE_NAME in parts[2]
    return False

  def cleanup_stale(self) -> None:
    mf = self._module_file()
    if not mf or not mf.is_file():
      return
    try:
      stale_id = mf.read_text(encoding="utf-8").strip()
    except OSError:
      stale_id = ""
    if stale_id and self._is_our_aec_module(stale_id):
      subprocess.run(
        ["pactl", "unload-module", stale_id],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        check=False,
      )
    try:
      mf.unlink()
    except OSError:
      pass

  def start(self) -> bool:
    self.cleanup_stale()
    if not self.enabled or not shutil.which("pactl"):
      return False
    args = [
      "pactl",
      "load-module",
      "module-echo-cancel",
      "aec_method=webrtc",
      f"source_name={AEC_SOURCE_NAME}",
      f"sink_name={AEC_SINK_NAME}",
      'source_properties="device.description=OmarchyVoiceAECMic"',
      'sink_properties="device.description=OmarchyVoiceAECSpeaker"',
    ]
    proc = subprocess.run(args, capture_output=True, text=True, check=False)
    mod_id = proc.stdout.strip()
    if proc.returncode == 0 and mod_id.isdigit():
      self.module_id = mod_id
      self.active = True
      mf = self._module_file()
      if mf:
        mf.parent.mkdir(parents=True, exist_ok=True)
        mf.write_text(f"{mod_id}\n", encoding="utf-8")
      # Wait briefly for PipeWire/WirePlumber to publish the AEC source node
      # so pw-record doesn't race and fall back to the raw mic.
      deadline = time.monotonic() + 1.0
      while time.monotonic() < deadline:
        check = subprocess.run(["pactl", "list", "short", "sources"], capture_output=True, text=True, check=False)
        if AEC_SOURCE_NAME in check.stdout:
          break
        time.sleep(0.05)
      return True
    return False

  def stop(self) -> None:
    if self.module_id and self._is_our_aec_module(self.module_id):
      subprocess.run(
        ["pactl", "unload-module", self.module_id],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        check=False,
      )
    self.module_id = None
    self.active = False
    mf = self._module_file()
    if mf and mf.exists():
      try:
        mf.unlink()
      except OSError:
        pass

  def __enter__(self) -> "PipeWireAEC":
    self.start()
    return self

  def __exit__(self, *_exc) -> None:
    self.stop()


class AudioCapture:
  """Streams fixed-size 16-bit signed mono PCM frames from PipeWire."""

  def __init__(self, sample_rate: int = 16000, frame_samples: int = 512, target: str | None = None) -> None:
    self.sample_rate = sample_rate
    self.frame_samples = frame_samples
    self.target = target
    self._proc: subprocess.Popen[bytes] | None = None
    self._stop = threading.Event()

  def frames(self) -> Iterator[bytes]:
    if shutil.which("pw-record"):
      cmd = [
        "pw-record",
        "--rate",
        str(self.sample_rate),
        "--channels",
        "1",
        "--format",
        "s16",
        "--raw",
        "--latency",
        "32ms",
      ]
      if self.target:
        cmd.extend(["--target", self.target])
      cmd.append("-")
    elif shutil.which("parecord"):
      cmd = [
        "parecord",
        "--raw",
        "--rate",
        str(self.sample_rate),
        "--channels",
        "1",
        "--format",
        "s16le",
        "--latency-msec=32",
      ]
      if self.target:
        cmd.extend(["--device", self.target])
    else:
      raise RuntimeError("Neither pw-record nor parecord is installed")

    frame_bytes = self.frame_samples * 2
    self._proc = subprocess.Popen(
      cmd,
      stdout=subprocess.PIPE,
      stderr=subprocess.DEVNULL,
      bufsize=frame_bytes,
    )
    assert self._proc.stdout is not None
    try:
      while not self._stop.is_set():
        buf = bytearray()
        while len(buf) < frame_bytes and not self._stop.is_set():
          chunk = self._proc.stdout.read(frame_bytes - len(buf))
          if not chunk:
            return
          buf.extend(chunk)
        if len(buf) == frame_bytes:
          yield bytes(buf)
    finally:
      self.stop()

  def stop(self) -> None:
    self._stop.set()
    proc = self._proc
    self._proc = None
    if proc is not None and proc.poll() is None:
      proc.terminate()
      try:
        proc.wait(timeout=0.5)
      except subprocess.TimeoutExpired:
        proc.kill()
        proc.wait(timeout=0.5)


class AudioPlayer:
  """Interruptible PipeWire PCM player with <20ms barge-in teardown."""

  def __init__(self, target: str | None = None) -> None:
    self.target = target
    self._lock = threading.Lock()
    self._proc: subprocess.Popen[bytes] | None = None
    self._interrupted = threading.Event()

  def clear_interrupt(self) -> None:
    self._interrupted.clear()

  def interrupt(self) -> None:
    """Immediately kill active playback for low-latency barge-in."""
    self._interrupted.set()
    with self._lock:
      proc = self._proc
    if proc is not None and proc.poll() is None:
      try:
        proc.kill()
      except OSError:
        pass

  def play_pcm_s16(self, pcm_bytes: bytes, sample_rate: int) -> bool:
    """Play mono s16le PCM. Returns False if interrupted by barge-in."""
    if not pcm_bytes or self._interrupted.is_set():
      return False

    if shutil.which("pw-play"):
      cmd = [
        "pw-play",
        "--rate",
        str(sample_rate),
        "--channels",
        "1",
        "--format",
        "s16",
        "--raw",
        "--latency",
        "24ms",
      ]
      if self.target:
        cmd.extend(["--target", self.target])
      cmd.append("-")
    elif shutil.which("paplay"):
      cmd = [
        "paplay",
        "--raw",
        "--rate",
        str(sample_rate),
        "--channels",
        "1",
        "--format",
        "s16le",
        "--latency-msec=24",
      ]
      if self.target:
        cmd.extend(["--device", self.target])
    else:
      raise RuntimeError("Neither pw-play nor paplay is installed")

    with self._lock:
      if self._interrupted.is_set():
        return False
      proc = subprocess.Popen(
        cmd,
        stdin=subprocess.PIPE,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
      )
      self._proc = proc

    try:
      assert proc.stdin is not None
      view = memoryview(pcm_bytes)
      chunk_size = 4096
      for offset in range(0, len(view), chunk_size):
        if self._interrupted.is_set():
          proc.kill()
          return False
        try:
          proc.stdin.write(view[offset : offset + chunk_size])
          proc.stdin.flush()
        except BrokenPipeError:
          return False
      try:
        proc.stdin.close()
      except (BrokenPipeError, OSError):
        pass
      proc.wait()
      return not self._interrupted.is_set() and proc.returncode == 0
    finally:
      with self._lock:
        if self._proc is proc:
          self._proc = None
      if proc.stdin is not None:
        try:
          proc.stdin.close()
        except (BrokenPipeError, OSError):
          pass
      if proc.poll() is None:
        try:
          proc.kill()
          proc.wait(timeout=0.2)
        except Exception:
          pass
