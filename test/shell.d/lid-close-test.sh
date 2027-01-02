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

# omarchy-hw-laptop-closed: reads ACPI lid state first, then queries the
# kernel SW_LID switch via EVIOCGSW when accessible (covering non-ACPI laptops
# such as Apple Silicon SMC when logind misses the switch), and falls back to
# logind when the event node cannot be opened or queried.
hw_lid="$ROOT/bin/omarchy-hw-laptop-closed"
hw_dir="$tmpdir/hw_lid"
hw_bin="$hw_dir/bin"
hw_acpi="$hw_dir/acpi"
hw_input="$hw_dir/input"
hw_dev="$hw_dir/dev"
hw_log="$hw_dir/calls"
mkdir -p "$hw_bin" "$hw_acpi" "$hw_input" "$hw_dev"

cat >"$hw_bin/busctl" <<'SH'
#!/bin/bash
printf 'busctl %s\n' "$*" >>"$HW_CALL_LOG"
[[ ${MOCK_BUSCTL_FAIL:-0} == "1" ]] && exit 1
printf '%s\n' "${MOCK_LID_PROP:-b false}"
SH
chmod +x "$hw_bin/busctl"

run_hw_lid() {
  : >"$hw_log"
  local status=0
  HW_CALL_LOG="$hw_log" \
    OMARCHY_ACPI_LID_PATH="$hw_acpi" \
    OMARCHY_INPUT_CLASS_PATH="$hw_input" \
    PATH="$hw_bin:$PATH" \
    "$hw_lid" || status=$?
  return "$status"
}

# ACPI lid state takes precedence without querying logind.
mkdir -p "$hw_acpi/LID0"
printf 'state:      closed\n' >"$hw_acpi/LID0/state"
run_hw_lid || fail "ACPI closed lid returns 0"
[[ ! -s $hw_log ]] || fail "ACPI closed lid does not query busctl" "$(<"$hw_log")"
pass "ACPI closed lid returns 0 without querying busctl"

printf 'state:      open\n' >"$hw_acpi/LID0/state"
run_hw_lid && fail "ACPI open lid returns 1"
[[ ! -s $hw_log ]] || fail "ACPI open lid does not query busctl" "$(<"$hw_log")"
pass "ACPI open lid returns 1 without querying busctl"
rm -rf "$hw_acpi/LID0"

# Without ACPI or a SW_LID input device, reports open without querying busctl.
mkdir -p "$hw_input/input0/capabilities"
printf '2\n' >"$hw_input/input0/capabilities/sw"
run_hw_lid && fail "non-lid input switch reports open"
[[ ! -s $hw_log ]] || fail "non-lid input switch does not query busctl" "$(<"$hw_log")"
pass "non-lid input switch reports open without querying busctl"

# With a SW_LID input device whose event node cannot be ioctl-queried (e.g.
# regular file returning ENOTTY or missing /dev/input access), real perl
# falls back cleanly to logind.
mkdir -p "$hw_input/input1/capabilities" "$hw_input/input1/event3"
printf '0 1\n' >"$hw_input/input1/capabilities/sw"
: >"$hw_dev/event3"

MOCK_LID_PROP="b true" OMARCHY_INPUT_DEV_PATH="$hw_dev" run_hw_lid ||
  fail "unqueryable evdev node falls back to logind closed state"
grep -q 'LidClosed' "$hw_log" || fail "fallback queries logind LidClosed" "$(<"$hw_log")"
pass "unqueryable evdev node falls back cleanly to logind"

MOCK_LID_PROP="b false" OMARCHY_INPUT_DEV_PATH="$hw_dev" run_hw_lid &&
  fail "logind open fallback returns 1"
pass "logind open fallback returns 1"

MOCK_BUSCTL_FAIL=1 OMARCHY_INPUT_DEV_PATH="$hw_dev" run_hw_lid &&
  fail "failing logind fallback returns 1"
pass "failing logind fallback returns 1"

# Exercise the real embedded Perl EVIOCGSW query and SW_LID bit decoding by
# intercepting CORE::GLOBAL::ioctl in Perl: the interceptor rejects any ioctl
# request other than EVIOCGSW(8) (0x8008451b) and supplies the raw switch
# bitmap bytes, so an incorrect ioctl number, inverted bit, or wrong mask fails.
evdev_lib="$hw_dir/perl-lib"
mkdir -p "$evdev_lib"
cat >"$evdev_lib/MockEviocgsw.pm" <<'PM'
package MockEviocgsw;
use strict;
use warnings;
BEGIN {
  *CORE::GLOBAL::ioctl = sub (*$$) {
    my ($fh, $req, undef) = @_;
    if (defined $ENV{HW_CALL_LOG}) {
      if (open my $log, '>>', $ENV{HW_CALL_LOG}) {
        printf $log "ioctl 0x%08x\n", $req;
        close $log;
      }
    }
    return undef unless $req == 0x8008451b;
    my $byte = hex($ENV{MOCK_SW_BYTE} // '00');
    $_[2] = chr($byte) . ("\0" x 7);
    return 8;
  };
}
1;
PM

check_hw_lid_evdev() {
  local sw_byte=$1 logind_prop=$2 expected=$3 description=$4 status=0
  MOCK_LID_PROP="$logind_prop" MOCK_SW_BYTE="$sw_byte" \
    PERL5OPT="-I$evdev_lib -MMockEviocgsw" OMARCHY_INPUT_DEV_PATH="$hw_dev" \
    run_hw_lid || status=$?
  (( status == expected )) || fail "$description" "exit $status, expected $expected"
  grep -Fxq 'ioctl 0x8008451b' "$hw_log" || fail "lid check issues EVIOCGSW(8)" "$(<"$hw_log")"
  if [[ ${5:-} == "fallback" ]]; then
    grep -q 'LidClosed' "$hw_log" || fail "partial read queries logind" "$(<"$hw_log")"
  else
    grep -q 'busctl' "$hw_log" && fail "complete lid read skips busctl" "$(<"$hw_log")"
  fi
  pass "$description"
}

check_hw_lid_evdev 01 "b false" 0 "SW_LID overrides a missed close in logind"
check_hw_lid_evdev 00 "b true" 1 "an open lid overrides lagging logind"
check_hw_lid_evdev 02 "b true" 1 "SW_TABLET_MODE alone does not indicate a closed lid"

mkdir -p "$hw_input/input2/capabilities"
printf '1\n' >"$hw_input/input2/capabilities/sw"
check_hw_lid_evdev 00 "b true" 0 "one open switch cannot rule out a second unreadable lid" fallback
