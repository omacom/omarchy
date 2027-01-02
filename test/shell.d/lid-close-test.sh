#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

lid_close="$ROOT/bin/omarchy-system-lid-close"
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

# closed/docked are the two facts logind uses to decide whether a lid close
# suspends, so each scenario pins them and records what the lid handler did.
setup_scenario() {
  scenario_dir="$tmpdir/$1"
  mock_bin="$scenario_dir/bin"
  call_log="$scenario_dir/calls"
  mkdir -p "$mock_bin"
  : >"$call_log"

  local closed="$2" docked="$3" passwordless="${4:-1}"

  cat >"$mock_bin/omarchy-hw-laptop-closed" <<SH
#!/bin/bash
exit $closed
SH
  cat >"$mock_bin/omarchy-hw-external-monitors" <<SH
#!/bin/bash
exit $docked
SH
  cat >"$mock_bin/omarchy-security-passwordless-login" <<SH
#!/bin/bash
exit $passwordless
SH
  for command in omarchy-system-lock omarchy-hyprland-monitor-clamshell; do
    cat >"$mock_bin/$command" <<SH
#!/bin/bash
echo $command >>"\$CALL_LOG"
SH
  done
  chmod +x "$mock_bin"/*
}

run_lid_close() {
  CALL_LOG="$call_log" PATH="$mock_bin:$PATH" "$lid_close"
  mapfile -t calls <"$call_log"
}

# An undocked lid close is about to suspend, and logind's inhibitor window is a
# timer rather than a promise, so the lock has to start now instead of waiting
# for PrepareForSleep.
setup_scenario undocked 0 1
run_lid_close

[[ ${calls[0]} == "omarchy-system-lock" ]] ||
  fail "undocked lid close locks before anything else" "calls: ${calls[*]}"
pass "undocked lid close locks before anything else"

[[ ${calls[1]} == "omarchy-hyprland-monitor-clamshell" ]] ||
  fail "undocked lid close still reconciles displays" "calls: ${calls[*]}"
pass "undocked lid close still reconciles displays"

# A docked lid close is clamshell mode: logind leaves the machine awake and the
# session stays in use on the external display, so locking it would be wrong.
setup_scenario docked 0 0
run_lid_close

[[ ${calls[*]} != *omarchy-system-lock* ]] ||
  fail "docked lid close does not lock the session" "calls: ${calls[*]}"
pass "docked lid close does not lock the session"

[[ ${calls[0]} == "omarchy-hyprland-monitor-clamshell" ]] ||
  fail "docked lid close reconciles displays" "calls: ${calls[*]}"
pass "docked lid close reconciles displays"

setup_scenario touch_bar 0 1
cp "$ROOT/bin/omarchy-hw-external-monitors" "$mock_bin/"
drm_path="$scenario_dir/drm"
usb_device="$scenario_dir/usb-device"
mkdir -p "$drm_path"/{card0-eDP-1,card1-DP-1,card2-USB-2,card2} "$usb_device/interface"
printf 'connected\n' >"$drm_path/card0-eDP-1/status"
printf 'connected\n' >"$drm_path/card2-USB-2/status"
printf '05ac\n' >"$usb_device/idVendor"
ln -s "$usb_device/interface" "$drm_path/card2/device"

OMARCHY_DRM_PATH="$drm_path" run_lid_close
[[ ${calls[0]:-} == "omarchy-system-lock" ]] ||
  fail "a Touch Bar alone does not suppress lid-close locking" "calls: ${calls[*]}"
pass "a Touch Bar alone does not suppress lid-close locking"

: >"$call_log"
printf 'connected\n' >"$drm_path/card1-DP-1/status"
OMARCHY_DRM_PATH="$drm_path" run_lid_close
[[ ${calls[*]} != *omarchy-system-lock* ]] ||
  fail "a DP monitor beside a Touch Bar keeps the session unlocked" "calls: ${calls[*]}"
pass "a DP monitor beside a Touch Bar keeps the session unlocked"

: >"$call_log"
printf 'disconnected\n' >"$drm_path/card1-DP-1/status"
printf '1d50\n' >"$usb_device/idVendor"
OMARCHY_DRM_PATH="$drm_path" run_lid_close
[[ ${calls[*]} != *omarchy-system-lock* ]] ||
  fail "a non-Apple USB monitor keeps the session unlocked" "calls: ${calls[*]}"
pass "a non-Apple USB monitor keeps the session unlocked"

# Hyprland can replay a switch binding when the lid is already open, and an
# open lid must never lock the machine the user is sitting at.
setup_scenario open 1 1
run_lid_close

[[ ${calls[*]} != *omarchy-system-lock* ]] ||
  fail "an open lid never locks the session" "calls: ${calls[*]}"
pass "an open lid never locks the session"

# The lid handler runs from a Hyprland binding, so a lock that hangs or fails
# must not stop the display reconciliation behind it.
setup_scenario failing_lock 0 1
cat >"$mock_bin/omarchy-system-lock" <<'SH'
#!/bin/bash
echo omarchy-system-lock >>"$CALL_LOG"
exit 1
SH
chmod +x "$mock_bin/omarchy-system-lock"
run_lid_close

[[ ${calls[1]} == "omarchy-hyprland-monitor-clamshell" ]] ||
  fail "a failing lock still reconciles displays" "calls: ${calls[*]}"
pass "a failing lock still reconciles displays"

# When passwordless login is active, an undocked lid close skips locking so
# waking from sleep stays passwordless, while still reconciling displays.
setup_scenario passwordless_login 0 1 0
run_lid_close

[[ ${calls[*]} != *omarchy-system-lock* ]] ||
  fail "undocked lid close does not lock when passwordless login is active" "calls: ${calls[*]}"
pass "undocked lid close does not lock when passwordless login is active"

[[ ${calls[0]} == "omarchy-hyprland-monitor-clamshell" ]] ||
  fail "undocked lid close with passwordless login still reconciles displays" "calls: ${calls[*]}"
pass "undocked lid close with passwordless login still reconciles displays"

# Lid open: wakes via the lock service when locked, via the idle service when
# idle blanked the displays without locking, falls back to
# omarchy-system-wake when unlocked or unreachable, retries a briefly stale
# closed reading (logind lag on non-ACPI laptops), and never wakes while closed.
lid_open="$ROOT/bin/omarchy-system-lid-open"

setup_lid_open() {
  setup_scenario "open_$1" "$2" 1
  local shell_reply="${3-ok}" shell_exit="${4:-0}"

  cat >"$mock_bin/omarchy-shell" <<SH
#!/bin/bash
echo "omarchy-shell \$*" >>"\$CALL_LOG"
[[ -n "$shell_reply" ]] && printf '%s\n' "$shell_reply"
exit $shell_exit
SH
  cat >"$mock_bin/omarchy-system-wake" <<'SH'
#!/bin/bash
echo omarchy-system-wake >>"$CALL_LOG"
SH
  chmod +x "$mock_bin/omarchy-shell" "$mock_bin/omarchy-system-wake"
}

run_lid_open() {
  CALL_LOG="$call_log" PATH="$mock_bin:$PATH" "$lid_open"
  mapfile -t calls <"$call_log"
}

setup_lid_open locked 1 ok 0
run_lid_open
[[ ${calls[0]:-} == "omarchy-shell lock wake" && ${calls[*]} != *omarchy-system-wake* ]] ||
  fail "locked lid open wakes through the lock service" "calls: ${calls[*]}"
pass "locked lid open wakes through the lock service"

setup_lid_open unlocked 1 unlocked 0
run_lid_open
[[ ${calls[1]:-} == "omarchy-shell idle wake" && ${calls[2]:-} == "omarchy-system-wake" ]] ||
  fail "unlocked lid open falls back to omarchy-system-wake" "calls: ${calls[*]}"
pass "unlocked lid open falls back to omarchy-system-wake"

setup_lid_open blanked 1 unlocked 0
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
echo "omarchy-shell $*" >>"$CALL_LOG"
if [[ $1 == "idle" ]]; then echo ok; else echo unlocked; fi
SH
run_lid_open
[[ ${calls[1]:-} == "omarchy-shell idle wake" && ${calls[*]} != *omarchy-system-wake* ]] ||
  fail "lid open wakes an unlocked idle blank through the idle service" "calls: ${calls[*]}"
pass "lid open wakes an unlocked idle blank through the idle service"

setup_lid_open unreachable 1 "" 1
run_lid_open
[[ ${calls[2]:-} == "omarchy-system-wake" ]] ||
  fail "lid open falls back to omarchy-system-wake when omarchy-shell fails" "calls: ${calls[*]}"
pass "lid open falls back to omarchy-system-wake when omarchy-shell fails"

setup_lid_open stale_closed 0 ok 0
cat >"$mock_bin/omarchy-hw-laptop-closed" <<SH
#!/bin/bash
if [[ ! -f "$scenario_dir/checked" ]]; then
  touch "$scenario_dir/checked"
  exit 0
fi
exit 1
SH
chmod +x "$mock_bin/omarchy-hw-laptop-closed"
run_lid_open
[[ ${calls[0]:-} == "omarchy-shell lock wake" ]] ||
  fail "lid open retries a briefly stale closed reading before skipping wake" "calls: ${calls[*]}"
pass "lid open retries a briefly stale closed reading before skipping wake"

setup_lid_open closed 0 ok 0
run_lid_open
[[ ${calls[0]:-} == "omarchy-hyprland-monitor-clamshell" && ${calls[*]} != *omarchy-shell* && ${calls[*]} != *omarchy-system-wake* ]] ||
  fail "replayed lid-open while closed reconciles displays without waking" "calls: ${calls[*]}"
pass "replayed lid-open while closed reconciles displays without waking"
