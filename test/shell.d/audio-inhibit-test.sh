#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

python3 - "$ROOT" <<'PY'
import importlib.machinery
import importlib.util
import json
import os
import signal
import subprocess
import sys
import tempfile

root = sys.argv[1]
script_path = os.path.join(root, "bin/omarchy-audio-inhibit")

loader = importlib.machinery.SourceFileLoader("omarchy_audio_inhibit", script_path)
spec = importlib.util.spec_from_loader("omarchy_audio_inhibit", loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)


def ok(cond, msg):
  if not cond:
    print(f"not ok - {msg}", file=sys.stderr)
    sys.exit(1)
  print(f"ok - {msg}")


# 1. Stream filtering
ok(mod.has_active_playback([]) is False, "empty sink-inputs is idle")
ok(
  mod.has_active_playback([{"corked": False, "mute": False, "properties": {"application.name": "Chromium"}}]) is True,
  "unmuted uncorked media stream counts as active playback",
)
ok(
  mod.has_active_playback([{"corked": True, "mute": False, "properties": {"application.name": "Chromium"}}]) is False,
  "corked stream does not count as active playback",
)
ok(
  mod.has_active_playback([{"corked": False, "mute": True, "properties": {"application.name": "Chromium"}}]) is False,
  "muted stream does not count as active playback",
)
ok(
  mod.has_active_playback([{"corked": False, "mute": False, "properties": {"media.role": "event"}}]) is False,
  "event role stream is ignored",
)
ok(
  mod.has_active_playback([{"corked": False, "mute": False, "properties": {"media.role": "notification"}}]) is False,
  "notification role stream is ignored",
)
ok(
  mod.has_active_playback([{"corked": False, "mute": False, "properties": {"application.name": "Voxtype"}}]) is False,
  "voxtype application stream is ignored",
)
ok(
  mod.has_active_playback([{"corked": False, "mute": False, "properties": {"node.name": "speech-dispatcher-dummy"}}]) is False,
  "speech-dispatcher node stream is ignored",
)

# 2. Event filtering
ok(mod.is_relevant_event("Event 'change' on sink-input #42"), "sink-input events trigger reconcile")
ok(mod.is_relevant_event("Event 'new' on client #12"), "client events trigger reconcile")
ok(not mod.is_relevant_event("Event 'change' on sink #0"), "sink volume/metadata events are ignored")
ok(not mod.is_relevant_event("Event 'change' on card #3"), "card events are ignored")


# 3. Controller state machine
class FakeInhibitor:
  def __init__(self):
    self.active = False
    self.acquires = 0
    self.releases = 0

  def acquire(self):
    if not self.active:
      self.active = True
      self.acquires += 1
    return True

  def release(self):
    if self.active:
      self.active = False
      self.releases += 1

  def reset_local(self):
    self.active = False


audio = ["idle"]
locked = [False]
inh = FakeInhibitor()
ctrl = mod.AudioInhibitController(inh, audio_fn=lambda: audio[0], locked_fn=lambda: locked[0], max_query_failures=3)

# Idle -> playing -> acquires inhibit
snap = ctrl.reconcile()
ok(not inh.active and snap["hands_off"] is None, "starts uninhibited when idle")

audio[0] = "playing"
snap = ctrl.reconcile()
ok(inh.active and inh.acquires == 1, "acquires ScreenSaver inhibit when audio starts playing")

# Reconcile while still playing is idempotent
ctrl.reconcile()
ok(inh.active and inh.acquires == 1, "repeated playing reconciles do not double-acquire")

# Transient audio query failures hold inhibit until max_query_failures
audio[0] = "unknown"
ctrl.reconcile()
ctrl.reconcile()
ok(inh.active, "holds inhibit across transient query failures")
ctrl.reconcile()
ok(not inh.active, "releases inhibit after max consecutive query failures")

# Playing -> session locks -> releases and sets hands_off='lock'
audio[0] = "playing"
ctrl.reconcile()
ok(inh.active, "re-acquires inhibit when audio resumes")
locked[0] = True
snap = ctrl.reconcile()
ok(not inh.active and snap["hands_off"] == "lock", "releases inhibit and records lock handoff when session locks")

# Unlocking while same playback continues stays hands-off until audio stops
locked[0] = False
snap = ctrl.reconcile()
ok(not inh.active and snap["hands_off"] == "lock", "remains hands-off until current playback session ends")

# Audio stops -> clears hands_off -> next playback session is protected again
audio[0] = "idle"
snap = ctrl.reconcile()
ok(snap["hands_off"] is None, "clears lock handoff once playback stops")
audio[0] = "playing"
snap = ctrl.reconcile()
ok(inh.active and snap["hands_off"] is None, "protects next playback session after previous session ended")

# ScreenSaver service restart re-acquires inhibit when new owner appears
ctrl.on_screensaver_owner_changed("")
ok(not inh.active, "clears local cookie when ScreenSaver owner vanishes")
ctrl.on_screensaver_owner_changed(":1.999")
ok(inh.active, "re-acquires inhibit when ScreenSaver owner restarts")

# 4. Unit file and lock Service.qml wiring
unit = open(os.path.join(root, "default/systemd/user/omarchy-audio-inhibit.service"), encoding="utf-8").read()
ok("ExecStart=/usr/bin/omarchy-audio-inhibit" in unit, "unit executes /usr/bin/omarchy-audio-inhibit")
ok("pipewire-pulse.service" in unit, "unit orders after pipewire-pulse.service")
ok("ConditionEnvironment=WAYLAND_DISPLAY" in unit, "unit guards on WAYLAND_DISPLAY")

lock_qml = open(os.path.join(root, "shell/plugins/lock/Service.qml"), encoding="utf-8").read()
ok('command: ["omarchy-audio-inhibit", "--once"]' in lock_qml, "lock service notifies audio inhibitor on lock")

# 5. CLI --status and --once signal dispatch
with tempfile.TemporaryDirectory() as tmp:
  mock_bin = os.path.join(tmp, "bin")
  os.makedirs(mock_bin)
  pactl_path = os.path.join(mock_bin, "pactl")
  with open(pactl_path, "w", encoding="utf-8") as fh:
    fh.write('#!/bin/bash\necho \'[{"corked":false,"mute":false,"properties":{"application.name":"Spotify"}}]\'\n')
  os.chmod(pactl_path, 0o755)

  env = os.environ.copy()
  env["PATH"] = f"{mock_bin}:{env.get('PATH', '')}"
  env["XDG_RUNTIME_DIR"] = tmp

  out = subprocess.check_output([script_path, "--status"], env=env, text=True).strip()
  ok(out == "playing", "--status reports playing when mock sink-input is active")

  rdir = os.path.join(tmp, "omarchy-audio-inhibit")
  os.makedirs(rdir, exist_ok=True)
  with open(os.path.join(rdir, "state.json"), "w", encoding="utf-8") as fh:
    json.dump({"audio": "playing", "inhibiting": False, "hands_off": "lock"}, fh)
  out = subprocess.check_output([script_path, "--status"], env=env, text=True).strip()
  ok(out == "playing (unprotected: session was locked)", "--status reports lock handoff state")
PY
