"""PipeWire full-duplex audio capture, interruptible playback, and WebRTC AEC."""

from __future__ import annotations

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
from typing import Iterator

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
    info = subprocess.run(["pactl", "list", "sinks"], capture_output=True, text=True, check=False)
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
        webrtc.noise_suppression = false
        webrtc.voice_detection = false
      }}
      capture.props = {{
        node.name = "omarchy_voice_aec_capture"
      }}
      source.props = {{
        node.name = "{AEC_SOURCE_NAME}"
        node.description = "Omavoice AEC Mic"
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
_STREAM_VOLUME_CAP = "channelmix.max-volume"


def _is_duckable_stream(props) -> bool:
  app = str(props.get("application.name") or "").strip()
  node = str(props.get("node.name") or "").strip().lower()
  media = str(props.get("media.name") or "").strip().lower()
  # Skip internal PipeWire DSP filter chains (e.g. omarchy_speaker_tuning -> Laptop Speakers)
  # which have no application.name, and never duck our own voice playback.
  if not app:
    return False
  low_app = app.lower()
  if any(tok in low_app for tok in ("omavoice", "pw-play", "paplay")):
    return False
  if node.startswith(("omarchy_speaker_tuning", "omarchy_voice_")):
    return False
  if media == "laptop speakers":
    return False
  return True


def _wp_items(iterator):
  while True:
    try:
      ok, item = iterator.next()
    except TypeError:
      # PyGObject cannot convert the empty GValue at the end of this iterator.
      return
    if not ok:
      return
    yield item


def _stream_volume_cap(node) -> float | None:
  for props in _wp_items(node.enum_params_sync("Props", None)):
    for prop in _wp_items(props.new_iterator()):
      _, name, value = prop.get_property()
      if name == "params":
        params = _wp_items(value.new_iterator())
        for key, val in zip(params, params):
          if key.get_string().value == _STREAM_VOLUME_CAP:
            ok, cap = val.get_float()
            if ok:
              return cap
  return None


def _set_stream_volume_cap(wp, node, cap: float) -> bool:
  params = wp.SpaPodBuilder.new_struct()
  params.add_string(_STREAM_VOLUME_CAP)
  params.add_float(cap)
  props = wp.SpaPodBuilder.new_object("Spa:Pod:Object:Param:Props", "Props")
  props.add_property("params")
  props.add_pod(params.end())
  return node.set_param("Props", 0, props.end())


def _visit_playback_streams(visit) -> bool:
  try:
    import gi
    gi.require_version("Wp", "0.5")
    from gi.repository import GLib, Wp
  except (ImportError, ValueError):
    return False

  Wp.init(Wp.InitFlags.PIPEWIRE)
  context = GLib.MainContext.new()
  loop = GLib.MainLoop.new(context, False)
  core = Wp.Core.new(context, None)
  manager = Wp.ObjectManager.new()
  output_nodes = Wp.ObjectInterest.new_type(Wp.Node)
  output_nodes.add_constraint(
    Wp.ConstraintType.PW_PROPERTY, "media.class", Wp.ConstraintVerb.EQUALS,
    GLib.Variant("s", "Stream/Output/Audio"),
  )
  manager.add_interest_full(output_nodes)
  manager.request_object_features(
    Wp.Node,
    Wp.ProxyFeatures.PROXY_FEATURE_BOUND
    | Wp.ProxyFeatures.PIPEWIRE_OBJECT_FEATURE_INFO
    | Wp.ProxyFeatures.PIPEWIRE_OBJECT_FEATURE_PARAM_PROPS,
  )
  completed = False

  def synced(core, result, _data):
    nonlocal completed
    try:
      completed = core.sync_finish(result)
    except GLib.Error:
      pass
    loop.quit()

  def installed(manager):
    def visit_node(node, _data):
      props = Wp.PipewireObject.get_properties(node)
      current = _stream_volume_cap(node)
      if current is not None:
        visit(
          core.get_remote_cookie(), props, current,
          lambda cap: _set_stream_volume_cap(Wp, node, cap),
        )
      return True

    manager.new_iterator().foreach(visit_node, None)
    if not core.sync(None, synced, None):
      loop.quit()

  timeout = GLib.timeout_source_new(1000)
  timeout.set_callback(lambda *_: loop.quit() or False)
  timeout.attach(context)
  context.push_thread_default()
  try:
    if core.connect():
      manager.connect("installed", installed)
      core.install_object_manager(manager)
      loop.run()
    return completed
  finally:
    timeout.destroy()
    core.disconnect()
    context.pop_thread_default()


class AudioDucker:
  """Temporarily ducks background music/media streams while Voice is active so speech is clear over music."""

  def __init__(
    self,
    state_dir: Path | None = None,
    duck_pct: int = 12,
    enabled: bool = True,
    watch_new: bool = True,
  ) -> None:
    self.state_dir = state_dir
    self.duck_pct = max(5, min(50, int(duck_pct)))
    self.enabled = enabled
    self._watch_new = watch_new
    self._lock = threading.Lock()
    self._saved: dict[str, dict[str, float]] = {}
    self._sub_proc: subprocess.Popen[str] | None = None
    self._sub_thread: threading.Thread | None = None
    self._stop_ev = threading.Event()

  def _state_file(self) -> Path | None:
    return (self.state_dir / "ducked.json") if self.state_dir else None

  def _persist(self) -> None:
    sf = self._state_file()
    if sf is None:
      return
    if self._saved:
      sf.parent.mkdir(parents=True, exist_ok=True)
      temporary = sf.with_suffix(".tmp")
      temporary.write_text(json.dumps(self._saved) + "\n", encoding="utf-8")
      os.chmod(temporary, 0o600)
      temporary.replace(sf)
    else:
      sf.unlink(missing_ok=True)

  def restore_stale(self) -> None:
    sf = self._state_file()
    if sf is None or not sf.is_file():
      return
    try:
      data = json.loads(sf.read_text(encoding="utf-8"))
      if isinstance(data, dict):
        # Older records lack the server cookie needed to identify a live stream.
        self._saved.update({key: value for key, value in data.items() if isinstance(value, dict)})
        self._restore_caps()
    except (OSError, ValueError):
      pass

  def _restore_caps(self) -> None:
    if not self._saved:
      return
    retry = set()

    def restore(cookie, props, current, set_cap):
      key = f"{cookie}:{props.get('object.serial')}"
      saved = self._saved.get(key)
      if saved is None:
        return
      original, applied = saved.get("original"), saved.get("applied")
      if not isinstance(original, (int, float)) or not isinstance(applied, (int, float)):
        return
      # PipeWire rounds the mixer parameter to six decimal places.
      if math.isfinite(original) and math.isclose(current, applied, abs_tol=1e-6):
        if not set_cap(original):
          retry.add(key)

    if _visit_playback_streams(restore):
      self._saved = {key: self._saved[key] for key in retry}
      self._persist()

  def duck_all(self) -> int:
    if not self.enabled or self._stop_ev.is_set() or not shutil.which("pactl"):
      return 0
    try:
      proc = subprocess.run(
        ["pactl", "--format=json", "list", "sink-inputs"],
        capture_output=True, text=True, timeout=3, check=True,
      )
      playback = json.loads(proc.stdout)
    except (OSError, subprocess.SubprocessError, ValueError):
      return 0
    duckable = {
      str(stream["index"]): stream["properties"].get("application.name")
      for stream in playback
      if any(channel["value"] * 100 > self.duck_pct * 65536
             for channel in (stream.get("volume") or {}).values())
    }
    if not duckable:
      return 0

    # PipeWire clamps both gains, and Pulse volume percentages are cubic.
    cap = (self.duck_pct / 100) ** 1.5
    ducked = 0

    def duck(cookie, props, current, set_cap):
      nonlocal ducked
      serial = props.get("object.serial")
      key = f"{cookie}:{serial}"
      if key in self._saved or current <= cap or not _is_duckable_stream(props):
        return
      if duckable.get(serial) != props.get("application.name"):
        return
      self._saved[key] = {"original": current, "applied": cap}
      try:
        self._persist()
      except OSError:
        del self._saved[key]
        return
      if set_cap(cap):
        ducked += 1

    with self._lock:
      if not self._stop_ev.is_set():
        _visit_playback_streams(duck)
    return ducked

  def _watch_loop(self) -> None:
    try:
      proc = subprocess.Popen(
        ["pactl", "subscribe"],
        stdin=subprocess.DEVNULL,
        stdout=subprocess.PIPE,
        stderr=subprocess.DEVNULL,
        text=True,
        bufsize=1,
      )
      self._sub_proc = proc
      assert proc.stdout is not None
      for line in proc.stdout:
        if self._stop_ev.is_set():
          break
        if _PACTL_NEW_SI_RE.search(line):
          self.duck_all()
    except OSError:
      pass

  def start(self) -> int:
    self._stop_ev.clear()
    self.restore_stale()
    count = self.duck_all()
    if self.enabled and self._watch_new and shutil.which("pactl"):
      t = threading.Thread(target=self._watch_loop, daemon=True)
      self._sub_thread = t
      t.start()
    return count

  def stop(self) -> None:
    self._stop_ev.set()
    proc = self._sub_proc
    self._sub_proc = None
    if proc is not None and proc.poll() is None:
      try:
        proc.terminate()
        proc.wait(timeout=0.3)
      except Exception:
        try:
          proc.kill()
        except Exception:
          pass
    sub_t = self._sub_thread
    self._sub_thread = None
    if sub_t is not None and sub_t.is_alive():
      sub_t.join(timeout=0.5)
    with self._lock:
      try:
        self._restore_caps()
      except OSError:
        pass

  def __enter__(self) -> "AudioDucker":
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
    self._proc = proc = subprocess.Popen(
      cmd,
      stdout=subprocess.PIPE,
      stderr=subprocess.DEVNULL,
      bufsize=frame_bytes,
    )
    assert proc.stdout is not None
    try:
      while not self._stop.is_set():
        buf = bytearray()
        while len(buf) < frame_bytes and not self._stop.is_set():
          chunk = proc.stdout.read(frame_bytes - len(buf))
          if not chunk:
            return
          buf.extend(chunk)
        if len(buf) == frame_bytes:
          yield bytes(buf)
    finally:
      self.stop()

  def request_stop(self) -> None:
    """Signal-safe non-blocking stop: terminate pw-record without waiting."""
    self._stop.set()
    proc = self._proc
    if proc is not None and proc.poll() is None:
      try:
        proc.terminate()
      except OSError:
        pass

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

  def play_pcm_s16(self, pcm_bytes: bytes, sample_rate: int) -> bool:
    """Play mono s16le PCM. Returns False if interrupted by barge-in."""
    if not pcm_bytes or self._interrupted.is_set():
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
      env["PIPEWIRE_PROPS"] = 'application.name="Omavoice"'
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
