#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_platform_fixtures "the Apple Intel thermald fixtures"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_proc="$test_tmp/empty-proc"
fake_sys="$test_tmp/empty-sys"
mkdir -p "$fake_proc" "$fake_sys"

make_cpuinfo() {
  local path=$1 vendor=$2 model=$3
  printf 'vendor_id\t: %s\nmodel\t\t: %s\n' "$vendor" "$model" >"$path"
}

make_battery() {
  local dir=$1
  mkdir -p "$dir/BAT0"
  printf '1\n' >"$dir/BAT0/present"
  printf 'Battery\n' >"$dir/BAT0/type"
}

run_thermald_leaf() {
  local vendor_file=$1 cpuinfo_file=$2 ps_dir=$3 acpi_dir=$4 conf_dir=$5
  PATH="$ROOT/bin:$PATH" \
    OMARCHY_PROC_ROOT="$fake_proc" \
    OMARCHY_SYS_ROOT="$fake_sys" \
    OMARCHY_DMI_VENDOR_PATH="$vendor_file" \
    OMARCHY_CPUINFO_PATH="$cpuinfo_file" \
    OMARCHY_POWER_SUPPLY_PATH="$ps_dir" \
    OMARCHY_ACPI_DEVICES_PATH="$acpi_dir" \
    OMARCHY_THERMALD_CONF_DIR="$conf_dir" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-thermald.sh"
}

# 1. Intel MacBook (Sandy Bridge+, no DPTF) receives thermal-conf.xml fallback.
apple_dir="$test_tmp/apple"
mkdir -p "$apple_dir/acpi" "$apple_dir/conf"
printf 'Apple Inc.\n' >"$apple_dir/sys_vendor"
make_cpuinfo "$apple_dir/cpuinfo" "GenuineIntel" "61"
make_battery "$apple_dir/ps"

run_thermald_leaf "$apple_dir/sys_vendor" "$apple_dir/cpuinfo" "$apple_dir/ps" "$apple_dir/acpi" "$apple_dir/conf"
conf="$apple_dir/conf/thermal-conf.xml"
[[ -f $conf ]] || fail "Intel MacBook without DPTF writes thermal-conf.xml"
grep -qF '<SensorType>x86_pkg_temp</SensorType>' "$conf" ||
  fail "thermal-conf.xml must bind SensorType x86_pkg_temp" "$(cat "$conf")"
grep -qF '<type>rapl_controller</type>' "$conf" ||
  fail "thermal-conf.xml must bind rapl_controller" "$(cat "$conf")"
pass "Intel MacBook without DPTF writes thermal-conf.xml with x86_pkg_temp and rapl_controller"

# 2. Existing user/admin thermal-conf.xml is never overwritten.
printf '<custom/>\n' >"$conf"
run_thermald_leaf "$apple_dir/sys_vendor" "$apple_dir/cpuinfo" "$apple_dir/ps" "$apple_dir/acpi" "$apple_dir/conf"
[[ $(<"$conf") == "<custom/>" ]] || fail "existing thermal-conf.xml must be preserved"
pass "existing thermal-conf.xml is preserved"

rm "$conf"
ln -s "$apple_dir/missing-custom.xml" "$conf"
run_thermald_leaf "$apple_dir/sys_vendor" "$apple_dir/cpuinfo" "$apple_dir/ps" "$apple_dir/acpi" "$apple_dir/conf"
[[ -L $conf ]] || fail "administrator-managed thermal-conf.xml symlink must be preserved"
pass "administrator-managed thermal-conf.xml symlink is preserved even when its target is absent"

# 3. Non-Apple Intel laptop is skipped.
non_apple="$test_tmp/non-apple"
mkdir -p "$non_apple/acpi" "$non_apple/conf"
printf 'LENOVO\n' >"$non_apple/sys_vendor"
make_cpuinfo "$non_apple/cpuinfo" "GenuineIntel" "140"
make_battery "$non_apple/ps"

run_thermald_leaf "$non_apple/sys_vendor" "$non_apple/cpuinfo" "$non_apple/ps" "$non_apple/acpi" "$non_apple/conf"
[[ ! -e $non_apple/conf/thermal-conf.xml ]] || fail "non-Apple Intel laptop must not receive Apple thermal-conf.xml"
pass "non-Apple Intel laptop is skipped"

# 4. Intel Mac with DPTF ACPI device present is skipped.
with_dptf="$test_tmp/with-dptf"
mkdir -p "$with_dptf/acpi/INT3400:00" "$with_dptf/conf"
printf 'Apple Inc.\n' >"$with_dptf/sys_vendor"
make_cpuinfo "$with_dptf/cpuinfo" "GenuineIntel" "158"
make_battery "$with_dptf/ps"

run_thermald_leaf "$with_dptf/sys_vendor" "$with_dptf/cpuinfo" "$with_dptf/ps" "$with_dptf/acpi" "$with_dptf/conf"
[[ ! -e $with_dptf/conf/thermal-conf.xml ]] || fail "machine exposing INT3400 DPTF must not receive fallback thermal-conf.xml"
pass "machine exposing DPTF is skipped"

# 5. Intel Mac desktop without a battery is skipped (matches intel/thermald.sh).
desktop="$test_tmp/desktop"
mkdir -p "$desktop/acpi" "$desktop/ps" "$desktop/conf"
printf 'Apple Inc.\n' >"$desktop/sys_vendor"
make_cpuinfo "$desktop/cpuinfo" "GenuineIntel" "158"

run_thermald_leaf "$desktop/sys_vendor" "$desktop/cpuinfo" "$desktop/ps" "$desktop/acpi" "$desktop/conf"
[[ ! -e $desktop/conf/thermal-conf.xml ]] || fail "Intel Mac without a battery must be skipped"
pass "Intel Mac without a battery is skipped"

# 6. Pre-Sandy-Bridge Intel Mac (model < 42) is skipped.
old_cpu="$test_tmp/old-cpu"
mkdir -p "$old_cpu/acpi" "$old_cpu/conf"
printf 'Apple Inc.\n' >"$old_cpu/sys_vendor"
make_cpuinfo "$old_cpu/cpuinfo" "GenuineIntel" "23"
make_battery "$old_cpu/ps"

run_thermald_leaf "$old_cpu/sys_vendor" "$old_cpu/cpuinfo" "$old_cpu/ps" "$old_cpu/acpi" "$old_cpu/conf"
[[ ! -e $old_cpu/conf/thermal-conf.xml ]] || fail "pre-Sandy-Bridge Intel Mac must be skipped"
pass "pre-Sandy-Bridge Intel Mac is skipped"

# 7. Non-Intel CPU is skipped.
non_intel="$test_tmp/non-intel"
mkdir -p "$non_intel/acpi" "$non_intel/conf"
printf 'Apple Inc.\n' >"$non_intel/sys_vendor"
make_cpuinfo "$non_intel/cpuinfo" "AuthenticAMD" "61"
make_battery "$non_intel/ps"

run_thermald_leaf "$non_intel/sys_vendor" "$non_intel/cpuinfo" "$non_intel/ps" "$non_intel/acpi" "$non_intel/conf"
[[ ! -e $non_intel/conf/thermal-conf.xml ]] || fail "non-Intel CPU must be skipped"
pass "non-Intel CPU is skipped"
