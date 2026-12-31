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

# Rust-vs-Bash raw-byte parity tests for omarchy-migrate-core.
migrate_core_bin=""
for candidate in \
  "$ROOT/bin/omarchy-migrate-core" \
  "$ROOT/cmd/omarchy-migrate/build/omarchy-migrate-core" \
  "$ROOT/cmd/omarchy-migrate/target/release/omarchy-migrate-core"; do
  if [[ -x $candidate ]]; then
    migrate_core_bin="$candidate"
    break
  fi
done
if [[ -z $migrate_core_bin ]] && command -v cargo >/dev/null 2>&1; then
  mkdir -p "$ROOT/cmd/omarchy-migrate/build"
  if ! (cd "$ROOT/cmd/omarchy-migrate" && cargo build --release --locked --target-dir "$ROOT/cmd/omarchy-migrate/target") >"$test_tmp/cargo-build.log" 2>&1; then
    fail "cargo build failed for omarchy-migrate-core" "$(cat "$test_tmp/cargo-build.log")"
  fi
  if [[ ! -x $ROOT/cmd/omarchy-migrate/target/release/omarchy-migrate-core ]]; then
    fail "cargo build succeeded but omarchy-migrate-core binary was not produced" "$(cat "$test_tmp/cargo-build.log")"
  fi
  cp -f "$ROOT/cmd/omarchy-migrate/target/release/omarchy-migrate-core" \
    "$ROOT/cmd/omarchy-migrate/build/omarchy-migrate-core"
  migrate_core_bin="$ROOT/cmd/omarchy-migrate/build/omarchy-migrate-core"
fi

if [[ -z $migrate_core_bin ]]; then
  skip "omarchy-migrate-core not built and cargo unavailable; skipping Rust-vs-Bash parity tests"
else
  parity_dir="$test_tmp/parity"
  parity_root="$parity_dir/omarchy"
  parity_home="$parity_dir/home"
  parity_state="$parity_home/.local/state/omarchy/migrations"
  parity_core_dir="$parity_dir/core-bin"
  rust_invoked_log="$parity_dir/rust-invoked.log"
  mkdir -p "$parity_root/migrations" "$parity_state" "$parity_core_dir"
  cat >"$parity_core_dir/omarchy-migrate-core" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >>"$TEST_RUST_INVOKED"
exec "$TEST_RUST_CORE_BIN" "$@"
SH
  chmod +x "$parity_core_dir/omarchy-migrate-core"

  # Mixed fixture: pending, already-applied, dotfiles, non-.sh, dir.sh, symlinks, broken/dir markers.
  printf 'echo 100 >>"$TEST_CALLS"\n' >"$parity_root/migrations/100-alpha.sh"
  printf 'echo 200 >>"$TEST_CALLS"\n' >"$parity_root/migrations/200-applied.sh"
  printf 'echo 300 >>"$TEST_CALLS"\n' >"$parity_root/migrations/300-beta.sh"
  printf 'echo dot >>"$TEST_CALLS"\n' >"$parity_root/migrations/.050-hidden.sh"
  printf 'echo txt >>"$TEST_CALLS"\n' >"$parity_root/migrations/150-notes.txt"
  mkdir -p "$parity_root/migrations/250-dir.sh"
  printf 'echo sym >>"$TEST_CALLS"\n' >"$parity_dir/real-mig.sh"
  ln -s "$parity_dir/real-mig.sh" "$parity_root/migrations/350-symlink.sh"
  ln -s "$parity_dir/nonexistent.sh" "$parity_root/migrations/400-broken.sh"
  ln -s "$parity_root/migrations/250-dir.sh" "$parity_root/migrations/450-linkdir.sh"

  touch "$parity_state/200-applied.sh"
  mkdir -p "$parity_state/300-beta.sh"
  ln -s "$parity_dir/no-marker" "$parity_state/350-symlink.sh"

  compare_parity() {
    local expect_core="$1" label="$2" home="$3" root="$4"
    shift 4
    local rust_rc=0 bash_rc=0
    : >"$rust_invoked_log"
    HOME="$home" OMARCHY_PATH="$root" PATH="$parity_core_dir:$stub_bin:$ROOT/bin:$PATH" \
      TEST_CALLS="$parity_dir/rust-calls" TEST_DISMISSALS="$parity_dir/rust-dismissals" \
      TEST_RUST_CORE_BIN="$migrate_core_bin" TEST_RUST_INVOKED="$rust_invoked_log" \
      OMARCHY_MIGRATE_DISABLE_RUST=0 \
      "$ROOT/bin/omarchy-migrate" "$@" >"$parity_dir/rust.out" 2>"$parity_dir/rust.err" || rust_rc=$?
    if [[ $expect_core == "1" && ! -s $rust_invoked_log ]]; then
      fail "$label did not actually invoke omarchy-migrate-core with OMARCHY_MIGRATE_DISABLE_RUST=0"
    fi
    : >"$rust_invoked_log"
    HOME="$home" OMARCHY_PATH="$root" PATH="$parity_core_dir:$stub_bin:$ROOT/bin:$PATH" \
      TEST_CALLS="$parity_dir/bash-calls" TEST_DISMISSALS="$parity_dir/bash-dismissals" \
      TEST_RUST_CORE_BIN="$migrate_core_bin" TEST_RUST_INVOKED="$rust_invoked_log" \
      OMARCHY_MIGRATE_DISABLE_RUST=1 \
      "$ROOT/bin/omarchy-migrate" "$@" >"$parity_dir/bash.out" 2>"$parity_dir/bash.err" || bash_rc=$?
    if [[ -s $rust_invoked_log ]]; then
      fail "$label unexpectedly invoked omarchy-migrate-core with OMARCHY_MIGRATE_DISABLE_RUST=1"
    fi

    (( rust_rc == bash_rc )) || fail "$label exit code matches (rust=$rust_rc bash=$bash_rc)"
    cmp -s "$parity_dir/rust.out" "$parity_dir/bash.out" ||
      fail "$label stdout matches byte-for-byte" "$(diff -u "$parity_dir/bash.out" "$parity_dir/rust.out" || true)"
    cmp -s "$parity_dir/rust.err" "$parity_dir/bash.err" ||
      fail "$label stderr matches byte-for-byte" "$(diff -u "$parity_dir/bash.err" "$parity_dir/rust.err" || true)"
    pass "$label"
  }

  compare_parity 1 "Rust vs Bash --pending parity on mixed fixtures" "$parity_home" "$parity_root" --pending
  compare_parity 1 "Rust vs Bash --check parity on mixed fixtures" "$parity_home" "$parity_root" --check
  compare_parity 0 "Rust vs Bash --help parity" "$parity_home" "$parity_root" --help
  compare_parity 0 "Rust vs Bash unknown option parity" "$parity_home" "$parity_root" --bogus-flag

  # 0-pending fast-path parity (all migrations applied).
  zero_home="$parity_dir/zero-home"
  zero_state="$zero_home/.local/state/omarchy/migrations"
  mkdir -p "$zero_state"
  touch "$zero_state/100-alpha.sh" "$zero_state/200-applied.sh" \
    "$zero_state/300-beta.sh" "$zero_state/350-symlink.sh"
  : >"$parity_dir/rust-dismissals"
  : >"$parity_dir/bash-dismissals"
  compare_parity 1 "Rust vs Bash 0-pending --pending fast-path parity" "$zero_home" "$parity_root" --pending
  compare_parity 1 "Rust vs Bash 0-pending run fast-path parity" "$zero_home" "$parity_root"
  cmp -s "$parity_dir/rust-dismissals" "$parity_dir/bash-dismissals" ||
    fail "Rust vs Bash 0-pending run dismissal parity"
  pass "Rust vs Bash 0-pending run dismissal parity"

  # Missing migrations dir parity.
  missing_root="$parity_dir/missing-omarchy"
  mkdir -p "$missing_root"
  : >"$parity_dir/rust-dismissals"
  : >"$parity_dir/bash-dismissals"
  compare_parity 1 "Rust vs Bash missing migrations dir --pending parity" "$parity_dir/missing-home-1" "$missing_root" --pending
  compare_parity 1 "Rust vs Bash missing migrations dir run parity" "$parity_dir/missing-home-2" "$missing_root"
  cmp -s "$parity_dir/rust-dismissals" "$parity_dir/bash-dismissals" ||
    fail "Rust vs Bash missing migrations dir dismissal parity"
  pass "Rust vs Bash missing migrations dir dismissal parity"

  # Full run mode parity (fresh state for each).
  run_home_rust="$parity_dir/run-rust-home"
  run_home_bash="$parity_dir/run-bash-home"
  mkdir -p "$run_home_rust/.local/state/omarchy/migrations" "$run_home_bash/.local/state/omarchy/migrations"
  touch "$run_home_rust/.local/state/omarchy/migrations/200-applied.sh"
  touch "$run_home_bash/.local/state/omarchy/migrations/200-applied.sh"
  : >"$parity_dir/rust-calls"
  : >"$parity_dir/bash-calls"
  : >"$parity_dir/rust-dismissals"
  : >"$parity_dir/bash-dismissals"
  : >"$rust_invoked_log"
  HOME="$run_home_rust" OMARCHY_PATH="$parity_root" PATH="$parity_core_dir:$stub_bin:$ROOT/bin:$PATH" \
    TEST_CALLS="$parity_dir/rust-calls" TEST_DISMISSALS="$parity_dir/rust-dismissals" \
    TEST_RUST_CORE_BIN="$migrate_core_bin" TEST_RUST_INVOKED="$rust_invoked_log" \
    OMARCHY_MIGRATE_DISABLE_RUST=0 \
    "$ROOT/bin/omarchy-migrate" >"$parity_dir/run-rust.out" 2>"$parity_dir/run-rust.err"
  [[ -s $rust_invoked_log ]] || fail "Rust full run mode did not invoke omarchy-migrate-core"
  : >"$rust_invoked_log"
  HOME="$run_home_bash" OMARCHY_PATH="$parity_root" PATH="$parity_core_dir:$stub_bin:$ROOT/bin:$PATH" \
    TEST_CALLS="$parity_dir/bash-calls" TEST_DISMISSALS="$parity_dir/bash-dismissals" \
    TEST_RUST_CORE_BIN="$migrate_core_bin" TEST_RUST_INVOKED="$rust_invoked_log" \
    OMARCHY_MIGRATE_DISABLE_RUST=1 \
    "$ROOT/bin/omarchy-migrate" >"$parity_dir/run-bash.out" 2>"$parity_dir/run-bash.err"
  [[ ! -s $rust_invoked_log ]] || fail "Bash full run mode unexpectedly invoked omarchy-migrate-core"
  cmp -s "$parity_dir/run-rust.out" "$parity_dir/run-bash.out" ||
    fail "Rust vs Bash run stdout parity" "$(diff -u "$parity_dir/run-bash.out" "$parity_dir/run-rust.out" || true)"
  cmp -s "$parity_dir/run-rust.err" "$parity_dir/run-bash.err" ||
    fail "Rust vs Bash run stderr parity"
  cmp -s "$parity_dir/rust-calls" "$parity_dir/bash-calls" ||
    fail "Rust vs Bash run executed migrations parity"
  cmp -s "$parity_dir/rust-dismissals" "$parity_dir/bash-dismissals" ||
    fail "Rust vs Bash run notification dismissal parity"
  pass "Rust vs Bash full run mode parity"

  # Poison core check: OMARCHY_MIGRATE_DISABLE_RUST=0 invokes the core (exits 99),
  # while OMARCHY_MIGRATE_DISABLE_RUST=1 bypasses the broken core and falls back to Bash.
  decoy_root="$parity_dir/decoy-omarchy"
  mkdir -p "$decoy_root/bin" "$decoy_root/migrations"
  printf '#!/bin/bash\nexit 99\n' >"$decoy_root/bin/omarchy-migrate-core"
  chmod +x "$decoy_root/bin/omarchy-migrate-core"
  printf 'true\n' >"$decoy_root/migrations/100-only.sh"
  decoy_rc=0
  HOME="$parity_dir/decoy-home" OMARCHY_PATH="$decoy_root" \
    PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_MIGRATE_DISABLE_RUST=0 \
    "$ROOT/bin/omarchy-migrate" --pending >/dev/null 2>&1 || decoy_rc=$?
  (( decoy_rc == 99 )) ||
    fail "OMARCHY_MIGRATE_DISABLE_RUST=0 invokes omarchy-migrate-core (expected exit 99, got $decoy_rc)"
  pass "OMARCHY_MIGRATE_DISABLE_RUST=0 invokes omarchy-migrate-core"

  decoy_out=$(HOME="$parity_dir/decoy-home" OMARCHY_PATH="$decoy_root" \
    PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_MIGRATE_DISABLE_RUST=1 \
    "$ROOT/bin/omarchy-migrate" --pending)
  [[ $decoy_out == "100-only.sh" ]] ||
    fail "OMARCHY_MIGRATE_DISABLE_RUST=1 bypasses omarchy-migrate-core" "$decoy_out"
  pass "OMARCHY_MIGRATE_DISABLE_RUST=1 bypasses omarchy-migrate-core"
fi
