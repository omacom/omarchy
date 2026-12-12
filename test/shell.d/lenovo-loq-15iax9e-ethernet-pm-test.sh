#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${1:-} == "LOQ 15IAX9E" ]]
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

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

dmi_match="$test_tmp/dmi-match"
mkdir -p "$dmi_match"
printf 'LENOVO\n' >"$dmi_match/sys_vendor"
printf '83ME\n' >"$dmi_match/product_name"

dmi_other="$test_tmp/dmi-other"
mkdir -p "$dmi_other"
printf 'LENOVO\n' >"$dmi_other/sys_vendor"
printf '83GS\n' >"$dmi_other/product_name"

# 1. Non-83ME board skips udev rules and udevadm.
other_udev="$test_tmp/other-udev"
other_log="$test_tmp/other-udevadm.log"
: >"$other_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$other_log" \
  OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR="$dmi_other" \
  OMARCHY_LENOVO_LOQ_15IAX9E_UDEV_RULES_DIR="$other_udev" \
  OMARCHY_LENOVO_LOQ_15IAX9E_RUN_UDEV_DIR="$run_udev" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-lenovo-loq-15iax9e-ethernet-pm.sh"
[[ ! -e $other_udev/90-lenovo-loq-15iax9e-ethernet-pm.rules ]] || fail "non-83ME board must skip udev rules"
[[ ! -s $other_log ]] || fail "non-83ME board must not call udevadm"
pass "non-83ME board skips ethernet runtime PM rules"

# 2. Chroot install writes udev rules without calling udevadm.
chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=1 TEST_UDEVADM_LOG="$chroot_log" \
  OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR="$dmi_match" \
  OMARCHY_LENOVO_LOQ_15IAX9E_UDEV_RULES_DIR="$chroot_udev" \
  OMARCHY_LENOVO_LOQ_15IAX9E_RUN_UDEV_DIR="$run_udev" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-lenovo-loq-15iax9e-ethernet-pm.sh"
[[ -f $chroot_udev/90-lenovo-loq-15iax9e-ethernet-pm.rules ]] || fail "chroot install must write udev rules"
[[ ! -s $chroot_log ]] || fail "chroot install must skip udevadm" "$(cat "$chroot_log")"
pass "chroot install writes udev rules without calling udevadm"

# 3. Live run reloads udev and triggers only the matching Lenovo RTL8168 device.
live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$live_log" \
  OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR="$dmi_match" \
  OMARCHY_LENOVO_LOQ_15IAX9E_UDEV_RULES_DIR="$live_udev" \
  OMARCHY_LENOVO_LOQ_15IAX9E_RUN_UDEV_DIR="$run_udev" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-lenovo-loq-15iax9e-ethernet-pm.sh"
[[ -f $live_udev/90-lenovo-loq-15iax9e-ethernet-pm.rules ]] || fail "live run must write udev rules"
expected_live_log="control --reload
trigger --action=change --subsystem-match=pci --attr-match=vendor=0x10ec --attr-match=device=0x8168 --attr-match=subsystem_vendor=0x17aa --attr-match=subsystem_device=0x39da"
[[ $(<"$live_log") == "$expected_live_log" ]] ||
  fail "live run must reload udev and trigger only matching 10ec:8168 17aa:39da devices" "$(cat "$live_log")"
pass "live run reloads udev and triggers only the matching onboard r8169 device"

# 4. Platform classification puts this hardware leaf on x86.
platform=""
source "$ROOT/install/helpers/logging.sh"
omarchy_leaf_platform "hardware/lenovo/fix-lenovo-loq-15iax9e-ethernet-pm.sh" platform ||
  fail "omarchy_leaf_platform must classify the LOQ 15IAX9E ethernet PM leaf"
[[ $platform == "x86" ]] || fail "LOQ 15IAX9E ethernet PM leaf must target x86" "$platform"
pass "omarchy_leaf_platform classifies LOQ 15IAX9E ethernet PM leaf as x86"
