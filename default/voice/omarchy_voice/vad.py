"""Local Silero VAD and Smart Turn v3.2 semantic turn-taking detector.

Both run on CPU via ONNX with zero PyTorch dependency:
- Silero VAD: <1 ms per 32ms frame (512 samples @ 16 kHz)
- Smart Turn v3.2: ~12 ms on pause frames over an 8-second Whisper log-mel window
"""

from __future__ import annotations

import math
from pathlib import Path
from typing import Protocol

try:
  import numpy as np
except ImportError:  # pragma: no cover - tested with stdlib fallback too
  np = None


class FrameVAD(Protocol):
  def is_speech(self, samples_f32) -> bool: ...
  def reset(self) -> None: ...


class EnergyVAD:
  """Tiny stdlib/numpy RMS fallback VAD used in tests or when silero_vad.onnx is absent."""

  def __init__(self, threshold: float = 0.015) -> None:
    self.threshold = threshold

  def is_speech(self, samples) -> bool:
    if len(samples) == 0:
      return False
    if isinstance(samples, (bytes, bytearray, memoryview)):
      import struct

      count = len(samples) // 2
      if count == 0:
        return False
      ints = struct.unpack(f"<{count}h", samples)
      rms = math.sqrt(sum((x / 32768.0) ** 2 for x in ints) / count)
      return rms >= self.threshold
    if np is not None and isinstance(samples, np.ndarray):
      rms = float(np.sqrt(np.mean(samples * samples)))
    else:
      rms = math.sqrt(sum(x * x for x in samples) / len(samples))
    return rms >= self.threshold

  def reset(self) -> None:
    pass


class SileroVAD:
  """Low-latency Silero VAD using sherpa-onnx VoiceActivityDetector."""

  def __init__(self, model_path: Path, threshold: float = 0.5, sample_rate: int = 16000) -> None:
    import sherpa_onnx

    self.model_path = model_path
    self.sample_rate = sample_rate
    cfg = sherpa_onnx.VadModelConfig()
    cfg.silero_vad.model = str(model_path)
    cfg.silero_vad.threshold = float(threshold)
    cfg.silero_vad.min_silence_duration = 0.1
    cfg.silero_vad.min_speech_duration = 0.05
    cfg.silero_vad.window_size = 512
    cfg.sample_rate = sample_rate
    cfg.num_threads = 1
    cfg.provider = "cpu"
    self._vad = sherpa_onnx.VoiceActivityDetector(cfg, buffer_size_in_seconds=10)

  def is_speech(self, samples_f32) -> bool:
    self._vad.accept_waveform(samples_f32)
    detected = bool(self._vad.is_speech_detected())
    while not self._vad.empty():
      self._vad.pop()
    return detected

  def reset(self) -> None:
    self._vad.reset()


def _hz_to_mel_slaney(freq: float) -> float:
  f_min = 0.0
  f_sp = 200.0 / 3.0
  min_log_hz = 1000.0
  min_log_mel = (min_log_hz - f_min) / f_sp
  logstep = math.log(6.4) / 27.0
  if freq >= min_log_hz:
    return min_log_mel + math.log(freq / min_log_hz) / logstep
  return (freq - f_min) / f_sp


def _mel_to_hz_slaney(mel: float) -> float:
  f_min = 0.0
  f_sp = 200.0 / 3.0
  min_log_hz = 1000.0
  min_log_mel = (min_log_hz - f_min) / f_sp
  logstep = math.log(6.4) / 27.0
  if mel >= min_log_mel:
    return min_log_hz * math.exp(logstep * (mel - min_log_mel))
  return f_min + f_sp * mel


def whisper_mel_filterbank(n_fft: int = 400, n_mels: int = 80, sample_rate: int = 16000):
  """Compute Slaney-scaled mel filterbank matching WhisperFeatureExtractor."""
  if np is None:
    raise RuntimeError("numpy is required for Whisper log-mel features")
  n_freqs = n_fft // 2 + 1
  all_freqs = np.linspace(0.0, sample_rate / 2.0, n_freqs, dtype=np.float64)
  m_min = _hz_to_mel_slaney(0.0)
  m_max = _hz_to_mel_slaney(sample_rate / 2.0)
  m_pts = np.linspace(m_min, m_max, n_mels + 2, dtype=np.float64)
  f_pts = np.array([_mel_to_hz_slaney(float(m)) for m in m_pts], dtype=np.float64)

  f_diff = np.diff(f_pts)
  slopes = f_pts[None, :] - all_freqs[:, None]
  down_slopes = (-slopes[:, :-2]) / f_diff[:-1]
  up_slopes = slopes[:, 2:] / f_diff[1:]
  fb = np.maximum(0.0, np.minimum(down_slopes, up_slopes))
  # Slaney area normalization
  enorm = 2.0 / (f_pts[2 : n_mels + 2] - f_pts[:n_mels])
  fb *= enorm[None, :]
  return fb.T.astype(np.float32)  # (n_mels, n_freqs)


def compute_whisper_log_mel(
  audio_f32,
  sample_rate: int = 16000,
  window_secs: int = 8,
  n_fft: int = 400,
  hop_length: int = 160,
  n_mels: int = 80,
  mel_filters=None,
):
  """Compute Whisper-compatible (1, 80, 800) log-mel spectrogram for Smart Turn v3.

  Audio longer than `window_secs` is truncated from the start (keeping the most
  recent speech); shorter audio is left-padded with zeros so the speech end sits
  at the right edge of the window, matching Smart Turn v3 training.
  """
  if np is None:
    raise RuntimeError("numpy is required for Smart Turn features")

  arr = np.asarray(audio_f32, dtype=np.float32).reshape(-1)
  max_samples = sample_rate * window_secs
  if arr.shape[0] > max_samples:
    arr = arr[-max_samples:]
  elif arr.shape[0] < max_samples:
    padded = np.zeros(max_samples, dtype=np.float32)
    padded[-arr.shape[0] :] = arr
    arr = padded

  # Center reflect-pad by n_fft // 2, matching librosa/Whisper STFT.
  pad = n_fft // 2
  padded_sig = np.pad(arr, (pad, pad), mode="reflect")
  n_frames = 1 + (padded_sig.shape[0] - n_fft) // hop_length
  stride = padded_sig.strides[0]
  frames = np.lib.stride_tricks.as_strided(
    padded_sig,
    shape=(n_frames, n_fft),
    strides=(hop_length * stride, stride),
  )
  hann = np.hanning(n_fft + 1)[:-1].astype(np.float32)
  windowed = frames * hann[None, :]
  spec = np.fft.rfft(windowed, n=n_fft, axis=1)
  magnitudes = (spec.real ** 2 + spec.imag ** 2)[:-1].T  # (n_freqs, 800)

  fb = mel_filters if mel_filters is not None else whisper_mel_filterbank(n_fft, n_mels, sample_rate)
  mel_spec = fb @ magnitudes
  log_spec = np.log10(np.maximum(mel_spec, 1e-10))
  log_spec = np.maximum(log_spec, log_spec.max() - 8.0)
  log_spec = (log_spec + 4.0) / 4.0
  return log_spec[None, :, :].astype(np.float32)  # (1, 80, 800)


class SmartTurnDetector:
  """Semantic end-of-turn classifier using pipecat-ai/smart-turn-v3 ONNX."""

  def __init__(self, model_path: Path | None, threshold: float = 0.55) -> None:
    self.model_path = model_path
    self.threshold = threshold
    self._session = None
    self._input_name = "input_features"
    self._mel_filters = None

    if model_path is not None and model_path.is_file() and np is not None:
      import onnxruntime as ort

      opts = ort.SessionOptions()
      opts.intra_op_num_threads = 1
      opts.inter_op_num_threads = 1
      opts.execution_mode = ort.ExecutionMode.ORT_SEQUENTIAL
      self._session = ort.InferenceSession(
        str(model_path), sess_options=opts, providers=["CPUExecutionProvider"]
      )
      self._input_name = self._session.get_inputs()[0].name
      self._mel_filters = whisper_mel_filterbank()

  @property
  def available(self) -> bool:
    return self._session is not None

  def completion_probability(self, audio_f32) -> float | None:
    """Return probability [0..1] that the user has finished their turn, or None if unavailable."""
    if self._session is None:
      return None
    feats = compute_whisper_log_mel(audio_f32, mel_filters=self._mel_filters)
    outputs = self._session.run(None, {self._input_name: feats})
    prob = float(np.asarray(outputs[0]).reshape(-1)[0])
    return max(0.0, min(1.0, prob))

  def is_complete(self, audio_f32) -> bool | None:
    prob = self.completion_probability(audio_f32)
    if prob is None:
      return None
    return prob >= self.threshold
