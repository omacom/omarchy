#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${TEST_IS_QUALCOMM:-1} == 1 ]]
SH
cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_UDEVADM_LOG"
SH
cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == 1 ]]
SH
chmod +x "$mock_bin"/*

sysfs="$test_tmp/sysfs"
mkdir -p \
  "$sysfs/pci/devices/0004:00:00.0" \
  "$sysfs/pci/devices/0004:01:00.0" \
  "$sysfs/pci/devices/0006:01:00.0" \
  "$sysfs/wakeup/wakeup20/device" \
  "$sysfs/wakeup/wakeup21/device" \
  "$sysfs/wakeup/wakeup4/device"

# PCIe root port (Qualcomm bridge, not wireless endpoint)
printf '0x17cb\n' >"$sysfs/pci/devices/0004:00:00.0/vendor"
printf '0x060400\n' >"$sysfs/pci/devices/0004:00:00.0/class"
# Qualcomm Wi-Fi endpoint
printf '0x17cb\n' >"$sysfs/pci/devices/0004:01:00.0/vendor"
printf '0x028000\n' >"$sysfs/pci/devices/0004:01:00.0/class"
# NVMe SSD
printf '0x1f99\n' >"$sysfs/pci/devices/0006:01:00.0/vendor"
printf '0x010802\n' >"$sysfs/pci/devices/0006:01:00.0/class"

# CDSP GLINK edge (must not be triggered)
printf 'cdsp\n' >"$sysfs/wakeup/wakeup20/device/rpmsg_name"
# ADSP GLINK edge (must be triggered)
printf 'lpass\n' >"$sysfs/wakeup/wakeup21/device/rpmsg_name"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

# 1. Non-Qualcomm platform skips rules and udevadm.
non_qcom_udev="$test_tmp/non-qcom-udev"
non_qcom_log="$test_tmp/non-qcom-udevadm.log"
: >"$non_qcom_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IS_QUALCOMM=0 TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$non_qcom_log" \
  OMARCHY_QUALCOMM_SLEEP_UDEV_RULES_DIR="$non_qcom_udev" \
  OMARCHY_QUALCOMM_SLEEP_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_QUALCOMM_SLEEP_PCI_DEVICES_DIR="$sysfs/pci/devices" \
  OMARCHY_QUALCOMM_SLEEP_WAKEUP_CLASS_DIR="$sysfs/wakeup" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/qualcomm/sleep-wakeups.sh"
[[ ! -e $non_qcom_udev/90-omarchy-qualcomm-sleep-wakeups.rules ]] || fail "non-Qualcomm platform must skip rules"
[[ ! -s $non_qcom_log ]] || fail "non-Qualcomm platform must not call udevadm"
pass "non-Qualcomm platform skips rules and udevadm"

# 2. Install chroot writes rules without calling udevadm.
chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IS_QUALCOMM=1 TEST_IN_CHROOT=1 TEST_UDEVADM_LOG="$chroot_log" \
  OMARCHY_QUALCOMM_SLEEP_UDEV_RULES_DIR="$chroot_udev" \
  OMARCHY_QUALCOMM_SLEEP_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_QUALCOMM_SLEEP_PCI_DEVICES_DIR="$sysfs/pci/devices" \
  OMARCHY_QUALCOMM_SLEEP_WAKEUP_CLASS_DIR="$sysfs/wakeup" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/qualcomm/sleep-wakeups.sh"
[[ -f $chroot_udev/90-omarchy-qualcomm-sleep-wakeups.rules ]] || fail "chroot install must write udev rules"
[[ ! -s $chroot_log ]] || fail "chroot install must skip live udevadm calls" "$(cat "$chroot_log")"
pass "chroot install writes rules without calling udevadm"

# 3. Live run reloads udev and triggers only Qualcomm Wi-Fi endpoints and ADSP lpass wakeup.
live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IS_QUALCOMM=1 TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$live_log" \
  OMARCHY_QUALCOMM_SLEEP_UDEV_RULES_DIR="$live_udev" \
  OMARCHY_QUALCOMM_SLEEP_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_QUALCOMM_SLEEP_PCI_DEVICES_DIR="$sysfs/pci/devices" \
  OMARCHY_QUALCOMM_SLEEP_WAKEUP_CLASS_DIR="$sysfs/wakeup" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/qualcomm/sleep-wakeups.sh"
grep -qxF "control --reload" "$live_log" || fail "live run must reload udev" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=0004:01:00.0 --subsystem-match=pci" "$live_log" ||
  fail "live run must trigger Qualcomm Wi-Fi endpoint" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=wakeup21 --subsystem-match=wakeup" "$live_log" ||
  fail "live run must trigger ADSP lpass wakeup device" "$(cat "$live_log")"
! grep -qE "0004:00:00\.0|0006:01:00\.0|wakeup20|wakeup4" "$live_log" ||
  fail "live run must not trigger bridges, NVMe, CDSP, or non-rpmsg wakeups" "$(cat "$live_log")"
pass "live run reloads udev and triggers only Qualcomm Wi-Fi endpoints and ADSP lpass wakeup"
