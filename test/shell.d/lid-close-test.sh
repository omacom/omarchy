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

# omarchy-hw-laptop-closed: prefer logind over /proc/acpi/button/lid/*/state
# when a SW_LID input switch exists (reading ACPI _LID wakes a runtime-suspended
# dGPU on hybrid laptops), and fall back to ACPI state when logind cannot answer.
hw_laptop_closed="$ROOT/bin/omarchy-hw-laptop-closed"
hw_dir="$tmpdir/hw_laptop_closed"
hw_input_lid="$hw_dir/input_lid"
hw_input_none="$hw_dir/input_none"
hw_lid_fifo="$hw_dir/lid_fifo"
hw_lid_closed="$hw_dir/lid_closed"
hw_lid_open="$hw_dir/lid_open"

mkdir -p \
  "$hw_input_lid/input0/capabilities" \
  "$hw_input_none/input0/capabilities" \
  "$hw_lid_fifo/LID0" \
  "$hw_lid_closed/LID0" \
  "$hw_lid_open/LID0"

printf '1\n' >"$hw_input_lid/input0/capabilities/sw"
printf '2\n' >"$hw_input_none/input0/capabilities/sw"
# A FIFO with no writer blocks if opened, proving ACPI state is never read.
mkfifo "$hw_lid_fifo/LID0/state"
printf 'state:      closed\n' >"$hw_lid_closed/LID0/state"
printf 'state:      open\n' >"$hw_lid_open/LID0/state"

make_busctl() {
  local dir="$hw_dir/bin_$1"
  mkdir -p "$dir"
  printf '#!/bin/bash\n%s\n' "$2" >"$dir/busctl"
  chmod +x "$dir/busctl"
}

make_busctl closed 'printf "b true\n"'
make_busctl open 'printf "b false\n"'
make_busctl fail 'exit 1'
make_busctl unexpected 'printf "s unknown\n"'
make_busctl record 'echo called >>"$BUSCTL_LOG"; exit 1'

run_hw_laptop_closed() {
  local lid_path="$1" input_path="$2" busctl_bin="$hw_dir/bin_$3"
  hw_rc=0
  timeout 2 env \
    OMARCHY_ACPI_LID_PATH="$lid_path" \
    OMARCHY_INPUT_CLASS_PATH="$input_path" \
    PATH="$busctl_bin:$PATH" \
    "$hw_laptop_closed" || hw_rc=$?
}

run_hw_laptop_closed "$hw_lid_fifo" "$hw_input_lid" closed
(( hw_rc == 0 )) ||
  fail "logind closed returns 0 without reading ACPI lid state" "exit: $hw_rc"
pass "logind closed returns 0 without reading ACPI lid state"

run_hw_laptop_closed "$hw_lid_fifo" "$hw_input_lid" open
(( hw_rc == 1 )) ||
  fail "logind open returns 1 without reading ACPI lid state" "exit: $hw_rc"
pass "logind open returns 1 without reading ACPI lid state"

run_hw_laptop_closed "$hw_lid_closed" "$hw_input_lid" fail
(( hw_rc == 0 )) ||
  fail "failing busctl falls back to closed ACPI lid state" "exit: $hw_rc"
pass "failing busctl falls back to closed ACPI lid state"

run_hw_laptop_closed "$hw_lid_open" "$hw_input_lid" fail
(( hw_rc == 1 )) ||
  fail "failing busctl falls back to open ACPI lid state" "exit: $hw_rc"
pass "failing busctl falls back to open ACPI lid state"

run_hw_laptop_closed "$hw_lid_closed" "$hw_input_lid" unexpected
(( hw_rc == 0 )) ||
  fail "unexpected busctl output falls back to ACPI lid state" "exit: $hw_rc"
pass "unexpected busctl output falls back to ACPI lid state"

busctl_log="$hw_dir/busctl_calls"
: >"$busctl_log"
hw_rc=0
timeout 2 env \
  BUSCTL_LOG="$busctl_log" \
  OMARCHY_ACPI_LID_PATH="$hw_lid_closed" \
  OMARCHY_INPUT_CLASS_PATH="$hw_input_none" \
  PATH="$hw_dir/bin_record:$PATH" \
  "$hw_laptop_closed" || hw_rc=$?
(( hw_rc == 0 )) && [[ ! -s $busctl_log ]] ||
  fail "ACPI-only lid without SW_LID reads ACPI state without calling busctl" "exit: $hw_rc, log: $(<"$busctl_log")"
pass "ACPI-only lid without SW_LID reads ACPI state without calling busctl"

: >"$busctl_log"
hw_rc=0
timeout 2 env -u OMARCHY_INPUT_CLASS_PATH \
  BUSCTL_LOG="$busctl_log" \
  OMARCHY_ACPI_LID_PATH="$hw_lid_closed" \
  PATH="$hw_dir/bin_record:$PATH" \
  "$hw_laptop_closed" || hw_rc=$?
(( hw_rc == 0 )) && [[ ! -s $busctl_log ]] ||
  fail "ACPI-only path override reads fixture without calling busctl" "exit: $hw_rc, log: $(<"$busctl_log")"
pass "ACPI-only path override reads fixture without calling busctl"
