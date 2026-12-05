"""Text-to-Speech backends: local Kokoro-82M (sherpa-onnx) and OpenAI-compatible."""

from __future__ import annotations

import json
import os
from pathlib import Path
import struct
from typing import Protocol
import urllib.request

from .config import TtsConfig, models_dir

KOKORO_DIR_NAME = "kokoro-multi-lang-v1_0"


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


class KokoroTTS:
  """Local Kokoro-82M multi-language TTS via sherpa-onnx (Apache 2.0, CPU-fast)."""

  name = "kokoro-82m"

  def __init__(self, model_dir: Path, speaker_id: int = 0, speed: float = 1.08, threads: int = 4) -> None:
    import sherpa_onnx

    model_onnx = model_dir / "model.onnx"
    voices_bin = model_dir / "voices.bin"
    tokens_txt = model_dir / "tokens.txt"
    data_dir = model_dir / "espeak-ng-data"
    for req in (model_onnx, voices_bin, tokens_txt):
      if not req.is_file():
        raise FileNotFoundError(f"Missing Kokoro TTS model file: {req}")
    if not data_dir.is_dir():
      raise FileNotFoundError(f"Missing Kokoro espeak-ng-data directory: {data_dir}")

    lexicons = [
      str(p)
      for p in sorted(model_dir.glob("lexicon-*.txt"))
      if p.is_file()
    ]
    dict_dir = model_dir / "dict"

    kokoro_cfg = sherpa_onnx.OfflineTtsKokoroModelConfig(
      model=str(model_onnx),
      voices=str(voices_bin),
      tokens=str(tokens_txt),
      data_dir=str(data_dir),
      dict_dir=str(dict_dir) if dict_dir.is_dir() else "",
      lexicon=",".join(lexicons),
    )
    tts_cfg = sherpa_onnx.OfflineTtsConfig(
      model=sherpa_onnx.OfflineTtsModelConfig(
        kokoro=kokoro_cfg,
        num_threads=threads,
        provider="cpu",
      ),
      max_num_sentences=1,
    )
    if not tts_cfg.validate():
      raise RuntimeError(f"Invalid Kokoro TTS configuration under {model_dir}")

    self._tts = sherpa_onnx.OfflineTts(tts_cfg)
    self.speaker_id = speaker_id
    self.speed = speed

  def synthesize(self, text: str) -> tuple[bytes, int]:
    cleaned = text.strip()
    if not cleaned:
      return b"", 24000
    audio = self._tts.generate(cleaned, sid=self.speaker_id, speed=self.speed)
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


def build_tts(cfg: TtsConfig, root_models: Path | None = None) -> TextToSpeech:
  if cfg.backend == "openai":
    if not cfg.base_url:
      raise RuntimeError("tts.backend is 'openai' but tts.base_url is empty in voice.toml")
    api_key = os.environ.get(cfg.api_key_env, "").strip() if cfg.api_key_env else ""
    return OpenAICompatTTS(cfg.base_url, cfg.model, cfg.voice, cfg.speed, api_key)

  mdir = (root_models or models_dir()) / KOKORO_DIR_NAME
  return KokoroTTS(mdir, speaker_id=cfg.speaker_id, speed=cfg.speed, threads=cfg.threads)
