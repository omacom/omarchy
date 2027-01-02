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

# Exercise the public command with scratch paths and simulated sudo. A real
# logind reload is unsafe on the machine running the test.
setup_scenario policy 0 1
policy="$scenario_dir/omarchy-system-lid-on-ac"
dropin_dir="$scenario_dir/logind.conf.d"
dropin="$dropin_dir/40-omarchy-lid-on-ac.conf"
sed -e "s|^dropin_dir=.*|dropin_dir=$dropin_dir|" \
  -e "s|>/run/omarchy-lid-on-ac.lock|>$scenario_dir/lid-on-ac.lock|" \
  -e "s|elevated=(/usr/bin/omarchy-system-lid-on-ac |elevated=($policy |" \
  -e 's/(( EUID == 0 ))/[[ ${TEST_LID_AS_ROOT:-0} == "1" ]]/' \
  -e 's|^  export PATH=/usr/bin$|  :|' \
  "$ROOT/bin/omarchy-system-lid-on-ac" >"$policy"
if grep -Eq '/etc/systemd/logind\.conf\.d|/run/omarchy-lid-on-ac\.lock|PATH=|/usr/bin/' "$policy"; then
  fail "the lid policy test redirects all system paths before executing"
fi
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
[[ $1 == "--" && $2 == "$POLICY_COMMAND" && $# == 3 ]] || exit 2
printf 'sudo %s\n' "$3" >>"$CALL_LOG"
TEST_LID_AS_ROOT=1 exec "$2" "$3"
SH
cat >"$mock_bin/pkexec" <<'SH'
#!/bin/bash
[[ $1 == "$POLICY_COMMAND" && $# == 2 ]] || exit 2
printf 'pkexec %s\n' "$2" >>"$CALL_LOG"
(( ${PKEXEC_EXIT:-0} == 0 )) || exit "$PKEXEC_EXIT"
TEST_LID_AS_ROOT=1 exec "$1" "$2"
SH
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CALL_LOG"
[[ $* == "reload systemd-logind" && ${RELOAD_FAIL:-0} != "1" ]]
SH
cat >"$mock_bin/busctl" <<'SH'
#!/bin/bash
case ${@: -1} in
  HandleLidSwitchExternalPower) printf '{"type":"s","data":"%s"}\n' "${LOGIND_ACTION-ignore}" ;;
  HandleLidSwitch) printf '{"type":"s","data":"hibernate"}\n' ;;
  *) exit 2 ;;
esac
SH
chmod +x "$policy" "$mock_bin"/{sudo,pkexec,omarchy-shell,systemctl,busctl}

run_policy() {
  CALL_LOG="$call_log" POLICY_COMMAND="$policy" TEST_LID_AS_ROOT=0 PATH="$mock_bin:$PATH" "$policy" "$@" </dev/null
}

[[ $(run_policy status) == "ignore" && ! -s $call_log ]] || fail "status reads logind without sudo"
pass "status reads logind without sudo"
[[ $(LOGIND_ACTION= run_policy status) == "hibernate" ]] || fail "status follows the ordinary lid action when the AC action is unset"
pass "status reports the ordinary lid action when the AC action is unset"

mkdir -p "$dropin_dir"
cat >"$dropin" <<'EOF'
[Login]
HandleLidSwitchExternalPower=hibernate
EOF
cp "$dropin" "$scenario_dir/original"
for action in suspend default; do
  if run_policy "$action" >"$scenario_dir/output" 2>&1; then
    fail "the $action action refuses a drop-in it does not own"
  fi
  cmp -s "$dropin" "$scenario_dir/original" || fail "the $action action preserves the existing drop-in"
done
[[ $(<"$call_log") == $'pkexec suspend\npkexec default' ]] || fail "a foreign drop-in does not trigger a reload"
pass "a foreign drop-in is preserved and logind is left alone"

rm -f "$dropin"
: >"$call_log"
status=0
PKEXEC_EXIT=126 run_policy suspend >"$scenario_dir/output" 2>&1 || status=$?
[[ $status == 126 && ! -e $dropin && $(<"$call_log") == "pkexec suspend" ]] ||
  fail "a dismissed password dialog changes nothing and reports 126" "status: $status"
pass "a dismissed password dialog changes nothing and reports 126"

: >"$call_log"
LOGIND_ACTION=suspend CALL_LOG="$call_log" POLICY_COMMAND="$policy" PATH="$mock_bin:$PATH" \
  script -qec "$policy suspend" /dev/null </dev/null >"$scenario_dir/output"
[[ -f $dropin && $(<"$call_log") == $'sudo suspend\nreload systemd-logind' ]] ||
  fail "a terminal asks through sudo" "calls: $(<"$call_log")"
pass "a terminal asks through sudo"

: >"$call_log"
run_policy default >"$scenario_dir/output" 2>&1
[[ ! -e $dropin && $(<"$call_log") == $'pkexec default\nreload systemd-logind' ]] ||
  fail "default removes the override and reloads logind" "calls: $(<"$call_log")"
[[ $(<"$scenario_dir/output") == "Active lid action on external power: ignore" ]] ||
  fail "default adds no note when the shipped action is active" "$(<"$scenario_dir/output")"
pass "default removes the override and reloads logind"
LOGIND_ACTION=suspend run_policy default >"$scenario_dir/output" 2>"$scenario_dir/errors" ||
  fail "default succeeds when another logind setting keeps suspend active"
[[ $(<"$scenario_dir/output") == "Active lid action on external power: suspend" && $(<"$scenario_dir/errors") == *"another logind setting"* ]] ||
  fail "default points at the other logind setting" "$(<"$scenario_dir/errors")"
pass "default succeeds but points at another setting that keeps suspend active"
if LOGIND_ACTION=hibernate run_policy suspend >"$scenario_dir/output" 2>&1; then
  fail "a later logind drop-in must not produce a false success"
fi
[[ $(<"$scenario_dir/output") == *"Active lid action on external power: hibernate"* ]] ||
  fail "the command reports the effective action when overridden"
pass "suspend reports a later drop-in that overrode the choice"

if RELOAD_FAIL=1 run_policy default >"$scenario_dir/output" 2>&1; then
  fail "a failed reload must not produce a false success"
fi
[[ ! -e $dropin && $(<"$scenario_dir/output") == *"Reboot to apply it"* ]] ||
  fail "the persisted reset and necessary reboot are reported"
pass "a failed reload reports the persisted change without restarting logind"
