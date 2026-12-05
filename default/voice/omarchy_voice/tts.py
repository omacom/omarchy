"""Text-to-Speech backends: fast direct ORT Kokoro-82M + espeak-ng, and OpenAI-compatible."""

from __future__ import annotations

import json
import os
from pathlib import Path
import re
import shutil
import struct
import subprocess
from typing import Protocol
import urllib.request

from .config import TtsConfig, models_dir

KOKORO_DIR_NAME = "kokoro-multi-lang-v1_0"
QWEN3_TTS_DIR_NAME = "qwen3-tts-0.6b"
QWEN3_TTS_BASE_DIR_NAME = "qwen3-tts-0.6b-base"
_PUNCT_SPLIT_RE = re.compile(r"([;:,.!?—…]+)")
_SPACE_RE = re.compile(r"\s+")


class TextToSpeech(Protocol):
  name: str

  def synthesize(self, text: str) -> tuple[bytes, int]:
    """Return (mono s16le PCM bytes, sample_rate)."""
    ...


def float32_to_pcm_s16(samples) -> bytes:
  try:
    import numpy as np

    arr = np.asarray(samples, dtype=np.float32)
    arr = np.clip(arr, -1.0, 1.0)
    return (arr * 32767.0).astype(np.int16).tobytes()
  except ImportError:
    clamped = [int(max(-1.0, min(1.0, float(s))) * 32767.0) for s in samples]
    return struct.pack(f"<{len(clamped)}h", *clamped)


def phonemize_with_espeak(text: str, espeak_voice: str = "en-us") -> str:
  """Convert text to IPA via espeak-ng while preserving sentence/clause punctuation."""
  parts = _PUNCT_SPLIT_RE.split(text)
  word_spans = [p.strip() for i, p in enumerate(parts) if i % 2 == 0 and p.strip()]
  if not word_spans:
    return ""

  # Single subprocess call for the entire clause, one span per line (~5ms).
  proc = subprocess.run(
    ["espeak-ng", "-v", espeak_voice, "-q", "--ipa", "--stdin"],
    input="\n".join(word_spans) + "\n",
    capture_output=True,
    text=True,
    check=True,
  )
  ipa_lines = [_SPACE_RE.sub(" ", line).strip() for line in proc.stdout.splitlines()]

  out: list[str] = []
  span_idx = 0
  for i, part in enumerate(parts):
    if i % 2 == 0:
      if part.strip():
        ipa = ipa_lines[span_idx] if span_idx < len(ipa_lines) else ""
        span_idx += 1
        if ipa:
          out.append(ipa)
    else:
      punct = part.strip()
      if punct:
        if out:
          out[-1] = out[-1] + punct
        else:
          out.append(punct)
  return " ".join(out)


class KokoroTTS:
  """Local Kokoro-82M multi-language TTS (Apache 2.0, ~5x real-time on CPU).

  Prefers direct ONNX Runtime + espeak-ng phonemization (1s load, ~0.20 RTF on
  CPU, zero OOV skips on developer terms like Omarchy/Hyprland/Quickshell),
  falling back to sherpa-onnx lexicon mode if espeak-ng is unavailable.
  """

  name = "kokoro-82m"
  SAMPLE_RATE = 24000
  MAX_TOKENS = 480

  def __init__(self, model_dir: Path, speaker_id: int = 0, speed: float = 1.08, threads: int = 4) -> None:
    model_onnx = model_dir / "model.onnx"
    voices_bin = model_dir / "voices.bin"
    tokens_txt = model_dir / "tokens.txt"
    for req in (model_onnx, voices_bin, tokens_txt):
      if not req.is_file():
        raise FileNotFoundError(f"Missing Kokoro TTS model file: {req}")

    self.speaker_id = speaker_id
    self.speed = speed
    self._ort_session = None
    self._sherpa_tts = None
    self._vocab: dict[str, int] = {}
    self._voices = None

    if shutil.which("espeak-ng"):
      self._init_ort(model_onnx, voices_bin, tokens_txt, threads)
    else:
      self._init_sherpa(model_dir, model_onnx, voices_bin, tokens_txt, threads)

  def _init_ort(self, model_onnx: Path, voices_bin: Path, tokens_txt: Path, threads: int) -> None:
    import numpy as np
    import onnxruntime as ort

    vocab: dict[str, int] = {}
    for line in tokens_txt.read_text(encoding="utf-8").splitlines():
      parts = line.rsplit(" ", 1)
      if len(parts) == 2 and parts[1].isdigit():
        vocab[parts[0]] = int(parts[1])
    if not vocab:
      raise RuntimeError(f"Empty Kokoro token vocabulary: {tokens_txt}")

    raw_voices = np.fromfile(voices_bin, dtype=np.float32)
    stride = 510 * 256
    if raw_voices.size < stride or raw_voices.size % stride != 0:
      raise RuntimeError(f"Unexpected Kokoro voices.bin shape ({raw_voices.size} floats)")
    self._voices = raw_voices.reshape(raw_voices.size // stride, 510, 256)
    self._vocab = vocab

    opts = ort.SessionOptions()
    opts.intra_op_num_threads = max(1, threads)
    opts.inter_op_num_threads = 1
    self._ort_session = ort.InferenceSession(
      str(model_onnx), sess_options=opts, providers=["CPUExecutionProvider"]
    )
    self._input_names = [inp.name for inp in self._ort_session.get_inputs()]

  def _init_sherpa(
    self, model_dir: Path, model_onnx: Path, voices_bin: Path, tokens_txt: Path, threads: int
  ) -> None:
    import sherpa_onnx

    lexicons = [
      str(model_dir / name)
      for name in ("lexicon-us-en.txt", "lexicon-zh.txt")
      if (model_dir / name).is_file()
    ]
    kokoro_cfg = sherpa_onnx.OfflineTtsKokoroModelConfig(
      model=str(model_onnx),
      voices=str(voices_bin),
      tokens=str(tokens_txt),
      lexicon=",".join(lexicons),
    )
    tts_cfg = sherpa_onnx.OfflineTtsConfig(
      model=sherpa_onnx.OfflineTtsModelConfig(
        kokoro=kokoro_cfg,
        num_threads=max(1, min(threads, 4)),
        provider="cpu",
      ),
      max_num_sentences=1,
    )
    if not tts_cfg.validate():
      raise RuntimeError(f"Invalid Kokoro TTS configuration under {model_dir}")
    self._sherpa_tts = sherpa_onnx.OfflineTts(tts_cfg)

  def _synthesize_ort(self, text: str) -> tuple[bytes, int]:
    import numpy as np

    assert self._ort_session is not None and self._voices is not None
    ipa = phonemize_with_espeak(text)
    ids = [self._vocab[ch] for ch in ipa if ch in self._vocab]
    if not ids:
      return b"", self.SAMPLE_RATE

    sid = max(0, min(self.speaker_id, self._voices.shape[0] - 1))
    speed_arr = np.array([self.speed], dtype=np.float32)
    chunks: list[bytes] = []

    for start in range(0, len(ids), self.MAX_TOKENS):
      part = ids[start : start + self.MAX_TOKENS]
      tokens = np.array([[0, *part, 0]], dtype=np.int64)
      style_idx = min(len(part), self._voices.shape[1] - 1)
      style = self._voices[sid, style_idx : style_idx + 1]
      feeds = {}
      for name in self._input_names:
        if "token" in name or "input" in name:
          feeds[name] = tokens
        elif "style" in name:
          feeds[name] = style
        elif "speed" in name:
          feeds[name] = speed_arr
      audio = self._ort_session.run(None, feeds)[0].reshape(-1)
      chunks.append(float32_to_pcm_s16(audio))

    return b"".join(chunks), self.SAMPLE_RATE

  def synthesize(self, text: str) -> tuple[bytes, int]:
    cleaned = text.strip()
    if not cleaned:
      return b"", self.SAMPLE_RATE
    if self._ort_session is not None:
      return self._synthesize_ort(cleaned)
    assert self._sherpa_tts is not None
    audio = self._sherpa_tts.generate(cleaned, sid=self.speaker_id, speed=self.speed)
    return float32_to_pcm_s16(audio.samples), int(audio.sample_rate)


class OpenAICompatTTS:
  """OpenAI-compatible /v1/audio/speech client (Qwen3-TTS, Orpheus, tailnet, cloud)."""

  def __init__(
    self,
    base_url: str,
    model: str,
    voice: str = "alloy",
    speed: float = 1.0,
    api_key: str = "",
  ) -> None:
    self.base_url = base_url.rstrip("/")
    self.model = model
    self.voice = voice
    self.speed = speed
    self.api_key = api_key
    self.name = f"openai:{model}"

  def synthesize(self, text: str) -> tuple[bytes, int]:
    cleaned = text.strip()
    if not cleaned:
      return b"", 24000
    url = self.base_url
    if not url.endswith("/audio/speech"):
      url = f"{url}/audio/speech"
    payload = json.dumps(
      {
        "model": self.model,
        "input": cleaned,
        "voice": self.voice,
        "speed": self.speed,
        "response_format": "pcm",
      }
    ).encode("utf-8")
    headers = {"Content-Type": "application/json"}
    if self.api_key:
      headers["Authorization"] = f"Bearer {self.api_key}"
    req = urllib.request.Request(url, data=payload, headers=headers, method="POST")
    with urllib.request.urlopen(req, timeout=30) as resp:
      pcm = resp.read()
    # OpenAI-compatible `response_format: "pcm"` returns 24 kHz mono 16-bit signed LE PCM.
    return pcm, 24000


class Qwen3TTS:
  """GPU-accelerated Qwen3-TTS 12Hz 0.6B running offline inside the power Podman container.

  Supports CustomVoice (preset speaker + natural-language style instruction) and
  3-second zero-shot voice cloning when clone_audio + clone_text are provided.
  """

  name = "qwen3-tts-0.6b"

  def __init__(
    self,
    model_dir: Path,
    speaker: str = "Ryan",
    language: str = "Auto",
    instruct: str = "Speak naturally, clearly, and concisely.",
    clone_audio: Path | None = None,
    clone_text: str = "",
  ) -> None:
    import torch
    from qwen_tts import Qwen3TTSModel

    if not (model_dir / "config.json").is_file():
      raise FileNotFoundError(f"Missing Qwen3-TTS model directory: {model_dir}")

    self.speaker = speaker
    self.language = language
    self.instruct = instruct
    self.clone_audio = clone_audio if (clone_audio and clone_audio.is_file()) else None
    self.clone_text = clone_text.strip()

    device = "cuda:0" if torch.cuda.is_available() else "cpu"
    dtype = torch.bfloat16 if torch.cuda.is_available() else torch.float32
    self._model = Qwen3TTSModel.from_pretrained(
      str(model_dir),
      device_map=device,
      dtype=dtype,
      local_files_only=True,
    )

  def synthesize(self, text: str) -> tuple[bytes, int]:
    cleaned = text.strip()
    if not cleaned:
      return b"", 24000
    if self.clone_audio is not None and self.clone_text:
      wavs, sr = self._model.generate_voice_clone(
        text=cleaned,
        language=self.language or "Auto",
        ref_audio=str(self.clone_audio),
        ref_text=self.clone_text,
      )
    else:
      wavs, sr = self._model.generate_custom_voice(
        text=cleaned,
        language=self.language or "Auto",
        speaker=self.speaker or "Ryan",
        instruct=self.instruct,
      )
    if not wavs:
      return b"", int(sr)
    return float32_to_pcm_s16(wavs[0]), int(sr)


def build_tts(cfg: TtsConfig, root_models: Path | None = None, resolved_profile: str = "lite") -> TextToSpeech:
  backend = cfg.backend
  if backend == "auto":
    backend = "qwen3" if resolved_profile == "power" else "kokoro"

  if backend == "openai":
    if not cfg.base_url:
      raise RuntimeError("tts.backend is 'openai' but tts.base_url is empty in voice.toml")
    api_key = os.environ.get(cfg.api_key_env, "").strip() if cfg.api_key_env else ""
    return OpenAICompatTTS(cfg.base_url, cfg.model, cfg.voice, cfg.speed, api_key)

  if backend == "qwen3":
    base_root = root_models or models_dir()
    clone_path = Path(cfg.voice_clone_audio) if cfg.voice_clone_audio else None
    if clone_path and clone_path.is_file() and (base_root / QWEN3_TTS_BASE_DIR_NAME / "config.json").is_file():
      mdir = base_root / QWEN3_TTS_BASE_DIR_NAME
    else:
      mdir = base_root / QWEN3_TTS_DIR_NAME
      clone_path = None
    return Qwen3TTS(
      mdir,
      speaker=cfg.qwen_speaker,
      language=cfg.qwen_language,
      instruct=cfg.qwen_instruct,
      clone_audio=clone_path,
      clone_text=cfg.voice_clone_text,
    )

  mdir = (root_models or models_dir()) / KOKORO_DIR_NAME
  return KokoroTTS(mdir, speaker_id=cfg.speaker_id, speed=cfg.speed, threads=cfg.threads)
