#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/home/.config/hypr"
cat >"$test_tmp/bin/lspci" <<'SH'
#!/bin/bash
printf '%s\n' "Kernel driver in use: ${TEST_VIDEO_DRIVER:-vmwgfx}"
# Keep writing after the match so an early reader exit breaks the pipe.
printf '%131072s\n' ''
SH
chmod +x "$test_tmp/bin/lspci"

looknfeel="$test_tmp/home/.config/hypr/looknfeel.lua"
printf '%s\n' '-- User look and feel' >"$looknfeel"

run_fix() (
  export HOME="$test_tmp/home" PATH="$test_tmp/bin:$ROOT/bin:$PATH" OMARCHY_INSTALL="$ROOT/install"
  export TEST_VIDEO_DRIVER="${1:-vmwgfx}"

  run_logged() {
    if [[ $1 == "$OMARCHY_INSTALL/user/hardware/fix-vmware-cursor.sh" ]]; then
      source "$1"
    fi
  }
  source "$OMARCHY_INSTALL/user/all.sh"
)

run_fix >/dev/null
grep -F 'no_hardware_cursors = true' "$looknfeel" >/dev/null ||
  fail "user setup enables software cursors even with a long PCI listing"
pass "user setup enables software cursors even with a long PCI listing"

run_fix >/dev/null
(( $(grep -c 'no_hardware_cursors = true' "$looknfeel") == 1 )) || fail "vmware cursor setup is idempotent"
pass "vmware cursor setup is idempotent"

printf '%s\n' '-- User look and feel' >"$looknfeel"
run_fix i915 >/dev/null
if grep -q 'no_hardware_cursors' "$looknfeel"; then
  fail "vmware cursor setup ignores other video drivers"
fi
pass "vmware cursor setup ignores other video drivers"

chmod a-w "$looknfeel"
run_fix >/dev/null
[[ $(cat "$looknfeel") == "-- User look and feel" ]] || fail "read-only settings are untouched"
chmod u+w "$looknfeel"
pass "read-only settings do not block VMware setup"

printf '%s\n' '-- no_hardware_cursors = false' '--[[' '  no_hardware_cursors = false,' ']]' >"$looknfeel"
run_fix >/dev/null
grep -F 'no_hardware_cursors = true' "$looknfeel" >/dev/null ||
  fail "a comment mentioning the setting still gets a real assignment"
pass "vmware cursor setup ignores assignments in line and block comments"

for setting in 'hl.config({ cursor = { no_hardware_cursors = false } })' '  no_hardware_cursors = false,'; do
  printf '%s\n' "$setting" >"$looknfeel"
  run_fix >/dev/null
  [[ $(cat "$looknfeel") == "$setting" ]] || fail "an explicit cursor setting is preserved"
done
pass "one-line and multi-line explicit cursor settings are preserved"

# Existing installations reach the same idempotent repair through migrations.
printf '%s\n' '-- User look and feel' >"$looknfeel"
for attempt in 1 2; do
  HOME="$test_tmp/home" OMARCHY_PATH="$ROOT" PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
    bash -euo pipefail "$ROOT/migrations/1790350466.sh" >/dev/null
done
(( $(grep -c 'no_hardware_cursors = true' "$looknfeel") == 1 )) ||
  fail "migration enables software cursors exactly once"
pass "migration repairs existing VMware configurations idempotently"
