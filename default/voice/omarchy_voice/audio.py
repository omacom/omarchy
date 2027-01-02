"""PipeWire full-duplex audio capture, interruptible playback, and WebRTC AEC."""

from __future__ import annotations

from collections import deque
from contextlib import suppress
import json
import math
import os
from pathlib import Path
import re
import shutil
import struct
import subprocess
import threading
import time
from typing import Callable, Iterable, Iterator

AEC_SOURCE_NAME = "omarchy_voice_aec_source"


def pcm_rms(pcm_bytes: bytes) -> float:
  """Return normalized RMS amplitude in [0.0, 1.0] for mono s16le PCM."""
  n = len(pcm_bytes) // 2
  if n == 0:
    return 0.0
  samples = struct.unpack(f"<{n}h", pcm_bytes[: n * 2])
  mean_sq = sum(s * s for s in samples) / n
  return (mean_sq ** 0.5) / 32768.0


def soft_preamp_pcm(pcm_bytes: bytes, gain: float = 4.0) -> bytes:
  """Apply instant soft-limited gain (tanh) for VAD on quiet laptop DMICs."""
  if gain <= 1.0 or len(pcm_bytes) < 2:
    return pcm_bytes
  n = len(pcm_bytes) // 2
  samples = struct.unpack(f"<{n}h", pcm_bytes[: n * 2])
  scale = gain / 32768.0
  out = [int(math.tanh(s * scale) * 32767.0) for s in samples]
  return struct.pack(f"<{n}h", *out)


def normalize_utterance_pcm(
  pcm_bytes: bytes,
  target_rms: float = 0.08,
  max_peak: float = 0.85,
  max_gain: float = 6.0,
) -> bytes:
  """Linearly normalize a completed utterance for STT without nonlinear distortion or clipping."""
  n = len(pcm_bytes) // 2
  if n == 0:
    return pcm_bytes
  samples = struct.unpack(f"<{n}h", pcm_bytes[: n * 2])
  peak = max(abs(s) for s in samples) / 32768.0
  if peak < 1e-4:
    return pcm_bytes
  rms = (sum(s * s for s in samples) / n) ** 0.5 / 32768.0
  if rms < 1e-4:
    return pcm_bytes
  gain = min(target_rms / rms, max_peak / peak, max_gain)
  if gain <= 1.05:
    return pcm_bytes
  out = [max(-32768, min(32767, int(round(s * gain)))) for s in samples]
  return struct.pack(f"<{n}h", *out)


def has_webrtc_aec() -> bool:
  return Path("/usr/lib/pipewire-0.3/libpipewire-module-echo-cancel.so").exists() and (
    Path("/usr/lib/spa-0.2/aec/libspa-aec-webrtc.so").exists()
  )


def is_headphone_output() -> bool:
  """Return True when the default sink is headphones/headset/earbuds (never Bluetooth speakers!)."""
  if not shutil.which("pactl"):
    return False
  proc = subprocess.run(["pactl", "get-default-sink"], capture_output=True, text=True, check=False)
  if proc.returncode != 0:
    return False
  sink = proc.stdout.strip().lower()
  if not sink:
    return False
  if any(tok in sink for tok in ("headphone", "headset", "earbud", "airpod", "handsfree")):
    return True
  # For bluez sinks whose name doesn't state device type, inspect pactl sink properties for headphone/headset icon.
  if "bluez" in sink:
    info = subprocess.run(
      ["pactl", "list", "sinks"], capture_output=True, text=True, check=False, env={**os.environ, "LC_ALL": "C"},
    )
    if info.returncode == 0:
      for block in info.stdout.split("Sink #"):
        if sink in block.lower():
          low = block.lower()
          return any(tok in low for tok in ("headphone", "headset", "earbud", "airpod", "handsfree"))
  return False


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
    self._proc: subprocess.Popen[bytes] | None = None
    self._conf_file: Path | None = None
    self.monitor_mode = False
    self.active = False

  @property
  def capture_target(self) -> str | None:
    return AEC_SOURCE_NAME if self.active else None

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
    # Noise suppression keeps steady room noise (fans, heating, traffic) from
    # reading as speech: without it the VAD hears a sentence that never ends.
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
        node.description = "Omi AEC Mic"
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
    if not self.enabled or not shutil.which("pactl"):
      return False
    return self._start_monitor_mode()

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
    self.monitor_mode = False
    self.active = False

  def __enter__(self) -> "PipeWireAEC":
    self.start()
    return self

  def __exit__(self, *_exc) -> None:
    self.stop()


_PACTL_NEW_SI_RE = re.compile(r"Event 'new' on sink-input #(\d+)")
_VOLUME_CAP = "channelmix.max-volume"
_NO_CAP = 10.0  # what every stream starts with


def _is_duckable_stream(props: dict) -> bool:
  app = str(props.get("application.name") or "").strip()
  node = str(props.get("node.name") or "").strip().lower()
  media = str(props.get("media.name") or "").strip().lower()
  # Skip internal PipeWire DSP filter chains (e.g. omarchy_speaker_tuning -> Laptop Speakers)
  # which have no application.name, and never duck our own voice playback.
  if not app:
    return False
  low_app = app.lower()
  if low_app == "omi" or any(tok in low_app for tok in ("pw-play", "paplay")):
    return False
  if node.startswith(("omarchy_speaker_tuning", "omarchy_voice_")):
    return False
  if media == "laptop speakers":
    return False
  return True


DUCK_PCT = {"speakers": 12, "headphones": 25}


class AudioDucker:
  """Holds down what other apps play while Omi is open, with a cap on each stream that goes when the stream does.

  Their own volume stays as it is: WirePlumber would keep a changed one for the next time the app plays.
  """

  def __init__(
    self,
    duck_pct: int = DUCK_PCT["speakers"],
    runner: Callable[[list[str]], subprocess.CompletedProcess[str]] | None = None,
    watch_new: bool = True,
  ) -> None:
    self._ducked = self._cap(duck_pct)
    self._ours = {self._ducked, *map(self._cap, DUCK_PCT.values())}  # with what an Omi that was killed left behind
    self._run = runner or (
      lambda cmd: subprocess.run(cmd, capture_output=True, text=True, timeout=3.0, check=False)
    )
    self._watch_new = watch_new
    self._lock = threading.Lock()
    self._sub_proc: subprocess.Popen[str] | None = None
    self._sub_thread: threading.Thread | None = None
    self._stop_ev = threading.Event()

  @staticmethod
  def _cap(pct: int) -> float:
    # PipeWire applies the cap twice, and a volume in percent is cubic.
    return round((pct / 100) ** 1.5, 4)

  def _cap_streams(self, old: set[float], new: float) -> int:
    """Move every stream that has one of the old caps to the new one. Any other cap is someone else's."""
    try:
      nodes = json.loads(self._run(["pw-dump"]).stdout)
    except (OSError, subprocess.SubprocessError, ValueError):
      return 0
    changed = 0
    for node in nodes:
      info = node.get("info") or {}
      props = info.get("props") or {}
      if props.get("media.class") != "Stream/Output/Audio" or not _is_duckable_stream(props):
        continue
      for params in (entry.get("params") or [] for entry in (info.get("params") or {}).get("Props") or []):
        if _VOLUME_CAP in params and round(params[params.index(_VOLUME_CAP) + 1], 4) in old:
          value = json.dumps({"params": [_VOLUME_CAP, new]})
          with suppress(OSError, subprocess.SubprocessError):
            changed += self._run(["pw-cli", "set-param", str(node["id"]), "Props", value]).returncode == 0
    return changed

  def duck_all(self) -> int:
    with self._lock:
      return 0 if self._stop_ev.is_set() else self._cap_streams({_NO_CAP, *self._ours} - {self._ducked}, self._ducked)

  def release_all(self) -> int:
    with self._lock:
      return self._cap_streams(self._ours, _NO_CAP)

  def _watch(self, events: Iterable[str]) -> None:
    for line in events:
      if _PACTL_NEW_SI_RE.search(line):
        self.duck_all()

  def start(self) -> int:
    self._stop_ev.clear()
    if self._watch_new and shutil.which("pactl"):  # before the first look, so that nothing starts in between
      self._sub_proc = subprocess.Popen(
        ["pactl", "subscribe"], stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
        text=True, bufsize=1, env={**os.environ, "LC_ALL": "C"},  # it translates its events
      )
      self._sub_thread = threading.Thread(target=self._watch, args=(self._sub_proc.stdout,), daemon=True)
      self._sub_thread.start()
    return self.duck_all()

  def stop(self) -> None:
    self._stop_ev.set()
    if self._sub_proc is not None:
      self._sub_proc.kill()
      self._sub_proc.wait()
      self._sub_thread.join(timeout=0.5)
      self._sub_proc = None
    self.release_all()

  def __enter__(self) -> "AudioDucker":
    self.start()
    return self

  def __exit__(self, *_exc) -> None:
    self.stop()


class AudioCapture:
  """Streams fixed-size 16-bit signed mono PCM frames from PipeWire via a bounded reader buffer."""

  def __init__(
    self,
    sample_rate: int = 16000,
    frame_samples: int = 512,
    target: str | None = None,
    max_buffer_secs: float = 30.0,
    on_overflow: Callable[[int], None] | None = None,
    on_first_frame: Callable[[], None] | None = None,
  ) -> None:
    self.sample_rate = sample_rate
    self.frame_samples = frame_samples
    self.target = target
    self._max_frames = max(16, int(round(max_buffer_secs * sample_rate / max(1, frame_samples))))
    self._on_overflow = on_overflow
    self._on_first_frame = on_first_frame
    self._first_frame_seen = False
    self._proc: subprocess.Popen[bytes] | None = None
    self._reader: threading.Thread | None = None
    self._stop_flag = False
    self._cond = threading.Condition()
    self._buf: deque[bytes] = deque(maxlen=self._max_frames)
    self._eof = False
    self._eof_error: RuntimeError | None = None
    self.dropped_frames = 0
    self._overflow_reported = False

  def start(self) -> None:
    """Spawn pw-record and start buffering frames immediately in a daemon reader thread."""
    if self._proc is not None or self._stop_flag:
      return
    if not shutil.which("pw-record"):
      raise RuntimeError("pw-record is not installed")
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

    frame_bytes = self.frame_samples * 2
    proc = subprocess.Popen(
      cmd,
      stdout=subprocess.PIPE,
      stderr=subprocess.DEVNULL,
      bufsize=frame_bytes,
    )
    self._proc = proc

    def _read_loop() -> None:
      assert proc.stdout is not None
      try:
        while not self._stop_flag:
          buf = bytearray()
          while len(buf) < frame_bytes and not self._stop_flag:
            chunk = proc.stdout.read(frame_bytes - len(buf))
            if not chunk:
              with self._cond:
                if not self._stop_flag:
                  self._eof_error = RuntimeError("The microphone stopped")
                self._eof = True
                self._cond.notify_all()
              return
            buf.extend(chunk)
          if len(buf) == frame_bytes:
            frame = bytes(buf)
            notify_drop: int | None = None
            with self._cond:
              if len(self._buf) >= self._max_frames:
                self.dropped_frames += 1
                if not self._overflow_reported:
                  self._overflow_reported = True
                  notify_drop = self.dropped_frames
              self._buf.append(frame)
              self._cond.notify()
            if not self._first_frame_seen:
              self._first_frame_seen = True
              if self._on_first_frame is not None:
                with suppress(Exception):
                  self._on_first_frame()
            if notify_drop is not None and self._on_overflow is not None:
              with suppress(Exception):
                self._on_overflow(notify_drop)
      except OSError:
        with self._cond:
          if not self._stop_flag:
            self._eof_error = RuntimeError("The microphone stopped")
          self._eof = True
          self._cond.notify_all()
      finally:
        with self._cond:
          self._eof = True
          self._cond.notify_all()

    self._reader = threading.Thread(target=_read_loop, daemon=True)
    self._reader.start()

  def frames(self) -> Iterator[bytes]:
    self.start()
    try:
      while True:
        with self._cond:
          while not self._buf and not self._eof and not self._stop_flag:
            self._cond.wait(timeout=0.05)
          if self._stop_flag:
            return
          if self._buf:
            frame = self._buf.popleft()
          elif self._eof:
            if self._eof_error is not None:
              raise self._eof_error
            return
          else:
            continue
        yield frame
    finally:
      self.stop()

  def request_stop(self) -> None:
    """Signal-safe non-blocking stop: terminate pw-record without waiting."""
    self._stop_flag = True
    proc = self._proc
    if proc is not None and proc.poll() is None:
      try:
        proc.terminate()
      except OSError:
        pass
    # Wake frames() without deadlocking if called from a signal handler.
    if self._cond.acquire(blocking=False):
      try:
        self._cond.notify_all()
      finally:
        self._cond.release()

  def stop(self) -> None:
    self._stop_flag = True
    proc = self._proc
    self._proc = None
    if proc is not None and proc.poll() is None:
      proc.terminate()
      try:
        proc.wait(timeout=0.5)
      except subprocess.TimeoutExpired:
        proc.kill()
        proc.wait(timeout=0.5)
    with self._cond:
      self._eof = True
      self._cond.notify_all()
    reader = self._reader
    self._reader = None
    if reader is not None and reader is not threading.current_thread():
      reader.join(timeout=0.5)

  def __enter__(self) -> "AudioCapture":
    return self

  def __exit__(self, *_exc) -> None:
    self.stop()


class AudioPlayer:
  """Interruptible PipeWire PCM player with <20ms barge-in teardown."""

  def __init__(self) -> None:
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

  def play_pcm_s16(self, pcm: bytes | Iterable[bytes], sample_rate: int) -> bool:
    """Play mono s16le PCM, all of it or as it comes. Returns False if interrupted by barge-in."""
    if not pcm or self._interrupted.is_set():
      return False

    if not shutil.which("pw-play"):
      raise RuntimeError("pw-play is not installed")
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
      "-",
    ]

    with self._lock:
      if self._interrupted.is_set():
        return False
      env = os.environ.copy()
      env["PIPEWIRE_PROPS"] = 'application.name="Omi"'
      proc = subprocess.Popen(
        cmd,
        stdin=subprocess.PIPE,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        env=env,
      )
      self._proc = proc

    try:
      assert proc.stdin is not None
      chunk_size = 4096
      for part in (pcm,) if isinstance(pcm, bytes) else pcm:
        view = memoryview(part)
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
