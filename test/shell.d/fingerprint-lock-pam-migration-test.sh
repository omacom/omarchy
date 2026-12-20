#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
lock_pam="$test_tmp/omarchy-lock-fingerprint"
calls="$test_tmp/calls"

cat >"$stub_bin/fprintd-list" <<'SH'
#!/bin/bash
printf '%s\n' "${FPRINT_STATUS:?}"
SH
cat >"$stub_bin/omarchy-apply-lock" <<'SH'
#!/bin/bash
printf 'apply-lock\n' >>"${CALLS:?}"
: >"${LOCK_PAM:?}"
SH
# The migration looks for the packaged fprintd-list path. Point that check at
# the stub by rewriting the script into the fixture.
sed "s|/usr/bin/fprintd-list|$stub_bin/fprintd-list|g" "$ROOT/migrations/1797759741.sh" >"$test_tmp/migration.sh"
chmod +x "$stub_bin"/*

run_migration() {
  HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
    OMARCHY_LOCK_FINGERPRINT_PAM="$lock_pam" CALLS="$calls" LOCK_PAM="$lock_pam" \
    FPRINT_STATUS="$1" USER=tester \
    bash -euo pipefail "$test_tmp/migration.sh" >/dev/null
}

: >"$calls"
run_migration $'found 0 fingerprints'
[[ ! -e $lock_pam ]] || fail "the migration configured lock PAM with no enrolled finger"
[[ ! -s $calls ]] || fail "the migration ran apply-lock with no enrolled finger"
pass "the migration leaves lock PAM alone when no finger is enrolled"

run_migration $'Fingerprints for user tester:\n - #0: right-index-finger'
[[ -f $lock_pam ]] || fail "the migration did not configure lock PAM for an enrolled finger"
grep -qx 'apply-lock' "$calls" || fail "the migration did not run apply-lock for an enrolled finger"
pass "the migration configures lock PAM when a finger is already enrolled"

: >"$calls"
run_migration $'Fingerprints for user tester:\n - #0: right-index-finger'
[[ ! -s $calls ]] || fail "the migration reran apply-lock when lock PAM already existed"
pass "the migration leaves an existing lock PAM file alone"
