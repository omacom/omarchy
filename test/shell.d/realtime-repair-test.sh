#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

if (( EUID == 0 )); then
  skip "realtime repair leaves a running EasyEffects alone"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-pkg-missing" <<'STUB'
#!/bin/bash
exit 1
STUB

cat >"$stub_bin/systemctl" <<'STUB'
#!/bin/bash
case "$*" in
  *"show -p MainPID --value pipewire.service"*) echo 4242 ;;
  *"show -p ActiveState --value xdg-desktop-portal.service"*) echo active ;;
  *"is-active --quiet easyeffects.service"*) exit "${EASYEFFECTS_UNIT:-1}" ;;
  *"try-restart"*) echo "$*" >>"$RESTART_LOG" ;;
esac
exit 0
STUB

cat >"$stub_bin/busctl" <<'STUB'
#!/bin/bash
echo "u 200000"
STUB

cat >"$stub_bin/ps" <<'STUB'
#!/bin/bash
echo TS
STUB

cat >"$stub_bin/pgrep" <<'STUB'
#!/bin/bash
exit 1
STUB

cat >"$stub_bin/pactl" <<'STUB'
#!/bin/bash
if [[ -n ${EASYEFFECTS_SINK:-} ]]; then
  printf '0\teasyeffects_sink\tPipeWire\ts16le 2ch 48000Hz\tSUSPENDED\n'
else
  printf '0\talsa_output.test\tPipeWire\ts16le 2ch 48000Hz\tRUNNING\n'
fi
STUB

cat >"$stub_bin/omarchy-state" <<'STUB'
#!/bin/bash
echo "$*" >>"$STATE_LOG"
STUB

chmod +x "$stub_bin"/*

mkdir -p "$test_tmp/home" "$test_tmp/proc" "$test_tmp/run"
python3 - "$test_tmp/run/bus" <<'PY'
import socket
import sys

s = socket.socket(socket.AF_UNIX)
s.bind(sys.argv[1])
PY

run_repair() {
  HOME="$test_tmp/home" \
    XDG_RUNTIME_DIR="$test_tmp/run" \
    DBUS_SESSION_BUS_ADDRESS="unix:path=$test_tmp/run/bus" \
    OMARCHY_PROC_ROOT="$test_tmp/proc" \
    OMARCHY_REALTIME_REPAIR_PENDING="$test_tmp/pending" \
    OMARCHY_REALTIME_REPAIR_LOCK="$test_tmp/lock" \
    RESTART_LOG="$test_tmp/restarts" \
    STATE_LOG="$test_tmp/state" \
    EASYEFFECTS_SINK="${EASYEFFECTS_SINK:-}" \
    EASYEFFECTS_UNIT="${EASYEFFECTS_UNIT:-}" \
    PATH="$stub_bin:$PATH" \
    bash "$ROOT/bin/omarchy-realtime-repair"
}

: >"$test_tmp/restarts"
: >"$test_tmp/state"
EASYEFFECTS_SINK=1 run_repair >/dev/null
[[ ! -s $test_tmp/restarts ]] ||
  fail "the audio units are restarted while EasyEffects is running" "$(cat "$test_tmp/restarts")"
grep -qx 'set reboot-required' "$test_tmp/state" ||
  fail "a running EasyEffects does not record the reboot prompt" "$(cat "$test_tmp/state")"
pass "a running EasyEffects keeps the audio units up and asks for a reboot"

: >"$test_tmp/restarts"
: >"$test_tmp/state"
run_repair >/dev/null
grep -q 'try-restart pipewire.service pipewire-pulse.service wireplumber.service' "$test_tmp/restarts" ||
  fail "the audio units are not restarted when EasyEffects is closed" "$(cat "$test_tmp/restarts")"
[[ ! -s $test_tmp/state ]] ||
  fail "a closed EasyEffects still records the reboot prompt" "$(cat "$test_tmp/state")"
pass "a closed EasyEffects gets the realtime restart immediately"
