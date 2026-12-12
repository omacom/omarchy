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
  "$sysfs/soc0/a400000.usb" \
  "$sysfs/soc0/a600000.usb" \
  "$sysfs/soc0/a800000.usb" \
  "$sysfs/platform/devices"
ln -s "$sysfs/soc0/a400000.usb" "$sysfs/platform/devices/a400000.usb"
ln -s "$sysfs/soc0/a600000.usb" "$sysfs/platform/devices/a600000.usb"
ln -s "$sysfs/soc0/a800000.usb" "$sysfs/platform/devices/a800000.usb"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

dt_mica="$test_tmp/dt-mica"
mkdir -p "$dt_mica/firmware/devicetree/base"
printf 'google,mica\0qcom,x1e80100\0' >"$dt_mica/firmware/devicetree/base/compatible"

dt_other="$test_tmp/dt-other"
mkdir -p "$dt_other/firmware/devicetree/base"
printf 'dell,xps13-9345\0qcom,x1e80100\0' >"$dt_other/firmware/devicetree/base/compatible"

# 1. Non-Mica Qualcomm board skips udev rules and udevadm calls.
other_udev="$test_tmp/other-udev"
other_log="$test_tmp/other-udevadm.log"
: >"$other_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$other_log" \
  OMARCHY_SYS_ROOT="$dt_other" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_UDEV_RULES_DIR="$other_udev" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_PLATFORM_DEVICES_DIR="$sysfs/platform/devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/dell/fix-dell-xps-13-googlebook-sleep.sh"
[[ ! -e $other_udev/90-dell-xps-13-googlebook-sleep.rules ]] || fail "non-Mica board must skip udev rules"
[[ ! -s $other_log ]] || fail "non-Mica board must not call udevadm"
pass "non-Mica board skips rules"

# 2. Install chroot on google,mica writes udev rule and skips live udev reload/trigger.
chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=1 TEST_UDEVADM_LOG="$chroot_log" \
  OMARCHY_SYS_ROOT="$dt_mica" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_UDEV_RULES_DIR="$chroot_udev" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_PLATFORM_DEVICES_DIR="$sysfs/platform/devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/dell/fix-dell-xps-13-googlebook-sleep.sh"
[[ -f $chroot_udev/90-dell-xps-13-googlebook-sleep.rules ]] || fail "chroot install must write udev rules"
grep -qF 'KERNEL=="a400000.usb", DRIVER=="dwc3-qcom"' "$chroot_udev/90-dell-xps-13-googlebook-sleep.rules" ||
  fail "rule must target a400000.usb dwc3-qcom"
grep -qF 'ATTR{power/wakeup}="disabled"' "$chroot_udev/90-dell-xps-13-googlebook-sleep.rules" ||
  fail "rule must disable power/wakeup"
[[ ! -s $chroot_log ]] || fail "chroot install must skip live udevadm calls" "$(cat "$chroot_log")"
pass "chroot install writes rules without calling udevadm"

# 3. Live booted google,mica reloads udev and triggers only a400000.usb.
live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$live_log" \
  OMARCHY_SYS_ROOT="$dt_mica" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_UDEV_RULES_DIR="$live_udev" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_DELL_XPS_13_GOOGLEBOOK_PLATFORM_DEVICES_DIR="$sysfs/platform/devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/dell/fix-dell-xps-13-googlebook-sleep.sh"
[[ -f $live_udev/90-dell-xps-13-googlebook-sleep.rules ]] || fail "live run must write udev rules"
grep -qxF "control --reload" "$live_log" || fail "live run must reload udev" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=a400000.usb --subsystem-match=platform" "$live_log" ||
  fail "live run must trigger a400000.usb" "$(cat "$live_log")"
! grep -qE "a600000\.usb|a800000\.usb" "$live_log" ||
  fail "live run must not trigger external USB-C controllers" "$(cat "$live_log")"
pass "live run reloads udev and triggers only a400000.usb"
