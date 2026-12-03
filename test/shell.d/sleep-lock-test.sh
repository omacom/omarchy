#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

sleep_lock="$ROOT/bin/omarchy-system-sleep-lock"
tmpdir=$(mktemp -d)
clock_dir=""
trap 'rm -rf "$tmpdir" ${clock_dir:+"$clock_dir"}' EXIT

# Each scenario gets its own mock PATH and call log, then runs the sleep lock
# with a short budget so a stalled shell cannot slow the suite down.
setup_scenario() {
  scenario_dir="$tmpdir/$1"
  mock_bin="$scenario_dir/bin"
  call_log="$scenario_dir/calls"
  state_dir="$scenario_dir/state"
  notify_log="$scenario_dir/notifications"
  journal_log="$scenario_dir/journal"
  mkdir -p "$mock_bin" "$state_dir"
  : >"$notify_log"
  : >"$journal_log"

  # The budget is derived from logind, so pin the window rather than letting the
  # host's own configuration decide what these scenarios are testing.
  mock_logind_window 5000000
  mock_passwordless_login 1

  # Capture the desktop warning instead of firing a real one at whoever is
  # running the suite.
  cat >"$mock_bin/omarchy-notification-send" <<SH
#!/bin/bash

printf '%s\n' "\$*" >>"$notify_log"
SH
  chmod +x "$mock_bin/omarchy-notification-send"

  # The script resets the keyboard layout through Hyprland IPC; record the
  # call instead of touching the running session.
  cat >"$mock_bin/hyprctl" <<SH
#!/bin/bash

printf 'hyprctl %s\n' "\$*" >>"$call_log"
SH
  chmod +x "$mock_bin/hyprctl"
}

mock_passwordless_login() {
  cat >"$mock_bin/omarchy-setup-security-passwordless-login" <<SH
#!/bin/bash

exit $1
SH
  chmod +x "$mock_bin/omarchy-setup-security-passwordless-login"
}

mock_logind_window() {
  cat >"$mock_bin/busctl" <<SH
#!/bin/bash

printf 't %s\n' $1
SH
  chmod +x "$mock_bin/busctl"
}

mock_clamshell() {
  cat >"$mock_bin/omarchy-hyprland-monitor-clamshell" <<SH
#!/bin/bash

echo clamshell >>"\$CALL_LOG"
sleep ${1:-0}
touch "\$CALL_LOG.clamshell-done"
SH
  chmod +x "$mock_bin/omarchy-hyprland-monitor-clamshell"
}

# Called with no budget to exercise the value derived from logind's window.
run_sleep_lock() {
  local args=()
  [[ -n ${1:-} ]] && args=("$1")

  read_monotonic_ms
  start_ms=$REPLY
  set +e
  CALL_LOG="$call_log" STATE_DIR="$state_dir" PATH="$mock_bin:$PATH" \
    "$sleep_lock" "${args[@]}" 2>"$journal_log"
  exit_status=$?
  set -e
  read_monotonic_ms
  elapsed_ms=$((REPLY - start_ms))

  mapfile -t calls <"$call_log"
}

# A responsive shell locks immediately, even when the clamshell sync stalls.
setup_scenario responsive
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash

printf 'shell %s\n' "$*" >>"$CALL_LOG"
if [[ $* == "lock lock" ]]; then
  printf 'ok\n'
elif [[ $* == "lock status" ]]; then
  printf '{"secure":true}\n'
fi
SH
chmod +x "$mock_bin/omarchy-shell"
mock_clamshell 2

run_sleep_lock 4000

(( exit_status == 0 )) ||
  fail "sleep lock succeeds once the session reports secure" "exit: $exit_status"
pass "sleep lock succeeds once the session reports secure"

[[ ${calls[0]} == "shell lock lock" ]] ||
  fail "sleep lock requests the session lock first" "first call: ${calls[0]}"
pass "sleep lock requests the session lock first"

[[ ${calls[1]} == "clamshell" && ${calls[2]} == "hyprctl switchxkblayout all 0" && ${calls[3]} == "shell lock status" ]] ||
  fail "sleep lock resets the layout after clamshell sync, then checks security" \
    "calls: ${calls[*]:0:5}"
pass "sleep lock resets the layout after clamshell sync, then checks security"

resets=0
for call in "${calls[@]}"; do
  [[ $call == "hyprctl switchxkblayout all 0" ]] && (( ++resets ))
done
(( resets == 1 )) ||
  fail "sleep lock resets the keyboard layout exactly once" "resets: $resets"
pass "sleep lock resets the keyboard layout exactly once"

# The stalled sync only finishes if the sleep lock waited it out.
[[ ! -e $call_log.clamshell-done ]] ||
  fail "sleep lock bounds a stalled clamshell sync" "the sleep lock waited for it"
pass "sleep lock bounds a stalled clamshell sync"

# The scenarios around the layout reset share a shell that locks immediately,
# so the reset is the only thing that can slow the sleep lock down or stop it.
responsive_shell() {
  cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash

printf 'shell %s\n' "$*" >>"$CALL_LOG"
if [[ $* == "lock lock" ]]; then
  printf 'ok\n'
elif [[ $* == "lock status" ]]; then
  printf '{"secure":true}\n'
fi
SH
  chmod +x "$mock_bin/omarchy-shell"
}

# A lid transition is exactly when Hyprland IPC stalls, and the reset runs on
# the lid-closed path, so it has to give up on its own rather than spend the
# window waiting a dead IPC out.
setup_scenario stalled_reset
responsive_shell
cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash

printf 'hyprctl %s\n' "$*" >>"$CALL_LOG"
sleep 5
SH
chmod +x "$mock_bin/hyprctl"
mock_clamshell

run_sleep_lock 2000

(( exit_status == 0 )) ||
  fail "sleep lock locks anyway when the layout reset stalls" "exit: $exit_status"
pass "sleep lock locks anyway when the layout reset stalls"

[[ ${calls[*]} == *"hyprctl switchxkblayout all 0"* && ${calls[*]} == *"shell lock status"* ]] ||
  fail "sleep lock still checks lock security after a stalled reset" "calls: ${calls[*]}"
pass "sleep lock still checks lock security after a stalled reset"

# The stalled hyprctl would outlast the whole budget, so any finish well inside
# it means the reset was cut short by its own bound. The reset itself can take
# 0.6s (0.5s cap plus the kill-after), and the rest is process-startup room.
(( elapsed_us <= 1500000 )) ||
  fail "sleep lock bounds a stalled layout reset" "elapsed: ${elapsed_us}us"
pass "sleep lock bounds a stalled layout reset"

# The reset is best-effort, so a hyprctl that fails outright must not take the
# security wait down with it.
setup_scenario failed_reset
responsive_shell
cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash

printf 'hyprctl %s\n' "$*" >>"$CALL_LOG"
exit 1
SH
chmod +x "$mock_bin/hyprctl"
mock_clamshell

run_sleep_lock 2000

(( exit_status == 0 )) ||
  fail "sleep lock continues past a failed layout reset" "exit: $exit_status"
pass "sleep lock continues past a failed layout reset"

[[ ${calls[*]} == *"shell lock status"* ]] ||
  fail "sleep lock checks lock security after a failed reset" "calls: ${calls[*]}"
pass "sleep lock checks lock security after a failed reset"

# A shell that never secures the session must give up inside the budget rather
# than hold logind's delay inhibitor open, even if the wall clock steps forward
# mid-wait (as systemd-timesyncd does in a freshly booted VM).
setup_scenario never_secure
clock_step_flag="$scenario_dir/step"
clock_step_so=""
if command -v cc >/dev/null 2>&1; then
  # glibc splits LD_PRELOAD on spaces and colons; prefer $tmpdir unless it contains one.
  clock_step_build=""
  if [[ $tmpdir == *[[:space:]:]* ]]; then
    if clock_dir=$(mktemp -d /tmp/omarchy-clock-step.XXXXXX 2>/dev/null); then
      clock_step_build="$clock_dir"
    fi
  else
    clock_step_build="$tmpdir"
  fi
  if [[ -n $clock_step_build ]]; then
    cat >"$clock_step_build/clock-step.c" <<'C'
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdlib.h>
#include <sys/time.h>
#include <unistd.h>

int gettimeofday(struct timeval *tv, void *tz) {
  static int (*real_gtod)(struct timeval *, void *) = NULL;
  const char *flag = getenv("CLOCK_STEP_FLAG");
  if (!real_gtod) real_gtod = dlsym(RTLD_NEXT, "gettimeofday");
  int r = real_gtod(tv, tz);
  if (r == 0 && tv && flag && access(flag, F_OK) == 0) tv->tv_sec += 10;
  return r;
}
C
    if cc -shared -fPIC -O2 "$clock_step_build/clock-step.c" -o "$clock_step_build/clock-step.so" -ldl 2>/dev/null &&
      [[ -z $(LD_PRELOAD="$clock_step_build/clock-step.so" /usr/bin/true 2>&1) ]]; then
      clock_step_so="$clock_step_build/clock-step.so"
    fi
  fi
  [[ -n $clock_step_so ]] || skip "wall-clock jump shim could not be built or preloaded"
else
  skip "cc not installed; skipping wall-clock jump injection"
fi

cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash

printf 'shell %s\n' "$*" >>"$CALL_LOG"
if [[ $* == "lock lock" ]]; then
  if [[ -n ${CLOCK_STEP_FLAG:-} && ! -e $CLOCK_STEP_FLAG ]]; then
    before=${EPOCHREALTIME//[!0-9]/}
    : >"$CLOCK_STEP_FLAG"
    after=${EPOCHREALTIME//[!0-9]/}
    if (( 10#$after - 10#$before >= 5000000 )); then
      printf 'stepped\n' >"$CLOCK_STEP_FLAG"
    fi
  fi
  printf 'ok\n'
elif [[ $* == "lock status" ]]; then
  printf '{"secure":false}\n'
fi
SH
chmod +x "$mock_bin/omarchy-shell"
mock_clamshell

if [[ -n $clock_step_so ]]; then
  CLOCK_STEP_FLAG="$clock_step_flag" \
    LD_PRELOAD="$clock_step_so${LD_PRELOAD:+:$LD_PRELOAD}" \
    run_sleep_lock 600
  [[ -s $clock_step_flag ]] ||
    fail "wall-clock jump shim stepped EPOCHREALTIME"
else
  run_sleep_lock 600
fi

(( exit_status != 0 )) ||
  fail "sleep lock reports failure when the session never secures"
pass "sleep lock reports failure when the session never secures"

# The script may overshoot its budget by a poll interval, since the pause
# between polls is not itself clipped. What it must never overrun is the full
# second derived budgets hold back for logind: past that, logind suspends
# mid-lock. Bounding by that reserve rather than by the interval leaves room for
# process startup on a loaded machine, and still catches a wait that ignores
# its deadline. Also require at least half the budget so a forward wall-clock
# jump cannot cut the wait short.
(( elapsed_ms >= 300 && elapsed_ms <= 1600 )) ||
  fail "sleep lock gives up within its budget" "elapsed: ${elapsed_ms}ms"
pass "sleep lock gives up within its budget"

polls=0
for call in "${calls[@]}"; do
  [[ $call == "shell lock status" ]] && (( ++polls ))
done
(( polls > 1 )) ||
  fail "sleep lock keeps polling until the deadline" "polls: $polls"
pass "sleep lock keeps polling until the deadline"

# A lock request that times out may never have landed, so the wait retries it
# instead of suspending an unlocked session over one slow IPC call.
setup_scenario retry_lock
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash

printf 'shell %s\n' "$*" >>"$CALL_LOG"

if [[ $* == "lock lock" ]]; then
  if [[ -f $STATE_DIR/requested ]]; then
    touch "$STATE_DIR/locked"
    printf 'ok\n'
    exit 0
  fi
  touch "$STATE_DIR/requested"
  exit 1
fi

if [[ $* == "lock status" ]]; then
  if [[ -f $STATE_DIR/locked ]]; then
    printf '{"secure":true}\n'
  else
    printf '{"secure":false}\n'
  fi
fi
SH
chmod +x "$mock_bin/omarchy-shell"
mock_clamshell

run_sleep_lock 4000

(( exit_status == 0 )) ||
  fail "sleep lock retries a failed lock request" "exit: $exit_status"
pass "sleep lock retries a failed lock request"

requests=0
for call in "${calls[@]}"; do
  [[ $call == "shell lock lock" ]] && (( ++requests ))
done
(( requests == 2 )) ||
  fail "sleep lock stops requesting once the lock lands" "requests: $requests"
pass "sleep lock stops requesting once the lock lands"

# A request can land even when its IPC response times out. Pending status proves
# that Quickshell is already securing the session, so do not spend the remaining
# inhibitor budget sending the same request again.
setup_scenario pending_lock
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash

printf 'shell %s\n' "$*" >>"$CALL_LOG"

if [[ $* == "lock lock" ]]; then
  exit 1
fi

if [[ $* == "lock status" ]]; then
  if [[ -f $STATE_DIR/pending_seen ]]; then
    printf '{"secure":true}\n'
  else
    touch "$STATE_DIR/pending_seen"
    printf '{"secure":false,"requested":true,"pending":true,"sessionLocked":false}\n'
  fi
fi
SH
chmod +x "$mock_bin/omarchy-shell"
mock_clamshell

run_sleep_lock 4000

(( exit_status == 0 )) ||
  fail "sleep lock succeeds after observing a pending lock" "exit: $exit_status"
pass "sleep lock succeeds after observing a pending lock"

requests=0
for call in "${calls[@]}"; do
  [[ $call == "shell lock lock" ]] && (( ++requests ))
done
(( requests == 1 )) ||
  fail "sleep lock does not retry an observed pending lock" "requests: $requests"
pass "sleep lock does not retry an observed pending lock"

# The shell reports a refusal on stdout with a zero exit, so a lock it can never
# perform has to end the wait instead of burning the rest of the window on it.
setup_scenario missing_pam
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash

printf 'shell %s\n' "$*" >>"$CALL_LOG"
if [[ $* == "lock lock" ]]; then
  printf 'missing-pam\n'
fi
exit 0
SH
chmod +x "$mock_bin/omarchy-shell"
mock_clamshell

run_sleep_lock 4000

(( exit_status != 0 )) ||
  fail "sleep lock fails when the shell cannot lock at all"
pass "sleep lock fails when the shell cannot lock at all"

[[ ${calls[*]} != *"lock status"* ]] ||
  fail "sleep lock stops polling a shell that refused to lock" "calls: ${calls[*]}"
pass "sleep lock stops polling a shell that refused to lock"

# logind suspends regardless of this exit status, so an unlocked suspend is
# otherwise invisible. The warning is the only trace the user ever sees, and the
# journal line is what makes it diagnosable after the fact.
grep -qF "did not lock before suspend" "$notify_log" ||
  fail "sleep lock warns that the session was left unlocked" \
    "notifications: $(< "$notify_log")"
pass "sleep lock warns that the session was left unlocked"

grep -qF "suspending without a secure lock" "$journal_log" ||
  fail "sleep lock records the unlocked suspend in the journal" \
    "journal: $(< "$journal_log")"
pass "sleep lock records the unlocked suspend in the journal"

# A never-securing shell is the scenario that runs out the whole budget, so it
# is also the one that shows which budget was derived.
never_secures() {
  cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash

printf 'shell %s\n' "$*" >>"$CALL_LOG"
if [[ $* == "lock lock" ]]; then
  printf 'ok\n'
elif [[ $* == "lock status" ]]; then
  printf '{"secure":false,"requested":true,"pending":true,"sessionLocked":false}\n'
fi
SH
  chmod +x "$mock_bin/omarchy-shell"
  mock_clamshell
}

# The drop-in only counts once logind has reloaded it, and a machine can carry
# its own override, so the budget follows whatever logind actually enforces.
# These derivation scenarios run a scratch copy with the cap, the assumed
# fallback window, and the reserve floor all at a tenth of their real
# values (and mock windows to match), so the budgets come out at a tenth
# length. The journal names the budget each one derived.
sleep_lock_shipped="$sleep_lock"
sleep_lock="$tmpdir/sleep-lock-fast"
sed -e 's/^budget_cap_ms=12000$/budget_cap_ms=1200/' \
  -e 's/window=5000000/window=500000/' \
  -e 's/window \/ 5 > 1000 ? window \/ 5 : 1000/window \/ 5 > 100 ? window \/ 5 : 100/' \
  "$sleep_lock_shipped" >"$sleep_lock"
for scaled in '^budget_cap_ms=1200$' 'window=500000' 'window / 5 > 100 ? window / 5 : 100'; do
  grep -q -- "$scaled" "$sleep_lock" ||
    fail "the scratch sleep lock scales its budgets down" "no match for: $scaled"
done
chmod +x "$sleep_lock"
setup_scenario derived_short_window
mock_logind_window 200000
never_secures

run_sleep_lock

grep -qF "within 100ms" "$journal_log" ||
  fail "sleep lock derives its budget from logind's window" "journal: $(<"$journal_log")"
pass "sleep lock derives its budget from logind's window"

# Without a readable window there is no way to know what logind will tolerate,
# so fall back to the budget that was safe before the drop-in existed.
setup_scenario unreadable_window
cat >"$mock_bin/busctl" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$mock_bin/busctl"
never_secures

run_sleep_lock

grep -qF "within 400ms" "$journal_log" ||
  fail "sleep lock falls back to a conservative budget" "journal: $(<"$journal_log")"
pass "sleep lock falls back to a conservative budget when logind cannot be read"

# A hand-raised window must not strand a closed laptop awake in a bag. This
# scenario runs for the whole capped budget by design (a tenth of it here).
setup_scenario capped_window
mock_logind_window 150000000
never_secures

run_sleep_lock

(( exit_status != 0 )) ||
  fail "sleep lock caps the budget a huge logind window would allow"
grep -qF "within 1200ms" "$journal_log" ||
  fail "sleep lock caps the budget a huge logind window would allow" \
    "journal: $(<"$journal_log")"
pass "sleep lock caps the budget a huge logind window would allow"
sleep_lock="$sleep_lock_shipped"

# The cap is only reachable because the shipped drop-in widens logind's window
# past it. Ship one without the other and the cap is dead weight.
inhibit_delay=$(sed -n 's/^InhibitDelayMaxSec=//p' "$ROOT/etc/systemd/logind.conf.d/20-inhibit-delay.conf")
budget_cap_ms=$(sed -n 's/^budget_cap_ms=//p' "$sleep_lock")

[[ -n $inhibit_delay && -n $budget_cap_ms ]] ||
  fail "sleep lock cap and logind window are both declared" \
    "window: ${inhibit_delay:-unset} cap: ${budget_cap_ms:-unset}"
(( budget_cap_ms < inhibit_delay * 1000 )) ||
  fail "sleep lock cap leaves logind room to act" \
    "cap: ${budget_cap_ms}ms window: ${inhibit_delay}s"
pass "sleep lock cap stays inside the shipped logind inhibitor window"

# With passwordless login active, waking from sleep must also be passwordless:
# skip locking, still reconcile clamshell displays, and exit cleanly.
setup_scenario passwordless_login
mock_passwordless_login 0
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash

printf 'shell %s\n' "$*" >>"$CALL_LOG"
SH
chmod +x "$mock_bin/omarchy-shell"
mock_clamshell

run_sleep_lock 4000

(( exit_status == 0 )) ||
  fail "sleep lock succeeds without locking when passwordless login is active" "exit: $exit_status"
pass "sleep lock succeeds without locking when passwordless login is active"

[[ ${calls[*]} == "clamshell" ]] ||
  fail "sleep lock skips locking and still reconciles clamshell when passwordless login is active" \
    "calls: ${calls[*]}"
pass "sleep lock skips locking and still reconciles clamshell when passwordless login is active"

[[ ! -s $notify_log && ! -s $journal_log ]] ||
  fail "sleep lock emits no warning when passwordless login skips locking" \
    "notifications: $(<"$notify_log") journal: $(<"$journal_log")"
pass "sleep lock emits no warning when passwordless login skips locking"
