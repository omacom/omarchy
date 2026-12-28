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
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
grep -qi -- "$1" <<<"${TEST_MODEL:-HP OmniBook 5 Laptop 14-he0xxx}"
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
mkdir -p "$sysfs/soc0/a200000.usb/xhci-hcd.1.auto" \
  "$sysfs/soc0/a400000.usb/xhci-hcd.4.auto" \
  "$sysfs/soc0/a600000.usb/xhci-hcd.2.auto" \
  "$sysfs/soc0/a800000.usb/xhci-hcd.3.auto" \
  "$sysfs/soc0/fd5000.phy" \
  "$sysfs/platform/devices" \
  "$sysfs/pci/devices/0004:00:00.0" \
  "$sysfs/pci/devices/0004:01:00.0" \
  "$sysfs/pci/devices/0006:00:00.0"
ln -s "$sysfs/soc0/a200000.usb" "$sysfs/platform/devices/a200000.usb"
ln -s "$sysfs/soc0/a200000.usb/xhci-hcd.1.auto" "$sysfs/platform/devices/xhci-hcd.1.auto"
ln -s "$sysfs/soc0/a400000.usb" "$sysfs/platform/devices/a400000.usb"
ln -s "$sysfs/soc0/a400000.usb/xhci-hcd.4.auto" "$sysfs/platform/devices/xhci-hcd.4.auto"
ln -s "$sysfs/soc0/a600000.usb" "$sysfs/platform/devices/a600000.usb"
ln -s "$sysfs/soc0/a600000.usb/xhci-hcd.2.auto" "$sysfs/platform/devices/xhci-hcd.2.auto"
ln -s "$sysfs/soc0/a800000.usb" "$sysfs/platform/devices/a800000.usb"
ln -s "$sysfs/soc0/a800000.usb/xhci-hcd.3.auto" "$sysfs/platform/devices/xhci-hcd.3.auto"
ln -s "$sysfs/soc0/fd5000.phy" "$sysfs/platform/devices/fd5000.phy"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

dmi_match="$test_tmp/dmi-match"
mkdir -p "$dmi_match"
printf 'HP\n' >"$dmi_match/sys_vendor"
printf '8E33\n' >"$dmi_match/board_name"

dmi_other="$test_tmp/dmi-other"
mkdir -p "$dmi_other"
printf 'HP\n' >"$dmi_other/sys_vendor"
printf '8F45\n' >"$dmi_other/board_name"

# 1. Non-8E33 board skips udev rules even if product name matches.
other_udev="$test_tmp/other-udev"
other_log="$test_tmp/other-udevadm.log"
: >"$other_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$other_log" \
  OMARCHY_HP_OMNIBOOK_5_DMI_DIR="$dmi_other" \
  OMARCHY_HP_OMNIBOOK_5_UDEV_RULES_DIR="$other_udev" \
  OMARCHY_HP_OMNIBOOK_5_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_HP_OMNIBOOK_5_PLATFORM_DEVICES_DIR="$sysfs/platform/devices" \
  OMARCHY_HP_OMNIBOOK_5_PCI_DEVICES_DIR="$sysfs/pci/devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-5-sleep.sh"
[[ ! -e $other_udev/90-hp-omnibook-5-power.rules ]] || fail "non-8E33 board must skip udev rules"
[[ ! -s $other_log ]] || fail "non-8E33 board must not call udevadm"
pass "non-8E33 board skips rules"

# 2. Install chroot writes the DMI-guarded udev rules and skips live udev reload/trigger.
chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=1 TEST_UDEVADM_LOG="$chroot_log" \
  OMARCHY_HP_OMNIBOOK_5_DMI_DIR="$dmi_match" \
  OMARCHY_HP_OMNIBOOK_5_UDEV_RULES_DIR="$chroot_udev" \
  OMARCHY_HP_OMNIBOOK_5_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_HP_OMNIBOOK_5_PLATFORM_DEVICES_DIR="$sysfs/platform/devices" \
  OMARCHY_HP_OMNIBOOK_5_PCI_DEVICES_DIR="$sysfs/pci/devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-5-sleep.sh"
[[ -f $chroot_udev/90-hp-omnibook-5-power.rules ]] || fail "chroot install must write udev rules"
[[ ! -s $chroot_log ]] || fail "chroot install must skip live udevadm calls" "$(cat "$chroot_log")"
pass "chroot install writes udev rules without calling udevadm"

# 3. Live run reloads udev and triggers only target USB/PCIe devices.
live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
run_live() {
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    TEST_MODEL="$1" TEST_UDEVADM_LOG="$3" \
    OMARCHY_HP_OMNIBOOK_5_DMI_DIR="$dmi_match" \
    OMARCHY_HP_OMNIBOOK_5_UDEV_RULES_DIR="$2" \
    OMARCHY_HP_OMNIBOOK_5_RUN_UDEV_DIR="$run_udev" \
    OMARCHY_HP_OMNIBOOK_5_PLATFORM_DEVICES_DIR="$sysfs/platform/devices" \
    OMARCHY_HP_OMNIBOOK_5_PCI_DEVICES_DIR="$sysfs/pci/devices" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-5-sleep.sh"
}

run_live "HP OmniBook 5 Laptop 14-he0xxx" "$live_udev" "$live_log"
[[ -f $live_udev/90-hp-omnibook-5-power.rules ]] || fail "live run must write udev rules"
grep -qxF "control --reload" "$live_log" || fail "live run must reload udev" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=a200000.usb --subsystem-match=platform" "$live_log" ||
  fail "live run must trigger a200000.usb" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=xhci-hcd.1.auto --subsystem-match=platform" "$live_log" ||
  fail "live run must trigger a200000.usb xhci-hcd child" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=a400000.usb --subsystem-match=platform" "$live_log" ||
  fail "live run must trigger a400000.usb" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=0004:00:00.0 --subsystem-match=pci" "$live_log" ||
  fail "live run must trigger 0004:00:00.0" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=0004:01:00.0 --subsystem-match=pci" "$live_log" ||
  fail "live run must trigger 0004:01:00.0" "$(cat "$live_log")"
! grep -qE "a600000\.usb|a800000\.usb|xhci-hcd\.[234]\.auto|fd5000\.phy|0006:00:00\.0" "$live_log" ||
  fail "live run must not trigger Type-C USB3 controllers, QMP PHYs, or NVMe" "$(cat "$live_log")"
pass "live run reloads udev and triggers only target USB/PCIe devices"

# The 16-bf0 shares the board ID but needs only the two USB wake sources disabled.
usb_udev="$test_tmp/usb-udev"
usb_log="$test_tmp/usb-udevadm.log"
run_live "HP OmniBook 5 Laptop 16-bf0xxx" "$usb_udev" "$usb_log"
rules="$usb_udev/90-hp-omnibook-5-power.rules"
grep -qF 'KERNEL=="a[24]00000.usb"' "$rules" || fail "16-bf0 must target only the webcam and USB-A controllers"
grep -qF 'ATTR{power/wakeup}="disabled"' "$rules" || fail "16-bf0 must disable USB wakeup"
! grep -Eq 'power/control|SUBSYSTEM=="pci"' "$rules" || fail "16-bf0 must leave runtime PM and PCIe alone"
for controller in a200000.usb a400000.usb; do
  grep -qxF "trigger --action=change --sysname-match=$controller --subsystem-match=platform" "$usb_log" ||
    fail "16-bf0 must apply the rule to $controller"
done
! grep -Eq 'xhci-hcd|pci|a[68]00000' "$usb_log" || fail "16-bf0 must only retrigger the two USB controllers"
pass "16-bf0 only tunes USB wakeup"
