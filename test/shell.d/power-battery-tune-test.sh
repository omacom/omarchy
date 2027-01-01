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
  local root=$1 writeback=${2:-1500} hda_power_save=${3:-10} nmi_watchdog=${4:-0}
  mkdir -p \
    "$root/sys/module/snd_hda_intel/parameters" \
    "$root/sys/class/scsi_host/host0" \
    "$root/sys/class/scsi_host/host1" \
    "$root/sys/class/scsi_host/host2" \
    "$root/proc/sys/vm" \
    "$root/proc/sys/kernel"

  printf '%s\n' "$hda_power_save" >"$root/sys/module/snd_hda_intel/parameters/power_save"
  printf 'Y\n' >"$root/sys/module/snd_hda_intel/parameters/power_save_controller"
  printf 'med_power_with_dipm\n' >"$root/sys/class/scsi_host/host0/link_power_management_policy"
  printf 'min_power_with_partial\n' >"$root/sys/class/scsi_host/host1/link_power_management_policy"
  printf 'min_power\n' >"$root/sys/class/scsi_host/host2/link_power_management_policy"
  printf '%s\n' "$writeback" >"$root/proc/sys/vm/dirty_writeback_centisecs"
  printf '%s\n' "$nmi_watchdog" >"$root/proc/sys/kernel/nmi_watchdog"
}

assert_sata_untouched() {
  local root=$1 label=$2
  assert_file_eq "$root/sys/class/scsi_host/host0/link_power_management_policy" "med_power_with_dipm" "$label (host0)"
  assert_file_eq "$root/sys/class/scsi_host/host1/link_power_management_policy" "min_power_with_partial" "$label (host1)"
  assert_file_eq "$root/sys/class/scsi_host/host2/link_power_management_policy" "min_power" "$label (host2)"
}

run_tune() {
  local root=$1
  shift
  OMARCHY_POWER_TUNE_SYSFS_ROOT="$root/sys" \
    OMARCHY_POWER_TUNE_PROC_ROOT="$root/proc" \
    OMARCHY_POWER_TUNE_LOCK="$root/lock" \
    OMARCHY_POWER_TUNE_STATE_FILE="$root/hda-power-save" \
    "$ROOT/bin/omarchy-power-battery-tune" "$@"
}

assert_file_eq() {
  local path=$1 expected=$2 label=$3
  local actual
  actual=$(<"$path")
  [[ $actual == "$expected" ]] || fail "$label (expected '$expected', got '$actual')"
}

assert_absent() {
  local path=$1 label=$2
  [[ ! -e $path && ! -L $path ]] || fail "$label (unexpectedly exists: $path)"
}

# 1. Boot-default AC-only events leave HDA power_save and all SATA policies untouched.
case_dir="$test_tmp/ac-boot-defaults"
seed_knobs "$case_dir" 1500 10 0
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 1
run_tune "$case_dir" auto
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "AC preserves boot default HDA power_save=10"
assert_sata_untouched "$case_dir" "AC leaves SATA ALPM boot defaults untouched"
assert_absent "$case_dir/hda-power-save" "AC without prior battery transition creates no state file"
pass "AC events leave linux-omarchy HDA and SATA boot defaults untouched"

# 2. Battery -> repeated battery -> AC -> AC round-trip with linux-omarchy defaults.
case_dir="$test_tmp/battery-round-trip"
seed_knobs "$case_dir" 500 10 1
printf 'N\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller"
run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "battery sets HDA power_save=1"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "battery sets HDA power_save_controller=Y"
assert_sata_untouched "$case_dir" "battery leaves SATA ALPM policies untouched"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "battery raises dirty_writeback_centisecs to 1500"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "0" "battery disables nmi_watchdog"
assert_file_eq "$case_dir/hda-power-save" "10" "battery saves pre-battery HDA power_save=10"

run_tune "$case_dir" battery
assert_file_eq "$case_dir/hda-power-save" "10" "repeated battery transition keeps saved pre-battery HDA power_save=10"

run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "ac restores saved HDA power_save=10"
assert_absent "$case_dir/hda-power-save" "ac clears saved HDA power_save state after restore"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "ac leaves HDA power_save_controller=Y for dGPU runtime PM"
assert_sata_untouched "$case_dir" "ac leaves SATA ALPM policies untouched"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "ac preserves dirty_writeback_centisecs=1500"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "0" "ac leaves nmi_watchdog untouched"

# User changes HDA power_save on AC to 25; repeated AC leaves it alone and battery/AC round-trips it.
printf '25\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save"
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "25" "ac without saved state preserves custom HDA power_save=25"
run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "battery lowers custom HDA power_save to 1"
assert_file_eq "$case_dir/hda-power-save" "25" "battery saves custom HDA power_save=25"
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "25" "ac restores custom HDA power_save=25"
assert_absent "$case_dir/hda-power-save" "ac clears state file after restoring custom value"
pass "battery and AC transitions save and restore HDA power_save without touching SATA ALPM"

# 3. Custom power_save=0 round-trips 0 -> 1 -> 0, and power_save=1 stays 1 without a state file.
case_dir="$test_tmp/custom-zero-and-one"
seed_knobs "$case_dir" 1500 0 0
run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "battery sets power_save from 0 to 1"
assert_file_eq "$case_dir/hda-power-save" "0" "battery saves custom power_save=0"
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "ac restores custom power_save=0"
assert_absent "$case_dir/hda-power-save" "ac removes state file after restoring 0"

printf '1\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save"
run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "battery keeps power_save=1"
assert_absent "$case_dir/hda-power-save" "battery creates no state file when power_save is already 1"
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "ac keeps power_save=1 when no state file exists"
pass "custom HDA power_save=0 round-trips cleanly and power_save=1 skips state creation"

# 4. Battery mode preserves higher platform/user dirty_writeback_centisecs values (> 1500).
case_dir="$test_tmp/battery-preserve-writeback"
seed_knobs "$case_dir" 3000 10 0
run_tune "$case_dir" battery
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "3000" "battery does not lower dirty_writeback_centisecs below existing higher value"
pass "battery mode preserves higher existing dirty_writeback_centisecs"

# 5. Auto mode with multi-port USB-C (one offline, one online) chooses AC and restores HDA power_save=10.
case_dir="$test_tmp/auto-usbc-ac"
seed_knobs "$case_dir" 1500 10 0
run_tune "$case_dir" battery
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
add_power_supply "$case_dir" usbc1 USB 0 System
add_power_supply "$case_dir" usbc2 USB_PD 1 System
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "multi-port USB-C online restores HDA power_save=10"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "multi-port USB-C AC preserves power_save_controller=Y"
assert_sata_untouched "$case_dir" "multi-port USB-C online leaves SATA ALPM untouched"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "multi-port USB-C online preserves dirty_writeback_centisecs=1500"
pass "auto mode with any online USB-C/Mains supply selects AC"

# 6. Auto mode and status treat USB-C PPS (type=USB, online=2) as external AC power.
case_dir="$test_tmp/auto-usbc-pps"
seed_knobs "$case_dir" 1500 10 0
run_tune "$case_dir" battery
add_power_supply "$case_dir" BAT0 Battery "" System 1 Charging
add_power_supply "$case_dir" usbc_pps USB 2 System
pps_status=$(run_tune "$case_dir" status)
grep -qxF "power_source=ac" <<<"$pps_status" || fail "status reports power_source=ac for USB-C PPS (online=2)" "$pps_status"
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "USB-C PPS online=2 restores HDA power_save=10"
assert_sata_untouched "$case_dir" "USB-C PPS online=2 leaves SATA ALPM untouched"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "USB-C PPS online=2 preserves dirty_writeback_centisecs=1500"
pass "auto mode and status treat USB-C PPS (online=2) as AC power"

# 7. Auto mode with USB-C PPS online=2 and no battery status file also chooses AC.
case_dir="$test_tmp/auto-usbc-pps-nostatus"
seed_knobs "$case_dir" 1500 10 0
run_tune "$case_dir" battery
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" usbc_pps USB 2 System
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "USB-C PPS online=2 without battery status restores HDA power_save=10"
pass "auto mode with USB-C PPS online=2 and no battery status file selects AC"

# 8. Auto mode with USB-C reverse charging (USB online=1 while system battery is Discharging) chooses battery.
case_dir="$test_tmp/auto-usbc-reverse"
seed_knobs "$case_dir" 500 10 1
add_power_supply "$case_dir" BAT0 Battery "" System 1 Discharging
add_power_supply "$case_dir" usbc_out USB 1 System
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "reverse-charging USB while battery discharges chooses battery"
assert_file_eq "$case_dir/hda-power-save" "10" "reverse-charging USB saves pre-battery power_save=10"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "reverse-charging USB while battery discharges raises writeback"
pass "auto mode with USB online while system battery is discharging selects battery"

# 9. Auto mode with all external supplies offline and a system battery chooses battery
# (ignoring Device-scoped USB supplies).
case_dir="$test_tmp/auto-battery"
seed_knobs "$case_dir" 500 10 1
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
add_power_supply "$case_dir" usbc1 USB 0 System
add_power_supply "$case_dir" mouse_usb USB 1 Device
run_tune "$case_dir"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "default no-arg invocation uses auto mode and chooses battery"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "all external supplies offline sets controller=Y"
assert_sata_untouched "$case_dir" "all external supplies offline leaves SATA ALPM untouched"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "all external supplies offline sets writeback=1500"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "0" "all external supplies offline sets nmi_watchdog=0"
pass "auto mode with battery present and all system external supplies offline selects battery"

# 10. Desktop without a present system battery (Mains online + Device-scoped mouse battery
# + absent BAT0 present=0) is a complete no-op in auto mode.
case_dir="$test_tmp/auto-desktop-noop"
seed_knobs "$case_dir" 1500 10 1
printf '1\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save"
printf 'Y\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller"
printf '2000\n' >"$case_dir/proc/sys/vm/dirty_writeback_centisecs"
printf '1\n' >"$case_dir/proc/sys/kernel/nmi_watchdog"
add_power_supply "$case_dir" AC0 Mains 1
add_power_supply "$case_dir" hidpp_battery_0 Battery "" Device
add_power_supply "$case_dir" BAT0 Battery "" System 0
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "desktop auto is a no-op for HDA power_save"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "desktop auto is a no-op for HDA power_save_controller"
assert_sata_untouched "$case_dir" "desktop auto is a no-op for SATA ALPM"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "2000" "desktop auto is a no-op for dirty_writeback_centisecs"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "1" "desktop auto is a no-op for nmi_watchdog"
assert_absent "$case_dir/hda-power-save" "desktop auto creates no state file"
pass "auto mode on desktop without a present system battery is a clean no-op"

# 11. Missing, read-only, and symlinked sysfs/procfs/state paths are skipped gracefully.
case_dir="$test_tmp/missing-and-ro"
mkdir -p \
  "$case_dir/sys/module/snd_hda_intel/parameters" \
  "$case_dir/proc/sys/vm" \
  "$case_dir/proc/sys/kernel"
printf '10\n' >"$case_dir/sys/module/snd_hda_intel/parameters/power_save"
chmod 444 "$case_dir/sys/module/snd_hda_intel/parameters/power_save"
printf 'untouched\n' >"$case_dir/controller-target"
ln -s "$case_dir/controller-target" "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller"
printf 'untouched\n' >"$case_dir/watchdog-target"
ln -s "$case_dir/watchdog-target" "$case_dir/proc/sys/kernel/nmi_watchdog"
printf '500\n' >"$case_dir/proc/sys/vm/dirty_writeback_centisecs"

run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "read-only power_save is skipped"
assert_absent "$case_dir/hda-power-save" "read-only power_save creates no state file"
assert_file_eq "$case_dir/controller-target" "untouched" "symlinked power_save_controller target is never followed"
assert_file_eq "$case_dir/watchdog-target" "untouched" "symlinked nmi_watchdog target is never followed"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "writable sibling knob is still applied"

case_dir="$test_tmp/symlink-state"
seed_knobs "$case_dir" 500 10 1
printf 'untouched\n' >"$case_dir/state-target"
ln -s "$case_dir/state-target" "$case_dir/hda-power-save"
run_tune "$case_dir" battery
assert_file_eq "$case_dir/state-target" "untouched" "symlinked state file target is never followed on battery"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "battery does not lower power_save when state file is a symlink"
run_tune "$case_dir" ac
assert_file_eq "$case_dir/state-target" "untouched" "symlinked state file target is never followed on ac"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "ac leaves power_save untouched when state file is a symlink"
pass "missing, read-only, and symlinked knobs and state files are skipped without failing"

# 12. Corrupt state files are cleaned up on AC and replaced on battery.
case_dir="$test_tmp/corrupt-state"
seed_knobs "$case_dir" 500 10 1
printf 'not-a-number\n' >"$case_dir/hda-power-save"
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "corrupt state file on ac does not modify power_save"
assert_absent "$case_dir/hda-power-save" "corrupt state file on ac is removed"

printf 'not-a-number\n' >"$case_dir/hda-power-save"
run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "corrupt state file on battery still lowers power_save"
assert_file_eq "$case_dir/hda-power-save" "10" "corrupt state file on battery is replaced with current power_save"
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "ac restores replaced value after corrupt state"
assert_absent "$case_dir/hda-power-save" "ac removes state file after restoring replaced value"
pass "corrupt state files are ignored/cleaned on AC and replaced on battery"

# 13. Status subcommand prints detected state and values without mutating files or creating state.
case_dir="$test_tmp/status"
seed_knobs "$case_dir" 1500 10 1
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
status_out=$(run_tune "$case_dir" status)
grep -qxF "power_source=battery" <<<"$status_out" || fail "status reports power_source=battery" "$status_out"
grep -qxF "snd_hda_intel.power_save=10" <<<"$status_out" || fail "status reports current HDA power_save" "$status_out"
grep -qxF "snd_hda_intel.power_save_controller=Y" <<<"$status_out" || fail "status reports current HDA power_save_controller" "$status_out"
if grep -q '^scsi_host\.' <<<"$status_out"; then
  fail "status must not report scsi_host ALPM knobs" "$status_out"
fi
grep -qxF "vm.dirty_writeback_centisecs=1500" <<<"$status_out" || fail "status reports dirty_writeback_centisecs" "$status_out"
grep -qxF "kernel.nmi_watchdog=1" <<<"$status_out" || fail "status reports nmi_watchdog" "$status_out"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "10" "status does not mutate knobs"
assert_absent "$case_dir/hda-power-save" "status does not create state file"
assert_absent "$case_dir/lock" "status does not create lock file"
pass "status subcommand reports detected state and current knob values read-only"

# 14. Invalid arguments are rejected.
if run_tune "$case_dir" bogus 2>/dev/null || run_tune "$case_dir" auto extra 2>/dev/null; then
  fail "invalid or extra arguments must fail"
fi
pass "invalid and extra arguments are rejected"

# 15. udev rule syntax and binary path check.
rule_file="$ROOT/etc/udev/rules.d/99-omarchy-battery-power-tune.rules"
[[ -f $rule_file ]] || fail "udev rule file must exist"
[[ -x $ROOT/bin/omarchy-power-battery-tune ]] || fail "bin/omarchy-power-battery-tune must be executable"
bash -n "$ROOT/bin/omarchy-power-battery-tune" || fail "bin/omarchy-power-battery-tune must parse cleanly"
if command -v udevadm >/dev/null 2>&1; then
  udevadm verify --no-style "$rule_file" >/dev/null || fail "udevadm verify rejected $rule_file"
fi
pass "udev rule and binary metadata/syntax checks pass"
