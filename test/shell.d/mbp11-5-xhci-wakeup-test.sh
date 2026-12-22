#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_UDEVADM_LOG"
SH
cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == 1 ]]
SH
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_SUDO_LOG"
SH
chmod +x "$mock_bin"/*

pci_devices="$test_tmp/pci-devices"
mkdir -p "$pci_devices/0000:00:14.0" "$pci_devices/0000:04:00.0"
printf '0x8086\n' >"$pci_devices/0000:00:14.0/vendor"
printf '0x8c31\n' >"$pci_devices/0000:00:14.0/device"
printf '0x14e4\n' >"$pci_devices/0000:04:00.0/vendor"
printf '0x43ba\n' >"$pci_devices/0000:04:00.0/device"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

dmi_match="$test_tmp/dmi-match"
mkdir -p "$dmi_match"
printf 'Apple Inc.\n' >"$dmi_match/sys_vendor"
printf 'MacBookPro11,5\n' >"$dmi_match/product_name"

dmi_other_mac="$test_tmp/dmi-other-mac"
mkdir -p "$dmi_other_mac"
printf 'Apple Inc.\n' >"$dmi_other_mac/sys_vendor"
printf 'MacBookPro11,4\n' >"$dmi_other_mac/product_name"

dmi_non_apple="$test_tmp/dmi-non-apple"
mkdir -p "$dmi_non_apple"
printf 'LENOVO\n' >"$dmi_non_apple/sys_vendor"
printf 'MacBookPro11,5\n' >"$dmi_non_apple/product_name"

# 1. Non-MacBookPro11,5 Mac skips rule and does not call udevadm.
other_udev="$test_tmp/other-udev"
other_log="$test_tmp/other-udevadm.log"
: >"$other_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$other_log" \
  OMARCHY_MBP11_5_DMI_DIR="$dmi_other_mac" \
  OMARCHY_MBP11_5_UDEV_RULES_DIR="$other_udev" \
  OMARCHY_MBP11_5_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_MBP11_5_PCI_DEVICES_DIR="$pci_devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-mbp11-5-xhci-wakeup.sh"
[[ ! -e $other_udev/90-omarchy-apple-xhci-no-wakeup.rules ]] || fail "other Mac model must skip udev rule"
[[ ! -s $other_log ]] || fail "other Mac model must not call udevadm"
pass "non-MacBookPro11,5 Mac skips rule"

# 2. Non-Apple vendor skips rule even if product_name matches.
non_apple_udev="$test_tmp/non-apple-udev"
non_apple_log="$test_tmp/non-apple-udevadm.log"
: >"$non_apple_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$non_apple_log" \
  OMARCHY_MBP11_5_DMI_DIR="$dmi_non_apple" \
  OMARCHY_MBP11_5_UDEV_RULES_DIR="$non_apple_udev" \
  OMARCHY_MBP11_5_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_MBP11_5_PCI_DEVICES_DIR="$pci_devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-mbp11-5-xhci-wakeup.sh"
[[ ! -e $non_apple_udev/90-omarchy-apple-xhci-no-wakeup.rules ]] || fail "non-Apple vendor must skip udev rule"
[[ ! -s $non_apple_log ]] || fail "non-Apple vendor must not call udevadm"
pass "non-Apple vendor skips rule"

# 3. Install chroot writes the DMI-guarded rule and skips live udevadm reload/trigger.
chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=1 TEST_UDEVADM_LOG="$chroot_log" \
  OMARCHY_MBP11_5_DMI_DIR="$dmi_match" \
  OMARCHY_MBP11_5_UDEV_RULES_DIR="$chroot_udev" \
  OMARCHY_MBP11_5_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_MBP11_5_PCI_DEVICES_DIR="$pci_devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-mbp11-5-xhci-wakeup.sh"
[[ -f $chroot_udev/90-omarchy-apple-xhci-no-wakeup.rules ]] || fail "chroot install must write udev rule"
grep -q 'ATTR{\[dmi/id\]sys_vendor}=="Apple Inc."' "$chroot_udev/90-omarchy-apple-xhci-no-wakeup.rules" ||
  fail "udev rule must carry sys_vendor DMI guard"
grep -q 'ATTR{\[dmi/id\]product_name}=="MacBookPro11,5"' "$chroot_udev/90-omarchy-apple-xhci-no-wakeup.rules" ||
  fail "udev rule must carry product_name DMI guard"
[[ ! -s $chroot_log ]] || fail "chroot install must skip live udevadm calls" "$(cat "$chroot_log")"
pass "chroot install writes DMI-guarded rule without calling udevadm"

# 4. Live run reloads udev and triggers only the 8086:8c31 xHCI PCI device.
live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$live_log" \
  OMARCHY_MBP11_5_DMI_DIR="$dmi_match" \
  OMARCHY_MBP11_5_UDEV_RULES_DIR="$live_udev" \
  OMARCHY_MBP11_5_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_MBP11_5_PCI_DEVICES_DIR="$pci_devices" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-mbp11-5-xhci-wakeup.sh"
[[ -f $live_udev/90-omarchy-apple-xhci-no-wakeup.rules ]] || fail "live run must write udev rule"
grep -qxF "control --reload" "$live_log" || fail "live run must reload udev" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=0000:00:14.0 --subsystem-match=pci" "$live_log" ||
  fail "live run must trigger 0000:00:14.0" "$(cat "$live_log")"
! grep -q "0000:04:00.0" "$live_log" || fail "live run must not trigger non-xHCI PCI devices" "$(cat "$live_log")"
pass "live run reloads udev and triggers only 8086:8c31 xHCI device"

# 5. Migration skips sudo on non-MacBookPro11,5.
mig_sudo_log="$test_tmp/mig-sudo.log"
: >"$mig_sudo_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_SUDO_LOG="$mig_sudo_log" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_MBP11_5_DMI_DIR="$dmi_other_mac" \
  bash -euo pipefail "$ROOT/migrations/1797980982.sh" >/dev/null
[[ ! -s $mig_sudo_log ]] || fail "migration must not call sudo on non-MacBookPro11,5" "$(cat "$mig_sudo_log")"
pass "migration skips sudo on non-MacBookPro11,5"
