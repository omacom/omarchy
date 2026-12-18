#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

source "$ROOT/test/shell.d/fixtures/restart-shell.sh"

restart_with_test_display() {
  local runtime=$1 deadline=$2
  shift 2

  env -u WAYLAND_DISPLAY -u DISPLAY -u HYPRLAND_INSTANCE_SIGNATURE "$@" \
    PATH="$restart_bin:$PATH" \
    OMARCHY_PATH="$restart_root" \
    XDG_RUNTIME_DIR="$runtime" \
    OMARCHY_TEST_QS_STATE="$restart_state" \
    OMARCHY_TEST_QS_LOG="$restart_log" \
    OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
    OMARCHY_TEST_COVER_LOG="$cover_log" \
    OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
    OMARCHY_TEST_IPC_LOG="$ipc_log" \
    OMARCHY_TEST_SESSION_PATH="$restart_root" \
    timeout "$deadline" "$ROOT/bin/omarchy-restart-shell"
}

# SSH callers inherit neither a display nor a Hyprland signature.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
rm -f "$restart_state.locked"
cover_log="$test_tmp/restart-cover.log"
: >"$cover_log"
: >"$restart_log"

restart_with_test_display "$runtime_dir" 5 || fail "restart from a displayless caller succeeds"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(<"$restart_state") == 303 ]] || fail "restart without WAYLAND_DISPLAY still brings up a fresh shell"
[[ $(grep -c '/restart-cover.qml' "$cover_log") == 1 ]] || fail "restart over SSH still holds the cover" "$(cat "$cover_log")"
grep -F ' display=wayland-1' "$cover_log" >/dev/null || fail "the SSH cover renders on the session's recovered display" "$(cat "$cover_log")"
pass "restart over SSH recovers the display and keeps holding the cover"

# Without a display, the restart should reach the launch and report its readiness failure.
runtime_dir_headless="$test_tmp/runtime-headless"
mkdir -p "$runtime_dir_headless"
: >"$cover_log"
: >"$dispatch_log"
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"

headless_status=0
headless_output=$(restart_with_test_display "$runtime_dir_headless" 90 WAYLAND_DISPLAY=wayland-missing 2>&1) || headless_status=$?

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
(( headless_status == 1 )) || fail "headless restart reports a readiness error (status $headless_status)" "$headless_output"
[[ $headless_output == *"Omarchy shell did not become ready after restart."* ]] || fail "headless restart reports why it failed" "$headless_output"
grep -F 'hl.dsp.exec_cmd("omarchy-launch-shell")' "$dispatch_log" >/dev/null || fail "headless restart dispatches the shell launch"
[[ ! -s $cover_log ]] || fail "restart with no display does not start the restart cover" "$(cat "$cover_log")"
pass "restart with no display skips the cover and still dispatches the shell launch"

sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
: >"$cover_log"
: >"$restart_log"

restart_with_test_display "$runtime_dir" 5 "WAYLAND_DISPLAY=$runtime_dir/wayland-2" || fail "restart with a display succeeds"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(grep -c '/restart-cover.qml' "$cover_log") == 1 ]] || fail "restart with a display still starts the restart cover"
grep -F " display=$runtime_dir/wayland-2" "$cover_log" >/dev/null || fail "an explicit WAYLAND_DISPLAY reaches the cover untouched" "$(cat "$cover_log")"
pass "restart in a session keeps holding the restart cover"

# Non-PAM SSH callers (such as Tailscale SSH) also leave XDG_RUNTIME_DIR unset.
# The restart must recover and export XDG_RUNTIME_DIR before launching the cover,
# or libwayland-client cannot resolve the relative WAYLAND_DISPLAY and Qt aborts.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
: >"$cover_log"
: >"$restart_log"

env -u XDG_RUNTIME_DIR -u WAYLAND_DISPLAY -u DISPLAY -u HYPRLAND_INSTANCE_SIGNATURE -u QT_QPA_PLATFORM -u QS_DISABLE_CRASH_HANDLER \
  PATH="$restart_bin:$PATH" \
  OMARCHY_PATH="$restart_root" \
  OMARCHY_TEST_QS_STATE="$restart_state" \
  OMARCHY_TEST_QS_LOG="$restart_log" \
  OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
  OMARCHY_TEST_COVER_LOG="$cover_log" \
  OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
  OMARCHY_TEST_IPC_LOG="$ipc_log" \
  OMARCHY_TEST_SESSION_PATH="$restart_root" \
  OMARCHY_TEST_SESSION_RUNTIME_DIR="$runtime_dir" \
  timeout 5 "$ROOT/bin/omarchy-restart-shell" || fail "restart without XDG_RUNTIME_DIR succeeds"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(<"$restart_state") == 303 ]] || fail "restart without XDG_RUNTIME_DIR still brings up a fresh shell"
[[ $(grep -c '/restart-cover.qml' "$cover_log") == 1 ]] || fail "restart without XDG_RUNTIME_DIR still holds the cover" "$(cat "$cover_log")"
grep -F " display=wayland-1 runtime=$runtime_dir platform=wayland crash_handler=1" "$cover_log" >/dev/null ||
  fail "the restart cover receives exported XDG_RUNTIME_DIR, Wayland platform, and disabled crash handler" "$(cat "$cover_log")"
pass "restart without XDG_RUNTIME_DIR exports the runtime dir for the cover"

# If XDG_RUNTIME_DIR cannot be resolved to an existing directory, skip the cover
# even if WAYLAND_DISPLAY points to an absolute socket.
sleep 30 &
restart_pid_one=$!
printf '%s\n' "$restart_pid_one" >"$restart_state"
: >"$cover_log"
: >"$restart_log"

env -u XDG_RUNTIME_DIR -u DISPLAY -u HYPRLAND_INSTANCE_SIGNATURE \
  WAYLAND_DISPLAY="$runtime_dir/wayland-2" \
  PATH="$restart_bin:$PATH" \
  OMARCHY_PATH="$restart_root" \
  OMARCHY_TEST_QS_STATE="$restart_state" \
  OMARCHY_TEST_QS_LOG="$restart_log" \
  OMARCHY_TEST_QS_ENV_LOG="$restart_env_log" \
  OMARCHY_TEST_COVER_LOG="$cover_log" \
  OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
  OMARCHY_TEST_IPC_LOG="$ipc_log" \
  OMARCHY_TEST_SESSION_PATH="$restart_root" \
  OMARCHY_TEST_SESSION_RUNTIME_DIR="$test_tmp/missing-runtime" \
  timeout 5 "$ROOT/bin/omarchy-restart-shell" || fail "restart with missing runtime dir succeeds"

wait "$restart_pid_one" 2>/dev/null || true
restart_pid_one=""
[[ $(<"$restart_state") == 303 ]] || fail "restart with missing runtime dir still brings up a fresh shell"
[[ ! -s $cover_log ]] || fail "restart skips the cover when XDG_RUNTIME_DIR cannot be resolved" "$(cat "$cover_log")"
pass "restart skips the cover when XDG_RUNTIME_DIR does not exist"
