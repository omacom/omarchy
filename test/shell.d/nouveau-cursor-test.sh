#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home_dir="$test_tmp/home"
mkdir -p "$home_dir/.config/hypr"
looknfeel="$home_dir/.config/hypr/looknfeel.lua"
nvidia_conf="$test_tmp/nvidia.conf"
driver_dir="$test_tmp/nouveau"

reset_state() {
  rm -rf "$driver_dir" "$nvidia_conf"
  printf '%s\n' '-- User look and feel' >"$looknfeel"
}

run_fix() {
  HOME="$home_dir" \
    OMARCHY_NVIDIA_MODPROBE_CONFIG="$nvidia_conf" \
    OMARCHY_NOUVEAU_DRIVER_PATH="$driver_dir" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/user/hardware/fix-nouveau-cursor.sh"
}

# 1. Missing nouveau driver path leaves looknfeel.lua untouched.
reset_state
run_fix >/dev/null
if grep -q 'no_hardware_cursors' "$looknfeel"; then
  fail "nouveau cursor setup skips when nouveau sysfs directory is absent" "$(cat "$looknfeel")"
fi
pass "nouveau cursor setup skips when nouveau sysfs directory is absent"

# 2. Render-only hybrid NVIDIA device (no display connectors) must not force software cursors.
reset_state
mkdir -p "$driver_dir/0000:01:00.0/drm/card1" "$driver_dir/0000:01:00.0/drm/renderD128"
printf '0x10de\n' >"$driver_dir/0000:01:00.0/vendor"
run_fix >/dev/null
if grep -q 'no_hardware_cursors' "$looknfeel"; then
  fail "nouveau cursor setup ignores render-only GPUs without display connectors" "$(cat "$looknfeel")"
fi
pass "nouveau cursor setup ignores render-only GPUs without display connectors"

# 3. Writeback connectors and non-directory matches do not count as physical display connectors.
reset_state
mkdir -p "$driver_dir/0000:01:00.0/drm/card1/card1-Writeback-1"
: >"$driver_dir/0000:01:00.0/drm/card1/card1-DP-1"
run_fix >/dev/null
if grep -q 'no_hardware_cursors' "$looknfeel"; then
  fail "nouveau cursor setup ignores writeback and non-directory connectors" "$(cat "$looknfeel")"
fi
pass "nouveau cursor setup ignores writeback and non-directory connectors"

# 4. A nouveau GPU driving a display connector enables software cursors once (idempotently).
reset_state
mkdir -p "$driver_dir/0000:01:00.0/drm/card1/card1-DP-1"
printf '0x10de\n' >"$driver_dir/0000:01:00.0/vendor"
run_fix >/dev/null
grep -qF 'no_hardware_cursors = true' "$looknfeel" ||
  fail "nouveau cursor setup enables software cursors when nouveau owns a display connector" "$(cat "$looknfeel")"
pass "nouveau cursor setup enables software cursors when nouveau owns a display connector"

run_fix >/dev/null
(( $(grep -c 'no_hardware_cursors = true' "$looknfeel") == 1 )) ||
  fail "nouveau cursor setup is idempotent" "$(cat "$looknfeel")"
pass "nouveau cursor setup is idempotent"

# 5. Multi-device setup where only a second card owns connectors still applies the fix.
reset_state
mkdir -p "$driver_dir/0000:01:00.0/drm/card1" "$driver_dir/0000:02:00.0/drm/card2/card2-HDMI-A-1"
run_fix >/dev/null
grep -qF 'no_hardware_cursors = true' "$looknfeel" ||
  fail "nouveau cursor setup checks all nouveau cards for display connectors" "$(cat "$looknfeel")"
pass "nouveau cursor setup checks all nouveau cards for display connectors"

# 6. Configured proprietary nvidia.conf skips the workaround even when connectors exist.
reset_state
mkdir -p "$driver_dir/0000:01:00.0/drm/card1/card1-DP-1"
: >"$nvidia_conf"
run_fix >/dev/null
if grep -q 'no_hardware_cursors' "$looknfeel"; then
  fail "nouveau cursor setup skips when nvidia modprobe config exists" "$(cat "$looknfeel")"
fi
pass "nouveau cursor setup skips when nvidia modprobe config exists"

# 7. Missing looknfeel.lua does not fail or create a new file.
reset_state
rm -f "$looknfeel"
mkdir -p "$driver_dir/0000:01:00.0/drm/card1/card1-DP-1"
run_fix >/dev/null
[[ ! -e $looknfeel ]] || fail "nouveau cursor setup does not create a missing looknfeel.lua"
pass "nouveau cursor setup does not create a missing looknfeel.lua"

# 8. Sourcing the script restores the caller's nullglob setting.
shopt -u nullglob
HOME="$home_dir" \
  OMARCHY_NVIDIA_MODPROBE_CONFIG="$nvidia_conf" \
  OMARCHY_NOUVEAU_DRIVER_PATH="$driver_dir" \
  source "$ROOT/install/user/hardware/fix-nouveau-cursor.sh"
if shopt -q nullglob; then
  fail "nouveau cursor setup must not leak nullglob into sourcing shells"
fi
pass "nouveau cursor setup restores caller nullglob option"
