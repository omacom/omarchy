"""Pluggable speech-to-text backends for Omarchy Voice (built-in local Parakeet or Superwhisper)."""

from __future__ import annotations

import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import threading
import time
import wave

STT_ENGINES = ("local", "superwhisper", "auto")


def write_pcm_wav(path: Path, pcm_s16: bytes, sample_rate: int = 16000) -> None:
  path.parent.mkdir(parents=True, exist_ok=True)
  with wave.open(str(path), "wb") as wf:
    wf.setnchannels(1)
    wf.setsampwidth(2)
    wf.setframerate(int(sample_rate))
    wf.writeframes(pcm_s16)
  try:
    os.chmod(path, 0o600)
  except OSError:
    pass


class LocalServerSTT:
  """Default offline STT via omarchy-local-ai voice-server (Parakeet TDT + dynamic hotwords)."""

  name = "local"

  def __init__(self, client) -> None:
    self.client = client

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000, hotwords: str = "") -> str:
    try:
      return self.client.transcribe(pcm_s16, sample_rate=sample_rate, hotwords=hotwords)
    except TypeError:
      return self.client.transcribe(pcm_s16, sample_rate=sample_rate)


class SuperwhisperSTT:
  """Pluggable STT via the installed Superwhisper daemon (`superwhisper transcribe` + `read`)."""

  name = "superwhisper"

  def __init__(
    self,
    fallback: LocalServerSTT | None = None,
    work_dir: Path | None = None,
    binary: str = "superwhisper",
    timeout_secs: float = 12.0,
    poll_interval_secs: float = 0.03,
  ) -> None:
    self.fallback = fallback
    self.work_dir = work_dir
    self.binary = binary
    self.timeout_secs = timeout_secs
    self.poll_interval_secs = poll_interval_secs
    self._lock = threading.Lock()
    self._seq = 0

  @classmethod
  def is_available(cls, binary: str = "superwhisper") -> bool:
    if not shutil.which(binary):
      return False
    try:
      proc = subprocess.run([binary, "status"], capture_output=True, text=True, timeout=1.5, check=False)
      return proc.returncode == 0
    except Exception:
      return False

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000, hotwords: str = "") -> str:
    if not pcm_s16:
      return ""
    try:
      return self._transcribe_superwhisper(pcm_s16, sample_rate)
    except Exception:
      if self.fallback is not None:
        return self.fallback.transcribe(pcm_s16, sample_rate=sample_rate, hotwords=hotwords)
      raise

  def _transcribe_superwhisper(self, pcm_s16: bytes, sample_rate: int) -> str:
    with self._lock:
      self._seq += 1
      seq = self._seq
      base_dir = self.work_dir or Path(tempfile.gettempdir())
      wav_path = base_dir / f".sw-stt-{os.getpid()}-{seq}.wav"
      write_pcm_wav(wav_path, pcm_s16, sample_rate=sample_rate)
      try:
        sub = subprocess.run(
          [self.binary, "transcribe", str(wav_path)],
          capture_output=True,
          text=True,
          timeout=5.0,
          check=False,
        )
        if sub.returncode != 0:
          raise RuntimeError(f"superwhisper transcribe failed: {(sub.stderr or sub.stdout).strip()}")
        meta = json.loads(sub.stdout)
        if not isinstance(meta, dict) or not meta.get("ok") or meta.get("session_id") is None:
          raise RuntimeError(f"unexpected superwhisper transcribe output: {sub.stdout.strip()}")
        sid = meta["session_id"]

        deadline = time.monotonic() + self.timeout_secs
        while time.monotonic() < deadline:
          rd = subprocess.run(
            [self.binary, "read"],
            capture_output=True,
            text=True,
            timeout=3.0,
            check=False,
          )
          if rd.returncode == 0 and rd.stdout.strip():
            try:
              data = json.loads(rd.stdout)
            except ValueError:
              data = None
            if isinstance(data, dict) and data.get("session_id") == sid:
              if data.get("error"):
                raise RuntimeError(f"superwhisper error: {data['error']}")
              return str(data.get("text") or data.get("raw") or "").strip()
          time.sleep(self.poll_interval_secs)
        raise TimeoutError(f"superwhisper session {sid} timed out")
      finally:
        try:
          wav_path.unlink(missing_ok=True)
        except OSError:
          pass


def resolve_stt_engine(preference: str, client, work_dir: Path | None = None):
  """Return the configured STT backend ('local', 'superwhisper', or 'auto')."""
  pref = (preference or "local").strip().lower()
  local = LocalServerSTT(client)
  if pref == "superwhisper":
    return SuperwhisperSTT(fallback=local, work_dir=work_dir)
  if pref == "auto" and SuperwhisperSTT.is_available():
    return SuperwhisperSTT(fallback=local, work_dir=work_dir)
  return local
