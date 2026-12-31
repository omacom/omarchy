#!/bin/bash

set -euo pipefail

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
SCRIPT="$ROOT/install/hardware/apple/fix-ssubx-ahci-ncq.sh"
RULE_SRC="$ROOT/default/udev/apple-ssubx-noncq.rules"

TMPDIR_TEST=$(mktemp -d)
trap 'rm -rf "$TMPDIR_TEST"' EXIT

fail() {
  printf 'not ok - %s\n' "$1" >&2
  exit 1
}

pass() {
  printf 'ok - %s\n' "$1"
}

make_pci_dev() {
  local dir="$1" vendor="$2" device="$3"
  mkdir -p "$dir"
  printf '%s\n' "$vendor" >"$dir/vendor"
  printf '%s\n' "$device" >"$dir/device"
}

# 1. Non-Apple machine with 144d:a801 (e.g. retail Samsung SM951 AHCI) -> skip
mkdir -p "$TMPDIR_TEST/case1/pci" "$TMPDIR_TEST/case1/udev"
printf 'LENOVO\n' >"$TMPDIR_TEST/case1/sys_vendor"
make_pci_dev "$TMPDIR_TEST/case1/pci/0000:01:00.0" "0x144d" "0xa801"
PATH="$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_PCI_DEVICES_PATH="$TMPDIR_TEST/case1/pci" \
  OMARCHY_DMI_SYS_VENDOR_FILE="$TMPDIR_TEST/case1/sys_vendor" \
  OMARCHY_UDEV_RULES_DIR="$TMPDIR_TEST/case1/udev" \
  bash -c 'source "$1"' _ "$SCRIPT"
[[ ! -e $TMPDIR_TEST/case1/udev/60-omarchy-apple-ssubx-noncq.rules ]] ||
  fail "skips non-Apple machines with 144d:a801"
pass "skips non-Apple machines with 144d:a801"

# 2. Apple machine without 144d:a801 -> skip (real omarchy-hw-pci rejects other PCI IDs)
mkdir -p "$TMPDIR_TEST/case2/pci" "$TMPDIR_TEST/case2/udev"
printf 'Apple Inc.\n' >"$TMPDIR_TEST/case2/sys_vendor"
make_pci_dev "$TMPDIR_TEST/case2/pci/0000:00:1f.2" "0x8086" "0x8c03"
PATH="$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_PCI_DEVICES_PATH="$TMPDIR_TEST/case2/pci" \
  OMARCHY_DMI_SYS_VENDOR_FILE="$TMPDIR_TEST/case2/sys_vendor" \
  OMARCHY_UDEV_RULES_DIR="$TMPDIR_TEST/case2/udev" \
  bash -c 'source "$1"' _ "$SCRIPT"
[[ ! -e $TMPDIR_TEST/case2/udev/60-omarchy-apple-ssubx-noncq.rules ]] ||
  fail "skips Apple machines without 144d:a801"
pass "skips Apple machines without 144d:a801"

# 3. Apple machine with 144d:a801 -> installs per-device udev rule
mkdir -p "$TMPDIR_TEST/case3/pci" "$TMPDIR_TEST/case3/udev"
printf 'Apple Inc.\n' >"$TMPDIR_TEST/case3/sys_vendor"
make_pci_dev "$TMPDIR_TEST/case3/pci/0000:01:00.0" "0x144d" "0xa801"
PATH="$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_PCI_DEVICES_PATH="$TMPDIR_TEST/case3/pci" \
  OMARCHY_DMI_SYS_VENDOR_FILE="$TMPDIR_TEST/case3/sys_vendor" \
  OMARCHY_UDEV_RULES_DIR="$TMPDIR_TEST/case3/udev" \
  bash -c 'source "$1"' _ "$SCRIPT" >/dev/null
cmp -s "$RULE_SRC" "$TMPDIR_TEST/case3/udev/60-omarchy-apple-ssubx-noncq.rules" ||
  fail "installs 60-omarchy-apple-ssubx-noncq.rules on Apple 144d:a801"
pass "installs 60-omarchy-apple-ssubx-noncq.rules on Apple 144d:a801"
