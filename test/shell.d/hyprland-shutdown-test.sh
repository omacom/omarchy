#!/bin/bash

source "$(dirname "$0")/base-test.sh"

if ! systemctl --user show-environment >/dev/null 2>&1; then
  skip "no user manager; skipping compositor shutdown"
  exit 0
fi

require_command python3
require_command systemd-run

test_tmp=$(mktemp -d)
unit="omarchy-test-hyprland-shutdown-$$.service"
trap 'systemctl --user stop "$unit" >/dev/null 2>&1; rm -rf "$test_tmp"' EXIT

cat >"$test_tmp/compositor.py" <<'PY'
import os
import pathlib
import signal
import sys
import time

state = pathlib.Path(sys.argv[1])
child = os.fork()
if child == 0:
    def stop_shell(signum, frame):
        (state / "shell-stopped").touch()
        sys.exit(0)

    signal.signal(signal.SIGTERM, stop_shell)
    (state / "shell-ready").touch()
    while True:
        signal.pause()

def stop_compositor(signum, frame):
    # Give an early shell SIGTERM time to remove the wallpaper.
    time.sleep(0.2)
    if not (state / "shell-stopped").exists():
        (state / "wallpaper-retained").touch()
    sys.exit(0)

signal.signal(signal.SIGTERM, stop_compositor)
while not (state / "shell-ready").exists():
    time.sleep(0.01)
(state / "ready").touch()
while True:
    signal.pause()
PY

unit_file="$ROOT/etc/systemd/user/omarchy-hyprland.service"
kill_mode=$(sed -n 's/^KillMode=//p' "$unit_file")
systemd-run --user --collect --quiet --unit="$unit" \
  --property="KillMode=$kill_mode" --property=TimeoutStopSec=2s \
  python3 "$test_tmp/compositor.py" "$test_tmp" || fail "isolated compositor starts"

for (( attempt = 0; attempt < 100; attempt++ )); do
  [[ -f $test_tmp/ready ]] && break
  sleep 0.02
done
[[ -f $test_tmp/ready ]] || fail "isolated compositor and shell are ready"

systemctl --user stop "$unit" || fail "isolated compositor stops"
[[ -f $test_tmp/wallpaper-retained ]] || fail "wallpaper survives compositor teardown"
pass "wallpaper survives compositor teardown"

if systemctl --user is-active --quiet "$unit"; then
  fail "compositor shutdown leaves no running service"
fi
pass "compositor shutdown leaves no running service"

# A child of the main process reports ready, as Hyprland does under start-hyprland. A program
# left in its cgroup, as dbus-run-session's bus, must not stop the session with a STOPPING=1 of its own.
mkfifo "$test_tmp/session-up" "$test_tmp/stopping-sent"
exec {session_up}<>"$test_tmp/session-up"
notify_properties=()
while IFS= read -r property; do
  notify_properties+=(--property="$property")
done < <(grep -E '^(Type|NotifyAccess|KillMode)=|^ExecStartPost=.*systemd-notify' "$unit_file")
systemd-run --user --collect --quiet --unit="$unit" "${notify_properties[@]}" --property=TimeoutStopSec=2s \
  bash -c '(systemd-notify --ready; read -r <"$1/session-up"; systemd-notify STOPPING=1; echo >"$1/stopping-sent"; exec sleep 60) & wait' \
  _ "$test_tmp" || fail "a child of the main process reports the session ready"
echo >&"$session_up"
read -r -t 10 <>"$test_tmp/stopping-sent" || fail "a session program sends STOPPING=1"
state=$(systemctl --user show "$unit" --property=ActiveState --value)
[[ $state == "active" ]] || fail "a session program's STOPPING=1 leaves the session running" "$state"
pass "a session program's STOPPING=1 leaves the session running"
