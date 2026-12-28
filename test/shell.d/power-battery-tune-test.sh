#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "running as root; skipping mocked sysfs/procfs checks because root ignores caller overrides"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'chmod -R u+w "$test_tmp" 2>/dev/null || true; rm -rf "$test_tmp"' EXIT

add_power_supply() {
  local root=$1 name=$2 type=$3 online=${4:-} scope=${5:-} present=${6:-} status=${7:-}
  mkdir -p "$root/sys/class/power_supply/$name"
  printf '%s\n' "$type" >"$root/sys/class/power_supply/$name/type"
  [[ -z $online ]] || printf '%s\n' "$online" >"$root/sys/class/power_supply/$name/online"
  [[ -z $scope ]] || printf '%s\n' "$scope" >"$root/sys/class/power_supply/$name/scope"
  [[ -z $present ]] || printf '%s\n' "$present" >"$root/sys/class/power_supply/$name/present"
  [[ -z $status ]] || printf '%s\n' "$status" >"$root/sys/class/power_supply/$name/status"
}

seed_knobs() {
  local root=$1 writeback=${2:-1500}
  mkdir -p \
    "$root/sys/module/snd_hda_intel/parameters" \
    "$root/sys/class/scsi_host/host0" \
    "$root/sys/class/scsi_host/host1" \
    "$root/proc/sys/vm" \
    "$root/proc/sys/kernel"

  printf '0\n' >"$root/sys/module/snd_hda_intel/parameters/power_save"
  printf 'Y\n' >"$root/sys/module/snd_hda_intel/parameters/power_save_controller"
  printf 'max_performance\n' >"$root/sys/class/scsi_host/host0/link_power_management_policy"
  printf '00004017\n' >"$root/sys/class/scsi_host/host0/ahci_port_cmd"
  printf 'max_performance\n' >"$root/sys/class/scsi_host/host1/link_power_management_policy"
  printf '00204017\n' >"$root/sys/class/scsi_host/host1/ahci_port_cmd"
  printf '%s\n' "$writeback" >"$root/proc/sys/vm/dirty_writeback_centisecs"
  printf '1\n' >"$root/proc/sys/kernel/nmi_watchdog"
}

run_tune() {
  local root=$1
  shift
  OMARCHY_POWER_TUNE_SYSFS_ROOT="$root/sys" \
    OMARCHY_POWER_TUNE_PROC_ROOT="$root/proc" \
    OMARCHY_POWER_TUNE_LOCK="$root/lock" \
    "$ROOT/bin/omarchy-power-battery-tune" "$@"
}

assert_file_eq() {
  local path=$1 expected=$2 label=$3
  local actual
  actual=$(<"$path")
  [[ $actual == "$expected" ]] || fail "$label (expected '$expected', got '$actual')"
}

# 1. Battery mode writes all four knob families, raises low writeback to 1500, and skips external eSATA ports.
case_dir="$test_tmp/battery-mode"
seed_knobs "$case_dir" 500
printf 'N\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller"
run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "battery sets HDA power_save=1"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "battery sets HDA power_save_controller=Y"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "med_power_with_dipm" "battery sets internal host0 ALPM"
assert_file_eq "$case_dir/sys/class/scsi_host/host1/link_power_management_policy" "max_performance" "battery skips external eSATA host1"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "battery raises dirty_writeback_centisecs to 1500"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "0" "battery disables nmi_watchdog"
pass "battery mode applies all four power-saving knob families and skips external eSATA ports"

# 2. AC mode restores codec power_save and SATA ALPM while preserving power_save_controller=Y
# (so discrete GPUs sharing HDA HDMI audio can suspend), dirty_writeback_centisecs=1500
# (Omarchy sysctl default), and nmi_watchdog=0.
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "ac restores HDA power_save=0"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "ac leaves HDA power_save_controller=Y for dGPU runtime PM"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "max_performance" "ac restores host0 ALPM"
assert_file_eq "$case_dir/sys/class/scsi_host/host1/link_power_management_policy" "max_performance" "ac leaves host1 ALPM untouched"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "ac preserves dirty_writeback_centisecs=1500"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "0" "ac leaves nmi_watchdog untouched"
pass "ac mode restores AC values without regressing dGPU HDA suspend, writeback sysctl, or nmi_watchdog"

# 3. Battery mode preserves higher platform/user dirty_writeback_centisecs values (> 1500).
case_dir="$test_tmp/battery-preserve-writeback"
seed_knobs "$case_dir" 3000
run_tune "$case_dir" battery
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "3000" "battery does not lower dirty_writeback_centisecs below existing higher value"
pass "battery mode preserves higher existing dirty_writeback_centisecs"

# 4. Auto mode with multi-port USB-C (one offline, one online) chooses AC and preserves sysctl/HDA controller.
case_dir="$test_tmp/auto-usbc-ac"
seed_knobs "$case_dir" 1500
run_tune "$case_dir" battery
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
add_power_supply "$case_dir" usbc1 USB 0 System
add_power_supply "$case_dir" usbc2 USB_PD 1 System
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "multi-port USB-C online chooses AC"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "multi-port USB-C AC preserves power_save_controller=Y"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "max_performance" "multi-port USB-C online sets max_performance"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "multi-port USB-C online preserves dirty_writeback_centisecs=1500"
pass "auto mode with any online USB-C/Mains supply selects AC"

# 5. Auto mode and status treat USB-C PPS (type=USB, online=2) as external AC power.
case_dir="$test_tmp/auto-usbc-pps"
seed_knobs "$case_dir" 1500
run_tune "$case_dir" battery
add_power_supply "$case_dir" BAT0 Battery "" System 1 Charging
add_power_supply "$case_dir" usbc_pps USB 2 System
pps_status=$(run_tune "$case_dir" status)
grep -qxF "power_source=ac" <<<"$pps_status" || fail "status reports power_source=ac for USB-C PPS (online=2)" "$pps_status"
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "USB-C PPS online=2 chooses AC"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "max_performance" "USB-C PPS online=2 sets max_performance"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "USB-C PPS online=2 preserves dirty_writeback_centisecs=1500"
pass "auto mode and status treat USB-C PPS (online=2) as AC power"

# 6. Auto mode with USB-C PPS online=2 and no battery status file also chooses AC.
case_dir="$test_tmp/auto-usbc-pps-nostatus"
seed_knobs "$case_dir" 1500
run_tune "$case_dir" battery
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" usbc_pps USB 2 System
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "USB-C PPS online=2 without battery status chooses AC"
pass "auto mode with USB-C PPS online=2 and no battery status file selects AC"

# 7. Auto mode with USB-C reverse charging (USB online=1 while system battery is Discharging) chooses battery.
case_dir="$test_tmp/auto-usbc-reverse"
seed_knobs "$case_dir" 500
add_power_supply "$case_dir" BAT0 Battery "" System 1 Discharging
add_power_supply "$case_dir" usbc_out USB 1 System
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "reverse-charging USB while battery discharges chooses battery"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "reverse-charging USB while battery discharges raises writeback"
pass "auto mode with USB online while system battery is discharging selects battery"

# 8. Auto mode with all external supplies offline and a system battery chooses battery
# (ignoring Device-scoped USB supplies).
case_dir="$test_tmp/auto-battery"
seed_knobs "$case_dir" 500
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
add_power_supply "$case_dir" usbc1 USB 0 System
add_power_supply "$case_dir" mouse_usb USB 1 Device
run_tune "$case_dir"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "default no-arg invocation uses auto mode and chooses battery"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "all external supplies offline sets controller=Y"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "med_power_with_dipm" "all external supplies offline sets ALPM"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "all external supplies offline sets writeback=1500"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "0" "all external supplies offline sets nmi_watchdog=0"
pass "auto mode with battery present and all system external supplies offline selects battery"

# 9. Desktop without a present system battery (Mains online + Device-scoped mouse battery
# + absent BAT0 present=0) is a complete no-op in auto mode.
case_dir="$test_tmp/auto-desktop-noop"
seed_knobs "$case_dir" 1500
printf '1\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save"
printf 'Y\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller"
printf 'min_power\n' >"$case_dir/sys/class/scsi_host/host0/link_power_management_policy"
printf '2000\n' >"$case_dir/proc/sys/vm/dirty_writeback_centisecs"
printf '1\n' >"$case_dir/proc/sys/kernel/nmi_watchdog"
add_power_supply "$case_dir" AC0 Mains 1
add_power_supply "$case_dir" hidpp_battery_0 Battery "" Device
add_power_supply "$case_dir" BAT0 Battery "" System 0
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "desktop auto is a no-op for HDA power_save"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "desktop auto is a no-op for HDA power_save_controller"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "min_power" "desktop auto is a no-op for SATA ALPM"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "2000" "desktop auto is a no-op for dirty_writeback_centisecs"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "1" "desktop auto is a no-op for nmi_watchdog"
pass "auto mode on desktop without a present system battery is a clean no-op"

# 10. Missing, read-only, and symlinked sysfs/procfs paths are skipped gracefully.
case_dir="$test_tmp/missing-and-ro"
mkdir -p \
  "$case_dir/sys/module/snd_hda_intel/parameters" \
  "$case_dir/sys/class/scsi_host/host0" \
  "$case_dir/proc/sys/vm"
printf '0\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save"
chmod 444 "$case_dir/sys/module/snd_hda_intel/parameters/power_save"
printf 'untouched\n' >"$case_dir/symlink-target"
ln -s "$case_dir/symlink-target" "$case_dir/sys/class/scsi_host/host0/link_power_management_policy"
printf '500\n' >"$case_dir/proc/sys/vm/dirty_writeback_centisecs"
# Intentionally omit power_save_controller and proc/sys/kernel/nmi_watchdog.

run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "read-only file is skipped"
assert_file_eq "$case_dir/symlink-target" "untouched" "symlink target is never followed"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "writable sibling knob is still applied"
pass "missing, read-only, and symlinked knobs are skipped without failing"

# 11. Status subcommand prints detected state and values without mutating files.
case_dir="$test_tmp/status"
seed_knobs "$case_dir" 1500
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
status_out=$(run_tune "$case_dir" status)
grep -qxF "power_source=battery" <<<"$status_out" || fail "status reports power_source=battery" "$status_out"
grep -qxF "snd_hda_intel.power_save=0" <<<"$status_out" || fail "status reports current HDA power_save" "$status_out"
grep -qxF "scsi_host.host0.link_power_management_policy=max_performance" <<<"$status_out" || fail "status reports host0 ALPM" "$status_out"
grep -qxF "vm.dirty_writeback_centisecs=1500" <<<"$status_out" || fail "status reports dirty_writeback_centisecs" "$status_out"
grep -qxF "kernel.nmi_watchdog=1" <<<"$status_out" || fail "status reports nmi_watchdog" "$status_out"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "status does not mutate knobs"
pass "status subcommand reports detected state and current knob values read-only"

# 12. Invalid arguments are rejected.
if run_tune "$case_dir" bogus 2>/dev/null || run_tune "$case_dir" auto extra 2>/dev/null; then
  fail "invalid or extra arguments must fail"
fi
pass "invalid and extra arguments are rejected"

# 13. udev rule syntax and binary path check.
rule_file="$ROOT/etc/udev/rules.d/99-omarchy-battery-power-tune.rules"
[[ -f $rule_file ]] || fail "udev rule file must exist"
[[ -x $ROOT/bin/omarchy-power-battery-tune ]] || fail "bin/omarchy-power-battery-tune must be executable"
bash -n "$ROOT/bin/omarchy-power-battery-tune" || fail "bin/omarchy-power-battery-tune must parse cleanly"
if command -v udevadm >/dev/null 2>&1; then
  udevadm verify --no-style "$rule_file" >/dev/null || fail "udevadm verify rejected $rule_file"
fi
pass "udev rule and binary metadata/syntax checks pass"
