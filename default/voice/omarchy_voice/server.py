"""Air-gapped Unix-socket speech server running inside the Podman runtime container.

Supports both profiles inside the same protocol:
- lite (CPU):  Silero VAD + Smart Turn v3.2 + Parakeet TDT 0.6B v3 INT8 + Kokoro-82M
- power (GPU): Silero VAD + Smart Turn v3.2 + Qwen3-ASR 0.6B + Qwen3-TTS 12Hz 0.6B

Protocol (binary length-prefixed framing over AF_UNIX SOCK_STREAM):
  Request:  4-byte big-endian header_len | UTF-8 JSON header | 4-byte big-endian body_len | raw body bytes
  Response: 4-byte big-endian header_len | UTF-8 JSON header | 4-byte big-endian body_len | raw body bytes
"""

from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import signal
import socket
import struct
import sys
import threading

from .stt import PARAKEET_DIR_NAME, QWEN3_ASR_DIR_NAME, ParakeetSTT, Qwen3ASR, SpeechToText, pcm_s16_to_float32
from .tts import KOKORO_DIR_NAME, QWEN3_TTS_BASE_DIR_NAME, QWEN3_TTS_DIR_NAME, KokoroTTS, Qwen3TTS, TextToSpeech
from .vad import SileroVAD, SmartTurnDetector

SILERO_VAD_FILE = "silero_vad.onnx"
SMART_TURN_FILE = "smart-turn-v3.2-cpu.onnx"
MAX_HEADER_BYTES = 64 * 1024
MAX_BODY_BYTES = 32 * 1024 * 1024


def _recv_exact(conn: socket.socket, n: int) -> bytes:
  buf = bytearray()
  while len(buf) < n:
    chunk = conn.recv(n - len(buf))
    if not chunk:
      raise EOFError("socket closed")
    buf.extend(chunk)
  return bytes(buf)


def read_frame(conn: socket.socket) -> tuple[dict, bytes]:
  (hdr_len,) = struct.unpack(">I", _recv_exact(conn, 4))
  if hdr_len == 0 or hdr_len > MAX_HEADER_BYTES:
    raise ValueError(f"invalid header length: {hdr_len}")
  header = json.loads(_recv_exact(conn, hdr_len).decode("utf-8"))
  if not isinstance(header, dict):
    raise ValueError("header must be a JSON object")
  (body_len,) = struct.unpack(">I", _recv_exact(conn, 4))
  if body_len > MAX_BODY_BYTES:
    raise ValueError(f"invalid body length: {body_len}")
  body = _recv_exact(conn, body_len) if body_len > 0 else b""
  return header, body


def write_frame(conn: socket.socket, header: dict, body: bytes = b"") -> None:
  hdr_bytes = json.dumps(header, separators=(",", ":")).encode("utf-8")
  conn.sendall(struct.pack(">I", len(hdr_bytes)) + hdr_bytes + struct.pack(">I", len(body)) + body)


class SpeechService:
  """Holds the loaded local speech models inside the air-gapped container."""

  def __init__(
    self,
    models_root: Path,
    mode: str = "full",
    stt_backend: str = "parakeet",
    tts_backend: str = "kokoro",
    vad_threshold: float = 0.5,
    smart_turn_threshold: float = 0.55,
    stt_threads: int = 4,
    stt_language: str = "auto",
    tts_threads: int = 4,
    speaker_id: int = 0,
    speed: float = 1.08,
    qwen_speaker: str = "Ryan",
    qwen_language: str = "Auto",
    qwen_instruct: str = "Speak naturally, clearly, and concisely.",
    clone_audio: Path | None = None,
    clone_text: str = "",
  ) -> None:
    self.models_root = models_root
    self._vad_lock = threading.Lock()
    self._turn_lock = threading.Lock()
    self._stt_lock = threading.Lock()
    self._tts_lock = threading.Lock()

    self.vad: SileroVAD | None = None
    self.smart_turn: SmartTurnDetector | None = None
    self.stt: SpeechToText | None = None
    self.tts: TextToSpeech | None = None

    if mode != "tts-only":
      silero_path = models_root / SILERO_VAD_FILE
      if silero_path.is_file():
        self.vad = SileroVAD(silero_path, threshold=vad_threshold, sample_rate=16000)

      st_path = models_root / SMART_TURN_FILE
      if st_path.is_file():
        self.smart_turn = SmartTurnDetector(st_path, threshold=smart_turn_threshold)

      if stt_backend == "qwen3":
        qdir = models_root / QWEN3_ASR_DIR_NAME
        if (qdir / "config.json").is_file():
          self.stt = Qwen3ASR(qdir, language=stt_language)
      elif stt_backend == "parakeet":
        pdir = models_root / PARAKEET_DIR_NAME
        if (pdir / "encoder.int8.onnx").is_file():
          self.stt = ParakeetSTT(pdir, threads=stt_threads)

    if tts_backend == "qwen3":
      use_clone = clone_audio is not None and clone_audio.is_file() and bool(clone_text.strip())
      base_dir = models_root / QWEN3_TTS_BASE_DIR_NAME
      custom_dir = models_root / QWEN3_TTS_DIR_NAME
      if use_clone and (base_dir / "config.json").is_file():
        self.tts = Qwen3TTS(
          base_dir,
          speaker=qwen_speaker,
          language=qwen_language,
          instruct=qwen_instruct,
          clone_audio=clone_audio,
          clone_text=clone_text,
        )
      elif (custom_dir / "config.json").is_file():
        self.tts = Qwen3TTS(
          custom_dir,
          speaker=qwen_speaker,
          language=qwen_language,
          instruct=qwen_instruct,
        )
    elif tts_backend == "kokoro":
      kdir = models_root / KOKORO_DIR_NAME
      if (kdir / "model.onnx").is_file():
        self.tts = KokoroTTS(kdir, speaker_id=speaker_id, speed=speed, threads=tts_threads)

  def handle(self, header: dict, body: bytes) -> tuple[dict, bytes]:
    op = header.get("op")
    if op == "health":
      return {
        "ok": True,
        "vad": self.vad is not None,
        "smart_turn": self.smart_turn is not None and self.smart_turn.available,
        "stt": self.stt is not None,
        "stt_model": self.stt.name if self.stt is not None else "",
        "tts": self.tts is not None,
        "tts_model": self.tts.name if self.tts is not None else "",
      }, b""

    if op == "vad":
      if self.vad is None:
        return {"ok": False, "error": "silero_vad not loaded"}, b""
      samples = pcm_s16_to_float32(body)
      with self._vad_lock:
        speech = self.vad.is_speech(samples)
      return {"ok": True, "speech": bool(speech)}, b""

    if op == "vad_reset":
      if self.vad is not None:
        with self._vad_lock:
          self.vad.reset()
      return {"ok": True}, b""

    if op == "turn":
      if self.smart_turn is None or not self.smart_turn.available:
        return {"ok": True, "available": False, "probability": None, "complete": None}, b""
      samples = pcm_s16_to_float32(body)
      with self._turn_lock:
        prob = self.smart_turn.completion_probability(samples)
      complete = None if prob is None else bool(prob >= self.smart_turn.threshold)
      return {"ok": True, "available": True, "probability": prob, "complete": complete}, b""

    if op == "stt":
      if self.stt is None:
        return {"ok": False, "error": "stt model not loaded"}, b""
      sr = int(header.get("sample_rate", 16000))
      with self._stt_lock:
        text = self.stt.transcribe(body, sample_rate=sr)
      return {"ok": True, "text": text}, b""

    if op == "tts":
      if self.tts is None:
        return {"ok": False, "error": "tts model not loaded"}, b""
      text = str(header.get("text", ""))
      sid = header.get("speaker_id")
      speed = header.get("speed")
      with self._tts_lock:
        if isinstance(self.tts, KokoroTTS):
          old_sid = self.tts.speaker_id
          old_speed = self.tts.speed
          if isinstance(sid, int) and not isinstance(sid, bool):
            self.tts.speaker_id = sid
          if isinstance(speed, (int, float)) and not isinstance(speed, bool):
            self.tts.speed = float(speed)
          try:
            pcm, sr = self.tts.synthesize(text)
          finally:
            self.tts.speaker_id = old_sid
            self.tts.speed = old_speed
        else:
          pcm, sr = self.tts.synthesize(text)
      return {"ok": True, "sample_rate": sr}, pcm

    return {"ok": False, "error": f"unknown op: {op}"}, b""


def serve_unix(socket_path: Path, service: SpeechService) -> int:
  socket_path.parent.mkdir(parents=True, exist_ok=True)
  if socket_path.exists():
    socket_path.unlink()

  srv = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
  srv.bind(str(socket_path))
  os.chmod(socket_path, 0o600)
  srv.listen(8)
  srv.settimeout(0.5)

  stop = threading.Event()

  def _handle_sig(_signum, _frame) -> None:
    stop.set()

  signal.signal(signal.SIGTERM, _handle_sig)
  signal.signal(signal.SIGINT, _handle_sig)

  def handle_client(conn: socket.socket) -> None:
    try:
      while not stop.is_set():
        hdr, body = read_frame(conn)
        resp_hdr, resp_body = service.handle(hdr, body)
        write_frame(conn, resp_hdr, resp_body)
    except (EOFError, BrokenPipeError, ConnectionResetError):
      pass
    except Exception as exc:
      try:
        write_frame(conn, {"ok": False, "error": str(exc)})
      except Exception:
        pass
    finally:
      try:
        conn.close()
      except OSError:
        pass

  try:
    while not stop.is_set():
      try:
        conn, _ = srv.accept()
      except socket.timeout:
        continue
      except OSError:
        break
      t = threading.Thread(target=handle_client, args=(conn,), daemon=True)
      t.start()
  finally:
    srv.close()
    try:
      if socket_path.exists():
        socket_path.unlink()
    except OSError:
      pass
  return 0


def main(argv: list[str] | None = None) -> int:
  parser = argparse.ArgumentParser(prog="omarchy-voice-server")
  parser.add_argument("--socket", required=True)
  parser.add_argument("--models", required=True)
  parser.add_argument("--mode", choices=["full", "tts-only"], default="full")
  parser.add_argument("--stt-backend", choices=["parakeet", "qwen3", "none"], default="parakeet")
  parser.add_argument("--tts-backend", choices=["kokoro", "qwen3", "none"], default="kokoro")
  parser.add_argument("--vad-threshold", type=float, default=0.5)
  parser.add_argument("--smart-turn-threshold", type=float, default=0.55)
  parser.add_argument("--stt-threads", type=int, default=4)
  parser.add_argument("--stt-language", default="auto")
  parser.add_argument("--tts-threads", type=int, default=4)
  parser.add_argument("--speaker-id", type=int, default=0)
  parser.add_argument("--speed", type=float, default=1.08)
  parser.add_argument("--qwen-speaker", default="Ryan")
  parser.add_argument("--qwen-language", default="Auto")
  parser.add_argument("--qwen-instruct", default="Speak naturally, clearly, and concisely.")
  parser.add_argument("--clone-audio", default="")
  parser.add_argument("--clone-text", default="")
  args = parser.parse_args(argv)

  service = SpeechService(
    models_root=Path(args.models),
    mode=args.mode,
    stt_backend=args.stt_backend,
    tts_backend=args.tts_backend,
    vad_threshold=args.vad_threshold,
    smart_turn_threshold=args.smart_turn_threshold,
    stt_threads=args.stt_threads,
    stt_language=args.stt_language,
    tts_threads=args.tts_threads,
    speaker_id=args.speaker_id,
    speed=args.speed,
    qwen_speaker=args.qwen_speaker,
    qwen_language=args.qwen_language,
    qwen_instruct=args.qwen_instruct,
    clone_audio=Path(args.clone_audio) if args.clone_audio else None,
    clone_text=args.clone_text,
  )
  return serve_unix(Path(args.socket), service)


if __name__ == "__main__":
  sys.exit(main())
