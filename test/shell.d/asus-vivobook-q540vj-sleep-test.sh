#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

pci=$tmp/bus/pci
vmd=$tmp/devices/pci0000:00/0000:00:0e.0
direct=$tmp/devices/pci0000:00/0000:00:1d.0
mkdir -p "$tmp/bin" "$pci/devices" "$pci/drivers/vmd" "$direct"
cat >"$tmp/bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ $TEST_MODEL == "$1" ]]
SH
cat >"$tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
printf '%s\n' limine systemd-boot
SH
chmod +x "$tmp/bin"/*

add_pci_device() {
  local parent=$1 address=$2 class=$3 vendor=$4 product=$5
  local device=$parent/$address
  mkdir -p "$device"
  printf '%s\n' "$class" >"$device/class"
  printf '%s\n' "$vendor" >"$device/vendor"
  printf '%s\n' "$product" >"$device/device"
  ln -s "$device" "$pci/devices/$address"
}

apply_sleep_fix() {
  PATH="$tmp/bin:$ROOT/bin:$PATH" TEST_MODEL="$1" \
    OMARCHY_Q540VJ_PCI_DEVICES_DIR="$pci/devices" \
    OMARCHY_BOOT_LIMINE_DROPINS="$tmp/limine" OMARCHY_BOOT_CMDLINE_DIR="$tmp/cmdline" \
    bash -euo pipefail "$ROOT/install/hardware/asus/fix-asus-vivobook-q540vj-sleep.sh"
}

add_pci_device "$direct" 0000:01:00.0 0x010802 0x144d 0xa80d
apply_sleep_fix Q540VJ
[[ ! -e $tmp/cmdline && ! -e $tmp/limine ]] || fail "direct-wired NVMe must not get a quirk"
pass "Q540VJ without VMD-backed NVMe leaves the boot command line alone"

behind_vmd=$vmd/pci10000:e0/10000:e0:06.0
add_pci_device "$behind_vmd" 10000:e1:00.0 0x010802 0x1344 0x5411
add_pci_device "$behind_vmd" 10000:e1:00.1 0x010802 0x1c5c 0x174a
add_pci_device "$behind_vmd" 10000:e1:00.2 0x010802 0x1344 0x5411
add_pci_device "$behind_vmd" 10000:e1:00.3 0x020000 0x8086 0x10f6
ln -s "$pci/drivers/vmd" "$vmd/driver"

apply_sleep_fix "another model"
[[ ! -e $tmp/cmdline && ! -e $tmp/limine ]] || fail "other models must not get a quirk"
pass "other models with VMD-backed NVMe leave the boot command line alone"

apply_sleep_fix Q540VJ
expected=nvme.quirks=1344:5411:simple_suspend-1c5c:174a:simple_suspend
[[ $(<"$tmp/cmdline/nvme-simple-suspend.conf") == "$expected" ]] ||
  fail "systemd-boot must get one quirk entry per distinct VMD-backed NVMe ID"
[[ $(<"$tmp/limine/nvme-simple-suspend.conf") == "KERNEL_CMDLINE[default]+=\" $expected\"" ]] ||
  fail "Limine must get the same VMD-backed NVMe quirks"
pass "Q540VJ sets simple_suspend for each distinct VMD-backed NVMe ID on both boot loaders"
