#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "running as root; skipping mocked sysfs checks because root ignores caller overrides"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/logger" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_LOGGER_LOG"
SH
cat >"$mock_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_UDEVADM_LOG"
SH
cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == 1 ]]
SH
chmod +x "$mock_bin"/*

setup_case() {
  local dir=$1 vendor=$2 product=$3 pl1=$4 pl2=$5 pl4=$6
  mkdir -p "$dir/dmi" "$dir/ps" "$dir/rapl"
  printf '%s\n' "$vendor" >"$dir/dmi/sys_vendor"
  printf '%s\n' "$product" >"$dir/dmi/product_name"
  printf 'long_term\n' >"$dir/rapl/constraint_0_name"
  printf '%s\n' "$pl1" >"$dir/rapl/constraint_0_power_limit_uw"
  printf 'short_term\n' >"$dir/rapl/constraint_1_name"
  printf '%s\n' "$pl2" >"$dir/rapl/constraint_1_power_limit_uw"
  printf 'peak_power\n' >"$dir/rapl/constraint_2_name"
  printf '%s\n' "$pl4" >"$dir/rapl/constraint_2_power_limit_uw"
}

add_supply() {
  local dir=$1 name=$2 type=$3
  mkdir -p "$dir/ps/$name"
  printf '%s\n' "$type" >"$dir/ps/$name/type"
}

run_helper() {
  local dir=$1
  : >"$test_tmp/logger.log"
  PATH="$mock_bin:$PATH" \
    TEST_LOGGER_LOG="$test_tmp/logger.log" \
    OMARCHY_DMI_PATH="$dir/dmi" \
    OMARCHY_POWER_SUPPLY_PATH="$dir/ps" \
    OMARCHY_RAPL_PATH="$dir/rapl" \
    OMARCHY_SURFACE_PL4_LOCK="$dir/lock" \
    "$ROOT/bin/omarchy-power-surface-pl4"
}

# 1. Clears stuck 15 W PL4 to PL2 (64 W) when AC is online and battery is Charging at 20%.
c="$test_tmp/recover-20"
setup_case "$c" "Microsoft Corporation" "Surface Laptop Studio" 45000000 64000000 15000000
add_supply "$c" ADP1 Mains
printf '1\n' >"$c/ps/ADP1/online"
add_supply "$c" BAT1 Battery
printf 'Charging\n' >"$c/ps/BAT1/status"
printf '20\n' >"$c/ps/BAT1/capacity"
run_helper "$c"
[[ $(<"$c/rapl/constraint_2_power_limit_uw") == "64000000" ]] ||
  fail "expected PL4 to be raised to PL2 (64000000)" "$(<"$c/rapl/constraint_2_power_limit_uw")"
pass "raises stuck 15 W PL4 to PL2 on AC with battery Charging at 20%"

# 2. Keeps PL4 clamped while battery is still below 20%.
c="$test_tmp/low-battery"
setup_case "$c" "Microsoft Corporation" "Surface Laptop Studio" 45000000 64000000 15000000
add_supply "$c" ADP1 Mains
printf '1\n' >"$c/ps/ADP1/online"
add_supply "$c" BAT1 Battery
printf 'Charging\n' >"$c/ps/BAT1/status"
printf '19\n' >"$c/ps/BAT1/capacity"
run_helper "$c"
[[ $(<"$c/rapl/constraint_2_power_limit_uw") == "15000000" ]] ||
  fail "must not raise PL4 below 20% battery" "$(<"$c/rapl/constraint_2_power_limit_uw")"
pass "keeps PL4 clamped while battery is below 20%"

# 3. Keeps PL4 clamped when AC is offline.
c="$test_tmp/on-battery"
setup_case "$c" "Microsoft Corporation" "Surface Laptop Studio" 45000000 64000000 15000000
add_supply "$c" ADP1 Mains
printf '0\n' >"$c/ps/ADP1/online"
add_supply "$c" BAT1 Battery
printf 'Full\n' >"$c/ps/BAT1/status"
printf '100\n' >"$c/ps/BAT1/capacity"
run_helper "$c"
[[ $(<"$c/rapl/constraint_2_power_limit_uw") == "15000000" ]] ||
  fail "must not raise PL4 without external power" "$(<"$c/rapl/constraint_2_power_limit_uw")"
pass "keeps PL4 clamped when AC is offline"

# 4. Keeps PL4 clamped if battery is Discharging despite an online charger (underpowered supply).
c="$test_tmp/weak-charger"
setup_case "$c" "Microsoft Corporation" "Surface Laptop Studio" 45000000 64000000 15000000
add_supply "$c" ADP1 USB_PD
printf '1\n' >"$c/ps/ADP1/online"
add_supply "$c" BAT1 Battery
printf 'Discharging\n' >"$c/ps/BAT1/status"
printf '60\n' >"$c/ps/BAT1/capacity"
run_helper "$c"
[[ $(<"$c/rapl/constraint_2_power_limit_uw") == "15000000" ]] ||
  fail "must not raise PL4 while battery is discharging" "$(<"$c/rapl/constraint_2_power_limit_uw")"
pass "keeps PL4 clamped when battery is discharging on an underpowered charger"

# 5. Ignores Device-scoped supplies (e.g. Bluetooth mouse battery at 90%).
c="$test_tmp/device-scope"
setup_case "$c" "Microsoft Corporation" "Surface Laptop Studio" 45000000 64000000 15000000
add_supply "$c" ADP1 Mains
printf '1\n' >"$c/ps/ADP1/online"
add_supply "$c" BAT1 Battery
printf 'Charging\n' >"$c/ps/BAT1/status"
printf '10\n' >"$c/ps/BAT1/capacity"
add_supply "$c" hidpp_battery_0 Battery
printf 'Device\n' >"$c/ps/hidpp_battery_0/scope"
printf 'Full\n' >"$c/ps/hidpp_battery_0/status"
printf '90\n' >"$c/ps/hidpp_battery_0/capacity"
run_helper "$c"
[[ $(<"$c/rapl/constraint_2_power_limit_uw") == "15000000" ]] ||
  fail "must ignore Device-scoped peripheral batteries" "$(<"$c/rapl/constraint_2_power_limit_uw")"
pass "ignores Device-scoped peripheral batteries"

# 6. Leaves healthy PL4 (121 W) untouched.
c="$test_tmp/healthy-pl4"
setup_case "$c" "Microsoft Corporation" "Surface Laptop Studio" 45000000 64000000 121000000
add_supply "$c" ADP1 Mains
printf '1\n' >"$c/ps/ADP1/online"
add_supply "$c" BAT1 Battery
printf 'Full\n' >"$c/ps/BAT1/status"
printf '100\n' >"$c/ps/BAT1/capacity"
run_helper "$c"
[[ $(<"$c/rapl/constraint_2_power_limit_uw") == "121000000" ]] ||
  fail "must not lower a healthy 121 W PL4" "$(<"$c/rapl/constraint_2_power_limit_uw")"
pass "leaves healthy 121 W PL4 untouched"

# 6b. Leaves non-floor PL4 caps below PL1 (e.g. 25 W) untouched.
c="$test_tmp/other-cap-pl4"
setup_case "$c" "Microsoft Corporation" "Surface Laptop Studio" 45000000 64000000 25000000
add_supply "$c" ADP1 Mains
printf '1\n' >"$c/ps/ADP1/online"
add_supply "$c" BAT1 Battery
printf 'Full\n' >"$c/ps/BAT1/status"
printf '100\n' >"$c/ps/BAT1/capacity"
run_helper "$c"
[[ $(<"$c/rapl/constraint_2_power_limit_uw") == "25000000" ]] ||
  fail "must not override a non-floor 25 W PL4 cap" "$(<"$c/rapl/constraint_2_power_limit_uw")"
pass "leaves non-floor 25 W PL4 cap untouched"

# 7. Leaves other hardware models untouched (including Surface Laptop Studio 2).
c="$test_tmp/other-model"
setup_case "$c" "Microsoft Corporation" "Surface Laptop Studio 2" 45000000 64000000 15000000
add_supply "$c" ADP1 Mains
printf '1\n' >"$c/ps/ADP1/online"
add_supply "$c" BAT1 Battery
printf 'Full\n' >"$c/ps/BAT1/status"
printf '100\n' >"$c/ps/BAT1/capacity"
run_helper "$c"
[[ $(<"$c/rapl/constraint_2_power_limit_uw") == "15000000" ]] ||
  fail "must not touch models other than Surface Laptop Studio" "$(<"$c/rapl/constraint_2_power_limit_uw")"
pass "skips models other than Surface Laptop Studio"

# 8. Hardware installer script skips other models, writes valid udev rule in chroot
# without invoking udevadm, and reloads + triggers intel-rapl:0 on a live system.
dmi_other="$test_tmp/dmi-other"
mkdir -p "$dmi_other"
printf 'Microsoft Corporation\n' >"$dmi_other/sys_vendor"
printf 'Surface Laptop Studio 2\n' >"$dmi_other/product_name"
other_udev="$test_tmp/other-udev"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_DMI_DIR="$dmi_other" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_UDEV_RULES_DIR="$other_udev" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/microsoft/fix-surface-laptop-studio-power.sh"
[[ ! -e $other_udev/90-surface-laptop-studio-pl4.rules ]] ||
  fail "installer must not write udev rule on non-matching hardware"
pass "installer skips non-matching hardware"

dmi_sls="$test_tmp/dmi-sls"
mkdir -p "$dmi_sls" "$test_tmp/run-udev" "$test_tmp/powercap/intel-rapl:0"
printf 'Microsoft Corporation\n' >"$dmi_sls/sys_vendor"
printf 'Surface Laptop Studio\n' >"$dmi_sls/product_name"

chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=1 TEST_UDEVADM_LOG="$chroot_log" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_DMI_DIR="$dmi_sls" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_UDEV_RULES_DIR="$chroot_udev" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_RUN_UDEV_DIR="$test_tmp/run-udev" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_POWERCAP_DIR="$test_tmp/powercap" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/microsoft/fix-surface-laptop-studio-power.sh"
[[ -f $chroot_udev/90-surface-laptop-studio-pl4.rules ]] ||
  fail "chroot install must write udev rule"
[[ ! -s $chroot_log ]] ||
  fail "chroot install must skip live udevadm calls" "$(cat "$chroot_log")"
udevadm verify "$chroot_udev/90-surface-laptop-studio-pl4.rules" >/dev/null ||
  fail "generated udev rule failed udevadm verify"
pass "chroot install writes a valid rule without reloading or triggering udev"

live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$live_log" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_DMI_DIR="$dmi_sls" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_UDEV_RULES_DIR="$live_udev" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_RUN_UDEV_DIR="$test_tmp/run-udev" \
  OMARCHY_SURFACE_LAPTOP_STUDIO_POWERCAP_DIR="$test_tmp/powercap" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/microsoft/fix-surface-laptop-studio-power.sh"
grep -qxF "control --reload" "$live_log" ||
  fail "live run must reload udev" "$(cat "$live_log")"
grep -qxF "trigger --action=change --sysname-match=intel-rapl:0 --subsystem-match=powercap" "$live_log" ||
  fail "live run must trigger intel-rapl:0" "$(cat "$live_log")"
pass "live install reloads udev and triggers intel-rapl:0"
