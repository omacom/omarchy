#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

test_root="$test_tmp/omarchy"
test_home="$test_tmp/home"
stub_bin="$test_tmp/bin"
mkdir -p "$test_root/migrations" "$test_home" "$stub_bin"

cat >"$stub_bin/omarchy-notification-dismiss" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >>"$TEST_DISMISSALS"
SH
chmod +x "$stub_bin/omarchy-notification-dismiss"

cat >"$test_root/migrations/100-first.sh" <<'SH'
[[ $OMARCHY_PATH == "$TEST_EXPECTED_OMARCHY_PATH" ]]
echo first >>"$TEST_CALLS"
SH
cat >"$test_root/migrations/200-second.sh" <<'SH'
[[ $OMARCHY_PATH == "$TEST_EXPECTED_OMARCHY_PATH" ]]
echo second >>"$TEST_CALLS"
SH

calls="$test_tmp/calls"
dismissals="$test_tmp/dismissals"

# $1 is HOME, $2 is OMARCHY_PATH; the rest are omarchy-migrate's arguments.
run_migrate() {
  local home="$1" root="$2"
  shift 2
  HOME="$home" \
  OMARCHY_PATH="$root" \
  OMARCHY_SYSTEM_ROOT="${OMARCHY_TEST_SYSTEM_ROOT:-$test_tmp/no-system-root}" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  TEST_EXPECTED_OMARCHY_PATH="$root" \
  TEST_CALLS="${TEST_CALLS:-$calls}" \
  TEST_DISMISSALS="$dismissals" \
    "$ROOT/bin/omarchy-migrate" "$@"
}

if ! run_migrate "$test_home" "$test_root" --pending >"$test_tmp/pending.out"; then
  fail "migration runner reports pending migrations before state exists"
fi
grep -q '^100-first\.sh$' "$test_tmp/pending.out" || fail "migration runner lists first pending migration filename"
grep -q '^200-second\.sh$' "$test_tmp/pending.out" || fail "migration runner lists second pending migration filename"
pass "migration runner detects pending migrations"

run_migrate "$test_home" "$test_root" >"$test_tmp/first-run.out"
[[ $(sed -n '1p' "$calls") == "first" ]] || fail "migration runner runs first migration"
[[ $(sed -n '2p' "$calls") == "second" ]] || fail "migration runner runs second migration"
[[ -f $test_home/.local/state/omarchy/migrations/100-first.sh ]] || fail "migration runner records first migration marker"
[[ -f $test_home/.local/state/omarchy/migrations/200-second.sh ]] || fail "migration runner records second migration marker"
pass "migration runner runs all migrations"

grep -Fx 'Omarchy Migrations' "$dismissals" >/dev/null || fail "migration runner dismisses migration notifications"
pass "migration runner clears completed migration notifications"

run_migrate "$test_home" "$test_root" >"$test_tmp/second-run.out"
(( $(wc -l <"$calls") == 2 )) || fail "migration runner skips completed migrations"
pass "migration runner skips completed migrations"

if run_migrate "$test_home" "$test_root" --pending >"$test_tmp/not-pending.out"; then
  fail "migration runner reports no pending migrations after state exists"
fi
[[ ! -s $test_tmp/not-pending.out ]] || fail "migration runner --pending stays quiet without pending migrations"
pass "migration runner detects no pending migrations"

failure_root="$test_tmp/failure-omarchy"
failure_home="$test_tmp/failure-home"
mkdir -p "$failure_root/migrations" "$failure_home"

cat >"$failure_root/migrations/500-fail.sh" <<'SH'
echo before-fail >>"$TEST_CALLS"
false
echo after-fail >>"$TEST_CALLS"
SH

set +e
run_migrate "$failure_home" "$failure_root" >"$test_tmp/failure.out" 2>"$test_tmp/failure.err"
failure_status=$?
set -e
(( failure_status != 0 )) || fail "migration runner exits non-zero when a migration fails"
[[ ! -f $failure_home/.local/state/omarchy/migrations/500-fail.sh ]] || fail "migration runner does not mark failed migration complete"
grep -q '^before-fail$' "$calls" || fail "migration runner started failing migration"
! grep -q '^after-fail$' "$calls" || fail "migration runner stops failing migration under strict mode"
pass "migration runner does not mark failed migrations complete"

deferred_root="$test_tmp/deferred-omarchy"
deferred_home="$test_tmp/deferred-home"
deferred_calls="$test_tmp/deferred-calls"
mkdir -p "$deferred_root/migrations" "$deferred_home"

cat >"$deferred_root/migrations/100-waiting.sh" <<'SH'
echo waiting >>"$TEST_CALLS"
exit 75
SH
cat >"$deferred_root/migrations/200-later.sh" <<'SH'
echo later >>"$TEST_CALLS"
SH

: >"$dismissals"
TEST_CALLS="$deferred_calls" run_migrate "$deferred_home" "$deferred_root" >"$test_tmp/deferred.out" ||
  fail "a migration waiting on a package does not fail the run"
grep -qx waiting "$deferred_calls" || fail "migration runner started the waiting migration"
! grep -qx later "$deferred_calls" || fail "a waiting migration holds back the rest of the queue"
[[ ! -e $deferred_home/.local/state/omarchy/migrations/100-waiting.sh ]] || fail "a waiting migration stays pending"
[[ ! -s $dismissals ]] || fail "a waiting migration keeps the pending-migrations reminder"
pass "migration runner defers a migration that exits 75"

stdin_root="$test_tmp/stdin-omarchy"
stdin_home="$test_tmp/stdin-home"
stdin_calls="$test_tmp/stdin-calls"
mkdir -p "$stdin_root/migrations" "$stdin_home"

cat >"$stdin_root/migrations/100-reader.sh" <<'SH'
IFS= read -r value
printf 'reader:%s\n' "$value" >>"$TEST_CALLS"
SH
cat >"$stdin_root/migrations/200-after.sh" <<'SH'
echo after-reader >>"$TEST_CALLS"
SH

printf 'migration input\n' |
  TEST_CALLS="$stdin_calls" run_migrate "$stdin_home" "$stdin_root" >"$test_tmp/stdin.out"

grep -q '^reader:migration input$' "$stdin_calls" ||
  fail "migration runner preserves the caller's stdin for a migration" "$(cat "$stdin_calls")"
grep -q '^after-reader$' "$stdin_calls" ||
  fail "a migration reading stdin does not swallow later queue entries" "$(cat "$stdin_calls")"
[[ -f $stdin_home/.local/state/omarchy/migrations/100-reader.sh &&
  -f $stdin_home/.local/state/omarchy/migrations/200-after.sh ]] ||
  fail "migration runner marks both stdin-isolated migrations complete"
pass "migration queue uses a private file descriptor instead of migration stdin"

# When an older omarchy-update stays in memory across pacman -Syu and a package
# upgrade revokes temporary passwordless sudo, omarchy-migrate re-authenticates
# once before running pending migrations — never during --pending or standalone runs.
sudo_root="$test_tmp/sudo-omarchy"
sudo_home="$test_tmp/sudo-home"
sudo_calls="$test_tmp/sudo-calls"
sudo_log="$test_tmp/sudo-log"
sudo_bin="$test_tmp/sudo-bin"
mkdir -p "$sudo_root/migrations" "$sudo_home" "$sudo_bin"

cat >"$sudo_root/migrations/100-needs-sudo.sh" <<'SH'
echo ran-migration >>"$TEST_CALLS"
SH

cat >"$sudo_bin/sudo" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_SUDO_LOG"
if [[ ${1:-} == "-n" ]]; then
  exit 1
fi
[[ ${TEST_SUDO_FAIL:-0} != "1" ]] || exit 1
exit 0
SH
chmod +x "$sudo_bin/sudo"

: >"$sudo_log"
OMARCHY_UPDATE_LOGGED=1 TEST_SUDO_LOG="$sudo_log" PATH="$sudo_bin:$stub_bin:$ROOT/bin:$PATH" \
  HOME="$sudo_home" OMARCHY_PATH="$sudo_root" TEST_EXPECTED_OMARCHY_PATH="$sudo_root" \
  TEST_CALLS="$sudo_calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" --pending >"$test_tmp/sudo-pending.out"
[[ ! -s $sudo_log ]] || fail "omarchy-migrate --pending must not invoke sudo" "$(cat "$sudo_log")"
pass "migration --pending never invokes sudo even when update authorization expired"

: >"$sudo_log"
: >"$sudo_calls"
TEST_SUDO_LOG="$sudo_log" PATH="$sudo_bin:$stub_bin:$ROOT/bin:$PATH" \
  HOME="$sudo_home" OMARCHY_PATH="$sudo_root" TEST_EXPECTED_OMARCHY_PATH="$sudo_root" \
  TEST_CALLS="$sudo_calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/sudo-standalone.out"
[[ ! -s $sudo_log ]] || fail "standalone omarchy-migrate must not prompt via update guard" "$(cat "$sudo_log")"
pass "standalone omarchy-migrate leaves sudo prompts to migrations"

rm -f "$sudo_home/.local/state/omarchy/migrations/100-needs-sudo.sh"
: >"$sudo_log"
: >"$sudo_calls"
if OMARCHY_UPDATE_LOGGED=1 TEST_SUDO_FAIL=1 TEST_SUDO_LOG="$sudo_log" PATH="$sudo_bin:$stub_bin:$ROOT/bin:$PATH" \
  HOME="$sudo_home" OMARCHY_PATH="$sudo_root" TEST_EXPECTED_OMARCHY_PATH="$sudo_root" \
  TEST_CALLS="$sudo_calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/sudo-fail.out" 2>&1; then
  fail "omarchy-migrate must fail when re-authentication fails during an update"
fi
[[ ! -s $sudo_calls ]] || fail "omarchy-migrate ran migrations after failed re-authentication" "$(cat "$sudo_calls")"
pass "omarchy-migrate stops before pending migrations when update re-authentication fails"

: >"$sudo_log"
: >"$sudo_calls"
OMARCHY_UPDATE_LOGGED=1 TEST_SUDO_LOG="$sudo_log" PATH="$sudo_bin:$stub_bin:$ROOT/bin:$PATH" \
  HOME="$sudo_home" OMARCHY_PATH="$sudo_root" TEST_EXPECTED_OMARCHY_PATH="$sudo_root" \
  TEST_CALLS="$sudo_calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/sudo-ok.out"
grep -Fxq -- "-n true" "$sudo_log" || fail "omarchy-migrate did not check cached sudo during update" "$(cat "$sudo_log")"
grep -Fxq -- "true" "$sudo_log" || fail "omarchy-migrate did not re-authenticate when update sudo expired" "$(cat "$sudo_log")"
grep -Fxq "ran-migration" "$sudo_calls" || fail "omarchy-migrate did not run pending migration after re-auth" "$(cat "$sudo_calls")"
pass "omarchy-migrate re-authenticates before pending migrations when update sudo expired"

return_root="$test_tmp/return-omarchy"
return_home="$test_tmp/return-home"
return_sys="$test_tmp/return-sys"
return_calls="$test_tmp/return-calls"
mkdir -p "$return_root/migrations" "$return_root/default/splash" "$return_home/.local/state/omarchy/migrations" "$return_sys/etc/pam.d"
printf '#!/bin/sh\n' >"$return_root/default/splash/greeter"
chmod +x "$return_root/default/splash/greeter"
touch "$return_sys/etc/pam.d/omarchy-login" "$return_home/.local/state/omarchy/migrations/1795834060.sh"

cat >"$return_root/migrations/1795834060.sh" <<'SH'
echo greetd-migration >>"$TEST_CALLS"
rm -f "$OMARCHY_SYSTEM_ROOT/var/lib/omarchy/restore-greetd"
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
[[ $1 == "is-enabled" && ${!#} == "sddm.service" && ${OMARCHY_TEST_SDDM_ENABLED:-0} == 1 ]]
SH
chmod +x "$stub_bin/systemctl"

if OMARCHY_TEST_SYSTEM_ROOT="$return_sys" OMARCHY_TEST_SDDM_ENABLED=1 run_migrate "$return_home" "$return_root" --pending >"$test_tmp/return-intentional.out"; then
  fail "migration runner does not disturb an intentional SDDM setup without restore-greetd" "$(cat "$test_tmp/return-intentional.out")"
fi
pass "migration runner preserves an intentional SDDM setup without restore-greetd"

mkdir -p "$return_sys/var/lib/omarchy" "$return_sys/usr/share/omarchy/default/splash"
touch "$return_sys/var/lib/omarchy/restore-greetd"
if OMARCHY_TEST_SYSTEM_ROOT="$return_sys" OMARCHY_TEST_SDDM_ENABLED=1 run_migrate "$return_home" "$return_root" --pending >"$test_tmp/return-dev-only.out"; then
  fail "migration runner waits for packaged greeter rather than dev checkout greeter" "$(cat "$test_tmp/return-dev-only.out")"
fi
pass "migration runner checks the packaged greeter before rerunning 1795834060.sh"

printf '#!/bin/sh\n' >"$return_sys/usr/share/omarchy/default/splash/greeter"
chmod +x "$return_sys/usr/share/omarchy/default/splash/greeter"
if ! OMARCHY_TEST_SYSTEM_ROOT="$return_sys" OMARCHY_TEST_SDDM_ENABLED=1 run_migrate "$return_home" "$return_root" --pending >"$test_tmp/return-pending.out"; then
  fail "migration runner reports 1795834060.sh pending when returning with restore-greetd and SDDM enabled"
fi
grep -qx '1795834060\.sh' "$test_tmp/return-pending.out" ||
  fail "migration runner lists 1795834060.sh when restore-greetd is present and SDDM is active" "$(cat "$test_tmp/return-pending.out")"

OMARCHY_TEST_SYSTEM_ROOT="$return_sys" OMARCHY_TEST_SDDM_ENABLED=1 TEST_CALLS="$return_calls" run_migrate "$return_home" "$return_root" >"$test_tmp/return-run.out"
grep -qx 'greetd-migration' "$return_calls" ||
  fail "migration runner re-runs 1795834060.sh even if a different user downgraded earlier"
[[ ! -e $return_sys/var/lib/omarchy/restore-greetd ]] ||
  fail "migration clears restore-greetd once greetd migration finishes"
pass "migration runner re-runs 1795834060.sh on a greetd channel after SDDM fallback"

if OMARCHY_TEST_SYSTEM_ROOT="$return_sys" OMARCHY_TEST_SDDM_ENABLED=0 run_migrate "$return_home" "$return_root" --pending >"$test_tmp/return-done.out"; then
  fail "migration runner skips 1795834060.sh once greetd replaced SDDM" "$(cat "$test_tmp/return-done.out")"
fi
pass "migration runner skips 1795834060.sh when SDDM is no longer enabled"
