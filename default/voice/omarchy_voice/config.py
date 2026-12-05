"""Configuration and path layout for Omarchy Voice."""

from __future__ import annotations

from dataclasses import dataclass, field
import os
from pathlib import Path
import tomllib

DEFAULT_CONFIG_TOML = """# Omarchy Voice configuration (~/.config/omarchy/voice.toml)
# Every local model runs inside an air-gapped (--network=none) Podman container.

[runtime]
# "auto" selects "power" on capable NVIDIA/AMD GPUs and "lite" on CPU/laptops.
#   lite:  Silero VAD + Smart Turn v3.2 + Parakeet TDT 0.6B v3 INT8 + Kokoro-82M (CPU-fast)
#   power: Silero VAD + Smart Turn v3.2 + Qwen3-ASR 0.6B + Qwen3-TTS 0.6B (GPU, 30+ langs, voice cloning)
profile = "auto"

[audio]
# Enable PipeWire WebRTC acoustic echo cancellation so you can interrupt
# (barge in) while the computer is talking on speakers.
aec = true
sample_rate = 16000
frame_ms = 32

[vad]
threshold = 0.5
# Minimum silence before checking semantic turn completion (seconds)
min_silence_secs = 0.25
# Hard fallback silence ceiling when Smart Turn says thought is incomplete (seconds)
max_silence_secs = 1.15
# Minimum speech frames before triggering barge-in while speaking (each frame is 32ms)
barge_in_frames = 4
# Smart Turn v3 completion probability threshold (0.0 - 1.0)
smart_turn_threshold = 0.55

[stt]
# "auto" (parakeet on lite, qwen3 on power), "parakeet", "qwen3", or "openai"
backend = "auto"
threads = 4
language = "auto"
# Used when backend = "openai" (e.g. Qwen3-ASR / vLLM / tailnet host)
base_url = ""
model = "qwen3-asr"
api_key_env = "OPENAI_API_KEY"

[tts]
# "auto" (kokoro on lite, qwen3 on power), "kokoro", "qwen3", or "openai"
backend = "auto"
# Kokoro speaker ID (0 = af_heart, 2 = af_bella, 3 = af_nicole, 11 = am_adam, 19 = bf_emma, etc.)
speaker_id = 0
speed = 1.08
threads = 4
# Qwen3-TTS options (used when profile = "power" or backend = "qwen3")
qwen_speaker = "Ryan"
qwen_language = "Auto"
qwen_instruct = "Speak naturally, clearly, and concisely."
# Optional 3-second zero-shot voice cloning (power profile with Qwen3-TTS Base)
voice_clone_audio = ""
voice_clone_text = ""
# Used when backend = "openai" (e.g. Qwen3-TTS / Orpheus / tailnet host)
base_url = ""
model = "qwen3-tts"
voice = "alloy"
api_key_env = "OPENAI_API_KEY"

[brain]
# "auto" tries: 1) running local omarchy-models text model, 2) configured openai endpoint, 3) default coding agent
backend = "auto"
# Enable instant local OS actions (theme, volume, mute, workspace, time, battery)
local_reflex = true
# Opt-in: allow spoken "tell claude/codex/agent to ..." to launch unattended coding agents
agent_dispatch = false
# Optional OpenAI-compatible chat completions endpoint (vLLM, Ollama, OpenRouter, Fireworks, tailnet)
base_url = ""
model = ""
api_key_env = "OPENAI_API_KEY"
max_history_turns = 8
# Idle timeout in live conversation mode before automatically ending the session (seconds, 0 disables)
idle_timeout_secs = 45
"""


def _xdg_path(env_var: str, fallback_rel: str) -> Path:
  val = os.environ.get(env_var, "").strip()
  if val and os.path.isabs(val):
    return Path(val)
  return Path.home() / fallback_rel


def data_dir() -> Path:
  override = os.environ.get("OMARCHY_VOICE_DATA_DIR", "").strip()
  if override and os.path.isabs(override):
    return Path(override)
  return _xdg_path("XDG_DATA_HOME", ".local/share") / "omarchy" / "voice"


def models_dir() -> Path:
  override = os.environ.get("OMARCHY_VOICE_MODELS_DIR", "").strip()
  if override and os.path.isabs(override):
    return Path(override)
  return data_dir() / "models"


def config_path() -> Path:
  override = os.environ.get("OMARCHY_VOICE_CONFIG", "").strip()
  if override and os.path.isabs(override):
    return Path(override)
  return _xdg_path("XDG_CONFIG_HOME", ".config") / "omarchy" / "voice.toml"


def runtime_dir() -> Path:
  override = os.environ.get("OMARCHY_VOICE_RUNTIME_DIR", "").strip()
  if override and os.path.isabs(override):
    return Path(override)
  xdg = os.environ.get("XDG_RUNTIME_DIR", "").strip()
  if xdg and os.path.isabs(xdg):
    return Path(xdg) / "omarchy-voice"
  return Path(f"/tmp/omarchy-voice-{os.getuid()}")


@dataclass
class RuntimeConfig:
  profile: str = "auto"


@dataclass
class AudioConfig:
  aec: bool = True
  sample_rate: int = 16000
  frame_ms: int = 32

  @property
  def frame_samples(self) -> int:
    return int(self.sample_rate * self.frame_ms / 1000)


@dataclass
class VadConfig:
  threshold: float = 0.5
  min_silence_secs: float = 0.25
  max_silence_secs: float = 1.15
  barge_in_frames: int = 4
  smart_turn_threshold: float = 0.55


@dataclass
class SttConfig:
  backend: str = "auto"
  threads: int = 4
  language: str = "auto"
  base_url: str = ""
  model: str = "qwen3-asr"
  api_key_env: str = "OPENAI_API_KEY"


@dataclass
class TtsConfig:
  backend: str = "auto"
  speaker_id: int = 0
  speed: float = 1.08
  threads: int = 4
  qwen_speaker: str = "Ryan"
  qwen_language: str = "Auto"
  qwen_instruct: str = "Speak naturally, clearly, and concisely."
  voice_clone_audio: str = ""
  voice_clone_text: str = ""
  base_url: str = ""
  model: str = "qwen3-tts"
  voice: str = "alloy"
  api_key_env: str = "OPENAI_API_KEY"


@dataclass
class BrainConfig:
  backend: str = "auto"
  local_reflex: bool = True
  agent_dispatch: bool = False
  base_url: str = ""
  model: str = ""
  api_key_env: str = "OPENAI_API_KEY"
  max_history_turns: int = 8
  idle_timeout_secs: int = 45


@dataclass
class VoiceConfig:
  runtime: RuntimeConfig = field(default_factory=RuntimeConfig)
  audio: AudioConfig = field(default_factory=AudioConfig)
  vad: VadConfig = field(default_factory=VadConfig)
  stt: SttConfig = field(default_factory=SttConfig)
  tts: TtsConfig = field(default_factory=TtsConfig)
  brain: BrainConfig = field(default_factory=BrainConfig)


def effective_stt_backend(cfg: VoiceConfig, resolved_profile: str) -> str:
  if cfg.stt.backend == "auto":
    return "qwen3" if resolved_profile == "power" else "parakeet"
  return cfg.stt.backend


def effective_tts_backend(cfg: VoiceConfig, resolved_profile: str) -> str:
  if cfg.tts.backend == "auto":
    return "qwen3" if resolved_profile == "power" else "kokoro"
  return cfg.tts.backend


def _clamp_int(val, default: int, lo: int, hi: int) -> int:
  if isinstance(val, bool) or not isinstance(val, int):
    return default
  return max(lo, min(hi, val))


def _clamp_float(val, default: float, lo: float, hi: float) -> float:
  if isinstance(val, bool) or not isinstance(val, (int, float)):
    return default
  return max(lo, min(hi, float(val)))


def _str(val, default: str) -> str:
  return val.strip() if isinstance(val, str) else default


def load_config(path: Path | None = None) -> VoiceConfig:
  cfg = VoiceConfig()
  target = path or config_path()
  if not target.is_file():
    return cfg
  try:
    raw = tomllib.loads(target.read_text(encoding="utf-8"))
  except Exception:
    return cfg

  if not isinstance(raw, dict):
    return cfg

  r = raw.get("runtime")
  if isinstance(r, dict):
    prof = _str(r.get("profile"), cfg.runtime.profile).lower()
    if prof in ("auto", "lite", "power"):
      cfg.runtime.profile = prof

  a = raw.get("audio")
  if isinstance(a, dict):
    if isinstance(a.get("aec"), bool):
      cfg.audio.aec = a["aec"]
    cfg.audio.sample_rate = _clamp_int(a.get("sample_rate"), cfg.audio.sample_rate, 8000, 48000)
    cfg.audio.frame_ms = _clamp_int(a.get("frame_ms"), cfg.audio.frame_ms, 10, 64)

  v = raw.get("vad")
  if isinstance(v, dict):
    cfg.vad.threshold = _clamp_float(v.get("threshold"), cfg.vad.threshold, 0.1, 0.95)
    cfg.vad.min_silence_secs = _clamp_float(v.get("min_silence_secs"), cfg.vad.min_silence_secs, 0.1, 2.0)
    cfg.vad.max_silence_secs = _clamp_float(v.get("max_silence_secs"), cfg.vad.max_silence_secs, 0.3, 5.0)
    cfg.vad.barge_in_frames = _clamp_int(v.get("barge_in_frames"), cfg.vad.barge_in_frames, 1, 20)
    cfg.vad.smart_turn_threshold = _clamp_float(
      v.get("smart_turn_threshold"), cfg.vad.smart_turn_threshold, 0.1, 0.95
    )

  s = raw.get("stt")
  if isinstance(s, dict):
    backend = _str(s.get("backend"), cfg.stt.backend)
    if backend in ("auto", "parakeet", "qwen3", "openai"):
      cfg.stt.backend = backend
    cfg.stt.threads = _clamp_int(s.get("threads"), cfg.stt.threads, 1, 32)
    cfg.stt.language = _str(s.get("language"), cfg.stt.language)
    cfg.stt.base_url = _str(s.get("base_url"), cfg.stt.base_url)
    cfg.stt.model = _str(s.get("model"), cfg.stt.model)
    cfg.stt.api_key_env = _str(s.get("api_key_env"), cfg.stt.api_key_env)

  t = raw.get("tts")
  if isinstance(t, dict):
    backend = _str(t.get("backend"), cfg.tts.backend)
    if backend in ("auto", "kokoro", "qwen3", "openai"):
      cfg.tts.backend = backend
    cfg.tts.speaker_id = _clamp_int(t.get("speaker_id"), cfg.tts.speaker_id, 0, 200)
    cfg.tts.speed = _clamp_float(t.get("speed"), cfg.tts.speed, 0.5, 2.0)
    cfg.tts.threads = _clamp_int(t.get("threads"), cfg.tts.threads, 1, 32)
    cfg.tts.qwen_speaker = _str(t.get("qwen_speaker"), cfg.tts.qwen_speaker)
    cfg.tts.qwen_language = _str(t.get("qwen_language"), cfg.tts.qwen_language)
    cfg.tts.qwen_instruct = _str(t.get("qwen_instruct"), cfg.tts.qwen_instruct)
    cfg.tts.voice_clone_audio = _str(t.get("voice_clone_audio"), cfg.tts.voice_clone_audio)
    cfg.tts.voice_clone_text = _str(t.get("voice_clone_text"), cfg.tts.voice_clone_text)
    cfg.tts.base_url = _str(t.get("base_url"), cfg.tts.base_url)
    cfg.tts.model = _str(t.get("model"), cfg.tts.model)
    cfg.tts.voice = _str(t.get("voice"), cfg.tts.voice)
    cfg.tts.api_key_env = _str(t.get("api_key_env"), cfg.tts.api_key_env)

  b = raw.get("brain")
  if isinstance(b, dict):
    backend = _str(b.get("backend"), cfg.brain.backend)
    if backend in ("auto", "local", "openai", "agent"):
      cfg.brain.backend = backend
    if isinstance(b.get("local_reflex"), bool):
      cfg.brain.local_reflex = b["local_reflex"]
    if isinstance(b.get("agent_dispatch"), bool):
      cfg.brain.agent_dispatch = b["agent_dispatch"]
    cfg.brain.base_url = _str(b.get("base_url"), cfg.brain.base_url)
    cfg.brain.model = _str(b.get("model"), cfg.brain.model)
    cfg.brain.api_key_env = _str(b.get("api_key_env"), cfg.brain.api_key_env)
    cfg.brain.max_history_turns = _clamp_int(b.get("max_history_turns"), cfg.brain.max_history_turns, 0, 50)
    cfg.brain.idle_timeout_secs = _clamp_int(b.get("idle_timeout_secs"), cfg.brain.idle_timeout_secs, 0, 600)

  return cfg


def ensure_default_config(path: Path | None = None) -> Path:
  target = path or config_path()
  if not target.exists():
    target.parent.mkdir(parents=True, exist_ok=True)
    tmp = target.with_name(f".{target.name}.tmp.{os.getpid()}")
    tmp.write_text(DEFAULT_CONFIG_TOML, encoding="utf-8")
    os.chmod(tmp, 0o644)
    os.replace(tmp, target)
  return target
