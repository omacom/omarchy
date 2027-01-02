#!/bin/bash

set -euo pipefail

# Migration 1796937001.sh selects the Omarchy icon theme through
# omarchy-theme-set-gnome, but on a managed desktop the icon-theme key can be
# locked in dconf, which makes the gsettings write fail. A migration that exits
# non-zero stays pending and holds back every later one, and a lock survives
# reboots, so the theme-set step must not fail the migration: the locked
# setting is left to its owner and the queue goes on.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# A scratch OMARCHY_PATH whose seed helper records that it ran; the migration
# under test is the real one from this checkout.
test_root="$test_tmp/omarchy"
stub_bin="$test_tmp/bin"
home="$test_tmp/home"
mkdir -p "$test_root/bin" "$stub_bin" "$home"

cat >"$test_root/bin/omarchy-icons-seed-theme" <<'SH'
#!/bin/bash
echo seed >>"$TEST_CALLS"
SH
chmod +x "$test_root/bin/omarchy-icons-seed-theme"

# $1 is the exit status omarchy-theme-set-gnome should return, standing in for
# gsettings failing on a locked icon-theme key.
make_stubs() {
  local gnome_status="$1"

  cat >"$stub_bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
echo pkg-drop >>"$TEST_CALLS"
SH
  cat >"$stub_bin/omarchy-theme-set-gnome" <<SH
#!/bin/bash
echo theme-set-gnome >>"\$TEST_CALLS"
exit $gnome_status
SH
  cat >"$stub_bin/omarchy-theme-set-qt" <<'SH'
#!/bin/bash
echo theme-set-qt >>"$TEST_CALLS"
SH
  chmod +x "$stub_bin"/*
}

# Runs the migration the way omarchy-migrate runs it: under bash -euo pipefail.
run_migration() {
  HOME="$home" \
  OMARCHY_PATH="$test_root" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  TEST_CALLS="$test_tmp/calls" \
    bash -euo pipefail "$ROOT/migrations/1796937001.sh"
}

# A locked icon-theme key fails the GNOME step; the migration still completes
# and the Qt step still runs, so the queue is not held back.
make_stubs 1
: >"$test_tmp/calls"
run_migration >"$test_tmp/out" 2>&1 || fail "migration survives a locked icon-theme key" "$(cat "$test_tmp/out")"
grep -Fxq seed "$test_tmp/calls" || fail "migration seeds the icon theme" "$(cat "$test_tmp/calls")"
grep -Fxq theme-set-gnome "$test_tmp/calls" || fail "migration still attempts the GNOME theme set" "$(cat "$test_tmp/calls")"
grep -Fxq theme-set-qt "$test_tmp/calls" || fail "migration reaches the Qt step after a failed GNOME step" "$(cat "$test_tmp/calls")"
pass "a locked icon-theme key does not hold the migration pending"

# With no lock, every step runs and the migration succeeds.
make_stubs 0
: >"$test_tmp/calls"
run_migration >"$test_tmp/out" 2>&1 || fail "migration succeeds when nothing is locked" "$(cat "$test_tmp/out")"
grep -Fxq theme-set-qt "$test_tmp/calls" || fail "migration runs every step when nothing is locked" "$(cat "$test_tmp/calls")"
pass "the migration succeeds when the GNOME step succeeds"
