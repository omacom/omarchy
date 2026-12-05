"""Speech-to-Text backends: local Parakeet TDT v3 (sherpa-onnx) and OpenAI-compatible."""

from __future__ import annotations

import io
import json
import os
from pathlib import Path
import struct
from typing import Protocol
import urllib.request
import uuid
import wave

from .config import SttConfig, models_dir

PARAKEET_DIR_NAME = "sherpa-onnx-nemo-parakeet-tdt-0.6b-v3-int8"
QWEN3_ASR_DIR_NAME = "qwen3-asr-0.6b"


class SpeechToText(Protocol):
  name: str

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str: ...


def pcm_s16_to_float32(pcm_s16: bytes):
  try:
    import numpy as np

    return np.frombuffer(pcm_s16, dtype=np.int16).astype(np.float32) / 32768.0
  except ImportError:
    count = len(pcm_s16) // 2
    ints = struct.unpack(f"<{count}h", pcm_s16)
    return [x / 32768.0 for x in ints]


def pcm_s16_to_wav_bytes(pcm_s16: bytes, sample_rate: int = 16000) -> bytes:
  buf = io.BytesIO()
  with wave.open(buf, "wb") as wf:
    wf.setnchannels(1)
    wf.setsampwidth(2)
    wf.setframerate(sample_rate)
    wf.writeframes(pcm_s16)
  return buf.getvalue()


class ParakeetSTT:
  """Local NVIDIA Parakeet TDT 0.6B v3 (INT8) via sherpa-onnx."""

  name = "parakeet-tdt-v3"

  def __init__(self, model_dir: Path, threads: int = 4) -> None:
    import sherpa_onnx

    encoder = model_dir / "encoder.int8.onnx"
    decoder = model_dir / "decoder.int8.onnx"
    joiner = model_dir / "joiner.int8.onnx"
    tokens = model_dir / "tokens.txt"
    for req in (encoder, decoder, joiner, tokens):
      if not req.is_file():
        raise FileNotFoundError(f"Missing Parakeet model file: {req}")

    self._recognizer = sherpa_onnx.OfflineRecognizer.from_transducer(
      encoder=str(encoder),
      decoder=str(decoder),
      joiner=str(joiner),
      tokens=str(tokens),
      num_threads=threads,
      provider="cpu",
      model_type="nemo_transducer",
      decoding_method="greedy_search",
    )

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    if not pcm_s16:
      return ""
    samples = pcm_s16_to_float32(pcm_s16)
    stream = self._recognizer.create_stream()
    stream.accept_waveform(sample_rate, samples)
    self._recognizer.decode_stream(stream)
    return str(stream.result.text).strip()


class OpenAICompatSTT:
  """OpenAI-compatible /v1/audio/transcriptions client (Qwen3-ASR, vLLM, tailnet, cloud)."""

  def __init__(self, base_url: str, model: str, api_key: str = "") -> None:
    self.base_url = base_url.rstrip("/")
    self.model = model
    self.api_key = api_key
    self.name = f"openai:{model}"

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    if not pcm_s16:
      return ""
    wav_data = pcm_s16_to_wav_bytes(pcm_s16, sample_rate)
    boundary = f"----omarchyvoice{uuid.uuid4().hex}"
    body = bytearray()

    def add_field(field_name: str, value: str) -> None:
      body.extend(f"--{boundary}\r\n".encode())
      body.extend(f'Content-Disposition: form-data; name="{field_name}"\r\n\r\n'.encode())
      body.extend(value.encode("utf-8"))
      body.extend(b"\r\n")

    add_field("model", self.model)
    add_field("response_format", "json")
    body.extend(f"--{boundary}\r\n".encode())
    body.extend(b'Content-Disposition: form-data; name="file"; filename="utterance.wav"\r\n')
    body.extend(b"Content-Type: audio/wav\r\n\r\n")
    body.extend(wav_data)
    body.extend(f"\r\n--{boundary}--\r\n".encode())

    url = self.base_url
    if not url.endswith("/audio/transcriptions"):
      url = f"{url}/audio/transcriptions"
    headers = {"Content-Type": f"multipart/form-data; boundary={boundary}"}
    if self.api_key:
      headers["Authorization"] = f"Bearer {self.api_key}"

    req = urllib.request.Request(url, data=bytes(body), headers=headers, method="POST")
    with urllib.request.urlopen(req, timeout=30) as resp:
      payload = json.loads(resp.read().decode("utf-8", errors="replace"))
    return str(payload.get("text", "")).strip()


class Qwen3ASR:
  """GPU-accelerated Qwen3-ASR 0.6B running offline inside the power Podman container."""

  name = "qwen3-asr-0.6b"

  def __init__(self, model_dir: Path, language: str = "auto") -> None:
    import torch

    if not (model_dir / "config.json").is_file():
      raise FileNotFoundError(f"Missing Qwen3-ASR model directory: {model_dir}")

    self.language = language
    self._device = "cuda:0" if torch.cuda.is_available() else "cpu"
    self._dtype = torch.bfloat16 if torch.cuda.is_available() else torch.float32
    self._qwen_model = None
    self._processor = None
    self._hf_model = None

    try:
      from qwen_asr import Qwen3ASRModel

      self._qwen_model = Qwen3ASRModel.from_pretrained(
        str(model_dir),
        dtype=self._dtype,
        device_map=self._device,
        local_files_only=True,
      )
    except ImportError:
      from transformers import AutoModelForMultimodalLM, AutoProcessor

      self._processor = AutoProcessor.from_pretrained(str(model_dir), local_files_only=True)
      self._hf_model = AutoModelForMultimodalLM.from_pretrained(
        str(model_dir),
        torch_dtype=self._dtype,
        device_map=self._device,
        local_files_only=True,
      )

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    if not pcm_s16:
      return ""
    samples = pcm_s16_to_float32(pcm_s16)
    lang = None if self.language.lower() in ("", "auto") else self.language

    if self._qwen_model is not None:
      results = self._qwen_model.transcribe(audio=(samples, sample_rate), language=lang)
      if results:
        first = results[0]
        return str(getattr(first, "text", first)).strip()
      return ""

    assert self._processor is not None and self._hf_model is not None
    import torch

    req_kwargs = {"audio": samples}
    if lang:
      req_kwargs["language"] = lang
    inputs = self._processor.apply_transcription_request(**req_kwargs)
    inputs = inputs.to(self._hf_model.device, self._hf_model.dtype)
    with torch.inference_mode():
      out_ids = self._hf_model.generate(**inputs, max_new_tokens=256)
    trimmed = out_ids[:, inputs["input_ids"].shape[1] :]
    return str(self._processor.batch_decode(trimmed, skip_special_tokens=True)[0]).strip()


def build_stt(cfg: SttConfig, root_models: Path | None = None, resolved_profile: str = "lite") -> SpeechToText:
  backend = cfg.backend
  if backend == "auto":
    backend = "qwen3" if resolved_profile == "power" else "parakeet"

  if backend == "openai":
    if not cfg.base_url:
      raise RuntimeError("stt.backend is 'openai' but stt.base_url is empty in voice.toml")
    api_key = os.environ.get(cfg.api_key_env, "").strip() if cfg.api_key_env else ""
    return OpenAICompatSTT(cfg.base_url, cfg.model, api_key)

  if backend == "qwen3":
    mdir = (root_models or models_dir()) / QWEN3_ASR_DIR_NAME
    return Qwen3ASR(mdir, language=cfg.language)

  mdir = (root_models or models_dir()) / PARAKEET_DIR_NAME
  return ParakeetSTT(mdir, threads=cfg.threads)
