"""PipeWire full-duplex audio capture, interruptible playback, and WebRTC AEC."""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import struct
import subprocess
import threading
import time
from typing import Iterator

AEC_SOURCE_NAME = "omarchy_voice_aec_source"
AEC_SINK_NAME = "omarchy_voice_aec_sink"


def pcm_rms(pcm_bytes: bytes) -> float:
  """Return normalized RMS amplitude in [0.0, 1.0] for mono s16le PCM."""
  n = len(pcm_bytes) // 2
  if n == 0:
    return 0.0
  samples = struct.unpack(f"<{n}h", pcm_bytes[: n * 2])
  mean_sq = sum(s * s for s in samples) / n
  return (mean_sq ** 0.5) / 32768.0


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


def resolve_hardware_sink(default_sink: str | None = None, pw_links: str | None = None) -> str | None:
  """Resolve the downstream physical output sink behind virtual DSP filter chains (e.g. omarchy_speaker_tuning).

  Tapping the hardware sink monitor *after* speaker DSP gives WebRTC AEC the exact
  post-EQ, post-limiter audio going to the physical speakers.
  """
  sink = default_sink
  if sink is None:
    if not shutil.which("pactl"):
      return None
    proc = subprocess.run(["pactl", "get-default-sink"], capture_output=True, text=True, check=False)
    if proc.returncode != 0:
      return None
    sink = proc.stdout.strip()
  if not sink:
    return None

  # Follow filter-chain output links (`<sink>_output:output_* -> <downstream>:playback_*`).
  links_text = pw_links
  if links_text is None and shutil.which("pw-link"):
    proc = subprocess.run(["pw-link", "-l"], capture_output=True, text=True, check=False)
    links_text = proc.stdout if proc.returncode == 0 else ""

  if links_text:
    output_prefix = f"{sink}_output:"
    in_filter_out = False
    for line in links_text.splitlines():
      if not line.startswith(" "):
        in_filter_out = line.strip().startswith(output_prefix)
      elif in_filter_out and "|->" in line:
        target = line.split("|->", 1)[1].strip()
        node = target.split(":", 1)[0].strip()
        if node and node != sink:
          return node

  return sink


class PipeWireAEC:
  """Manages a session-scoped PipeWire WebRTC echo-canceller in post-DSP monitor mode.

  Runs `pipewire -c <runtime>/aec.conf` with `libpipewire-module-echo-cancel` in
  `monitor.mode = true` tapping the downstream physical speaker sink monitor. That keeps
  speaker tuning/protection intact while giving WebRTC AEC a linear post-DSP reference,
  and automatically tears down when the voice session exits.
  """

  def __init__(self, enabled: bool = True, state_dir: Path | None = None) -> None:
    self.enabled = enabled
    self.state_dir = state_dir
    self.module_id: str | None = None
    self._proc: subprocess.Popen[bytes] | None = None
    self._conf_file: Path | None = None
    self.monitor_mode = False
    self.active = False

  @property
  def capture_target(self) -> str | None:
    return AEC_SOURCE_NAME if self.active else None

  @property
  def playback_target(self) -> str | None:
    # In monitor.mode, playback goes to the user's normal default sink (preserving
    # speaker DSP tuning) and AEC taps the downstream hardware sink's monitor directly.
    if not self.active or self.monitor_mode:
      return None
    return AEC_SINK_NAME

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

  def _wait_for_source(self, timeout: float = 1.5) -> bool:
    if not shutil.which("pactl"):
      return True
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
      check = subprocess.run(["pactl", "list", "short", "sources"], capture_output=True, text=True, check=False)
      if AEC_SOURCE_NAME in check.stdout:
        return True
      if self._proc is not None and self._proc.poll() is not None:
        return False
      time.sleep(0.05)
    return False

  def _start_monitor_mode(self) -> bool:
    if not shutil.which("pipewire") or not has_webrtc_aec():
      return False
    hw_sink = resolve_hardware_sink()
    if not hw_sink:
      return False
    # Escape backslashes/quotes for PipeWire SPA-JSON string safety.
    safe_sink = hw_sink.replace("\\", "\\\\").replace('"', '\\"')
    conf_dir = self.state_dir or Path(f"/tmp/omarchy-voice-{os.getuid()}")
    conf_dir.mkdir(parents=True, exist_ok=True)
    conf_path = conf_dir / "aec.conf"
    conf_path.write_text(
      f"""context.properties = {{ log.level = 0 }}
context.spa-libs = {{
  audio.convert.* = audioconvert/libspa-audioconvert
  support.*       = support/libspa-support
}}
context.modules = [
  {{ name = libpipewire-module-rt flags = [ ifexists nofail ] }}
  {{ name = libpipewire-module-protocol-native }}
  {{ name = libpipewire-module-client-node }}
  {{ name = libpipewire-module-adapter }}
  {{ name = libpipewire-module-echo-cancel
    args = {{
      library.name = aec/libspa-aec-webrtc
      monitor.mode = true
      audio.rate = 48000
      audio.channels = 1
      audio.position = [ MONO ]
      aec.args = {{
        webrtc.gain_control = false
        webrtc.high_pass_filter = true
        webrtc.noise_suppression = true
        webrtc.voice_detection = false
      }}
      capture.props = {{
        node.name = "omarchy_voice_aec_capture"
      }}
      source.props = {{
        node.name = "{AEC_SOURCE_NAME}"
        node.description = "Omarchy Voice AEC Mic"
        media.class = Audio/Source
      }}
      sink.props = {{
        node.name = "omarchy_voice_aec_monitor"
        target.object = "{safe_sink}"
        stream.capture.sink = true
      }}
    }}
  }}
]
""",
      encoding="utf-8",
    )
    self._conf_file = conf_path
    self._proc = subprocess.Popen(
      ["pipewire", "-c", str(conf_path)],
      stdin=subprocess.DEVNULL,
      stdout=subprocess.DEVNULL,
      stderr=subprocess.DEVNULL,
    )
    if self._wait_for_source(timeout=1.5):
      self.monitor_mode = True
      self.active = True
      return True
    self.stop()
    return False

  def start(self) -> bool:
    self.cleanup_stale()
    if not self.enabled or not shutil.which("pactl"):
      return False
    if self._start_monitor_mode():
      return True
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
      self.monitor_mode = False
      self.active = True
      mf = self._module_file()
      if mf:
        mf.parent.mkdir(parents=True, exist_ok=True)
        mf.write_text(f"{mod_id}\n", encoding="utf-8")
      self._wait_for_source(timeout=1.0)
      return True
    return False

  def stop(self) -> None:
    proc = self._proc
    self._proc = None
    if proc is not None and proc.poll() is None:
      proc.terminate()
      try:
        proc.wait(timeout=0.5)
      except subprocess.TimeoutExpired:
        proc.kill()
        proc.wait(timeout=0.5)
    if self._conf_file and self._conf_file.exists():
      try:
        self._conf_file.unlink()
      except OSError:
        pass
    self._conf_file = None
    if self.module_id and self._is_our_aec_module(self.module_id):
      subprocess.run(
        ["pactl", "unload-module", self.module_id],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        check=False,
      )
    self.module_id = None
    self.monitor_mode = False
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
