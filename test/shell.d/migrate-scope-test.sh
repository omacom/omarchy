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
cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_SUDO_LOG"
[[ ${TEST_SUDO:-fail} == "create" ]] || exit 1
mkdir -p "${*: -1}"
SH
cat >"$stub_bin/omarchy-update-lock" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_LOCK_LOG"
[[ ${1:-} == "held" && ${TEST_UPDATE:-0} == "1" ]]
SH
chmod +x "$stub_bin"/*

default_machine_id="0123456789abcdef0123456789abcdef"
printf '%s\n' "$default_machine_id" >"$test_tmp/machine-id"
# Keep direct omarchy-migrate calls off the host's machine id and records.
export OMARCHY_MIGRATION_MACHINE_ID="$test_tmp/machine-id"
export OMARCHY_MIGRATION_RECORDS="$test_tmp/records"
export TEST_LOCK_LOG="$test_tmp/lock.log"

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
sudo_log="$test_tmp/sudo.log"
lock_log="$test_tmp/lock.log"
: >"$sudo_log"
: >"$lock_log"

# $1 is HOME, $2 is OMARCHY_PATH; the rest are omarchy-migrate's arguments.
run_migrate() {
  local home="$1" root="$2"
  shift 2
  HOME="$home" \
  OMARCHY_PATH="$root" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  OMARCHY_MIGRATION_RECORDS="${TEST_RECORDS:-$test_tmp/records}" \
  OMARCHY_MIGRATION_MACHINE_ID="${TEST_MACHINE_ID:-$test_tmp/machine-id}" \
  TEST_EXPECTED_OMARCHY_PATH="$root" \
  TEST_CALLS="${TEST_CALLS:-$calls}" \
  TEST_DISMISSALS="$dismissals" \
  TEST_SUDO_LOG="$sudo_log" \
  TEST_LOCK_LOG="$lock_log" \
  TEST_SUDO="${TEST_SUDO:-fail}" \
  TEST_UPDATE="${TEST_UPDATE:-0}" \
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

# sudo refuses an account outside wheel, which would leave the migration pending
# at every login, so its machine-wide steps are left to an administrator.
limited_root="$test_tmp/limited"
limited_home="$test_tmp/limited-home"
mkdir -p "$limited_root/migrations" "$limited_home" "$test_tmp/limited-bin"
ln -s "$ROOT/default" "$limited_root/default"
cat >"$limited_root/migrations/100-both.sh" <<'SH'
printf 'x\n' | sudo tee "$TEST_CALLS.machine" >/dev/null
echo own >>"$TEST_CALLS"
SH
echo 'sudo limine-entry-tool --tree | grep -q kernel' >"$limited_root/migrations/200-needs-output.sh"
cat >"$limited_root/migrations/300-exec.sh" <<'SH'
(exec sudo pacman -Syu)
echo after >>"$TEST_CALLS"
SH
cat >"$limited_root/migrations/400-package.sh" <<'SH'
omarchy-pkg-add omarchy-not-a-package
echo without-package >>"$TEST_CALLS"
SH
echo '[[ $(sudo cat /boot/x) == "absent" ]] || exit 75' >"$limited_root/migrations/500-waits.sh"
echo 'echo last >>"$TEST_CALLS"' >"$limited_root/migrations/600-last.sh"
printf '#!/bin/bash\necho people\n' >"$test_tmp/limited-bin/id"
printf '#!/bin/bash\necho wheel:x:998:owner\n' >"$test_tmp/limited-bin/getent"
chmod +x "$test_tmp/limited-bin/"*
PATH="$test_tmp/limited-bin:$sudo_bin:$stub_bin:$ROOT/bin:$PATH" TEST_SUDO_FAIL=1 TEST_SUDO_LOG="$sudo_log" \
  HOME="$limited_home" OMARCHY_PATH="$limited_root" TEST_CALLS="$test_tmp/limited-calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/limited.out" 2>&1 || fail "a standard user's migrations finish" "$(cat "$test_tmp/limited.out")"
[[ $(<"$test_tmp/limited-calls") == $'own\nafter\nlast' && ! -e $test_tmp/limited-calls.machine ]] ||
  fail "a standard user's migration runs its own part and leaves the machine's"
[[ -f $limited_home/.local/state/omarchy/migrations/200-needs-output.sh ]] || fail "a standard user's migration that needs what sudo prints doesn't hold up the rest"
[[ -f $limited_home/.local/state/omarchy/migrations/400-package.sh ]] || fail "a standard user's migration doesn't wait for a package that may never come"
pass "a standard user's migrations leave the machine-wide steps to an administrator"

# 1. Rerun exactly the migrations a root restore rolled back.
rollback_home="$test_tmp/rollback-home"
rollback_records="$test_tmp/rollback-records"
rollback_calls="$test_tmp/rollback-calls"
rollback_receipts="$rollback_home/.local/state/omarchy/migrations-receipts/$default_machine_id"
mkdir -p "$rollback_home" "$rollback_records"

TEST_CALLS="$rollback_calls" TEST_RECORDS="$rollback_records" \
  run_migrate "$rollback_home" "$test_root" >"$test_tmp/rollback-initial.out"
for name in 100-first.sh 200-second.sh; do
  [[ -f $rollback_records/$name ]] || fail "migration runner writes root record for $name"
  [[ -f $rollback_receipts/$name ]] || fail "migration runner writes receipt for $name"
done
! grep -q 'update\.migrationAgain' "$test_tmp/rollback-initial.out" ||
  fail "initial migration run does not announce a restore rerun"

rm "$rollback_records/200-second.sh"
if ! TEST_RECORDS="$rollback_records" run_migrate "$rollback_home" "$test_root" --pending >"$test_tmp/rollback-pending1.out"; then
  fail "migration runner reports a rolled-back migration as pending"
fi
[[ $(cat "$test_tmp/rollback-pending1.out") == "200-second.sh" ]] ||
  fail "migration runner lists only the rolled-back migration as pending" "$(cat "$test_tmp/rollback-pending1.out")"

: >"$lock_log"
rollback_snapshot=$(find "$rollback_home" "$rollback_records" -printf '%p %s %T@\n' | sort)
if ! TEST_RECORDS="$rollback_records" run_migrate "$rollback_home" "$test_root" --pending >"$test_tmp/rollback-pending2.out"; then
  fail "repeated --pending still reports the rolled-back migration"
fi
[[ $(cat "$test_tmp/rollback-pending2.out") == "200-second.sh" ]] ||
  fail "repeated --pending still lists only the rolled-back migration" "$(cat "$test_tmp/rollback-pending2.out")"
[[ ! -s $lock_log ]] || fail "--pending never queries omarchy-update-lock" "$(cat "$lock_log")"
[[ $(find "$rollback_home" "$rollback_records" -printf '%p %s %T@\n' | sort) == "$rollback_snapshot" ]] ||
  fail "--pending creates or modifies no files"

TEST_CALLS="$rollback_calls" TEST_RECORDS="$rollback_records" \
  run_migrate "$rollback_home" "$test_root" >"$test_tmp/rollback-rerun.out"
[[ $(cat "$rollback_calls") == $'first\nsecond\nsecond' ]] ||
  fail "migration runner reruns only the rolled-back migration" "$(cat "$rollback_calls")"
(( $(grep -o 'update\.migrationAgain' "$test_tmp/rollback-rerun.out" | wc -l) == 1 )) ||
  fail "migration runner announces a rolled-back rerun once" "$(cat "$test_tmp/rollback-rerun.out")"
[[ -f $rollback_records/200-second.sh ]] || fail "rerun recreates the missing root record"
if TEST_RECORDS="$rollback_records" run_migrate "$rollback_home" "$test_root" --pending >"$test_tmp/rollback-after.out"; then
  fail "no migration stays pending after rerun" "$(cat "$test_tmp/rollback-after.out")"
fi

rm "$rollback_home/.local/state/omarchy/migrations/100-first.sh" "$rollback_records/100-first.sh"
TEST_CALLS="$rollback_calls" TEST_RECORDS="$rollback_records" \
  run_migrate "$rollback_home" "$test_root" >"$test_tmp/rollback-unmarked.out"
grep -q 'update\.migration' "$test_tmp/rollback-unmarked.out" ||
  fail "unmarked rolled-back migration uses the normal announcement" "$(cat "$test_tmp/rollback-unmarked.out")"
! grep -q 'update\.migrationAgain' "$test_tmp/rollback-unmarked.out" ||
  fail "unmarked rolled-back migration is not announced as a restore rerun" "$(cat "$test_tmp/rollback-unmarked.out")"
[[ $(cat "$rollback_calls") == $'first\nsecond\nsecond\nfirst' ]] ||
  fail "unmarked rolled-back migration runs once" "$(cat "$rollback_calls")"
pass "migration runner reruns exactly the migrations a root restore rolled back"

# 2. Trust markers that have no receipt.
noreceipt_home="$test_tmp/noreceipt-home"
noreceipt_records="$test_tmp/noreceipt-records"
noreceipt_calls="$test_tmp/noreceipt-calls"
mkdir -p "$noreceipt_home/.local/state/omarchy/migrations" "$noreceipt_records"
touch "$noreceipt_home/.local/state/omarchy/migrations/100-first.sh" \
  "$noreceipt_home/.local/state/omarchy/migrations/200-second.sh"

if TEST_RECORDS="$noreceipt_records" run_migrate "$noreceipt_home" "$test_root" --pending >"$test_tmp/noreceipt-pending.out"; then
  fail "markers without receipts are not pending" "$(cat "$test_tmp/noreceipt-pending.out")"
fi
[[ ! -s $test_tmp/noreceipt-pending.out ]] ||
  fail "--pending prints nothing for markers without receipts" "$(cat "$test_tmp/noreceipt-pending.out")"
TEST_CALLS="$noreceipt_calls" TEST_RECORDS="$noreceipt_records" \
  run_migrate "$noreceipt_home" "$test_root" >"$test_tmp/noreceipt-run.out"
[[ ! -e $noreceipt_calls ]] || fail "markers without receipts do not rerun" "$(cat "$noreceipt_calls")"
pass "migration runner trusts markers that have no receipt"

# 3. Ignore receipts written on another machine.
other_machine_home="$test_tmp/other-machine-home"
other_machine_records="$test_tmp/other-machine-records"
other_machine_calls="$test_tmp/other-machine-calls"
other_machine_id="$test_tmp/other-machine-id"
mkdir -p "$other_machine_home" "$other_machine_records"
printf 'fedcba9876543210fedcba9876543210\n' >"$other_machine_id"

TEST_CALLS="$other_machine_calls" TEST_RECORDS="$other_machine_records" \
  run_migrate "$other_machine_home" "$test_root" >"$test_tmp/other-machine-run.out"
rm -rf "$other_machine_records"

if TEST_RECORDS="$other_machine_records" TEST_MACHINE_ID="$other_machine_id" \
  run_migrate "$other_machine_home" "$test_root" --pending >"$test_tmp/other-machine-pending.out"; then
  fail "receipts from another machine do not trigger pending" "$(cat "$test_tmp/other-machine-pending.out")"
fi
if ! TEST_RECORDS="$other_machine_records" \
  run_migrate "$other_machine_home" "$test_root" --pending >"$test_tmp/same-machine-pending.out"; then
  fail "receipts from the same machine trigger pending when records are gone"
fi
[[ $(cat "$test_tmp/same-machine-pending.out") == $'100-first.sh\n200-second.sh' ]] ||
  fail "same machine lists both receipted migrations as pending" "$(cat "$test_tmp/same-machine-pending.out")"
pass "migration runner ignores receipts written on another machine"

# 4. Ask sudo for the records directory only inside an update.
sudo_outside_home="$test_tmp/sudo-outside-home"
sudo_outside_records="$test_tmp/sudo-outside-records"
sudo_outside_calls="$test_tmp/sudo-outside-calls"
mkdir -p "$sudo_outside_home"
: >"$sudo_log"

TEST_CALLS="$sudo_outside_calls" TEST_RECORDS="$sudo_outside_records" TEST_SUDO=create \
  run_migrate "$sudo_outside_home" "$test_root" >"$test_tmp/sudo-outside.out"
[[ ! -s $sudo_log ]] || fail "runner does not call sudo outside an update" "$(cat "$sudo_log")"
[[ ! -e $sudo_outside_records ]] || fail "records directory is not created outside an update"
[[ -f $sudo_outside_home/.local/state/omarchy/migrations/100-first.sh &&
  -f $sudo_outside_home/.local/state/omarchy/migrations/200-second.sh ]] ||
  fail "markers are still written outside an update"
[[ ! -e $sudo_outside_home/.local/state/omarchy/migrations-receipts ]] ||
  fail "receipts directory is not created when records cannot be written outside an update"

sudo_inside_home="$test_tmp/sudo-inside-home"
sudo_inside_records="$test_tmp/sudo-inside-records"
sudo_inside_calls="$test_tmp/sudo-inside-calls"
sudo_inside_receipts="$sudo_inside_home/.local/state/omarchy/migrations-receipts/$default_machine_id"
mkdir -p "$sudo_inside_home"

TEST_CALLS="$sudo_inside_calls" TEST_RECORDS="$sudo_inside_records" TEST_SUDO=create TEST_UPDATE=1 \
  run_migrate "$sudo_inside_home" "$test_root" >"$test_tmp/sudo-inside.out"
[[ $(cat "$sudo_log") == "-n install -d -m 755 -o $UID $sudo_inside_records" ]] ||
  fail "runner calls sudo -n install once for the records directory inside an update" "$(cat "$sudo_log")"
for name in 100-first.sh 200-second.sh; do
  [[ -f $sudo_inside_records/$name ]] || fail "root record written for $name inside an update"
  [[ -f $sudo_inside_receipts/$name ]] || fail "receipt written for $name inside an update"
done
pass "migration runner asks sudo for the records directory only inside an update"

# 5. Fall back to plain markers when recording fails.
fallback_home="$test_tmp/fallback-home"
fallback_records="$test_tmp/fallback-records"
fallback_calls="$test_tmp/fallback-calls"
fallback_receipts="$fallback_home/.local/state/omarchy/migrations-receipts/$default_machine_id"
mkdir -p "$fallback_home" "$fallback_records"

TEST_CALLS="$fallback_calls" TEST_RECORDS="$fallback_records" \
  run_migrate "$fallback_home" "$test_root" >"$test_tmp/fallback-initial.out"
rm -rf "$fallback_records"

TEST_CALLS="$fallback_calls" TEST_RECORDS="$fallback_records" TEST_UPDATE=1 \
  run_migrate "$fallback_home" "$test_root" >"$test_tmp/fallback-rerun.out"
[[ $(cat "$fallback_calls") == $'first\nsecond\nfirst\nsecond' ]] ||
  fail "fallback rerun executes both rolled-back migrations" "$(cat "$fallback_calls")"
[[ ! -e $fallback_receipts/100-first.sh && ! -e $fallback_receipts/200-second.sh ]] ||
  fail "fallback removes stale receipts when recording fails"
[[ ! -e $fallback_records ]] || fail "records directory stays absent when sudo fails"
if TEST_RECORDS="$fallback_records" run_migrate "$fallback_home" "$test_root" --pending >"$test_tmp/fallback-pending.out"; then
  fail "fallback leaves nothing pending after clearing stale receipts" "$(cat "$test_tmp/fallback-pending.out")"
fi
pass "migration runner falls back to plain markers when it cannot record"
