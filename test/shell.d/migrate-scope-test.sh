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
  OMARCHY_MIGRATIONS_SYSTEM_STATE_DIR="${OMARCHY_MIGRATIONS_SYSTEM_STATE_DIR:-$test_tmp/default-system-state}" \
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

# Epoch high-water mark: numeric migrations <= epoch are treated as applied
# without individual marker files, while legacy markers continue to coexist.
epoch_root="$test_tmp/epoch-omarchy"
epoch_home="$test_tmp/epoch-home"
epoch_state="$test_tmp/epoch-custom-state/migrations"
epoch_calls="$test_tmp/epoch-calls"
mkdir -p "$epoch_root/migrations" "$epoch_home" "$epoch_state"

for ts in 1000 2000 3000 4000; do
  cat >"$epoch_root/migrations/$ts.sh" <<SH
echo $ts >>"\$TEST_CALLS"
SH
done
cat >"$epoch_root/migrations/legacy-named.sh" <<'SH'
echo legacy-named >>"$TEST_CALLS"
SH

printf '2000\n' >"${epoch_state}.epoch"
touch "$epoch_state/3000.sh"

OMARCHY_MIGRATIONS_STATE_DIR="$epoch_state" TEST_CALLS="$epoch_calls" \
  run_migrate "$epoch_home" "$epoch_root" --pending >"$test_tmp/epoch-pending.out" 2>"$test_tmp/epoch-pending.err" ||
  fail "epoch --pending reports migrations newer than epoch without markers"
[[ $(cat "$test_tmp/epoch-pending.out") == $'4000.sh\nlegacy-named.sh' ]] ||
  fail "epoch --pending lists only migrations after epoch and without legacy markers" "$(cat "$test_tmp/epoch-pending.out")"
[[ ! -s $test_tmp/epoch-pending.err ]] ||
  fail "epoch --pending stays quiet on stderr for valid epoch" "$(cat "$test_tmp/epoch-pending.err")"

OMARCHY_MIGRATIONS_STATE_DIR="$epoch_state" TEST_CALLS="$epoch_calls" \
  run_migrate "$epoch_home" "$epoch_root" >"$test_tmp/epoch-run.out" 2>"$test_tmp/epoch-run.err"
[[ $(cat "$epoch_calls") == $'4000\nlegacy-named' ]] ||
  fail "epoch run executes only migrations after epoch and without legacy markers" "$(cat "$epoch_calls")"
[[ ! -e $epoch_state/1000.sh && ! -e $epoch_state/2000.sh ]] ||
  fail "epoch-skipped migrations do not require individual marker files"
[[ -f $epoch_state/4000.sh && -f $epoch_state/legacy-named.sh ]] ||
  fail "executed migrations record their marker files under OMARCHY_MIGRATIONS_STATE_DIR"
[[ ! -e $epoch_home/.local/state/omarchy/migrations ]] ||
  fail "OMARCHY_MIGRATIONS_STATE_DIR override does not touch default HOME state"
grep -q 'skipped 2 migration(s) at or before epoch 2000' "$test_tmp/epoch-run.err" ||
  fail "epoch run logs a clear summary of epoch-skipped migrations to stderr" "$(cat "$test_tmp/epoch-run.err")"

if OMARCHY_MIGRATIONS_STATE_DIR="$epoch_state" \
  run_migrate "$epoch_home" "$epoch_root" --pending >"$test_tmp/epoch-done.out" 2>"$test_tmp/epoch-done.err"; then
  fail "epoch --pending reports nothing pending once remaining migrations finish"
fi
[[ ! -s $test_tmp/epoch-done.out ]] || fail "epoch --pending stdout stays empty when nothing is pending"
pass "migration runner honors migrations.epoch alongside legacy marker files"

# Malformed epoch files are ignored with a stderr warning while keeping --pending stdout clean.
bad_epoch_root="$test_tmp/bad-epoch-omarchy"
bad_epoch_home="$test_tmp/bad-epoch-home"
bad_epoch_calls="$test_tmp/bad-epoch-calls"
mkdir -p "$bad_epoch_root/migrations" "$bad_epoch_home/.local/state/omarchy"
cat >"$bad_epoch_root/migrations/1000.sh" <<'SH'
echo ran-1000 >>"$TEST_CALLS"
SH

for bad_value in "not-a-number" "" "-500" $'1000\n2000'; do
  printf '%s' "$bad_value" >"$bad_epoch_home/.local/state/omarchy/migrations.epoch"
  run_migrate "$bad_epoch_home" "$bad_epoch_root" --pending >"$test_tmp/bad-pending.out" 2>"$test_tmp/bad-pending.err" ||
    fail "malformed epoch ($bad_value) falls back to treating migrations as pending"
  [[ $(cat "$test_tmp/bad-pending.out") == "1000.sh" ]] ||
    fail "malformed epoch keeps --pending stdout clean" "$(cat "$test_tmp/bad-pending.out")"
  grep -q 'invalid migration epoch' "$test_tmp/bad-pending.err" ||
    fail "malformed epoch logs a warning to stderr" "$(cat "$test_tmp/bad-pending.err")"
done

printf 'abc\n' >"$bad_epoch_home/.local/state/omarchy/migrations.epoch"
TEST_CALLS="$bad_epoch_calls" run_migrate "$bad_epoch_home" "$bad_epoch_root" >"$test_tmp/bad-run.out" 2>"$test_tmp/bad-run.err"
grep -Fxq 'ran-1000' "$bad_epoch_calls" || fail "malformed epoch does not skip unapplied migrations"
grep -q 'invalid migration epoch' "$test_tmp/bad-run.err" || fail "malformed epoch warns on stderr during run"
pass "migration runner safely ignores invalid or malformed migrations.epoch files"

# Machine-wide scope=system migrations record a system marker so subsequent
# (non-admin) users skip them in both --pending and execution.
sys_root="$test_tmp/sys-omarchy"
sys_state="$test_tmp/sys-state"
user1_home="$test_tmp/user1-home"
user2_home="$test_tmp/user2-home"
user1_calls="$test_tmp/user1-calls"
user2_calls="$test_tmp/user2-calls"
mkdir -p "$sys_root/migrations" "$user1_home" "$user2_home"

cat >"$sys_root/migrations/1000.sh" <<'SH'
# omarchy:scope=system
echo sys-1000 >>"$TEST_CALLS"
SH
cat >"$sys_root/migrations/2000.sh" <<'SH'
echo user-2000 >>"$TEST_CALLS"
SH
cat >"$sys_root/migrations/3000.sh" <<'SH'
echo user-3000 >>"$TEST_CALLS"
SH

# Even if a stray file exists in system state for a non-system migration, it must not be skipped.
mkdir -p "$sys_state"
touch "$sys_state/3000.sh"

OMARCHY_MIGRATIONS_SYSTEM_STATE_DIR="$sys_state" TEST_CALLS="$user1_calls" \
  run_migrate "$user1_home" "$sys_root" >"$test_tmp/sys-u1.out" 2>"$test_tmp/sys-u1.err"
[[ $(cat "$user1_calls") == $'sys-1000\nuser-2000\nuser-3000' ]] ||
  fail "first user runs all migrations including scope=system" "$(cat "$user1_calls")"
[[ -f $sys_state/1000.sh ]] || fail "scope=system migration records a system-wide marker"
[[ ! -e $sys_state/2000.sh ]] || fail "per-user migration does not record a system-wide marker"

OMARCHY_MIGRATIONS_SYSTEM_STATE_DIR="$sys_state" \
  run_migrate "$user2_home" "$sys_root" --pending >"$test_tmp/sys-u2-pending.out" 2>"$test_tmp/sys-u2-pending.err" ||
  fail "second user still sees per-user migrations as pending"
[[ $(cat "$test_tmp/sys-u2-pending.out") == $'2000.sh\n3000.sh' ]] ||
  fail "second user --pending omits already-applied scope=system migration only" "$(cat "$test_tmp/sys-u2-pending.out")"
[[ ! -e $user2_home/.local/state/omarchy/migrations/1000.sh ]] ||
  fail "--pending does not mutate user state when skipping scope=system migrations"

OMARCHY_MIGRATIONS_SYSTEM_STATE_DIR="$sys_state" TEST_CALLS="$user2_calls" \
  run_migrate "$user2_home" "$sys_root" >"$test_tmp/sys-u2.out" 2>"$test_tmp/sys-u2.err"
[[ $(cat "$user2_calls") == $'user-2000\nuser-3000' ]] ||
  fail "second user skips already-applied scope=system migration and runs per-user migrations" "$(cat "$user2_calls")"
[[ -f $user2_home/.local/state/omarchy/migrations/1000.sh ]] ||
  fail "second user records local marker when skipping an already-applied scope=system migration"
grep -q 'skipping 1000.sh: already applied system-wide' "$test_tmp/sys-u2.err" ||
  fail "system-scope skip logs a clear diagnostic to stderr" "$(cat "$test_tmp/sys-u2.err")"
pass "scope=system migrations record system markers and are skipped for subsequent users"

# A scope=system migration that defers (exit 75) or fails must not write a system marker.
sys_defer_root="$test_tmp/sys-defer-omarchy"
sys_defer_state="$test_tmp/sys-defer-state"
sys_defer_home="$test_tmp/sys-defer-home"
sys_defer_calls="$test_tmp/sys-defer-calls"
mkdir -p "$sys_defer_root/migrations" "$sys_defer_home"

cat >"$sys_defer_root/migrations/1000.sh" <<'SH'
# omarchy:scope=system
echo deferred-sys >>"$TEST_CALLS"
exit 75
SH
cat >"$sys_defer_root/migrations/2000.sh" <<'SH'
echo blocked-later >>"$TEST_CALLS"
SH

OMARCHY_MIGRATIONS_SYSTEM_STATE_DIR="$sys_defer_state" TEST_CALLS="$sys_defer_calls" \
  run_migrate "$sys_defer_home" "$sys_defer_root" >"$test_tmp/sys-defer.out" 2>"$test_tmp/sys-defer.err"
[[ ! -e $sys_defer_state/1000.sh ]] || fail "deferred scope=system migration does not record a system marker"
[[ ! -e $sys_defer_home/.local/state/omarchy/migrations/1000.sh ]] || fail "deferred scope=system migration does not record a user marker"
! grep -qx 'blocked-later' "$sys_defer_calls" || fail "deferred scope=system migration holds back later migrations"
grep -q 'migration 1000.sh deferred (exit 75)' "$test_tmp/sys-defer.err" ||
  fail "deferred migration logs structured diagnostic to stderr" "$(cat "$test_tmp/sys-defer.err")"
pass "deferred scope=system migration leaves system marker unwritten and holds back queue"
