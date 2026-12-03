#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_platform_fixtures "the Apple Intel power-limit tests"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_proc="$test_tmp/empty-proc"
fake_sys="$test_tmp/empty-sys"
mkdir -p "$fake_proc" "$fake_sys"

make_cpuinfo() {
  local path=$1 vendor=$2 model=$3
  printf 'vendor_id\t: %s\nmodel\t\t: %s\n' "$vendor" "$model" >"$path"
}

make_case() {
  local dir=$1 vendor=$2 cpu_vendor=$3 max_power_uw=$4 ac_type=$5 ac_online=$6 has_battery=${7:-1} has_t2=${8:-0}
  mkdir -p "$dir/ps" "$dir/pci" "$dir/rapl" "$dir/pstate" "$dir/lock"
  printf '%s\n' "$vendor" >"$dir/sys_vendor"
  make_cpuinfo "$dir/cpuinfo" "$cpu_vendor" "61"

  if (( has_battery )); then
    mkdir -p "$dir/ps/BAT0"
    printf '1\n' >"$dir/ps/BAT0/present"
    printf 'Battery\n' >"$dir/ps/BAT0/type"
  fi

  if [[ -n $ac_type ]]; then
    mkdir -p "$dir/ps/ADP1"
    printf '%s\n' "$ac_type" >"$dir/ps/ADP1/type"
    printf '%s\n' "$ac_online" >"$dir/ps/ADP1/online"
  fi

  if (( has_t2 )); then
    mkdir -p "$dir/pci/0000:01:00.0"
    printf '0x106b\n' >"$dir/pci/0000:01:00.0/vendor"
    printf '0x1802\n' >"$dir/pci/0000:01:00.0/device"
  fi

  printf '%s\n' "$max_power_uw" >"$dir/rapl/constraint_0_max_power_uw"
  printf '100000000\n' >"$dir/rapl/constraint_0_power_limit_uw"
  printf '125000000\n' >"$dir/rapl/constraint_1_power_limit_uw"
  printf '0\n' >"$dir/rapl/enabled"
  printf '0\n' >"$dir/pstate/no_turbo"
}

run_helper() {
  local dir=$1
  PATH="$ROOT/bin:$PATH" \
    OMARCHY_PROC_ROOT="$fake_proc" \
    OMARCHY_SYS_ROOT="$fake_sys" \
    OMARCHY_DMI_VENDOR_PATH="$dir/sys_vendor" \
    OMARCHY_CPUINFO_PATH="$dir/cpuinfo" \
    OMARCHY_POWER_SUPPLY_PATH="$dir/ps" \
    OMARCHY_PCI_DEVICES_PATH="$dir/pci" \
    OMARCHY_RAPL_PATH="$dir/rapl" \
    OMARCHY_INTEL_PSTATE_PATH="$dir/pstate" \
    OMARCHY_POWER_LIMIT_LOCK_FILE="$dir/lock/power-limit.lock" \
    "$ROOT/bin/omarchy-hw-apple-intel-power-limit"
}

run_install_leaf() {
  local dir=$1 out=$2
  mkdir -p "$out/mod" "$out/udev" "$out/sleep" "$out/dropin"
  PATH="$ROOT/bin:$PATH" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_PROC_ROOT="$fake_proc" \
    OMARCHY_SYS_ROOT="$fake_sys" \
    OMARCHY_DMI_VENDOR_PATH="$dir/sys_vendor" \
    OMARCHY_CPUINFO_PATH="$dir/cpuinfo" \
    OMARCHY_POWER_SUPPLY_PATH="$dir/ps" \
    OMARCHY_PCI_DEVICES_PATH="$dir/pci" \
    OMARCHY_MODULES_LOAD_DIR="$out/mod" \
    OMARCHY_UDEV_RULES_DIR="$out/udev" \
    OMARCHY_SLEEP_HOOK_DIR="$out/sleep" \
    OMARCHY_THERMALD_DROPIN_DIR="$out/dropin" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-intel-power-limit.sh"
}

assert_limits() {
  local dir=$1 exp_no_turbo=$2 exp_pl1=$3 exp_pl2=$4 exp_enabled=$5 msg=$6
  [[ $(<"$dir/pstate/no_turbo") == "$exp_no_turbo" ]] || fail "$msg (no_turbo)" "got $(<"$dir/pstate/no_turbo"), expected $exp_no_turbo"
  [[ $(<"$dir/rapl/constraint_0_power_limit_uw") == "$exp_pl1" ]] || fail "$msg (PL1)" "got $(<"$dir/rapl/constraint_0_power_limit_uw"), expected $exp_pl1"
  [[ $(<"$dir/rapl/constraint_1_power_limit_uw") == "$exp_pl2" ]] || fail "$msg (PL2)" "got $(<"$dir/rapl/constraint_1_power_limit_uw"), expected $exp_pl2"
  [[ $(<"$dir/rapl/enabled") == "$exp_enabled" ]] || fail "$msg (enabled)" "got $(<"$dir/rapl/enabled"), expected $exp_enabled"
  pass "$msg"
}

# 1. 28 W MacBookPro12,1 on battery: 55%/80% TDP + no_turbo=1.
c="$test_tmp/mbp28-bat"
make_case "$c" "Apple Inc." "GenuineIntel" "28000000" "Mains" "0"
run_helper "$c"
assert_limits "$c" "1" "15400000" "22400000" "1" "28 W pre-T2 MacBook Pro on battery caps PL1/PL2 to 15.4 W / 22.4 W and disables turbo"

# 2. 28 W MacBookPro12,1 on Mains AC: 100%/115% TDP + turbo enabled.
c="$test_tmp/mbp28-ac"
make_case "$c" "Apple Inc." "GenuineIntel" "28000000" "Mains" "1"
printf '1\n' >"$c/pstate/no_turbo"
run_helper "$c"
assert_limits "$c" "0" "28000000" "32200000" "1" "28 W pre-T2 MacBook Pro on Mains AC caps PL1/PL2 to 28 W / 32.2 W and enables turbo"

# 3. 15 W MacBook Air on battery: respects 10 W / 14 W battery floor.
c="$test_tmp/air15-bat"
make_case "$c" "Apple Inc." "GenuineIntel" "15000000" "Mains" "0"
run_helper "$c"
assert_limits "$c" "1" "10000000" "14000000" "1" "15 W MacBook Air on battery respects 10 W / 14 W floor"

# 4. 15 W USB-C MacBook on USB_PD charger: detected as AC.
c="$test_tmp/mbp15-usbc"
make_case "$c" "Apple Inc." "GenuineIntel" "15000000" "USB_PD" "1"
run_helper "$c"
assert_limits "$c" "0" "15000000" "17250000" "1" "USB-C USB_PD charger is detected as AC power"

# 5. 45 W 15-inch pre-T2 MacBook Pro on battery: 24.75 W / 36 W.
c="$test_tmp/mbp45-bat"
make_case "$c" "Apple Inc." "GenuineIntel" "45000000" "Mains" "0"
run_helper "$c"
assert_limits "$c" "1" "24750000" "36000000" "1" "45 W pre-T2 MacBook Pro on battery scales to 24.75 W / 36 W"

# 6. 4.5 W Core M MacBook on battery: stays at 4.5 W TDP without starving.
c="$test_tmp/corem-bat"
make_case "$c" "Apple Inc." "GenuineIntel" "4500000" "USB_C" "0"
run_helper "$c"
assert_limits "$c" "1" "4500000" "4500000" "1" "4.5 W Core M MacBook on battery stays at 4.5 W TDP"

# 7. T2 MacBook (106b:1802) is left untouched.
c="$test_tmp/t2-mac"
make_case "$c" "Apple Inc." "GenuineIntel" "45000000" "USB_PD" "0" "1" "1"
run_helper "$c"
assert_limits "$c" "0" "100000000" "125000000" "0" "T2 MacBook is skipped"

# 8. Non-Apple Intel laptop is left untouched.
c="$test_tmp/lenovo"
make_case "$c" "LENOVO" "GenuineIntel" "28000000" "Mains" "0"
run_helper "$c"
assert_limits "$c" "0" "100000000" "125000000" "0" "non-Apple Intel laptop is skipped"

# 9. Non-Intel CPU is left untouched.
c="$test_tmp/amd"
make_case "$c" "Apple Inc." "AuthenticAMD" "28000000" "Mains" "0"
run_helper "$c"
assert_limits "$c" "0" "100000000" "125000000" "0" "non-Intel CPU is skipped"

# 10. Desktop Intel Mac without battery is left untouched.
c="$test_tmp/imac"
make_case "$c" "Apple Inc." "GenuineIntel" "65000000" "Mains" "1" "0" "0"
run_helper "$c"
assert_limits "$c" "0" "100000000" "125000000" "0" "desktop Intel Mac without battery is skipped"

# 11. Install leaf installs all 4 files on pre-T2 Intel MacBook and skips T2/non-Apple.
out_ok="$test_tmp/install-ok"
run_install_leaf "$test_tmp/mbp28-bat" "$out_ok"
[[ -f $out_ok/mod/omarchy-apple-intel-rapl.conf ]] || fail "install leaf writes modules-load.d file"
[[ -f $out_ok/udev/99-omarchy-apple-intel-power-limit.rules ]] || fail "install leaf writes udev rule"
[[ -x $out_ok/sleep/apple-intel-power-limit ]] || fail "install leaf writes executable sleep hook"
[[ -f $out_ok/dropin/apple-intel-power-limit.conf ]] || fail "install leaf writes thermald drop-in"
pass "install leaf deploys modules-load, udev, sleep hook, and thermald drop-in on pre-T2 Intel MacBook"

out_t2="$test_tmp/install-t2"
run_install_leaf "$test_tmp/t2-mac" "$out_t2"
[[ ! -e $out_t2/udev/99-omarchy-apple-intel-power-limit.rules ]] || fail "install leaf must skip T2 MacBook"
pass "install leaf skips T2 MacBook"

c="$test_tmp/unplug-during-lock"
make_case "$c" "Apple Inc." "GenuineIntel" "28000000" "Mains" "1"
mkdir "$c/bin"
cat >"$c/bin/flock" <<'EOF'
#!/bin/bash
/usr/bin/flock "$@" || exit $?
printf '0\n' >"$OMARCHY_POWER_SUPPLY_PATH/ADP1/online"
EOF
chmod +x "$c/bin/flock"
PATH="$c/bin:$PATH" run_helper "$c"
assert_limits "$c" "1" "15400000" "22400000" "1" "an unplug while taking the lock applies battery limits"
