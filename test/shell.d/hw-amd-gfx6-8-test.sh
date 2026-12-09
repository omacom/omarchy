#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# One GPU in a fake sysfs: its PCI device ID and the driver bound to it.
gpu() {
  local devices="$test_tmp/devices" device="$test_tmp/devices/0000:03:00.0"
  rm -rf "$devices"
  mkdir -p "$device" "$test_tmp/drivers/$2"
  echo 0x1002 >"$device/vendor"
  echo "$1" >"$device/device"
  echo 0x030000 >"$device/class"
  ln -s "$test_tmp/drivers/$2" "$device/driver"
  OMARCHY_PCI_DEVICES_PATH="$devices" bash "$ROOT/bin/omarchy-hw-amd-gfx6-8"
}

gpu 0x67df amdgpu || fail "a Polaris 10 on amdgpu is GFX6-8"
gpu 0x6798 amdgpu || fail "a Tahiti on amdgpu is GFX6-8"
pass "GFX6-8 GPUs on amdgpu are found"

! gpu 0x66af amdgpu || fail "a Vega 20, inside the Southern Islands IDs' hundred, is not GFX6-8"
! gpu 0x687f amdgpu || fail "a Vega 10 is not GFX6-8"
! gpu 0x731f amdgpu || fail "a Navi 10, next to Fiji's IDs, is not GFX6-8"
pass "newer GPUs with nearby IDs are left alone"

! gpu 0x6798 radeon || fail "a Tahiti on radeon gets no modifiers from Mesa"
pass "GPUs on the radeon driver are left alone"
