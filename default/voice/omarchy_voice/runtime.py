"""Host-side Podman runtime manager and pure-stdlib Unix-socket speech client.

Runs all local speech models (Silero VAD, Smart Turn v3.2, Parakeet TDT v3,
Kokoro-82M + espeak-ng) inside an air-gapped (--network=none, --read-only,
--cap-drop=ALL, no host home mount) rootless Podman container matching
omarchy-local-ai's trust boundary, with zero host Python packages required.
"""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import socket
import subprocess
import threading
import time

from .config import VoiceConfig, models_dir, runtime_dir
from .server import read_frame, write_frame

DEFAULT_RUNTIME_IMAGE = "localhost/omarchy-voice-runtime:latest"


def runtime_image_name() -> str:
  override = os.environ.get("OMARCHY_VOICE_IMAGE", "").strip()
  if override and not override.startswith("-"):
    return override
  return DEFAULT_RUNTIME_IMAGE


def podman_image_exists(image: str | None = None) -> bool:
  if not shutil.which("podman"):
    return False
  img = image or runtime_image_name()
  proc = subprocess.run(
    ["podman", "image", "exists", img],
    stdout=subprocess.DEVNULL,
    stderr=subprocess.DEVNULL,
    check=False,
  )
  return proc.returncode == 0


class SpeechSocketClient:
  """Thread-safe pure-stdlib AF_UNIX client for the containerized speech server."""

  def __init__(self, socket_path: Path, timeout: float = 30.0) -> None:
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
  """Lifecycle manager for the air-gapped Podman speech container."""

  def __init__(
    self,
    cfg: VoiceConfig,
    mode: str = "full",
    root_models: Path | None = None,
    state_dir: Path | None = None,
    image: str | None = None,
  ) -> None:
    self.cfg = cfg
    self.mode = mode
    self.root_models = root_models or models_dir()
    self.state_dir = state_dir or runtime_dir()
    self.image = image or runtime_image_name()
    self.container_name = f"omarchy-voice-{mode}-{os.getpid()}"
    self.sock_dir = self.state_dir / f"sock-{os.getpid()}"
    self.socket_path = self.sock_dir / "speech.sock"
    self._proc: subprocess.Popen[str] | None = None
    self._client: SpeechSocketClient | None = None
    self.capabilities: dict = {}

  def build_podman_cmd(self) -> list[str]:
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
      "--pids-limit=128",
      "--memory=4g",
      "--tmpfs",
      "/tmp:rw,nosuid,nodev,size=128m",
      "--userns=keep-id",
      "--user",
      f"{os.getuid()}:{os.getgid()}",
      "-v",
      f"{self.root_models}:/models:ro",
      "-v",
      f"{self.sock_dir}:/run/voice:rw",
      self.image,
      "--socket",
      "/run/voice/speech.sock",
      "--models",
      "/models",
      "--mode",
      self.mode,
      "--vad-threshold",
      str(self.cfg.vad.threshold),
      "--smart-turn-threshold",
      str(self.cfg.vad.smart_turn_threshold),
      "--stt-threads",
      str(self.cfg.stt.threads),
      "--tts-threads",
      str(self.cfg.tts.threads),
      "--speaker-id",
      str(self.cfg.tts.speaker_id),
      "--speed",
      str(self.cfg.tts.speed),
    ]
    if self.cfg.stt.backend != "parakeet":
      cmd.append("--no-stt")
    if self.cfg.tts.backend != "kokoro":
      cmd.append("--no-tts")
    return cmd

  def start(self, startup_timeout: float = 45.0) -> SpeechSocketClient:
    if not podman_image_exists(self.image):
      raise RuntimeError(
        f"Voice Podman image '{self.image}' is not installed. Run: omarchy voice setup"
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
  """Host-side SpeechToText proxy forwarding utterance PCM to Parakeet in Podman."""

  name = "parakeet-tdt-v3 (podman)"

  def __init__(self, client: SpeechSocketClient) -> None:
    self.client = client

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    if not pcm_s16:
      return ""
    hdr, _ = self.client.call({"op": "stt", "sample_rate": sample_rate}, pcm_s16)
    if not hdr.get("ok"):
      raise RuntimeError(hdr.get("error", "container stt failed"))
    return str(hdr.get("text", "")).strip()


class RemoteTTS:
  """Host-side TextToSpeech proxy requesting Kokoro PCM from Podman."""

  name = "kokoro-82m (podman)"

  def __init__(self, client: SpeechSocketClient, speaker_id: int = 0, speed: float = 1.08) -> None:
    self.client = client
    self.speaker_id = speaker_id
    self.speed = speed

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
