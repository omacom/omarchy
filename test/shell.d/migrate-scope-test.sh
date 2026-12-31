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

# Setting XDG_STATE_HOME must not strand existing markers or split fresh-install
# baselines under $HOME/.local/state/omarchy/migrations.
xdg_root="$test_tmp/xdg-omarchy"
xdg_home="$test_tmp/xdg-home"
xdg_alt="$test_tmp/xdg-alt-state"
xdg_calls="$test_tmp/xdg-calls"
mkdir -p "$xdg_root/migrations" "$xdg_home/.local/state/omarchy/migrations" "$xdg_alt"

cat >"$xdg_root/migrations/1000.sh" <<'SH'
echo xdg-1000 >>"$TEST_CALLS"
SH
cat >"$xdg_root/migrations/2000.sh" <<'SH'
echo xdg-2000 >>"$TEST_CALLS"
SH
touch "$xdg_home/.local/state/omarchy/migrations/1000.sh"
printf '2000.sh\n' >"$xdg_home/.local/state/omarchy/migrations.baseline"

if XDG_STATE_HOME="$xdg_alt" TEST_CALLS="$xdg_calls" \
  run_migrate "$xdg_home" "$xdg_root" --pending >"$test_tmp/xdg-pending.out" 2>"$test_tmp/xdg-pending.err"; then
  fail "XDG_STATE_HOME must not hide existing markers or baseline under ~/.local/state/omarchy" "$(cat "$test_tmp/xdg-pending.out")"
fi
XDG_STATE_HOME="$xdg_alt" TEST_CALLS="$xdg_calls" \
  run_migrate "$xdg_home" "$xdg_root" >"$test_tmp/xdg-run.out" 2>"$test_tmp/xdg-run.err"
[[ ! -s $xdg_calls ]] || fail "XDG_STATE_HOME must not re-run migrations already recorded in ~/.local/state/omarchy" "$(cat "$xdg_calls")"
[[ ! -e $xdg_alt/omarchy ]] || fail "omarchy-migrate must not create state under XDG_STATE_HOME by default"
pass "migration runner keeps default state under ~/.local/state/omarchy even when XDG_STATE_HOME is set"

# Baseline manifest: exact filenames in migrations.baseline are treated as
# applied without individual marker files, legacy markers coexist, and
# later-shipped migrations with older timestamps (e.g. parallel branches /
# backports) are never hidden.
baseline_root="$test_tmp/baseline-omarchy"
baseline_home="$test_tmp/baseline-home"
baseline_state="$test_tmp/baseline-custom-state/migrations"
baseline_calls="$test_tmp/baseline-calls"
mkdir -p "$baseline_root/migrations" "$baseline_home" "$baseline_state"

for ts in 1000 1900 2000 3000 4000; do
  cat >"$baseline_root/migrations/$ts.sh" <<SH
echo $ts >>"\$TEST_CALLS"
SH
done
cat >"$baseline_root/migrations/legacy-named.sh" <<'SH'
echo legacy-named >>"$TEST_CALLS"
SH

# Baseline records 1000.sh and 2000.sh (and legacy-named.sh), simulating a fresh
# install before 1900.sh merged from a parallel branch.
printf '1000.sh\n2000.sh\nlegacy-named.sh\n' >"${baseline_state}.baseline"
touch "$baseline_state/3000.sh"

OMARCHY_MIGRATIONS_STATE_DIR="$baseline_state" TEST_CALLS="$baseline_calls" \
  run_migrate "$baseline_home" "$baseline_root" --pending >"$test_tmp/baseline-pending.out" 2>"$test_tmp/baseline-pending.err" ||
  fail "baseline --pending reports unrecorded migrations including older-timestamp backports"
[[ $(cat "$test_tmp/baseline-pending.out") == $'1900.sh\n4000.sh' ]] ||
  fail "baseline --pending lists backported 1900.sh and new 4000.sh without hiding older timestamps" "$(cat "$test_tmp/baseline-pending.out")"
[[ ! -s $test_tmp/baseline-pending.err ]] ||
  fail "baseline --pending stays quiet on stderr for valid baseline" "$(cat "$test_tmp/baseline-pending.err")"

OMARCHY_MIGRATIONS_STATE_DIR="$baseline_state" TEST_CALLS="$baseline_calls" \
  run_migrate "$baseline_home" "$baseline_root" >"$test_tmp/baseline-run.out" 2>"$test_tmp/baseline-run.err"
[[ $(cat "$baseline_calls") == $'1900\n4000' ]] ||
  fail "baseline run executes backported 1900.sh and new 4000.sh only" "$(cat "$baseline_calls")"
[[ ! -e $baseline_state/1000.sh && ! -e $baseline_state/2000.sh && ! -e $baseline_state/legacy-named.sh ]] ||
  fail "baseline-skipped migrations do not require individual marker files"
[[ -f $baseline_state/1900.sh && -f $baseline_state/4000.sh ]] ||
  fail "executed migrations record their marker files under OMARCHY_MIGRATIONS_STATE_DIR"
[[ ! -e $baseline_home/.local/state/omarchy/migrations ]] ||
  fail "OMARCHY_MIGRATIONS_STATE_DIR override does not touch default HOME state"
grep -q 'skipped 3 migration(s) recorded in baseline' "$test_tmp/baseline-run.err" ||
  fail "baseline run logs a clear summary of baseline-skipped migrations to stderr" "$(cat "$test_tmp/baseline-run.err")"

if OMARCHY_MIGRATIONS_STATE_DIR="$baseline_state" \
  run_migrate "$baseline_home" "$baseline_root" --pending >"$test_tmp/baseline-done.out" 2>"$test_tmp/baseline-done.err"; then
  fail "baseline --pending reports nothing pending once remaining migrations finish"
fi
[[ ! -s $test_tmp/baseline-done.out ]] || fail "baseline --pending stdout stays empty when nothing is pending"
pass "migration runner honors migrations.baseline alongside legacy markers without hiding older-timestamp backports"

# Invalid lines in migrations.baseline are ignored with a stderr warning while
# keeping valid entries effective and --pending stdout clean.
bad_baseline_root="$test_tmp/bad-baseline-omarchy"
bad_baseline_home="$test_tmp/bad-baseline-home"
bad_baseline_calls="$test_tmp/bad-baseline-calls"
mkdir -p "$bad_baseline_root/migrations" "$bad_baseline_home/.local/state/omarchy"
cat >"$bad_baseline_root/migrations/1000.sh" <<'SH'
echo ran-1000 >>"$TEST_CALLS"
SH
cat >"$bad_baseline_root/migrations/2000.sh" <<'SH'
echo ran-2000 >>"$TEST_CALLS"
SH

printf '# comment line\n\n../escape.sh\nnot-a-script\n2000.sh\n' \
  >"$bad_baseline_home/.local/state/omarchy/migrations.baseline"

run_migrate "$bad_baseline_home" "$bad_baseline_root" --pending >"$test_tmp/bad-pending.out" 2>"$test_tmp/bad-pending.err" ||
  fail "malformed baseline entries still report unapplied migrations as pending"
[[ $(cat "$test_tmp/bad-pending.out") == "1000.sh" ]] ||
  fail "malformed baseline keeps --pending stdout clean and honors valid entries" "$(cat "$test_tmp/bad-pending.out")"
grep -q 'ignored 2 invalid entry(ies) in migration baseline' "$test_tmp/bad-pending.err" ||
  fail "malformed baseline logs a warning to stderr" "$(cat "$test_tmp/bad-pending.err")"

TEST_CALLS="$bad_baseline_calls" run_migrate "$bad_baseline_home" "$bad_baseline_root" >"$test_tmp/bad-run.out" 2>"$test_tmp/bad-run.err"
[[ $(cat "$bad_baseline_calls") == "ran-1000" ]] || fail "malformed baseline runs unapplied migrations and skips valid baseline entries" "$(cat "$bad_baseline_calls")"
grep -q 'ignored 2 invalid entry(ies) in migration baseline' "$test_tmp/bad-run.err" || fail "malformed baseline warns on stderr during run"
pass "migration runner safely ignores invalid entries in migrations.baseline"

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
cat >"$sys_root/migrations/1500.sh" <<'SH'
echo "Apply system-wide setting"
# omarchy:scope=system
echo sys-1500 >>"$TEST_CALLS"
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
[[ $(cat "$user1_calls") == $'sys-1000\nsys-1500\nuser-2000\nuser-3000' ]] ||
  fail "first user runs all migrations including scope=system" "$(cat "$user1_calls")"
[[ -f $sys_state/1000.sh ]] || fail "scope=system migration records a system-wide marker"
[[ -f $sys_state/1500.sh ]] || fail "scope=system migration after leading echo records a system-wide marker"
[[ ! -e $sys_state/2000.sh ]] || fail "per-user migration does not record a system-wide marker"

OMARCHY_MIGRATIONS_SYSTEM_STATE_DIR="$sys_state" \
  run_migrate "$user2_home" "$sys_root" --pending >"$test_tmp/sys-u2-pending.out" 2>"$test_tmp/sys-u2-pending.err" ||
  fail "second user still sees per-user migrations as pending"
[[ $(cat "$test_tmp/sys-u2-pending.out") == $'2000.sh\n3000.sh' ]] ||
  fail "second user --pending omits already-applied scope=system migrations only" "$(cat "$test_tmp/sys-u2-pending.out")"
[[ ! -e $user2_home/.local/state/omarchy/migrations/1000.sh ]] ||
  fail "--pending does not mutate user state when skipping scope=system migrations"
[[ ! -e $user2_home/.local/state/omarchy/migrations/1500.sh ]] ||
  fail "--pending does not mutate user state when skipping scope=system migrations after leading echo"

OMARCHY_MIGRATIONS_SYSTEM_STATE_DIR="$sys_state" TEST_CALLS="$user2_calls" \
  run_migrate "$user2_home" "$sys_root" >"$test_tmp/sys-u2.out" 2>"$test_tmp/sys-u2.err"
[[ $(cat "$user2_calls") == $'user-2000\nuser-3000' ]] ||
  fail "second user skips already-applied scope=system migrations and runs per-user migrations" "$(cat "$user2_calls")"
[[ -f $user2_home/.local/state/omarchy/migrations/1000.sh ]] ||
  fail "second user records local marker when skipping an already-applied scope=system migration"
[[ -f $user2_home/.local/state/omarchy/migrations/1500.sh ]] ||
  fail "second user records local marker when skipping an already-applied scope=system migration after leading echo"
grep -q 'skipping 1000.sh: already applied system-wide' "$test_tmp/sys-u2.err" ||
  fail "system-scope skip logs a clear diagnostic to stderr" "$(cat "$test_tmp/sys-u2.err")"
grep -q 'skipping 1500.sh: already applied system-wide' "$test_tmp/sys-u2.err" ||
  fail "system-scope skip after leading echo logs a clear diagnostic to stderr" "$(cat "$test_tmp/sys-u2.err")"
pass "scope=system migrations (including after leading echo) record system markers and are skipped for subsequent users"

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
