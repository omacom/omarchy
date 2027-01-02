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
[[ ${1:-} == "EliteBook 840 14 inch G10" ]]
SH
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_SYSTEMCTL_LOG"
SH
cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_UDEVADM_LOG"
SH
cat >"$mock_bin/omarchy-boot-cmdline" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_CMDLINE_LOG"
SH
cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == "1" ]]
SH
cat >"$mock_bin/mock-apply" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_APPLY_LOG"
SH
chmod +x "$mock_bin"/*

sysfs="$test_tmp/sysfs"
procfs="$test_tmp/procfs"
mkdir -p \
  "$sysfs/class/dmi/id" \
  "$sysfs/class/power_supply/AC" \
  "$sysfs/class/power_supply/BAT0" \
  "$sysfs/class/power_supply/hid-mouse" \
  "$sysfs/class/powercap/intel-rapl:0" \
  "$sysfs/class/powercap/intel-rapl-mmio:0" \
  "$sysfs/devices/system/cpu/intel_pstate" \
  "$sysfs/class/nvme/nvme0/power" \
  "$sysfs/module/pcie_aspm/parameters" \
  "$sysfs/module/snd_hda_intel/parameters" \
  "$sysfs/bus/pci/devices/0000:00:04.0" \
  "$sysfs/bus/pci/devices/0000:00:08.0" \
  "$sysfs/bus/pci/devices/0000:00:0a.0" \
  "$sysfs/bus/pci/devices/0000:00:12.0" \
  "$sysfs/bus/pci/devices/0000:00:14.3" \
  "$sysfs/bus/pci/devices/0000:00:15.0/power" \
  "$sysfs/bus/pci/devices/0000:00:16.3" \
  "$sysfs/bus/pci/devices/0000:00:1f.3/power" \
  "$sysfs/bus/pci/devices/0000:02:00.0" \
  "$sysfs/bus/platform/devices/i2c_designware.0/power" \
  "$sysfs/bus/i2c/drivers/i2c_hid_acpi/i2c-ELAN07AC:00" \
  "$procfs/sys/vm"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

dmi_match="$test_tmp/dmi-match"
mkdir -p "$dmi_match"
printf 'HP\n' >"$dmi_match/sys_vendor"
printf '8B41\n' >"$dmi_match/board_name"
printf 'HP EliteBook 840 14 inch G10 Notebook PC\n' >"$dmi_match/product_name"

dmi_other="$test_tmp/dmi-other"
mkdir -p "$dmi_other"
printf 'HP\n' >"$dmi_other/sys_vendor"
printf '8F45\n' >"$dmi_other/board_name"
printf 'HP EliteBook 840 14 inch G10 Notebook PC\n' >"$dmi_other/product_name"

run_install_leaf() {
  local dmi_dir=$1 target_dir=$2 in_chroot=$3
  : >"$target_dir.systemctl.log"
  : >"$target_dir.udevadm.log"
  : >"$target_dir.cmdline.log"
  : >"$target_dir.apply.log"
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_PATH="$ROOT" \
    TEST_IN_CHROOT="$in_chroot" \
    TEST_SYSTEMCTL_LOG="$target_dir.systemctl.log" \
    TEST_UDEVADM_LOG="$target_dir.udevadm.log" \
    TEST_CMDLINE_LOG="$target_dir.cmdline.log" \
    TEST_APPLY_LOG="$target_dir.apply.log" \
    OMARCHY_HP_ELITEBOOK_840_G10_DMI_DIR="$dmi_dir" \
    OMARCHY_HP_ELITEBOOK_840_G10_SYSTEMD_DIR="$target_dir/systemd" \
    OMARCHY_HP_ELITEBOOK_840_G10_SYSTEM_SLEEP_DIR="$target_dir/hooks" \
    OMARCHY_HP_ELITEBOOK_840_G10_UDEV_RULES_DIR="$target_dir/udev" \
    OMARCHY_HP_ELITEBOOK_840_G10_RUN_UDEV_DIR="$run_udev" \
    OMARCHY_HP_ELITEBOOK_840_G10_PCI_DEVICES_DIR="$sysfs/bus/pci/devices" \
    OMARCHY_HP_ELITEBOOK_840_G10_PLATFORM_DEVICES_DIR="$sysfs/bus/platform/devices" \
    OMARCHY_HP_ELITEBOOK_840_G10_APPLY_BIN="$mock_bin/mock-apply" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-elitebook-840-g10-power.sh"
}

# 1. Non-8B41 board skips all setup even if product name matches.
other_dir="$test_tmp/other"
run_install_leaf "$dmi_other" "$other_dir" 0
[[ ! -e $other_dir ]] || fail "non-8B41 board must not write files"
[[ ! -s $other_dir.systemctl.log ]] || fail "non-8B41 board must not call systemctl"
[[ ! -s $other_dir.udevadm.log ]] || fail "non-8B41 board must not call udevadm"
[[ ! -s $other_dir.cmdline.log ]] || fail "non-8B41 board must not touch boot cmdline"
[[ ! -s $other_dir.apply.log ]] || fail "non-8B41 board must not apply runtime tuning"
pass "non-8B41 board skips installation"

# 2. Chroot install writes service, sleep hook, udev rules, and boot cmdline
#    without running live udevadm or runtime apply.
chroot_dir="$test_tmp/chroot"
run_install_leaf "$dmi_match" "$chroot_dir" 1
[[ -f $chroot_dir/systemd/omarchy-hp-elitebook-840-g10-power.service ]] || fail "chroot install must install service"
[[ -x $chroot_dir/hooks/hp-elitebook-840-g10-power ]] || fail "chroot install must install executable sleep hook"
[[ -f $chroot_dir/udev/90-hp-elitebook-840-g10-power.rules ]] || fail "chroot install must write udev rules"
grep -q 'KERNEL=="0000:00:15.0".*ATTR{power/control}="on"' "$chroot_dir/udev/90-hp-elitebook-840-g10-power.rules" ||
  fail "udev rules must keep touchpad I2C controller active"
grep -q 'KERNEL=="i2c_designware.0".*ATTR{power/control}="on"' "$chroot_dir/udev/90-hp-elitebook-840-g10-power.rules" ||
  fail "udev rules must keep i2c_designware.0 active"
grep -qxF "enable omarchy-hp-elitebook-840-g10-power.service" "$chroot_dir.systemctl.log" ||
  fail "chroot install must enable service"
grep -qxF "set hp-elitebook-840-g10-display i915.enable_psr=1" "$chroot_dir.cmdline.log" ||
  fail "chroot install must configure i915 PSR1 cmdline"
[[ ! -s $chroot_dir.udevadm.log ]] || fail "chroot install must skip udevadm"
[[ ! -s $chroot_dir.apply.log ]] || fail "chroot install must skip runtime apply"
pass "chroot install writes all artifacts without live calls"

# 3. Live run reloads udev, triggers target PCI and touchpad I2C devices, and applies runtime tuning.
live_dir="$test_tmp/live"
run_install_leaf "$dmi_match" "$live_dir" 0
grep -qxF "control --reload" "$live_dir.udevadm.log" || fail "live run must reload udev"
for dev in 0000:00:08.0 0000:00:0a.0 0000:00:12.0 0000:00:15.0 0000:00:16.3; do
  grep -qxF "trigger --action=change --sysname-match=$dev --subsystem-match=pci" "$live_dir.udevadm.log" ||
    fail "live run must trigger $dev" "$(cat "$live_dir.udevadm.log")"
done
grep -qxF "trigger --action=change --sysname-match=i2c_designware.0 --subsystem-match=platform" "$live_dir.udevadm.log" ||
  fail "live run must trigger i2c_designware.0" "$(cat "$live_dir.udevadm.log")"
! grep -qE "0000:00:04\.0|0000:00:14\.3|0000:02:00\.0" "$live_dir.udevadm.log" ||
  fail "live run must not trigger DPTF, Wi-Fi, or NVMe" "$(cat "$live_dir.udevadm.log")"
grep -qxF "auto" "$live_dir.apply.log" || fail "live run must apply power tuning"
pass "live run reloads udev, triggers only target PCI and touchpad I2C devices, and applies tuning"

# 4. Runtime applier honors DMI gate, AC vs battery detection (ignoring scope=Device), and writes expected values.
reset_power_sysfs() {
  printf '30000000\n' >"$sysfs/class/powercap/intel-rapl:0/constraint_0_power_limit_uw"
  printf '64000000\n' >"$sysfs/class/powercap/intel-rapl:0/constraint_1_power_limit_uw"
  printf '25000000\n' >"$sysfs/class/powercap/intel-rapl-mmio:0/constraint_0_power_limit_uw"
  printf '60000000\n' >"$sysfs/class/powercap/intel-rapl-mmio:0/constraint_1_power_limit_uw"
  printf '1\n' >"$sysfs/devices/system/cpu/intel_pstate/hwp_dynamic_boost"
  printf '15000\n' >"$sysfs/class/nvme/nvme0/power/pm_qos_latency_tolerance_us"
  printf 'default\n' >"$sysfs/module/pcie_aspm/parameters/policy"
  printf '2000\n' >"$sysfs/bus/pci/devices/0000:00:1f.3/power/autosuspend_delay_ms"
  printf '10\n' >"$sysfs/module/snd_hda_intel/parameters/power_save"
  printf '1500\n' >"$procfs/sys/vm/dirty_writeback_centisecs"
  printf 'Mains\n' >"$sysfs/class/power_supply/AC/type"
  printf 'Battery\n' >"$sysfs/class/power_supply/BAT0/type"
  printf 'USB\n' >"$sysfs/class/power_supply/hid-mouse/type"
  printf 'Device\n' >"$sysfs/class/power_supply/hid-mouse/scope"
  printf '1\n' >"$sysfs/class/power_supply/hid-mouse/online"
}

cp "$dmi_other"/* "$sysfs/class/dmi/id/"
reset_power_sysfs
printf '0\n' >"$sysfs/class/power_supply/AC/online"
OMARCHY_HP_ELITEBOOK_840_G10_SYSFS="$sysfs" \
  OMARCHY_HP_ELITEBOOK_840_G10_PROCFS="$procfs" \
  "$ROOT/bin/omarchy-apply-hp-elitebook-840-g10-power" auto
[[ $(<"$sysfs/class/powercap/intel-rapl:0/constraint_0_power_limit_uw") == "30000000" ]] ||
  fail "applier must no-op on non-8B41 board"
pass "applier no-ops on non-8B41 board"

cp "$dmi_match"/* "$sysfs/class/dmi/id/"
reset_power_sysfs
printf '0\n' >"$sysfs/class/power_supply/AC/online"
OMARCHY_HP_ELITEBOOK_840_G10_SYSFS="$sysfs" \
  OMARCHY_HP_ELITEBOOK_840_G10_PROCFS="$procfs" \
  "$ROOT/bin/omarchy-apply-hp-elitebook-840-g10-power" auto
[[ $(<"$sysfs/class/powercap/intel-rapl:0/constraint_0_power_limit_uw") == "15000000" ]] || fail "battery PL1 mismatch"
[[ $(<"$sysfs/class/powercap/intel-rapl:0/constraint_1_power_limit_uw") == "28000000" ]] || fail "battery PL2 mismatch"
[[ $(<"$sysfs/class/powercap/intel-rapl-mmio:0/constraint_0_power_limit_uw") == "15000000" ]] || fail "battery MMIO PL1 mismatch"
[[ $(<"$sysfs/class/powercap/intel-rapl-mmio:0/constraint_1_power_limit_uw") == "28000000" ]] || fail "battery MMIO PL2 mismatch"
[[ $(<"$sysfs/devices/system/cpu/intel_pstate/hwp_dynamic_boost") == "0" ]] || fail "battery hwp_dynamic_boost mismatch"
[[ $(<"$sysfs/class/nvme/nvme0/power/pm_qos_latency_tolerance_us") == "100000" ]] || fail "battery NVMe pm_qos mismatch"
[[ $(<"$sysfs/module/pcie_aspm/parameters/policy") == "powersupersave" ]] || fail "battery ASPM mismatch"
[[ $(<"$sysfs/bus/pci/devices/0000:00:1f.3/power/autosuspend_delay_ms") == "1000" ]] || fail "battery audio autosuspend mismatch"
[[ $(<"$sysfs/module/snd_hda_intel/parameters/power_save") == "1" ]] || fail "battery snd_hda power_save mismatch"
[[ $(<"$procfs/sys/vm/dirty_writeback_centisecs") == "3000" ]] || fail "battery dirty_writeback mismatch"
pass "applier applies battery settings and ignores scope=Device USB supplies"

printf '1\n' >"$sysfs/class/power_supply/AC/online"
OMARCHY_HP_ELITEBOOK_840_G10_SYSFS="$sysfs" \
  OMARCHY_HP_ELITEBOOK_840_G10_PROCFS="$procfs" \
  "$ROOT/bin/omarchy-apply-hp-elitebook-840-g10-power" auto
[[ $(<"$sysfs/class/powercap/intel-rapl:0/constraint_0_power_limit_uw") == "30000000" ]] || fail "AC PL1 mismatch"
[[ $(<"$sysfs/class/powercap/intel-rapl:0/constraint_1_power_limit_uw") == "64000000" ]] || fail "AC PL2 mismatch"
[[ $(<"$sysfs/class/powercap/intel-rapl-mmio:0/constraint_0_power_limit_uw") == "25000000" ]] || fail "AC MMIO PL1 mismatch"
[[ $(<"$sysfs/class/powercap/intel-rapl-mmio:0/constraint_1_power_limit_uw") == "60000000" ]] || fail "AC MMIO PL2 mismatch"
[[ $(<"$sysfs/devices/system/cpu/intel_pstate/hwp_dynamic_boost") == "1" ]] || fail "AC hwp_dynamic_boost mismatch"
[[ $(<"$sysfs/class/nvme/nvme0/power/pm_qos_latency_tolerance_us") == "15000" ]] || fail "AC NVMe pm_qos mismatch"
[[ $(<"$sysfs/module/pcie_aspm/parameters/policy") == "default" ]] || fail "AC ASPM mismatch"
[[ $(<"$sysfs/bus/pci/devices/0000:00:1f.3/power/autosuspend_delay_ms") == "2000" ]] || fail "AC audio autosuspend mismatch"
[[ $(<"$sysfs/module/snd_hda_intel/parameters/power_save") == "10" ]] || fail "AC snd_hda power_save mismatch"
[[ $(<"$procfs/sys/vm/dirty_writeback_centisecs") == "1500" ]] || fail "AC dirty_writeback mismatch"
pass "applier applies AC settings when Mains is online"

# 5. Sleep hook honors DMI guard, skips pre, and on post re-applies tuning,
#    rebinds ELAN07AC touchpad, and keeps its I2C controller active.
hook_log="$test_tmp/hook-apply.log"
reset_hook_sysfs() {
  : >"$hook_log"
  : >"$sysfs/bus/i2c/drivers/i2c_hid_acpi/unbind"
  : >"$sysfs/bus/i2c/drivers/i2c_hid_acpi/bind"
  printf 'auto\n' >"$sysfs/bus/pci/devices/0000:00:15.0/power/control"
  printf 'auto\n' >"$sysfs/bus/platform/devices/i2c_designware.0/power/control"
}

cp "$dmi_other"/* "$sysfs/class/dmi/id/"
reset_hook_sysfs
TEST_APPLY_LOG="$hook_log" \
  OMARCHY_HP_ELITEBOOK_840_G10_SYSFS="$sysfs" \
  OMARCHY_HP_ELITEBOOK_840_G10_APPLY_BIN="$mock_bin/mock-apply" \
  OMARCHY_HP_ELITEBOOK_840_G10_REBIND_DELAY=0 \
  "$live_dir/hooks/hp-elitebook-840-g10-power" post suspend
[[ ! -s $hook_log && ! -s $sysfs/bus/i2c/drivers/i2c_hid_acpi/unbind ]] ||
  fail "sleep hook must no-op on non-8B41 board"
pass "sleep hook skips non-8B41 board"

cp "$dmi_match"/* "$sysfs/class/dmi/id/"
reset_hook_sysfs
TEST_APPLY_LOG="$hook_log" \
  OMARCHY_HP_ELITEBOOK_840_G10_SYSFS="$sysfs" \
  OMARCHY_HP_ELITEBOOK_840_G10_APPLY_BIN="$mock_bin/mock-apply" \
  OMARCHY_HP_ELITEBOOK_840_G10_REBIND_DELAY=0 \
  "$live_dir/hooks/hp-elitebook-840-g10-power" pre suspend
[[ ! -s $hook_log && ! -s $sysfs/bus/i2c/drivers/i2c_hid_acpi/unbind ]] ||
  fail "sleep hook must skip pre"

TEST_APPLY_LOG="$hook_log" \
  OMARCHY_HP_ELITEBOOK_840_G10_SYSFS="$sysfs" \
  OMARCHY_HP_ELITEBOOK_840_G10_APPLY_BIN="$mock_bin/mock-apply" \
  OMARCHY_HP_ELITEBOOK_840_G10_REBIND_DELAY=0 \
  "$live_dir/hooks/hp-elitebook-840-g10-power" post suspend
grep -qxF "auto" "$hook_log" || fail "sleep hook must run apply on post"
[[ $(<"$sysfs/bus/i2c/drivers/i2c_hid_acpi/unbind") == "i2c-ELAN07AC:00" ]] || fail "sleep hook must unbind ELAN07AC"
[[ $(<"$sysfs/bus/i2c/drivers/i2c_hid_acpi/bind") == "i2c-ELAN07AC:00" ]] || fail "sleep hook must rebind ELAN07AC"
[[ $(<"$sysfs/bus/pci/devices/0000:00:15.0/power/control") == "on" ]] || fail "sleep hook must keep 00:15.0 on"
[[ $(<"$sysfs/bus/platform/devices/i2c_designware.0/power/control") == "on" ]] || fail "sleep hook must keep i2c_designware.0 on"
pass "sleep hook skips pre and on post re-applies tuning and resets ELAN07AC touchpad"
