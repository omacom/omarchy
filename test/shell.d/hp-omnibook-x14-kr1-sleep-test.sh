#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_platform_fixtures "HP OmniBook sleep setup"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_SYSTEMCTL_LOG"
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

run_install_leaf() {
  local target_dir=$1 in_chroot=$2 running_kernel=$3 systemctl_log=$4 udevadm_log=$5
  : >"$systemctl_log"
  : >"$udevadm_log"
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_PATH="$ROOT" OMARCHY_SYS_ROOT="$sysfs" \
    TEST_IN_CHROOT="$in_chroot" TEST_SYSTEMCTL_LOG="$systemctl_log" TEST_UDEVADM_LOG="$udevadm_log" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="$running_kernel" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEMD_DIR="$target_dir/systemd" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR="$target_dir/hooks" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_LEGACY_SLEEP_CONF_DIR="$target_dir/etc-sleep" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_LEGACY_UDEV_RULES_DIR="$target_dir/etc-udev" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUNTIME_SLEEP_CONF_DIR="$target_dir/run-sleep" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUNTIME_UDEV_RULES_DIR="$target_dir/run-udev-rules" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUN_UDEV_DIR="$run_udev" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_PCI_DEVICES_DIR="$sysfs/bus/pci/devices" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh"
}

run_apply() {
  local target_dir=$1 in_chroot=$2 running_kernel=$3 udevadm_log=$4
  : >"$udevadm_log"
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_SYS_ROOT="$sysfs" \
    TEST_IN_CHROOT="$in_chroot" TEST_UDEVADM_LOG="$udevadm_log" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="$running_kernel" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUNTIME_SLEEP_CONF_DIR="$target_dir/run-sleep" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUNTIME_UDEV_RULES_DIR="$target_dir/run-udev-rules" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUN_UDEV_DIR="$run_udev" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_PCI_DEVICES_DIR="$sysfs/bus/pci/devices" \
    "$ROOT/bin/omarchy-apply-hp-omnibook-x14-kr1-sleep"
}

# 1. Non-matching device tree leaves everything untouched.
printf 'other,board\0qcom,glymur\0' >"$sysfs/firmware/devicetree/base/compatible"
skip_dir="$test_tmp/skip"
run_install_leaf "$skip_dir" 0 "7.3.6-23-omarchy" "$test_tmp/skip-systemctl.log" "$test_tmp/skip-udevadm.log"
[[ ! -e $skip_dir ]] || fail "non-matching device tree must not write any files"
[[ ! -s $test_tmp/skip-systemctl.log ]] || fail "non-matching device tree must not call systemctl"
[[ ! -s $test_tmp/skip-udevadm.log ]] || fail "non-matching device tree must not call udevadm"
pass "non-matching device tree skips installation and runtime activation"

# Matching device tree for remaining tests.
printf 'hp,omnibook-x14-kr1xxx\0qcom,kalambo\0' >"$sysfs/firmware/devicetree/base/compatible"

# 2. Chroot install installs and enables the boot-time service and sleep hook
#    without writing persistent /etc sleep or udev files or touching live runtime state.
chroot_dir="$test_tmp/chroot"
mkdir -p "$chroot_dir/etc-sleep" "$chroot_dir/etc-udev"
: >"$chroot_dir/etc-sleep/60-hp-omnibook-x14-kr1.conf"
: >"$chroot_dir/etc-udev/90-hp-omnibook-x14-kr1-sleep.rules"
run_install_leaf "$chroot_dir" 1 "7.3.6-27-omarchy" "$test_tmp/chroot-systemctl.log" "$test_tmp/chroot-udevadm.log"
[[ -f $chroot_dir/systemd/omarchy-hp-omnibook-x14-kr1-sleep.service ]] || fail "chroot install must install systemd service"
[[ -x $chroot_dir/hooks/hp-omnibook-x14-kr1-sleep ]] || fail "chroot install must install executable sleep hook"
[[ ! -e $chroot_dir/etc-sleep/60-hp-omnibook-x14-kr1.conf ]] || fail "chroot install must remove legacy /etc sleep drop-in"
[[ ! -e $chroot_dir/etc-udev/90-hp-omnibook-x14-kr1-sleep.rules ]] || fail "chroot install must remove legacy /etc udev rules"
[[ ! -e $chroot_dir/run-sleep/60-hp-omnibook-x14-kr1.conf ]] || fail "chroot install must not write runtime sleep drop-in"
[[ ! -e $chroot_dir/run-udev-rules/90-hp-omnibook-x14-kr1-sleep.rules ]] || fail "chroot install must not write runtime udev rules"
grep -qxF "enable omarchy-hp-omnibook-x14-kr1-sleep.service" "$test_tmp/chroot-systemctl.log" ||
  fail "chroot install must enable the boot-time service" "$(cat "$test_tmp/chroot-systemctl.log")"
[[ ! -s $test_tmp/chroot-udevadm.log ]] || fail "chroot install must skip live udevadm calls" "$(cat "$test_tmp/chroot-udevadm.log")"
pass "chroot install enables service and hook without activating runtime state"

failed_dir="$test_tmp/failed-hook"
mkdir -p "$failed_dir"
touch "$failed_dir/hooks"
if run_install_leaf "$failed_dir" 0 "7.3.6-23-omarchy" "$test_tmp/failed-systemctl.log" "$test_tmp/failed-udevadm.log" 2>"$test_tmp/failed-hook.log"; then
  fail "setup must fail when it cannot install the hook"
fi
[[ ! -s $test_tmp/failed-systemctl.log ]] ||
  fail "setup must leave the boot service disabled when hook installation fails" "$(cat "$test_tmp/failed-systemctl.log")"
pass "setup leaves the boot service disabled if hook installation fails"

# 3. Live / image first-boot install on an older kernel (< 7.3.6-23-omarchy) or
#    alternate kernel still installs and enables the service and hook, while
#    leaving runtime /run sleep and udev drop-ins absent.
for kernel in "7.3.6-20-omarchy" "7.3.6-22-omarchy" "7.3.6-arch1-1"; do
  ineligible_dir="$test_tmp/ineligible-$kernel"
  run_install_leaf "$ineligible_dir" 0 "$kernel" "$test_tmp/ineligible-$kernel-systemctl.log" "$test_tmp/ineligible-$kernel-udevadm.log"
  [[ -f $ineligible_dir/systemd/omarchy-hp-omnibook-x14-kr1-sleep.service ]] ||
    fail "live install on $kernel must still install boot-time service"
  [[ -x $ineligible_dir/hooks/hp-omnibook-x14-kr1-sleep ]] ||
    fail "live install on $kernel must still install sleep hook"
  grep -qxF "enable omarchy-hp-omnibook-x14-kr1-sleep.service" "$test_tmp/ineligible-$kernel-systemctl.log" ||
    fail "live install on $kernel must enable boot-time service"
  [[ ! -e $ineligible_dir/run-sleep/60-hp-omnibook-x14-kr1.conf ]] ||
    fail "ineligible kernel $kernel must not activate runtime sleep drop-in"
  [[ ! -e $ineligible_dir/run-udev-rules/90-hp-omnibook-x14-kr1-sleep.rules ]] ||
    fail "ineligible kernel $kernel must not activate runtime udev rules"
  [[ ! -s $test_tmp/ineligible-$kernel-udevadm.log ]] ||
    fail "ineligible kernel $kernel must not touch udev" "$(cat "$test_tmp/ineligible-$kernel-udevadm.log")"
done
pass "live install on older or alternate kernels installs the service without activating sleep"

# 4. Live install with linux-omarchy >= 7.3.6-23 running installs the service,
#    writes runtime /run drop-ins, reloads udev, and triggers PCIe4 Wi-Fi.
live_dir="$test_tmp/live"
run_install_leaf "$live_dir" 0 "7.3.6-23-omarchy" "$test_tmp/live-systemctl.log" "$test_tmp/live-udevadm.log"
[[ -f $live_dir/systemd/omarchy-hp-omnibook-x14-kr1-sleep.service ]] || fail "missing systemd service"
[[ -x $live_dir/hooks/hp-omnibook-x14-kr1-sleep ]] || fail "missing executable sleep hook"
[[ -f $live_dir/run-sleep/60-hp-omnibook-x14-kr1.conf ]] || fail "missing runtime sleep drop-in"
[[ -f $live_dir/run-udev-rules/90-hp-omnibook-x14-kr1-sleep.rules ]] || fail "missing runtime udev rules"
grep -qxF "enable omarchy-hp-omnibook-x14-kr1-sleep.service" "$test_tmp/live-systemctl.log" ||
  fail "live install must enable boot-time service"
grep -qxF "control --reload" "$test_tmp/live-udevadm.log" || fail "live run must reload udev" "$(cat "$test_tmp/live-udevadm.log")"
grep -qxF "trigger --action=change --sysname-match=0004:00:00.0 --subsystem-match=pci" "$test_tmp/live-udevadm.log" ||
  fail "live run must trigger PCIe4 root port" "$(cat "$test_tmp/live-udevadm.log")"
grep -qxF "trigger --action=change --sysname-match=0004:01:00.0 --subsystem-match=pci" "$test_tmp/live-udevadm.log" ||
  fail "live run must trigger PCIe4 Wi-Fi endpoint" "$(cat "$test_tmp/live-udevadm.log")"
pass "live install with 7.3.6-23-omarchy activates runtime drop-ins and triggers PCIe4 Wi-Fi"

# 5. Re-running the runtime applicator on a rolled-back or alternate kernel
#    clears stale runtime drop-ins and reloads udev without triggering PCIe4 Wi-Fi.
run_apply "$live_dir" 0 "7.3.6-20-omarchy" "$test_tmp/rollback-udevadm.log"
[[ ! -e $live_dir/run-sleep/60-hp-omnibook-x14-kr1.conf ]] || fail "rollback kernel must clear runtime sleep drop-in"
[[ ! -e $live_dir/run-udev-rules/90-hp-omnibook-x14-kr1-sleep.rules ]] || fail "rollback kernel must clear runtime udev rules"
grep -qxF "control --reload" "$test_tmp/rollback-udevadm.log" || fail "clearing runtime udev rules must reload udev"
! grep -q "^trigger " "$test_tmp/rollback-udevadm.log" || fail "rollback kernel must not trigger PCIe4 Wi-Fi"
pass "runtime applicator clears runtime drop-ins on an ineligible kernel"

# 6. Boot-time runtime applicator activates on a newer eligible kernel (7.3.6-27-omarchy)
#    and ignores chroot invocations.
run_apply "$live_dir" 1 "7.3.6-27-omarchy" "$test_tmp/apply-chroot-udevadm.log"
[[ ! -e $live_dir/run-sleep/60-hp-omnibook-x14-kr1.conf ]] || fail "chroot applicator run must not write runtime sleep drop-in"
run_apply "$live_dir" 0 "7.3.6-27-omarchy" "$test_tmp/apply-27-udevadm.log"
[[ -f $live_dir/run-sleep/60-hp-omnibook-x14-kr1.conf ]] || fail "7.3.6-27-omarchy must activate runtime sleep drop-in"
[[ -f $live_dir/run-udev-rules/90-hp-omnibook-x14-kr1-sleep.rules ]] || fail "7.3.6-27-omarchy must activate runtime udev rules"
pass "runtime applicator activates on 7.3.6-27-omarchy and skips chroots"

# 7. Systemd sleep hook guards via device tree AND running kernel, then disables
#    Wi-Fi wakeup, unbinds/rebinds a200000.usb, and restores prior USB wakeups.
hook="$live_dir/hooks/hp-omnibook-x14-kr1-sleep"
hook_run="$test_tmp/hook-run"

reset_hook_sysfs() {
  rm -rf "$hook_run"
  printf 'enabled\n' >"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup"
  printf 'enabled\n' >"$sysfs/bus/pci/devices/0004:01:00.0/power/wakeup"
  printf 'enabled\n' >"$sysfs/bus/platform/devices/a000000.usb/power/wakeup"
  printf 'disabled\n' >"$sysfs/bus/platform/devices/a600000.usb/power/wakeup"
  printf 'enabled\n' >"$sysfs/bus/platform/devices/a800000.usb/power/wakeup"
  ln -sfn "$sysfs/bus/platform/devices/a200000.usb" "$sysfs/bus/platform/drivers/dwc3-qcom/a200000.usb"
  : >"$sysfs/bus/platform/drivers/dwc3-qcom/unbind"
  : >"$sysfs/bus/platform/drivers/dwc3-qcom/bind"
}

printf 'other,board\0qcom,glymur\0' >"$sysfs/firmware/devicetree/base/compatible"
reset_hook_sysfs
PATH="$ROOT/bin:$PATH" OMARCHY_SYS_ROOT="$sysfs" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="7.3.6-27-omarchy" \
  HP_OMNIBOOK_SLEEP_SYSFS="$sysfs" HP_OMNIBOOK_SLEEP_RUN_DIR="$hook_run" "$hook" pre suspend
[[ $(<"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup") == "enabled" ]] ||
  fail "sleep hook must no-op on non-matching device tree"
pass "sleep hook skips non-matching device tree via omarchy-hw-match-device-tree"

printf 'hp,omnibook-x14-kr1xxx\0qcom,kalambo\0' >"$sysfs/firmware/devicetree/base/compatible"
for kernel in "7.3.6-20-omarchy" "7.3.6-arch1-1"; do
  reset_hook_sysfs
  PATH="$ROOT/bin:$PATH" OMARCHY_SYS_ROOT="$sysfs" \
    OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="$kernel" \
    HP_OMNIBOOK_SLEEP_SYSFS="$sysfs" HP_OMNIBOOK_SLEEP_RUN_DIR="$hook_run" "$hook" pre suspend
  [[ $(<"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup") == "enabled" ]] ||
    fail "sleep hook must no-op on ineligible kernel $kernel"
  [[ ! -s $sysfs/bus/platform/drivers/dwc3-qcom/unbind ]] ||
    fail "sleep hook must not unbind webcam on ineligible kernel $kernel"
  [[ $(<"$sysfs/bus/platform/devices/a000000.usb/power/wakeup") == "enabled" ]] ||
    fail "sleep hook must not touch USB wakeup on ineligible kernel $kernel"
done
pass "sleep hook skips older and alternate kernels"

reset_hook_sysfs
PATH="$ROOT/bin:$PATH" OMARCHY_SYS_ROOT="$sysfs" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="7.3.6-23-omarchy" \
  HP_OMNIBOOK_SLEEP_SYSFS="$sysfs" HP_OMNIBOOK_SLEEP_RUN_DIR="$hook_run" "$hook" pre suspend
[[ $(<"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup") == "disabled" ]] || fail "pre must disable 0004:00:00.0 wakeup"
[[ $(<"$sysfs/bus/pci/devices/0004:01:00.0/power/wakeup") == "disabled" ]] || fail "pre must disable 0004:01:00.0 wakeup"
[[ $(<"$sysfs/bus/platform/drivers/dwc3-qcom/unbind") == "a200000.usb" ]] || fail "pre must unbind a200000.usb"
[[ $(<"$sysfs/bus/platform/devices/a000000.usb/power/wakeup") == "disabled" ]] || fail "pre must disable a000000.usb wakeup"
[[ $(<"$sysfs/bus/platform/devices/a600000.usb/power/wakeup") == "disabled" ]] || fail "pre must keep a600000.usb disabled"
[[ $(<"$sysfs/bus/platform/devices/a800000.usb/power/wakeup") == "disabled" ]] || fail "pre must disable a800000.usb wakeup"

rm -f "$sysfs/bus/platform/drivers/dwc3-qcom/a200000.usb"
PATH="$ROOT/bin:$PATH" OMARCHY_SYS_ROOT="$sysfs" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_RUNNING_KERNEL="7.3.6-23-omarchy" \
  HP_OMNIBOOK_SLEEP_SYSFS="$sysfs" HP_OMNIBOOK_SLEEP_RUN_DIR="$hook_run" "$hook" post suspend
[[ $(<"$sysfs/bus/platform/drivers/dwc3-qcom/bind") == "a200000.usb" ]] || fail "post must rebind a200000.usb"
[[ $(<"$sysfs/bus/platform/devices/a000000.usb/power/wakeup") == "enabled" ]] || fail "post must restore a000000.usb wakeup"
[[ $(<"$sysfs/bus/platform/devices/a600000.usb/power/wakeup") == "disabled" ]] || fail "post must keep previously disabled a600000.usb disabled"
[[ $(<"$sysfs/bus/platform/devices/a800000.usb/power/wakeup") == "enabled" ]] || fail "post must restore a800000.usb wakeup"
[[ $(<"$sysfs/bus/pci/devices/0004:00:00.0/power/wakeup") == "disabled" ]] || fail "post must keep 0004:00:00.0 wakeup disabled"
pass "sleep hook pre/post disables Wi-Fi wakeup, unbinds/rebinds webcam, and restores prior USB wakeups"
