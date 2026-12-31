#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

export OMARCHY_QUALCOMM_MODPROBE_DIR=$tmp/modprobe OMARCHY_QUALCOMM_SYSFS=$tmp/sys
block=$tmp/modprobe/qualcomm-adsp-nofw.conf
mkdir -p "$tmp/sys/class/block/sda/of_node"
printf 'qcom,glymur-dwc3-mp\0' >"$tmp/sys/class/block/sda/of_node/compatible"

omarchy-hw-aarch64-qualcomm() { return 0; }
omarchy-pkg-add() { :; }
qcom-firmware-extract() { :; }
findmnt() { echo "${root_device-/dev/root}"; return "$mount_status"; }
lsblk() { printf '%s\n' "$disks"; return "$disk_status"; }

check_root() {
  local mount_status=$1 disk_status=$2 disks=$3 expected=$4
  source "$ROOT/install/hardware/qualcomm/firmware.sh"
  if [[ $expected == "blocked" ]]; then
    grep -Fxq 'blacklist qcom_q6v5_pas' "$block" || fail "DSP guard missing for $5"
  else
    [[ ! -e $block ]] || fail "DSP guard left in place for $5"
  fi
}

check_root 0 1 'nvme0n1 nvme' blocked "partial lsblk"
check_root 0 0 'sdb usb' blocked USB-C
check_root 1 0 'nvme0n1 nvme' blocked "failed findmnt with output"
root_device="" check_root 0 0 'nvme0n1 nvme' blocked "empty findmnt"
check_root 0 0 '' blocked "empty lsblk"
check_root 0 0 'nvme0n1 nvme' clear NVMe
check_root 0 0 $'sda usb\nsdb usb' blocked "mixed USB controllers"
check_root 0 0 $'sdb usb\nsda usb' blocked "USB-C before USB-A"
check_root 0 0 'sda usb' clear USB-A
pass "Snapdragon setup keeps the DSP guard until it can rule out a USB-C root"
