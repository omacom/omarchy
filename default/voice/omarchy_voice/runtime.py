"""Host-side Podman runtime manager and pure-stdlib Unix-socket speech client.

Supports both profiles inside an air-gapped (--network=none, --read-only,
--cap-drop=ALL, no host home mount) rootless Podman container matching
omarchy-local-ai's trust boundary:
- lite  (CPU): localhost/omarchy-voice-lite:latest
- power (GPU): localhost/omarchy-voice-power-cuda:latest or localhost/omarchy-voice-power-rocm:latest
"""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import socket
import subprocess
import threading
import time

from .config import VoiceConfig, effective_stt_backend, effective_tts_backend, models_dir, runtime_dir
from .hardware import HardwareProfile, detect_hardware, resolve_profile
from .server import read_frame, write_frame

LITE_IMAGE = "localhost/omarchy-voice-lite:latest"
LEGACY_LITE_IMAGE = "localhost/omarchy-voice-runtime:latest"
POWER_CUDA_IMAGE = "localhost/omarchy-voice-power-cuda:latest"
POWER_ROCM_IMAGE = "localhost/omarchy-voice-power-rocm:latest"


def runtime_image_name(profile: str = "lite", gpu_backend: str = "cpu") -> str:
  override = os.environ.get("OMARCHY_VOICE_IMAGE", "").strip()
  if override and not override.startswith("-"):
    return override
  if profile == "power":
    return POWER_ROCM_IMAGE if gpu_backend == "rocm" else POWER_CUDA_IMAGE
  if podman_image_exists(LITE_IMAGE):
    return LITE_IMAGE
  if podman_image_exists(LEGACY_LITE_IMAGE):
    return LEGACY_LITE_IMAGE
  return LITE_IMAGE


def podman_image_exists(image: str) -> bool:
  if not shutil.which("podman"):
    return False
  proc = subprocess.run(
    ["podman", "image", "exists", image],
    stdout=subprocess.DEVNULL,
    stderr=subprocess.DEVNULL,
    check=False,
  )
  return proc.returncode == 0


class SpeechSocketClient:
  """Thread-safe pure-stdlib AF_UNIX client for the containerized speech server."""

  def __init__(self, socket_path: Path, timeout: float = 60.0) -> None:
    self.socket_path = socket_path
    self.timeout = timeout
    self._lock = threading.Lock()
    self._conn: socket.socket | None = None

  def _ensure_conn(self) -> socket.socket:
    if self._conn is None:
      s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
      s.settimeout(self.timeout)
      s.connect(str(self.socket_path))
      self._conn = s
    return self._conn

  def close(self) -> None:
    with self._lock:
      if self._conn is not None:
        try:
          self._conn.close()
        except OSError:
          pass
        self._conn = None

  def call(self, header: dict, body: bytes = b"") -> tuple[dict, bytes]:
    with self._lock:
      for attempt in range(2):
        try:
          conn = self._ensure_conn()
          write_frame(conn, header, body)
          return read_frame(conn)
        except (OSError, EOFError):
          if self._conn is not None:
            try:
              self._conn.close()
            except OSError:
              pass
            self._conn = None
          if attempt == 1:
            raise
      raise RuntimeError("speech socket call failed")

  def health(self) -> dict:
    hdr, _ = self.call({"op": "health"})
    return hdr


class PodmanSpeechRuntime:
  """Lifecycle manager for the air-gapped Podman speech container (lite or power)."""

  def __init__(
    self,
    cfg: VoiceConfig,
    mode: str = "full",
    profile: str | None = None,
    hw: HardwareProfile | None = None,
    root_models: Path | None = None,
    state_dir: Path | None = None,
    image: str | None = None,
  ) -> None:
    self.cfg = cfg
    self.mode = mode
    self.hw = hw or detect_hardware()
    self.profile = resolve_profile(profile or cfg.runtime.profile, self.hw)
    self.stt_backend = effective_stt_backend(cfg, self.profile)
    self.tts_backend = effective_tts_backend(cfg, self.profile)
    self.root_models = root_models or models_dir()
    self.state_dir = state_dir or runtime_dir()
    self.image = image or runtime_image_name(self.profile, self.hw.gpu_backend)
    self.container_name = f"omarchy-voice-{self.profile}-{mode}-{os.getpid()}"
    self.sock_dir = self.state_dir / f"sock-{os.getpid()}"
    self.socket_path = self.sock_dir / "speech.sock"
    self._proc: subprocess.Popen[str] | None = None
    self._client: SpeechSocketClient | None = None
    self.capabilities: dict = {}

  def build_podman_cmd(self) -> list[str]:
    is_power = self.profile == "power" or self.stt_backend == "qwen3" or self.tts_backend == "qwen3"
    mem_limit = "12g" if is_power else "4g"
    cmd = [
      "podman",
      "run",
      "--rm",
      "--init",
      "--name",
      self.container_name,
      "--pull=never",
      "--http-proxy=false",
      "--network=none",
      "--read-only",
      "--cap-drop=ALL",
      "--security-opt=no-new-privileges",
      "--pids-limit=256" if is_power else "--pids-limit=128",
      f"--memory={mem_limit}",
      "--tmpfs",
      "/tmp:rw,nosuid,nodev,size=512m" if is_power else "/tmp:rw,nosuid,nodev,size=128m",
      "--userns=keep-id",
      "--user",
      f"{os.getuid()}:{os.getgid()}",
    ]

    if is_power:
      cmd.extend(["--shm-size=2g"])
      if self.hw.gpu_backend == "cuda":
        cmd.extend(["--device", "nvidia.com/gpu=all"])
      elif self.hw.gpu_backend == "rocm":
        cmd.extend(["--device", "/dev/kfd", "--device", "/dev/dri", "--group-add", "keep-groups"])

    cmd.extend([
      "-v",
      f"{self.root_models}:/models:ro",
      "-v",
      f"{self.sock_dir}:/run/voice:rw",
    ])

    clone_mount_path = ""
    if is_power and self.cfg.tts.voice_clone_audio:
      candidate = Path(self.cfg.tts.voice_clone_audio)
      if candidate.is_file() and not candidate.is_symlink():
        clone_mount_path = "/run/voice/clone.wav"
        cmd.extend(["-v", f"{candidate}:{clone_mount_path}:ro"])

    container_stt = self.stt_backend if self.stt_backend in ("parakeet", "qwen3") else "none"
    container_tts = self.tts_backend if self.tts_backend in ("kokoro", "qwen3") else "none"

    cmd.extend([
      self.image,
      "--socket",
      "/run/voice/speech.sock",
      "--models",
      "/models",
      "--mode",
      self.mode,
      "--stt-backend",
      container_stt,
      "--tts-backend",
      container_tts,
      "--vad-threshold",
      str(self.cfg.vad.threshold),
      "--smart-turn-threshold",
      str(self.cfg.vad.smart_turn_threshold),
      "--stt-threads",
      str(self.cfg.stt.threads),
      "--stt-language",
      self.cfg.stt.language,
      "--tts-threads",
      str(self.cfg.tts.threads),
      "--speaker-id",
      str(self.cfg.tts.speaker_id),
      "--speed",
      str(self.cfg.tts.speed),
      "--qwen-speaker",
      self.cfg.tts.qwen_speaker,
      "--qwen-language",
      self.cfg.tts.qwen_language,
      "--qwen-instruct",
      self.cfg.tts.qwen_instruct,
    ])
    if clone_mount_path:
      cmd.extend(["--clone-audio", clone_mount_path, "--clone-text", self.cfg.tts.voice_clone_text])
    return cmd

  def start(self, startup_timeout: float = 90.0) -> SpeechSocketClient:
    if not podman_image_exists(self.image):
      raise RuntimeError(
        f"Voice Podman image '{self.image}' is not installed. Run: omarchy voice setup --profile {self.profile}"
      )
    self.sock_dir.mkdir(parents=True, exist_ok=True)
    os.chmod(self.sock_dir, 0o700)
    if self.socket_path.exists():
      self.socket_path.unlink()

    self._proc = subprocess.Popen(
      self.build_podman_cmd(),
      stdin=subprocess.DEVNULL,
      stdout=subprocess.DEVNULL,
      stderr=subprocess.PIPE,
      text=True,
    )

    deadline = time.monotonic() + startup_timeout
    client = SpeechSocketClient(self.socket_path)
    while time.monotonic() < deadline:
      if self._proc.poll() is not None:
        err = self._proc.stderr.read().strip() if self._proc.stderr else ""
        self.stop()
        raise RuntimeError(f"Voice container exited early ({self._proc.returncode}): {err}")
      if self.socket_path.exists():
        try:
          health = client.health()
          if health.get("ok"):
            self._client = client
            self.capabilities = health
            return client
        except Exception:
          pass
      time.sleep(0.05)

    self.stop()
    raise RuntimeError("Timed out waiting for voice speech container to become ready")

  def stop(self) -> None:
    if self._client is not None:
      self._client.close()
      self._client = None

    proc = self._proc
    self._proc = None
    if proc is not None and proc.poll() is None:
      subprocess.run(
        ["podman", "stop", "-t", "1", self.container_name],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        check=False,
      )
      try:
        proc.wait(timeout=3.0)
      except subprocess.TimeoutExpired:
        proc.kill()
        proc.wait(timeout=1.0)
    if proc is not None and proc.stderr is not None:
      try:
        proc.stderr.close()
      except OSError:
        pass

    shutil.rmtree(self.sock_dir, ignore_errors=True)

  def __enter__(self) -> SpeechSocketClient:
    return self.start()

  def __exit__(self, *_exc) -> None:
    self.stop()


class RemoteVAD:
  """Host-side FrameVAD proxy forwarding 32ms PCM frames to the Podman container."""

  def __init__(self, client: SpeechSocketClient) -> None:
    self.client = client

  def is_speech(self, pcm_s16: bytes) -> bool:
    hdr, _ = self.client.call({"op": "vad"}, pcm_s16)
    return bool(hdr.get("speech", False))

  def reset(self) -> None:
    self.client.call({"op": "vad_reset"})


class RemoteSmartTurn:
  """Host-side Smart Turn proxy forwarding pause audio to the Podman container."""

  def __init__(self, client: SpeechSocketClient, available: bool = True) -> None:
    self.client = client
    self.available = available

  def completion_probability(self, pcm_s16: bytes) -> float | None:
    if not self.available:
      return None
    hdr, _ = self.client.call({"op": "turn"}, pcm_s16)
    prob = hdr.get("probability")
    return float(prob) if isinstance(prob, (int, float)) else None

  def is_complete(self, pcm_s16: bytes) -> bool | None:
    if not self.available:
      return None
    hdr, _ = self.client.call({"op": "turn"}, pcm_s16)
    val = hdr.get("complete")
    return bool(val) if isinstance(val, bool) else None


class RemoteSTT:
  """Host-side SpeechToText proxy forwarding utterance PCM to the Podman container."""

  def __init__(self, client: SpeechSocketClient, label: str = "podman-stt") -> None:
    self.client = client
    self.name = label

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    if not pcm_s16:
      return ""
    hdr, _ = self.client.call({"op": "stt", "sample_rate": sample_rate}, pcm_s16)
    if not hdr.get("ok"):
      raise RuntimeError(hdr.get("error", "container stt failed"))
    return str(hdr.get("text", "")).strip()


class RemoteTTS:
  """Host-side TextToSpeech proxy requesting synthesized PCM from the Podman container."""

  def __init__(
    self,
    client: SpeechSocketClient,
    speaker_id: int = 0,
    speed: float = 1.08,
    label: str = "podman-tts",
  ) -> None:
    self.client = client
    self.speaker_id = speaker_id
    self.speed = speed
    self.name = label

  def synthesize(self, text: str) -> tuple[bytes, int]:
    cleaned = text.strip()
    if not cleaned:
      return b"", 24000
    hdr, pcm = self.client.call(
      {"op": "tts", "text": cleaned, "speaker_id": self.speaker_id, "speed": self.speed}
    )
    if not hdr.get("ok"):
      raise RuntimeError(hdr.get("error", "container tts failed"))
    return pcm, int(hdr.get("sample_rate", 24000))
