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

# Keep the Mica retry checks with the existing firmware tests.
test_tmp=$tmp
# Mica uses its own firmware-only leaf: no OEM provider resolution, board
# support package, UCM/topology or fingerprint install can be selected here.
# Package-manager/extractor calls are boundaries; the actual leaf runs.
(
  omarchy-hw-aarch64-googlebook() { return "${MICA_STATUS:-0}"; }
  omarchy-pkg-add() { printf 'packages %s\n' "$*" >>"$test_tmp/mica-calls"; }
  qcom-firmware-extract() {
    printf 'extract %s\n' "$*" >>"$test_tmp/mica-calls"
    if [[ $1 == --list-missing ]]; then
      [[ -z ${MISSING_FIRMWARE:-} ]] || printf '%s\n' "$MISSING_FIRMWARE"
      return "${LIST_STATUS:-0}"
    fi
    return "${EXTRACT_STATUS:-0}"
  }
  : >"$test_tmp/mica-calls"
  source "$ROOT/install/hardware/googlebook/firmware.sh"
  [[ $(head -n 2 "$test_tmp/mica-calls") == $'packages linux-firmware-qcom qcom-firmware-extract\nextract --install --no-rebuild' ]] ||
    fail "Mica installs firmware-only prerequisites and defers its single final board rebuild" "$(cat "$test_tmp/mica-calls")"
  : >"$test_tmp/mica-calls"
  MICA_STATUS=1 source "$ROOT/install/hardware/googlebook/firmware.sh"
  [[ ! -s $test_tmp/mica-calls ]] || fail "the Mica firmware leaf does nothing on other platforms"
  if EXTRACT_STATUS=1 source "$ROOT/install/hardware/googlebook/firmware.sh"; then
    fail "a Mica extraction failure must leave hardware setup incomplete"
  fi
  if MISSING_FIRMWARE=qcom/x1e80100/dell/mica/adsp.mbn source "$ROOT/install/hardware/googlebook/firmware.sh"; then
    fail "a zero-exit extraction with missing firmware must remain queued"
  fi
  if LIST_STATUS=1 source "$ROOT/install/hardware/googlebook/firmware.sh"; then
    fail "failure to determine missing firmware must remain queued"
  fi
  source "$ROOT/install/hardware/googlebook/firmware.sh" || fail "complete firmware can finish on retry"
) || exit 1
pass "Mica extracts firmware without a support/audio/fingerprint package and propagates failure"
