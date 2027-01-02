#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

check_rule() (
  local vendor=$1 pci_vendor=$2 device=$3 expected=$4 description=$5
  local dir
  dir=$(mktemp -d "$tmp_dir/XXXXXX")
  export PATH="$ROOT/bin:$PATH"
  export OMARCHY_PCI_DEVICES_PATH="$dir/pci"
  export OMARCHY_DMI_SYS_VENDOR_FILE="$dir/sys_vendor"
  export OMARCHY_UDEV_RULES_DIR="$dir/udev"

  mkdir -p "$dir/pci/0000:01:00.0"
  echo "$vendor" >"$dir/sys_vendor"
  echo "$pci_vendor" >"$dir/pci/0000:01:00.0/vendor"
  echo "$device" >"$dir/pci/0000:01:00.0/device"

  source "$ROOT/install/hardware/apple/fix-ssubx-ahci-ncq.sh" >/dev/null
  local rule="$dir/udev/60-omarchy-apple-ssubx-noncq.rules"
  if [[ $expected == "install" ]]; then
    cmp -s "$ROOT/default/udev/apple-ssubx-noncq.rules" "$rule" || fail "$description"
  else
    [[ ! -e $rule ]] || fail "$description"
  fi
  pass "$description"
)

check_rule "LENOVO" 0x144d 0xa801 skip "skips non-Apple machines with 144d:a801"
check_rule "Apple Inc." 0x8086 0x8c03 skip "skips Apple machines without 144d:a801"
check_rule "Apple Inc." 0x144d 0xa801 install "installs the SSUBX rule on Apple 144d:a801"
