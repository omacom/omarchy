#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

rule="$ROOT/default/udev/framework16-qmk-hid.rules"
grep -q 'idProduct}=="0012|0013|0014|0018|0019|0030"' "$rule" ||
  fail "the Framework 16 udev rule covers the ISO keyboard module" "$(cat "$rule")"
pass "the Framework 16 udev rule covers the ISO keyboard module"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

dest="$test_tmp/50-framework16-qmk-hid.rules"
stock='SUBSYSTEM=="hidraw", ATTRS{idVendor}=="32ac", ATTRS{idProduct}=="0012", MODE="0660", TAG+="uaccess"'
printf '%s\n' "$stock" >"$dest"

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"
cat >"$fake_bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
cat >"$fake_bin/udevadm" <<'SH'
#!/bin/bash
printf 'udevadm %s\n' "$*" >>"$TEST_LOG"
SH
chmod +x "$fake_bin"/*

TEST_LOG="$test_tmp/calls.log" \
PATH="$fake_bin:$PATH" \
OMARCHY_PATH="$ROOT" \
OMARCHY_FRAMEWORK16_UDEV_RULES="$dest" \
  bash -euo pipefail "$ROOT/migrations/1797756473.sh" >/dev/null

cmp -s "$rule" "$dest" || fail "the migration replaces the stock Framework 16 udev rule" "$(cat "$dest")"
grep -q 'udevadm control --reload-rules' "$test_tmp/calls.log" ||
  fail "the migration reloads udev after replacing the rule" "$(cat "$test_tmp/calls.log")"
pass "the migration replaces the stock Framework 16 udev rule"

printf '%s\n' 'SUBSYSTEM=="hidraw", ATTRS{idVendor}=="32ac", ATTRS{idProduct}=="00ff", MODE="0660", TAG+="uaccess"' >"$dest"
TEST_LOG="$test_tmp/calls.log" \
PATH="$fake_bin:$PATH" \
OMARCHY_PATH="$ROOT" \
OMARCHY_FRAMEWORK16_UDEV_RULES="$dest" \
  bash -euo pipefail "$ROOT/migrations/1797756473.sh" >/dev/null
grep -q '00ff' "$dest" || fail "the migration leaves a custom Framework 16 udev rule alone" "$(cat "$dest")"
pass "the migration leaves a custom Framework 16 udev rule alone"
