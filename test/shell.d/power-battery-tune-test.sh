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
  local root=$1 name=$2 type=$3 online=${4:-} scope=${5:-}
  mkdir -p "$root/sys/class/power_supply/$name"
  printf '%s\n' "$type" >"$root/sys/class/power_supply/$name/type"
  [[ -z $online ]] || printf '%s\n' "$online" >"$root/sys/class/power_supply/$name/online"
  [[ -z $scope ]] || printf '%s\n' "$scope" >"$root/sys/class/power_supply/$name/scope"
}

seed_knobs() {
  local root=$1
  mkdir -p \
    "$root/sys/module/snd_hda_intel/parameters" \
    "$root/sys/class/scsi_host/host0" \
    "$root/sys/class/scsi_host/host1" \
    "$root/proc/sys/vm" \
    "$root/proc/sys/kernel"

  printf '0\n' >"$root/sys/module/snd_hda_intel/parameters/power_save"
  printf 'N\n' >"$root/sys/module/snd_hda_intel/parameters/power_save_controller"
  printf 'max_performance\n' >"$root/sys/class/scsi_host/host0/link_power_management_policy"
  printf '00004017\n' >"$root/sys/class/scsi_host/host0/ahci_port_cmd"
  printf 'max_performance\n' >"$root/sys/class/scsi_host/host1/link_power_management_policy"
  printf '00204017\n' >"$root/sys/class/scsi_host/host1/ahci_port_cmd"
  printf '500\n' >"$root/proc/sys/vm/dirty_writeback_centisecs"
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

# 1. Battery mode writes all four knob families and skips external eSATA ports.
case_dir="$test_tmp/battery-mode"
seed_knobs "$case_dir"
run_tune "$case_dir" battery
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "1" "battery sets HDA power_save=1"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "Y" "battery sets HDA power_save_controller=Y"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "med_power_with_dipm" "battery sets internal host0 ALPM"
assert_file_eq "$case_dir/sys/class/scsi_host/host1/link_power_management_policy" "max_performance" "battery skips external eSATA host1"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "1500" "battery sets dirty_writeback_centisecs=1500"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "0" "battery disables nmi_watchdog"
pass "battery mode applies all four power-saving knob families and skips external eSATA ports"

# 2. AC mode restores AC values cleanly and leaves nmi_watchdog disabled.
run_tune "$case_dir" ac
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "ac restores HDA power_save=0"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save_controller" "N" "ac restores HDA power_save_controller=N"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "max_performance" "ac restores host0 ALPM"
assert_file_eq "$case_dir/sys/class/scsi_host/host1/link_power_management_policy" "max_performance" "ac restores host1 ALPM"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "500" "ac restores dirty_writeback_centisecs=500"
assert_file_eq "$case_dir/proc/sys/kernel/nmi_watchdog" "0" "ac leaves nmi_watchdog untouched"
pass "ac mode restores AC values cleanly without re-enabling nmi_watchdog"

# 3. Auto mode with multi-port USB-C (one offline, one online) chooses AC.
case_dir="$test_tmp/auto-usbc-ac"
seed_knobs "$case_dir"
run_tune "$case_dir" battery
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
add_power_supply "$case_dir" usbc1 USB 0 System
add_power_supply "$case_dir" usbc2 USB_PD 1 System
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "multi-port USB-C online chooses AC"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "max_performance" "multi-port USB-C online sets max_performance"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "500" "multi-port USB-C online sets dirty_writeback_centisecs=500"
pass "auto mode with any online USB-C/Mains supply selects AC"

# 4. Auto mode with all external supplies offline and a system battery chooses battery
# (ignoring Device-scoped USB supplies).
case_dir="$test_tmp/auto-battery"
seed_knobs "$case_dir"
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

# 5. Desktop without a system battery (only a Device-scoped mouse battery) chooses AC.
case_dir="$test_tmp/auto-desktop"
seed_knobs "$case_dir"
run_tune "$case_dir" battery
add_power_supply "$case_dir" hidpp_battery_0 Battery "" Device
run_tune "$case_dir" auto
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "desktop without system battery stays AC"
assert_file_eq "$case_dir/sys/class/scsi_host/host0/link_power_management_policy" "max_performance" "desktop stays max_performance"
assert_file_eq "$case_dir/proc/sys/vm/dirty_writeback_centisecs" "500" "desktop stays dirty_writeback_centisecs=500"
pass "auto mode on desktop without system battery selects AC"

# 6. Missing, read-only, and symlinked sysfs/procfs paths are skipped gracefully.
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

# 7. Status subcommand prints detected state and values without mutating files.
case_dir="$test_tmp/status"
seed_knobs "$case_dir"
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
status_out=$(run_tune "$case_dir" status)
grep -qxF "power_source=battery" <<<"$status_out" || fail "status reports power_source=battery" "$status_out"
grep -qxF "snd_hda_intel.power_save=0" <<<"$status_out" || fail "status reports current HDA power_save" "$status_out"
grep -qxF "scsi_host.host0.link_power_management_policy=max_performance" <<<"$status_out" || fail "status reports host0 ALPM" "$status_out"
grep -qxF "vm.dirty_writeback_centisecs=500" <<<"$status_out" || fail "status reports dirty_writeback_centisecs" "$status_out"
grep -qxF "kernel.nmi_watchdog=1" <<<"$status_out" || fail "status reports nmi_watchdog" "$status_out"
assert_file_eq "$case_dir/sys/module/snd_hda_intel/parameters/power_save" "0" "status does not mutate knobs"
pass "status subcommand reports detected state and current knob values read-only"

# 8. Invalid arguments are rejected.
if run_tune "$case_dir" bogus 2>/dev/null || run_tune "$case_dir" auto extra 2>/dev/null; then
  fail "invalid or extra arguments must fail"
fi
pass "invalid and extra arguments are rejected"

# 9. udev rule syntax and binary path check.
rule_file="$ROOT/etc/udev/rules.d/99-omarchy-battery-power-tune.rules"
[[ -f $rule_file ]] || fail "udev rule file must exist"
[[ -x $ROOT/bin/omarchy-power-battery-tune ]] || fail "bin/omarchy-power-battery-tune must be executable"
bash -n "$ROOT/bin/omarchy-power-battery-tune" || fail "bin/omarchy-power-battery-tune must parse cleanly"
if command -v udevadm >/dev/null 2>&1; then
  udevadm verify --no-style "$rule_file" >/dev/null || fail "udevadm verify rejected $rule_file"
fi
pass "udev rule and binary metadata/syntax checks pass"
