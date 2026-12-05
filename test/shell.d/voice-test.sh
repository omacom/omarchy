#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"
export PATH="$ROOT/bin:$PATH"

TMP_ROOT=$(mktemp -d)
trap 'rm -rf -- "$TMP_ROOT"' EXIT

# 1. Verify VoiceModel.js via Node
node -e '
const assert = require("assert");
const m = require(process.argv[1]);

assert.strictEqual(m.normalizePhase("SPEAKING"), "speaking");
assert.strictEqual(m.normalizePhase("bogus"), "idle");
assert.strictEqual(m.labelForPhase("thinking"), "Thinking");

const active = m.stateFromPayload(JSON.stringify({
  active: true,
  phase: "speaking",
  mode: "live",
  aec: true,
  user_text: "Switch theme to gruvbox",
  assistant_text: "Switching theme to gruvbox."
}));
assert.strictEqual(active.opened, true);
assert.strictEqual(active.phase, "speaking");
assert.strictEqual(active.aec, true);
assert.strictEqual(active.caption, "Switching theme to gruvbox.");

const closed = m.stateFromPayload(JSON.stringify({ active: false, phase: "speaking" }));
assert.strictEqual(closed.opened, false);
assert.strictEqual(closed.phase, "idle");

const malformed = m.stateFromPayload("{not valid json");
assert.strictEqual(malformed.opened, false);
assert.strictEqual(malformed.phase, "idle");
' "$ROOT/shell/plugins/voice/VoiceModel.js"
pass "VoiceModel.js parses payloads and handles invalid input safely"

# 2. Python engine unit & integration tests (prose, reflex, SSE, local model discovery, full-duplex + barge-in)
PYTHONPATH="$ROOT/default/voice" python3 - "$TMP_ROOT" <<'PY'
import json
import os
from pathlib import Path
import struct
import subprocess
import sys
import threading
import time

from omarchy_voice.brain import discover_local_model, iter_sse_deltas, try_local_reflex
from omarchy_voice.config import (
  VoiceConfig,
  effective_stt_backend,
  effective_tts_backend,
  ensure_default_config,
  load_config,
)
from omarchy_voice.engine import ShellOverlayBridge, VoiceEngine
from omarchy_voice.hardware import HardwareProfile, detect_hardware, resolve_profile
from omarchy_voice.prose import SpokenProseChunker, sanitize_spoken_text
from omarchy_voice.runtime import PodmanSpeechRuntime, SpeechSocketClient
from omarchy_voice.server import serve_unix
from omarchy_voice.vad import EnergyVAD

tmp = Path(sys.argv[1])

# --- Config defaults and idempotent creation ---
cfg_file = tmp / "config" / "omarchy" / "voice.toml"
ensure_default_config(cfg_file)
assert cfg_file.is_file()
cfg = load_config(cfg_file)
assert cfg.audio.aec is True
assert cfg.runtime.profile == "auto"
assert cfg.stt.backend == "auto"
assert cfg.tts.backend == "auto"
assert effective_stt_backend(cfg, "lite") == "parakeet"
assert effective_tts_backend(cfg, "lite") == "kokoro"
assert effective_stt_backend(cfg, "power") == "qwen3"
assert effective_tts_backend(cfg, "power") == "qwen3"
assert cfg.brain.backend == "auto"

# Existing config is never overwritten by ensure_default_config.
cfg_file.write_text('[tts]\nspeaker_id = 7\nspeed = 1.25\n', encoding="utf-8")
ensure_default_config(cfg_file)
cfg2 = load_config(cfg_file)
assert cfg2.tts.speaker_id == 7
assert abs(cfg2.tts.speed - 1.25) < 1e-6

# --- SpokenProseChunker: strips code fences/markdown and emits clauses early ---
chunker = SpokenProseChunker(min_clause_chars=24)
out = []
for tok in [
  "**Done!** ",
  "Here is the fix:\n```python\nprint('ignore me')\n```\n",
  "Check [the docs](https://example.com) for details, ",
  "and run `omarchy voice doctor`."
]:
  out.extend(chunker.feed(tok))
out.extend(chunker.flush())
joined = " ".join(out)
assert "ignore me" not in joined, f"code fence leaked into speech: {joined!r}"
assert "https://" not in joined, f"URL leaked into speech: {joined!r}"
assert "**" not in joined and "`" not in joined, f"markdown leaked: {joined!r}"
assert "the docs" in joined, f"link text missing: {joined!r}"
assert len(out) >= 2, f"expected incremental multi-clause emission, got: {out!r}"

assert sanitize_spoken_text("# Hello **world** `foo`") == "Hello world foo"

# --- Local reflex router: allowlisted safe OS actions only ---
calls = []
spawned = []
def fake_run(cmd):
  calls.append(cmd)
  if cmd == ["omarchy-theme-list"]:
    return subprocess.CompletedProcess(cmd, 0, stdout="Tokyo Night\nGruvbox\nCatppuccin\n", stderr="")
  if cmd == ["omarchy-battery-remaining"]:
    return subprocess.CompletedProcess(cmd, 0, stdout="84%", stderr="")
  return subprocess.CompletedProcess(cmd, 0, stdout="", stderr="")

def fake_spawn(cmd):
  spawned.append(cmd)

assert "It's " in (try_local_reflex("What time is it?", runner=fake_run, spawn=fake_spawn) or "")
assert try_local_reflex("switch theme to tokyo night", runner=fake_run, spawn=fake_spawn) == "Switching theme to Tokyo Night."
assert spawned[-1] == ["omarchy-theme-set", "Tokyo Night"]
assert try_local_reflex("set volume to 150 percent", runner=fake_run, spawn=fake_spawn) == "Volume set to 100 percent."
assert calls[-1] == ["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", "100%"]
assert try_local_reflex("go to workspace 4", runner=fake_run, spawn=fake_spawn) == "Switched to workspace 4."
assert calls[-1] == ["hyprctl", "dispatch", "workspace", "4"]
# Out-of-range workspace, arbitrary commands, and opt-in agent dispatch must fall through by default.
assert try_local_reflex("go to workspace 99", runner=fake_run, spawn=fake_spawn) is None
assert try_local_reflex("run rm -rf /", runner=fake_run, spawn=fake_spawn) is None
assert try_local_reflex("tell codex to audit the tests", runner=fake_run, spawn=fake_spawn) is None
assert try_local_reflex("tell codex to audit the tests", allow_agent_dispatch=True, runner=fake_run, spawn=fake_spawn) == "On it. I've sent that to codex."
assert spawned[-1] == ["omarchy-agent", "--agent", "codex", "--prompt", "audit the tests"]

# --- SSE delta parsing ---
sse_lines = [
  b'data: {"choices":[{"delta":{"content":"Hello "}}]}\n',
  b': keep-alive\n',
  b'data: {"choices":[{"delta":{"content":"world."}}]}\n',
  b'data: [DONE]\n',
]
assert list(iter_sse_deltas(iter(sse_lines))) == ["Hello ", "world."]

# --- Local omarchy-models auto-discovery ---
state_home = tmp / "state"
cfg_home = tmp / "cfg"
(state_home / "omarchy" / "agent-local").mkdir(parents=True)
(cfg_home / "omarchy" / "agent-local").mkdir(parents=True)
(cfg_home / "omarchy" / "agent-local" / "key").write_text("local-secret-key\n", encoding="utf-8")
(state_home / "omarchy" / "agent-local" / "status.json").write_text(
  json.dumps({
    "last": "qwen3.8-27b-gufo",
    "models": {
      "qwen3.8-27b-gufo": {
        "unit": "active",
        "endpoint": "http://127.0.0.1:11435/v1"
      }
    }
  }),
  encoding="utf-8",
)
old_sh = os.environ.get("XDG_STATE_HOME")
old_ch = os.environ.get("XDG_CONFIG_HOME")
os.environ["XDG_STATE_HOME"] = str(state_home)
os.environ["XDG_CONFIG_HOME"] = str(cfg_home)
try:
  found = discover_local_model()
  assert found == ("http://127.0.0.1:11435/v1", "qwen3.8-27b-gufo", "local-secret-key"), found
finally:
  if old_sh is None:
    os.environ.pop("XDG_STATE_HOME", None)
  else:
    os.environ["XDG_STATE_HOME"] = old_sh
  if old_ch is None:
    os.environ.pop("XDG_CONFIG_HOME", None)
  else:
    os.environ["XDG_CONFIG_HOME"] = old_ch

# --- Full-duplex engine turn + instant barge-in cancellation ---
class FakeSTT:
  name = "fake-stt"
  def __init__(self):
    self.calls = 0
  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    self.calls += 1
    return "first question" if self.calls == 1 else "stop and do something else"

class FakeTTS:
  name = "fake-tts"
  def synthesize(self, text: str) -> tuple[bytes, int]:
    return (b"\x00\x01" * 200), 24000

class FakeBrain:
  name = "fake-brain"
  def stream_reply(self, user_text, history, cancel_check=None):
    yield f"Reply to {user_text}. "
    yield "More details follow here."

class FakePlayer:
  def __init__(self):
    self.interrupted = threading.Event()
    self.started = threading.Event()
    self.played = []
    self.interrupt_count = 0
  def clear_interrupt(self):
    self.interrupted.clear()
  def interrupt(self):
    self.interrupt_count += 1
    self.interrupted.set()
  def play_pcm_s16(self, pcm_bytes: bytes, sample_rate: int) -> bool:
    self.played.append(len(pcm_bytes))
    self.started.set()
    # Wait briefly so barge-in frames can arrive mid-playback.
    return not self.interrupted.wait(timeout=0.35)

loud = struct.pack("<512h", *([8000] * 512))
quiet = struct.pack("<512h", *([0] * 512))

eng_cfg = VoiceConfig()
eng_cfg.vad.min_silence_secs = 0.06
eng_cfg.vad.max_silence_secs = 0.16
eng_cfg.vad.barge_in_frames = 2
eng_cfg.brain.idle_timeout_secs = 0

player = FakePlayer()
stt = FakeSTT()
overlay = ShellOverlayBridge(tmp / "runtime", enable_ipc=False)
engine = VoiceEngine(
  cfg=eng_cfg,
  vad=EnergyVAD(threshold=0.05),
  turn_detector=None,
  stt=stt,
  tts=FakeTTS(),
  brain=FakeBrain(),
  player=player,
  overlay=overlay,
  once=False,
  aec_active=True,
  reflex_fn=lambda _t: None,
)

def frame_gen():
  # Turn 1 speech + silence to trigger STT -> Brain -> TTS playback
  for _ in range(4):
    yield loud
  for _ in range(6):
    yield quiet
  # Wait until playback has actually started, then barge in with loud frames!
  assert player.started.wait(timeout=2.0), "playback never started"
  for _ in range(4):
    yield loud
  # Silence to complete Turn 2
  for _ in range(6):
    yield quiet
  # Give Turn 2 time to finish cleanly
  time.sleep(0.25)

engine.run_frames(frame_gen())
assert stt.calls == 2, f"expected 2 STT calls (turn 1 + barge-in turn 2), got {stt.calls}"
assert player.interrupt_count >= 1, "expected barge-in to interrupt active playback"
final_state = json.loads((tmp / "runtime" / "state.json").read_text(encoding="utf-8"))
assert final_state["active"] is False and final_state["phase"] == "idle"

# --- Regression: playback failure on long (>queue size) reply must not hang ---
class FailingPlayer:
  def clear_interrupt(self): pass
  def interrupt(self): pass
  def play_pcm_s16(self, pcm_bytes: bytes, sample_rate: int) -> bool:
    return False

class LongBrain:
  name = "long-brain"
  def stream_reply(self, user_text, history, cancel_check=None):
    for i in range(25):
      if cancel_check and cancel_check():
        break
      yield f"Sentence number {i} is here. "

fail_eng = VoiceEngine(
  cfg=eng_cfg,
  vad=EnergyVAD(threshold=0.05),
  turn_detector=None,
  stt=FakeSTT(),
  tts=FakeTTS(),
  brain=LongBrain(),
  player=FailingPlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-fail", enable_ipc=False),
  once=True,
  reflex_fn=lambda _t: None,
)
t0 = time.monotonic()
fail_eng.run_frames([loud] * 4 + [quiet] * 8)
assert (time.monotonic() - t0) < 3.0, "playback failure hung turn producer"

# --- Regression: delayed cancelled turn must NEVER revive when turn 2 starts ---
revived = []
turn1_in_stt = threading.Event()
turn1_release = threading.Event()

class SlowTurn1STT:
  name = "slow-stt"
  def __init__(self):
    self.n = 0
  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    self.n += 1
    if self.n == 1:
      turn1_in_stt.set()
      turn1_release.wait(timeout=2.0)
      return "stale turn one"
    return "fresh turn two"

class RecordingBrain:
  name = "rec-brain"
  def stream_reply(self, user_text, history, cancel_check=None):
    revived.append(user_text)
    yield "Okay."

rev_eng = VoiceEngine(
  cfg=eng_cfg,
  vad=EnergyVAD(threshold=0.05),
  turn_detector=None,
  stt=SlowTurn1STT(),
  tts=FakeTTS(),
  brain=RecordingBrain(),
  player=FailingPlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-rev", enable_ipc=False),
  once=False,
  reflex_fn=lambda _t: None,
)
rev_eng._start_turn(loud)
assert turn1_in_stt.wait(timeout=1.0)
rev_eng._start_turn(loud)
turn1_release.set()
time.sleep(0.2)
rev_eng.stop()
assert "stale turn one" not in revived, f"cancelled turn 1 revived: {revived!r}"
assert "fresh turn two" in revived, f"turn 2 did not run: {revived!r}"

# --- Hardware detection & lite vs power Podman hardening flags ---
# 1) Small 2-CU AMD iGPU (like Radeon 610M) -> lite
kfd_small = tmp / "kfd-small"
(kfd_small / "1").mkdir(parents=True)
(kfd_small / "1" / "properties").write_text("simd_count 8\nsimd_per_cu 4\n", encoding="utf-8")
empty_pci = tmp / "pci-empty"
empty_pci.mkdir()
old_gpu_env = os.environ.pop("OMARCHY_VOICE_GPU", None)
old_path = os.environ.get("PATH", "")
# Strip omarchy-hw-* helpers so detect_hardware reads our fixture sysfs trees directly.
os.environ["PATH"] = "/usr/bin:/bin"
try:
  hw_small = detect_hardware(pci_root=empty_pci, kfd_nodes_root=kfd_small)
  assert hw_small.gpu_backend == "cpu" and hw_small.recommended_profile == "lite", hw_small

  # 2) High-CU AMD ROCm GPU (e.g. Strix Halo 40 CUs) -> power (rocm)
  kfd_big = tmp / "kfd-big"
  (kfd_big / "1").mkdir(parents=True)
  (kfd_big / "1" / "properties").write_text("simd_count 160\nsimd_per_cu 4\n", encoding="utf-8")
  hw_rocm = detect_hardware(pci_root=empty_pci, kfd_nodes_root=kfd_big)
  assert hw_rocm.gpu_backend == "rocm" and hw_rocm.recommended_profile == "power", hw_rocm

  # 3) NVIDIA PCI GPU -> power (cuda)
  nv_pci = tmp / "pci-nv"
  (nv_pci / "0000:01:00.0").mkdir(parents=True)
  (nv_pci / "0000:01:00.0" / "vendor").write_text("0x10de\n", encoding="utf-8")
  (nv_pci / "0000:01:00.0" / "class").write_text("0x030000\n", encoding="utf-8")
  hw_cuda = detect_hardware(pci_root=nv_pci, kfd_nodes_root=kfd_small)
  assert hw_cuda.gpu_backend == "cuda" and hw_cuda.recommended_profile == "power", hw_cuda
finally:
  os.environ["PATH"] = old_path
  if old_gpu_env is not None:
    os.environ["OMARCHY_VOICE_GPU"] = old_gpu_env

assert resolve_profile("auto", hw_small) == "lite"
assert resolve_profile("auto", hw_cuda) == "power"
assert resolve_profile("lite", hw_cuda) == "lite"
assert resolve_profile("power", hw_small) == "power"

rt = PodmanSpeechRuntime(eng_cfg, mode="full", profile="lite", hw=hw_small, root_models=tmp / "models", state_dir=tmp / "sock-state")
pcmd = rt.build_podman_cmd()
for required_flag in (
  "--rm",
  "--pull=never",
  "--http-proxy=false",
  "--network=none",
  "--read-only",
  "--cap-drop=ALL",
  "--security-opt=no-new-privileges",
):
  assert required_flag in pcmd, f"missing required podman hardening flag: {required_flag}"
assert f"{tmp / 'models'}:/models:ro" in pcmd
assert "--stt-backend" in pcmd and pcmd[pcmd.index("--stt-backend") + 1] == "parakeet"
assert "--tts-backend" in pcmd and pcmd[pcmd.index("--tts-backend") + 1] == "kokoro"
assert not any(f"{Path.home()}:/home" in arg for arg in pcmd), "must never mount host home"

# Power CUDA command checks CDI passthrough, Qwen3 backends, and single-file voice clone mount.
clone_wav = tmp / "myvoice.wav"
clone_wav.write_bytes(b"RIFF0000WAVE")
power_cfg = VoiceConfig()
power_cfg.runtime.profile = "power"
power_cfg.tts.voice_clone_audio = str(clone_wav)
power_cfg.tts.voice_clone_text = "Sample voice clip."
rt_cuda = PodmanSpeechRuntime(power_cfg, mode="full", profile="power", hw=hw_cuda, root_models=tmp / "models", state_dir=tmp / "sock-state")
cuda_cmd = rt_cuda.build_podman_cmd()
assert "--network=none" in cuda_cmd and "--read-only" in cuda_cmd and "--shm-size=2g" in cuda_cmd
assert "nvidia.com/gpu=all" in cuda_cmd
assert cuda_cmd[cuda_cmd.index("--stt-backend") + 1] == "qwen3"
assert cuda_cmd[cuda_cmd.index("--tts-backend") + 1] == "qwen3"
assert f"{clone_wav}:/run/voice/clone.wav:ro" in cuda_cmd
assert "--clone-audio" in cuda_cmd

# Power ROCm command checks /dev/kfd + /dev/dri + keep-groups.
rt_rocm = PodmanSpeechRuntime(power_cfg, mode="full", profile="power", hw=hw_rocm, root_models=tmp / "models", state_dir=tmp / "sock-state")
rocm_cmd = rt_rocm.build_podman_cmd()
assert "/dev/kfd" in rocm_cmd and "/dev/dri" in rocm_cmd and "keep-groups" in rocm_cmd

class DummySpeechService:
  def handle(self, hdr, body):
    op = hdr.get("op")
    if op == "health":
      return {"ok": True, "vad": True, "smart_turn": True, "stt": True, "tts": True}, b""
    if op == "stt":
      return {"ok": True, "text": f"len={len(body)}"}, b""
    if op == "tts":
      return {"ok": True, "sample_rate": 24000}, b"\x01\x02" * 16
    return {"ok": False, "error": "unknown"}, b""

sock_path = tmp / "rpc.sock"
import socket as _sock
srv = _sock.socket(_sock.AF_UNIX, _sock.SOCK_STREAM)
srv.bind(str(sock_path))
srv.listen(2)
from omarchy_voice.server import read_frame, write_frame
def _serve_three():
  conn, _ = srv.accept()
  try:
    for _ in range(3):
      h, b = read_frame(conn)
      rh, rb = DummySpeechService().handle(h, b)
      write_frame(conn, rh, rb)
  finally:
    conn.close()
    srv.close()
t_srv = threading.Thread(target=_serve_three, daemon=True)
t_srv.start()
cli = SpeechSocketClient(sock_path)
assert cli.health()["ok"] is True
h_stt, _ = cli.call({"op": "stt"}, b"\x00" * 64)
assert h_stt["text"] == "len=64"
h_tts, b_tts = cli.call({"op": "tts", "text": "hi"})
assert h_tts["sample_rate"] == 24000 and len(b_tts) == 32
cli.close()
t_srv.join(timeout=2.0)
PY
pass "Voice Python engine (prose, reflex, SSE, barge-in, Podman flags, Unix-socket RPC) works"

# 3. Verify omarchy-voice stop refuses to kill an unrelated recycled PID
export OMARCHY_VOICE_RUNTIME_DIR="$TMP_ROOT/pid-guard"
mkdir -p "$OMARCHY_VOICE_RUNTIME_DIR"
sleep 30 &
unrelated_pid=$!
printf '%s\n' "$unrelated_pid" >"$OMARCHY_VOICE_RUNTIME_DIR/voice.pid"
"$ROOT/bin/omarchy-voice" stop
kill -0 "$unrelated_pid" 2>/dev/null || fail "omarchy-voice stop killed an unrelated process"
kill "$unrelated_pid" 2>/dev/null || true
wait "$unrelated_pid" 2>/dev/null || true
pass "omarchy-voice stop never kills an unrelated recycled PID"

# 4. Verify omarchy-voice status, doctor --json, and setup --skip-image --skip-models
export XDG_CONFIG_HOME="$TMP_ROOT/cli-cfg"
export XDG_DATA_HOME="$TMP_ROOT/cli-data"
export OMARCHY_VOICE_RUNTIME_DIR="$TMP_ROOT/cli-run"

"$ROOT/bin/omarchy-voice-setup" --profile lite --skip-image --skip-models >/dev/null
[[ -f $XDG_CONFIG_HOME/omarchy/voice.toml ]] || fail "setup did not create voice.toml"
pass "omarchy-voice-setup writes default voice.toml without overwriting"

status_json=$("$ROOT/bin/omarchy-voice" status --json)
jq -e '.active == false and .phase == "idle"' >/dev/null <<<"$status_json" ||
  fail "unexpected idle status json: $status_json"
pass "omarchy-voice status --json reports idle cleanly"

doctor_json=$("$ROOT/bin/omarchy-voice" doctor --json || true)
jq -e '.config_exists == true and (.hardware | has("gpu_backend") and has("recommended_profile")) and (.profile | has("active") and has("stt_backend") and has("tts_backend")) and (.container | has("podman") and has("lite_image_ready") and has("power_image_ready")) and (.models | has("parakeet_tdt_v3") and has("kokoro_82m") and has("qwen3_asr_0_6b") and has("qwen3_tts_0_6b"))' >/dev/null <<<"$doctor_json" ||
  fail "unexpected doctor json: $doctor_json"
pass "omarchy-voice doctor --json reports hardware, profile, lite/power images, and models"
