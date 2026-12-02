#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/pacman" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-Q" && ${2:-} == "linux-omarchy" ]]; then
  if [[ -n ${TEST_KERNEL_PKG_VER:-} ]]; then
    printf 'linux-omarchy %s\n' "$TEST_KERNEL_PKG_VER"
    exit 0
  fi
  exit 1
fi
exit 1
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
mkdir -p "$sysfs/bus/pci/devices/0004:00:00.0/power" \
  "$sysfs/bus/pci/devices/0004:01:00.0/power" \
  "$sysfs/bus/platform/devices/a000000.usb/power" \
  "$sysfs/bus/platform/devices/a200000.usb/power" \
  "$sysfs/bus/platform/devices/a600000.usb/power" \
  "$sysfs/bus/platform/devices/a800000.usb/power" \
  "$sysfs/bus/platform/drivers/dwc3-qcom" \
  "$sysfs/firmware/devicetree/base"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

# 1. Non-matching device tree leaves everything untouched.
printf 'other,board\0qcom,glymur\0' >"$sysfs/firmware/devicetree/base/compatible"
skip_dir="$test_tmp/skip"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" OMARCHY_SYS_ROOT="$sysfs" \
  TEST_KERNEL_PKG_VER="7.3.6-23" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="7.3.6-23-omarchy" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SLEEP_CONF_DIR="$skip_dir/sleep" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_UDEV_RULES_DIR="$skip_dir/udev" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR="$skip_dir/hooks" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh"
[[ ! -e $skip_dir ]] || fail "non-matching device tree must not write any files"
pass "non-matching device tree skips installation"

# Matching device tree for remaining tests.
printf 'hp,omnibook-x14-kr1xxx\0qcom,kalambo\0' >"$sysfs/firmware/devicetree/base/compatible"

# 2. Old kernel package (< 7.3.6-23) or missing linux-omarchy defers installation.
old_pkg_dir="$test_tmp/old-pkg"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" OMARCHY_SYS_ROOT="$sysfs" \
  TEST_IN_CHROOT=1 TEST_KERNEL_PKG_VER="7.3.6-22" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SLEEP_CONF_DIR="$old_pkg_dir/sleep" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_UDEV_RULES_DIR="$old_pkg_dir/udev" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR="$old_pkg_dir/hooks" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh"
[[ ! -e $old_pkg_dir ]] || fail "install leaf must defer when linux-omarchy < 7.3.6-23"
pass "old kernel package (< 7.3.6-23) defers installation"

# 3. Patched package installed (7.3.6-23) while running older kernel (7.3.6-22-omarchy) defers live install.
unbooted_dir="$test_tmp/unbooted"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" OMARCHY_SYS_ROOT="$sysfs" \
  TEST_IN_CHROOT=0 TEST_KERNEL_PKG_VER="7.3.6-23" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="7.3.6-22-omarchy" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SLEEP_CONF_DIR="$unbooted_dir/sleep" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_UDEV_RULES_DIR="$unbooted_dir/udev" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR="$unbooted_dir/hooks" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh"
[[ ! -e $unbooted_dir ]] || fail "live install must defer until 7.3.6-23 is booted"
pass "unbooted patched kernel defers live installation"

# 4. Chroot install with linux-omarchy >= 7.3.6-23 writes all files without calling udevadm.
chroot_dir="$test_tmp/chroot"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" OMARCHY_SYS_ROOT="$sysfs" \
  TEST_IN_CHROOT=1 TEST_KERNEL_PKG_VER="7.3.6-23" TEST_UDEVADM_LOG="$chroot_log" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SLEEP_CONF_DIR="$chroot_dir/sleep" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_UDEV_RULES_DIR="$chroot_dir/udev" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR="$chroot_dir/hooks" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_PCI_DEVICES_DIR="$sysfs/bus/pci/devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh"
[[ -f $chroot_dir/sleep/60-hp-omnibook-x14-kr1.conf ]] || fail "missing sleep drop-in"
[[ -f $chroot_dir/udev/90-hp-omnibook-x14-kr1-sleep.rules ]] || fail "missing udev rules"
[[ -x $chroot_dir/hooks/hp-omnibook-x14-kr1-sleep ]] || fail "sleep hook must be executable"
grep -qxF "MemorySleepMode=s2idle" "$chroot_dir/sleep/60-hp-omnibook-x14-kr1.conf" || fail "expected s2idle drop-in"
[[ ! -s $chroot_log ]] || fail "chroot install must skip live udevadm calls" "$(cat "$chroot_log")"
pass "chroot install with 7.3.6-23 writes all files without calling udevadm"

# 5. Live install with 7.3.6-23 running reloads udev and triggers PCIe4 Wi-Fi devices.
live_dir="$test_tmp/live"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" OMARCHY_SYS_ROOT="$sysfs" \
  TEST_IN_CHROOT=0 TEST_KERNEL_PKG_VER="7.3.6-23" TEST_UDEVADM_LOG="$live_log" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="7.3.6-23-omarchy" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SLEEP_CONF_DIR="$live_dir/sleep" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_UDEV_RULES_DIR="$live_dir/udev" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR="$live_dir/hooks" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_PCI_DEVICES_DIR="$sysfs/bus/pci/devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh"
grep -qxF "control --reload" "$live_log" || fail "live run must reload udev" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=0004:00:00.0 --subsystem-match=pci" "$live_log" ||
  fail "live run must trigger PCIe4 root port" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=0004:01:00.0 --subsystem-match=pci" "$live_log" ||
  fail "live run must trigger PCIe4 Wi-Fi endpoint" "$(cat "$live_log")"
pass "live install with 7.3.6-23 running installs files, reloads udev, and triggers PCIe4 Wi-Fi"

# 6. Systemd sleep hook guards via omarchy-hw-match-device-tree, disables Wi-Fi wakeup,
#    unbinds/rebinds a200000.usb, and preserves prior USB wakeup states.
hook="$live_dir/hooks/hp-omnibook-x14-kr1-sleep"
hook_run="$test_tmp/hook-run"
printf 'other,board\0qcom,glymur\0' >"$sysfs/firmware/devicetree/base/compatible"
printf 'enabled\n' >"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup"
PATH="$ROOT/bin:$PATH" OMARCHY_SYS_ROOT="$sysfs" \
  HP_OMNIBOOK_SLEEP_SYSFS="$sysfs" HP_OMNIBOOK_SLEEP_RUN_DIR="$hook_run" "$hook" pre suspend
[[ $(<"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup") == "enabled" ]] ||
  fail "sleep hook must no-op on non-matching device tree"
pass "sleep hook skips non-matching device tree via omarchy-hw-match-device-tree"

printf 'hp,omnibook-x14-kr1xxx\0qcom,kalambo\0' >"$sysfs/firmware/devicetree/base/compatible"
printf 'enabled\n' >"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup"
printf 'enabled\n' >"$sysfs/bus/pci/devices/0004:01:00.0/power/wakeup"
printf 'enabled\n' >"$sysfs/bus/platform/devices/a000000.usb/power/wakeup"
printf 'disabled\n' >"$sysfs/bus/platform/devices/a600000.usb/power/wakeup"
printf 'enabled\n' >"$sysfs/bus/platform/devices/a800000.usb/power/wakeup"
ln -s "$sysfs/bus/platform/devices/a200000.usb" "$sysfs/bus/platform/drivers/dwc3-qcom/a200000.usb"
: >"$sysfs/bus/platform/drivers/dwc3-qcom/unbind"
: >"$sysfs/bus/platform/drivers/dwc3-qcom/bind"

PATH="$ROOT/bin:$PATH" OMARCHY_SYS_ROOT="$sysfs" \
  HP_OMNIBOOK_SLEEP_SYSFS="$sysfs" HP_OMNIBOOK_SLEEP_RUN_DIR="$hook_run" "$hook" pre suspend
[[ $(<"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup") == "disabled" ]] || fail "pre must disable 0004:00:00.0 wakeup"
[[ $(<"$sysfs/bus/pci/devices/0004:01:00.0/power/wakeup") == "disabled" ]] || fail "pre must disable 0004:01:00.0 wakeup"
[[ $(<"$sysfs/bus/platform/drivers/dwc3-qcom/unbind") == "a200000.usb" ]] || fail "pre must unbind a200000.usb"
[[ $(<"$sysfs/bus/platform/devices/a000000.usb/power/wakeup") == "disabled" ]] || fail "pre must disable a000000.usb wakeup"
[[ $(<"$sysfs/bus/platform/devices/a600000.usb/power/wakeup") == "disabled" ]] || fail "pre must keep a600000.usb disabled"
[[ $(<"$sysfs/bus/platform/devices/a800000.usb/power/wakeup") == "disabled" ]] || fail "pre must disable a800000.usb wakeup"

rm -f "$sysfs/bus/platform/drivers/dwc3-qcom/a200000.usb"
PATH="$ROOT/bin:$PATH" OMARCHY_SYS_ROOT="$sysfs" \
  HP_OMNIBOOK_SLEEP_SYSFS="$sysfs" HP_OMNIBOOK_SLEEP_RUN_DIR="$hook_run" "$hook" post suspend
[[ $(<"$sysfs/bus/platform/drivers/dwc3-qcom/bind") == "a200000.usb" ]] || fail "post must rebind a200000.usb"
[[ $(<"$sysfs/bus/platform/devices/a000000.usb/power/wakeup") == "enabled" ]] || fail "post must restore a000000.usb wakeup"
[[ $(<"$sysfs/bus/platform/devices/a600000.usb/power/wakeup") == "disabled" ]] || fail "post must keep previously disabled a600000.usb disabled"
[[ $(<"$sysfs/bus/platform/devices/a800000.usb/power/wakeup") == "enabled" ]] || fail "post must restore a800000.usb wakeup"
[[ $(<"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup") == "disabled" ]] || fail "post must keep 0004:00:00.0 wakeup disabled"
pass "sleep hook pre/post disables Wi-Fi wakeup, unbinds/rebinds webcam, and restores prior USB wakeups"
