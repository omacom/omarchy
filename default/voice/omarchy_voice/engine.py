"""Full-duplex Omarchy Voice engine: AEC + Silero VAD + Smart Turn + Parakeet + Brain + Kokoro + barge-in."""

from __future__ import annotations

from dataclasses import dataclass, field
import json
import os
from pathlib import Path
import queue
import shutil
import signal
import subprocess
import threading
import time
from typing import Callable, Iterable

from .audio import AudioCapture, AudioPlayer, PipeWireAEC, has_webrtc_aec
from .brain import VoiceBrain, discover_local_model, resolve_brain, try_local_reflex
from .config import (
  VoiceConfig,
  config_path,
  data_dir,
  effective_stt_backend,
  effective_tts_backend,
  load_config,
  models_dir,
  runtime_dir,
)
from .hardware import detect_hardware, resolve_profile
from .prose import SpokenProseChunker
from .runtime import (
  LITE_IMAGE,
  LEGACY_LITE_IMAGE,
  POWER_CUDA_IMAGE,
  POWER_ROCM_IMAGE,
  PodmanSpeechRuntime,
  RemoteSTT,
  RemoteSmartTurn,
  RemoteTTS,
  RemoteVAD,
  podman_image_exists,
  runtime_image_name,
)
from .stt import PARAKEET_DIR_NAME, QWEN3_ASR_DIR_NAME, SpeechToText, build_stt
from .tts import KOKORO_DIR_NAME, QWEN3_TTS_DIR_NAME, TextToSpeech, build_tts
from .vad import EnergyVAD, FrameVAD, SmartTurnDetector

SILERO_VAD_FILE = "silero_vad.onnx"
SMART_TURN_FILE = "smart-turn-v3.2-cpu.onnx"


def _atomic_write_json(path: Path, payload: dict) -> None:
  path.parent.mkdir(parents=True, exist_ok=True)
  tmp = path.with_name(f".{path.name}.tmp.{os.getpid()}.{threading.get_ident()}")
  tmp.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
  os.chmod(tmp, 0o600)
  os.replace(tmp, path)


class ShellOverlayBridge:
  """Pushes live voice state to Quickshell (`omarchy-shell voice update`) and atomic state.json."""

  def __init__(self, state_dir: Path, enable_ipc: bool = True) -> None:
    self.state_dir = state_dir
    self.state_file = state_dir / "state.json"
    self.enable_ipc = enable_ipc and shutil.which("omarchy-shell") is not None
    self._lock = threading.Lock()
    self._state: dict = {
      "active": False,
      "phase": "idle",
      "mode": "live",
      "user_text": "",
      "assistant_text": "",
      "brain": "",
      "aec": False,
      "pid": os.getpid(),
      "updated_at": time.time(),
    }

  def update(self, **fields) -> None:
    with self._lock:
      self._state.update(fields)
      self._state["pid"] = os.getpid()
      self._state["updated_at"] = time.time()
      snapshot = dict(self._state)

    _atomic_write_json(self.state_file, snapshot)
    if self.enable_ipc:
      # Never pass transcripts or replies in CLI argv (readable via /proc/<pid>/cmdline);
      # Voice.qml reads the 0600 state.json file directly on refresh.
      verb = "refresh" if snapshot.get("active") else "close"
      subprocess.run(["omarchy-shell", "-q", "voice", verb], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=False)


class VoiceEngine:
  """Coordinates capture, VAD/turn detection, streaming LLM->TTS, and instant barge-in."""

  def __init__(
    self,
    cfg: VoiceConfig,
    vad: FrameVAD,
    turn_detector: SmartTurnDetector | None,
    stt: SpeechToText,
    tts: TextToSpeech,
    brain: VoiceBrain,
    player: AudioPlayer,
    overlay: ShellOverlayBridge,
    once: bool = False,
    aec_active: bool = False,
    reflex_fn: Callable[[str], str | None] | None = None,
  ) -> None:
    self.cfg = cfg
    self.vad = vad
    self.turn_detector = turn_detector
    self.stt = stt
    self.tts = tts
    self.brain = brain
    self.player = player
    self.overlay = overlay
    self.once = once
    self.aec_active = aec_active
    if reflex_fn is not None:
      self.reflex_fn = reflex_fn
    elif cfg.brain.local_reflex:
      allow_dispatch = cfg.brain.agent_dispatch
      self.reflex_fn = lambda text: try_local_reflex(text, allow_agent_dispatch=allow_dispatch)
    else:
      self.reflex_fn = None

    self.history: list[dict[str, str]] = []
    self._stop_event = threading.Event()
    self._turn_lock = threading.Lock()
    self._active_turn_id = 0
    self._active_turn_cancel: threading.Event | None = None
    self._speaking_event = threading.Event()
    self._thinking_event = threading.Event()
    self._turn_thread: threading.Thread | None = None
    self._turn_done = threading.Event()

  def stop(self) -> None:
    self._stop_event.set()
    self._cancel_active_turn()

  def _cancel_active_turn(self) -> None:
    with self._turn_lock:
      if self._active_turn_cancel is not None:
        self._active_turn_cancel.set()
    self.player.interrupt()

  def _wait_active_turn(self, timeout: float = 2.0) -> None:
    with self._turn_lock:
      t = self._turn_thread
    if t is not None and t.is_alive():
      t.join(timeout=timeout)

  def _start_turn(self, pcm_bytes: bytes) -> None:
    self._cancel_active_turn()
    self._wait_active_turn(timeout=1.0)
    self._turn_done.clear()

    # Each turn gets its own immutable cancellation event so a delayed prior turn
    # can NEVER be revived when a new turn starts.
    turn_cancel = threading.Event()
    with self._turn_lock:
      self._active_turn_id += 1
      turn_id = self._active_turn_id
      self._active_turn_cancel = turn_cancel
      self.player.clear_interrupt()
      t = threading.Thread(target=self._run_turn, args=(pcm_bytes, turn_id, turn_cancel), daemon=True)
      self._turn_thread = t
    t.start()

  def _is_current_turn(self, turn_id: int, turn_cancel: threading.Event) -> bool:
    if turn_cancel.is_set() or self._stop_event.is_set():
      return False
    with self._turn_lock:
      return self._active_turn_id == turn_id

  def _run_turn(self, pcm_bytes: bytes, turn_id: int, turn_cancel: threading.Event) -> None:
    self._thinking_event.set()
    try:
      if not self._is_current_turn(turn_id, turn_cancel):
        return
      self.overlay.update(active=True, phase="thinking", assistant_text="")
      user_text = self.stt.transcribe(pcm_bytes, sample_rate=self.cfg.audio.sample_rate).strip()
      if not user_text or not self._is_current_turn(turn_id, turn_cancel):
        return

      self.overlay.update(active=True, phase="thinking", user_text=user_text, assistant_text="")

      # Fast local OS reflex (<50ms) before hitting LLM.
      reflex_reply = self.reflex_fn(user_text) if self.reflex_fn else None
      if not self._is_current_turn(turn_id, turn_cancel):
        return
      if reflex_reply is not None:
        self._speak_stream(user_text, iter([reflex_reply]), turn_id, turn_cancel)
        return

      tokens = self.brain.stream_reply(
        user_text,
        list(self.history),
        cancel_check=lambda: not self._is_current_turn(turn_id, turn_cancel),
      )
      self._speak_stream(user_text, tokens, turn_id, turn_cancel)
    except Exception as exc:
      if self._is_current_turn(turn_id, turn_cancel):
        self.overlay.update(active=True, phase="error", assistant_text=f"Error: {exc}")
    finally:
      with self._turn_lock:
        is_latest = self._active_turn_id == turn_id
      if is_latest:
        self._thinking_event.clear()
        self._speaking_event.clear()
        self._turn_done.set()
        if not self._stop_event.is_set() and not self.once and not turn_cancel.is_set():
          self.overlay.update(active=True, phase="listening")

  def _speak_stream(
    self,
    user_text: str,
    token_stream: Iterable[str],
    turn_id: int,
    turn_cancel: threading.Event,
  ) -> None:
    clause_queue: queue.Queue[str | None] = queue.Queue(maxsize=8)
    spoken_parts: list[str] = []
    worker_done = threading.Event()
    playback_aborted = threading.Event()

    def cancelled() -> bool:
      return worker_done.is_set() or not self._is_current_turn(turn_id, turn_cancel)

    def tts_worker() -> None:
      try:
        while not cancelled():
          try:
            clause = clause_queue.get(timeout=0.05)
          except queue.Empty:
            continue
          if clause is None:
            return
          if cancelled():
            return
          pcm, sr = self.tts.synthesize(clause)
          if not pcm or cancelled():
            continue
          self._thinking_event.clear()
          self._speaking_event.set()
          self.overlay.update(
            active=True,
            phase="speaking",
            assistant_text=" ".join(spoken_parts),
          )
          completed = self.player.play_pcm_s16(pcm, sr)
          if not completed:
            playback_aborted.set()
            return
      finally:
        worker_done.set()

    worker = threading.Thread(target=tts_worker, daemon=True)
    worker.start()

    chunker = SpokenProseChunker()
    try:
      for token in token_stream:
        if cancelled():
          break
        for clause in chunker.feed(token):
          spoken_parts.append(clause)
          if not self._put_clause(clause_queue, clause, cancelled):
            break
      if not cancelled():
        for clause in chunker.flush():
          spoken_parts.append(clause)
          if not self._put_clause(clause_queue, clause, cancelled):
            break
    finally:
      self._put_clause(clause_queue, None, cancelled)
      worker.join(timeout=60.0)

    full_reply = " ".join(spoken_parts).strip()
    if full_reply and self._is_current_turn(turn_id, turn_cancel) and not playback_aborted.is_set():
      self.history.append({"role": "user", "content": user_text})
      self.history.append({"role": "assistant", "content": full_reply})
      max_msgs = self.cfg.brain.max_history_turns * 2
      if max_msgs > 0 and len(self.history) > max_msgs:
        self.history = self.history[-max_msgs:]

  def _put_clause(
    self,
    q: queue.Queue[str | None],
    item: str | None,
    cancelled: Callable[[], bool],
  ) -> bool:
    while not cancelled():
      try:
        q.put(item, timeout=0.05)
        return True
      except queue.Full:
        continue
    if item is None:
      try:
        q.put_nowait(None)
      except queue.Full:
        pass
    return False

  def run_frames(self, frame_iter: Iterable[bytes]) -> None:
    """Process 32ms mono s16le PCM frames in full-duplex mode with instant barge-in."""
    frame_secs = self.cfg.audio.frame_ms / 1000.0
    min_silence_frames = max(1, int(round(self.cfg.vad.min_silence_secs / frame_secs)))
    max_silence_frames = max(min_silence_frames, int(round(self.cfg.vad.max_silence_secs / frame_secs)))
    barge_in_needed = max(1, self.cfg.vad.barge_in_frames)
    idle_limit = self.cfg.brain.idle_timeout_secs

    in_speech = False
    speech_buf = bytearray()
    pre_roll: list[bytes] = []
    silence_frames = 0
    barge_in_frames = 0
    last_activity = time.monotonic()

    self.overlay.update(
      active=True,
      phase="listening",
      mode="once" if self.once else "live",
      user_text="",
      assistant_text="",
      brain=self.brain.name,
      aec=self.aec_active,
    )

    try:
      for frame in frame_iter:
        if self._stop_event.is_set():
          break

        is_speech = self.vad.is_speech(frame)

        # Barge-in detection while assistant is speaking or thinking.
        if self._speaking_event.is_set() or self._thinking_event.is_set():
          if is_speech:
            barge_in_frames += 1
            pre_roll.append(frame)
            if len(pre_roll) > barge_in_needed + 4:
              pre_roll.pop(0)
            if barge_in_frames >= barge_in_needed:
              # Instant interruption! Kill playback and switch immediately to listening.
              self._cancel_active_turn()
              self.overlay.update(active=True, phase="listening", assistant_text="")
              in_speech = True
              speech_buf = bytearray(b"".join(pre_roll))
              pre_roll.clear()
              silence_frames = 0
              barge_in_frames = 0
              last_activity = time.monotonic()
          else:
            barge_in_frames = 0
          continue

        if is_speech:
          last_activity = time.monotonic()
          if not in_speech:
            in_speech = True
            speech_buf = bytearray(b"".join(pre_roll))
            pre_roll.clear()
            self.overlay.update(active=True, phase="listening")
          speech_buf.extend(frame)
          silence_frames = 0
        elif in_speech:
          speech_buf.extend(frame)
          silence_frames += 1
          turn_complete = False
          if silence_frames >= max_silence_frames:
            turn_complete = True
          elif silence_frames >= min_silence_frames:
            if self.turn_detector is not None and self.turn_detector.available:
              prob_done = self.turn_detector.is_complete(bytes(speech_buf))
              if prob_done is True:
                turn_complete = True
            elif silence_frames >= max(min_silence_frames + 4, int(0.45 / frame_secs)):
              turn_complete = True

          if turn_complete:
            utterance = bytes(speech_buf)
            speech_buf.clear()
            in_speech = False
            silence_frames = 0
            self.vad.reset()
            last_activity = time.monotonic()
            self._start_turn(utterance)
            if self.once:
              self._wait_active_turn(timeout=120.0)
              break
        else:
          pre_roll.append(frame)
          if len(pre_roll) > 6:
            pre_roll.pop(0)
          if idle_limit > 0 and (time.monotonic() - last_activity) >= idle_limit:
            break
    finally:
      self._cancel_active_turn()
      self._wait_active_turn(timeout=2.0)
      self.overlay.update(active=False, phase="idle")


def run_live_session(
  cfg: VoiceConfig,
  once: bool = False,
  no_aec: bool = False,
  profile_override: str | None = None,
  brain_override: str | None = None,
  speaker_override: int | None = None,
) -> int:
  if profile_override:
    cfg.runtime.profile = profile_override
  if brain_override:
    cfg.brain.backend = brain_override
  if speaker_override is not None:
    cfg.tts.speaker_id = speaker_override

  hw = detect_hardware()
  profile = resolve_profile(cfg.runtime.profile, hw)
  stt_backend = effective_stt_backend(cfg, profile)
  tts_backend = effective_tts_backend(cfg, profile)

  rdir = runtime_dir()
  rdir.mkdir(parents=True, exist_ok=True)
  pid_file = rdir / "voice.pid"
  pid_file.write_text(f"{os.getpid()}\n", encoding="utf-8")

  try:
    mdir = models_dir()
    need_container = (
      stt_backend in ("parakeet", "qwen3")
      or tts_backend in ("kokoro", "qwen3")
      or (mdir / SILERO_VAD_FILE).is_file()
      or (mdir / SMART_TURN_FILE).is_file()
    )

    podman_rt: PodmanSpeechRuntime | None = None
    client = None
    if need_container:
      podman_rt = PodmanSpeechRuntime(cfg, mode="full", profile=profile, hw=hw, root_models=mdir, state_dir=rdir)
      client = podman_rt.start()

    try:
      if client is not None and podman_rt is not None and podman_rt.capabilities.get("vad"):
        vad: FrameVAD = RemoteVAD(client)
      else:
        vad = EnergyVAD()

      if client is not None and podman_rt is not None and podman_rt.capabilities.get("smart_turn"):
        turn_detector = RemoteSmartTurn(client, available=True)
      else:
        turn_detector = None

      if stt_backend in ("parakeet", "qwen3"):
        assert client is not None and podman_rt is not None
        stt: SpeechToText = RemoteSTT(client, label=podman_rt.capabilities.get("stt_model") or stt_backend)
      else:
        stt = build_stt(cfg.stt, root_models=mdir, resolved_profile=profile)

      if tts_backend in ("kokoro", "qwen3"):
        assert client is not None and podman_rt is not None
        tts: TextToSpeech = RemoteTTS(
          client,
          speaker_id=cfg.tts.speaker_id,
          speed=cfg.tts.speed,
          label=podman_rt.capabilities.get("tts_model") or tts_backend,
        )
      else:
        tts = build_tts(cfg.tts, root_models=mdir, resolved_profile=profile)

      brain = resolve_brain(cfg.brain)
      overlay = ShellOverlayBridge(rdir)

      aec = PipeWireAEC(enabled=(cfg.audio.aec and not no_aec), state_dir=rdir)
      with aec:
        capture = AudioCapture(
          sample_rate=cfg.audio.sample_rate,
          frame_samples=cfg.audio.frame_samples,
          target=aec.capture_target,
        )
        player = AudioPlayer(target=aec.playback_target)
        engine = VoiceEngine(
          cfg=cfg,
          vad=vad,
          turn_detector=turn_detector,
          stt=stt,
          tts=tts,
          brain=brain,
          player=player,
          overlay=overlay,
          once=once,
          aec_active=aec.active,
        )

        def _handle_sig(_signum, _frame) -> None:
          engine.stop()
          capture.stop()

        signal.signal(signal.SIGTERM, _handle_sig)
        signal.signal(signal.SIGINT, _handle_sig)

        try:
          engine.run_frames(capture.frames())
        finally:
          capture.stop()
    finally:
      if podman_rt is not None:
        podman_rt.stop()
  finally:
    try:
      if pid_file.is_file() and pid_file.read_text(encoding="utf-8").strip() == str(os.getpid()):
        pid_file.unlink()
    except OSError:
      pass
  return 0


def run_say(
  cfg: VoiceConfig,
  text: str,
  speaker_override: int | None = None,
  profile_override: str | None = None,
) -> int:
  if profile_override:
    cfg.runtime.profile = profile_override
  if speaker_override is not None:
    cfg.tts.speaker_id = speaker_override

  hw = detect_hardware()
  profile = resolve_profile(cfg.runtime.profile, hw)
  tts_backend = effective_tts_backend(cfg, profile)

  player = AudioPlayer()
  chunker = SpokenProseChunker()
  clauses = chunker.feed(text) + chunker.flush()
  if not clauses:
    return 0

  if tts_backend in ("kokoro", "qwen3"):
    with PodmanSpeechRuntime(cfg, mode="tts-only", profile=profile, hw=hw) as client:
      tts: TextToSpeech = RemoteTTS(client, speaker_id=cfg.tts.speaker_id, speed=cfg.tts.speed)
      for clause in clauses:
        pcm, sr = tts.synthesize(clause)
        if pcm and not player.play_pcm_s16(pcm, sr):
          break
  else:
    tts = build_tts(cfg.tts, resolved_profile=profile)
    for clause in clauses:
      pcm, sr = tts.synthesize(clause)
      if pcm and not player.play_pcm_s16(pcm, sr):
        break
  return 0


def collect_doctor_report(cfg: VoiceConfig, profile_override: str | None = None) -> dict:
  mdir = models_dir()
  ddir = data_dir()
  hw = detect_hardware()
  configured_profile = profile_override or cfg.runtime.profile
  active_profile = resolve_profile(configured_profile, hw)
  stt_backend = effective_stt_backend(cfg, active_profile)
  tts_backend = effective_tts_backend(cfg, active_profile)

  podman_ok = shutil.which("podman") is not None
  lite_image_ok = podman_image_exists(LITE_IMAGE) or podman_image_exists(LEGACY_LITE_IMAGE)
  power_image = POWER_ROCM_IMAGE if hw.gpu_backend == "rocm" else POWER_CUDA_IMAGE
  power_image_ok = podman_image_exists(power_image)
  active_image = runtime_image_name(active_profile, hw.gpu_backend)
  active_image_ok = podman_image_exists(active_image)

  local_model = discover_local_model()
  default_agent = ""
  if shutil.which("omarchy-default-agent"):
    proc = subprocess.run(["omarchy-default-agent"], capture_output=True, text=True, check=False)
    if proc.returncode == 0:
      default_agent = proc.stdout.strip()

  silero_ok = (mdir / SILERO_VAD_FILE).is_file()
  smart_turn_ok = (mdir / SMART_TURN_FILE).is_file()
  parakeet_ok = (mdir / PARAKEET_DIR_NAME / "encoder.int8.onnx").is_file()
  kokoro_ok = (mdir / KOKORO_DIR_NAME / "model.onnx").is_file()
  qwen3_asr_ok = (mdir / QWEN3_ASR_DIR_NAME / "config.json").is_file()
  qwen3_tts_ok = (mdir / QWEN3_TTS_DIR_NAME / "config.json").is_file()

  need_local_runtime = stt_backend in ("parakeet", "qwen3") or tts_backend in ("kokoro", "qwen3")
  stt_ready = (
    stt_backend == "openai"
    or (stt_backend == "parakeet" and parakeet_ok)
    or (stt_backend == "qwen3" and qwen3_asr_ok)
  )
  tts_ready = (
    tts_backend == "openai"
    or (tts_backend == "kokoro" and kokoro_ok)
    or (tts_backend == "qwen3" and qwen3_tts_ok)
  )

  return {
    "config_path": str(config_path()),
    "config_exists": config_path().is_file(),
    "data_dir": str(ddir),
    "models_dir": str(mdir),
    "runtime_dir": str(runtime_dir()),
    "hardware": {
      "gpu_backend": hw.gpu_backend,
      "ram_gib": hw.ram_gib,
      "recommended_profile": hw.recommended_profile,
      "reason": hw.reason,
    },
    "profile": {
      "configured": configured_profile,
      "active": active_profile,
      "stt_backend": stt_backend,
      "tts_backend": tts_backend,
    },
    "container": {
      "podman": podman_ok,
      "image": active_image,
      "image_ready": active_image_ok,
      "lite_image_ready": lite_image_ok,
      "power_image": power_image,
      "power_image_ready": power_image_ok,
    },
    "audio": {
      "pw_record": shutil.which("pw-record") is not None,
      "pw_play": shutil.which("pw-play") is not None,
      "pactl": shutil.which("pactl") is not None,
      "webrtc_aec": has_webrtc_aec(),
    },
    "models": {
      "silero_vad": silero_ok,
      "smart_turn_v3": smart_turn_ok,
      "parakeet_tdt_v3": parakeet_ok,
      "kokoro_82m": kokoro_ok,
      "qwen3_asr_0_6b": qwen3_asr_ok,
      "qwen3_tts_0_6b": qwen3_tts_ok,
    },
    "brain": {
      "configured": cfg.brain.backend,
      "local_model_active": local_model[1] if local_model else None,
      "openai_configured": bool(cfg.brain.base_url and cfg.brain.model),
      "default_agent": default_agent or None,
    },
    "ready": bool(
      (shutil.which("pw-record") or shutil.which("parecord"))
      and (shutil.which("pw-play") or shutil.which("paplay"))
      and (not need_local_runtime or (podman_ok and active_image_ok))
      and stt_ready
      and tts_ready
    ),
  }
