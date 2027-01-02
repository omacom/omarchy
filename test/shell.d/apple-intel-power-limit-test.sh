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
  local dir=$1 vendor=$2 cpu_vendor=$3 max_power_uw=$4 has_battery=${5:-1} has_t2=${6:-0} create_rapl=${7:-1}
  mkdir -p "$dir/ps" "$dir/pci" "$dir/rapl" "$dir/lock"
  printf '%s\n' "$vendor" >"$dir/sys_vendor"
  make_cpuinfo "$dir/cpuinfo" "$cpu_vendor" "61"

  if (( has_battery )); then
    mkdir -p "$dir/ps/BAT0"
    printf '1\n' >"$dir/ps/BAT0/present"
    printf 'Battery\n' >"$dir/ps/BAT0/type"
  fi

  if (( has_t2 )); then
    mkdir -p "$dir/pci/0000:01:00.0"
    printf '0x106b\n' >"$dir/pci/0000:01:00.0/vendor"
    printf '0x1802\n' >"$dir/pci/0000:01:00.0/device"
  fi

  if (( create_rapl )); then
    printf '%s\n' "$max_power_uw" >"$dir/rapl/constraint_0_max_power_uw"
    printf '100000000\n' >"$dir/rapl/constraint_0_power_limit_uw"
    printf '125000000\n' >"$dir/rapl/constraint_1_power_limit_uw"
    printf '0\n' >"$dir/rapl/enabled"
  fi
}

run_helper() {
  local dir=$1
  shift
  PATH="$ROOT/bin:$PATH" \
    OMARCHY_PROC_ROOT="$fake_proc" \
    OMARCHY_SYS_ROOT="$fake_sys" \
    OMARCHY_DMI_VENDOR_PATH="$dir/sys_vendor" \
    OMARCHY_CPUINFO_PATH="$dir/cpuinfo" \
    OMARCHY_POWER_SUPPLY_PATH="$dir/ps" \
    OMARCHY_PCI_DEVICES_PATH="$dir/pci" \
    OMARCHY_RAPL_PATH="$dir/rapl" \
    OMARCHY_POWER_LIMIT_LOCK_FILE="$dir/lock/power-limit.lock" \
    OMARCHY_RAPL_WAIT_ATTEMPTS="${TEST_WAIT_ATTEMPTS:-5}" \
    OMARCHY_RAPL_WAIT_INTERVAL="${TEST_WAIT_INTERVAL:-0.05}" \
    "$ROOT/bin/omarchy-hw-apple-intel-power-limit" "$@"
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
  local dir=$1 exp_pl1=$2 exp_pl2=$3 exp_enabled=$4 msg=$5
  [[ $(<"$dir/rapl/constraint_0_power_limit_uw") == "$exp_pl1" ]] || fail "$msg (PL1)" "got $(<"$dir/rapl/constraint_0_power_limit_uw"), expected $exp_pl1"
  [[ $(<"$dir/rapl/constraint_1_power_limit_uw") == "$exp_pl2" ]] || fail "$msg (PL2)" "got $(<"$dir/rapl/constraint_1_power_limit_uw"), expected $exp_pl2"
  [[ $(<"$dir/rapl/enabled") == "$exp_enabled" ]] || fail "$msg (enabled)" "got $(<"$dir/rapl/enabled"), expected $exp_enabled"
  pass "$msg"
}

# 1. 28 W MacBookPro12,1: clamps 100 W / 125 W to 28 W / 32.2 W.
c="$test_tmp/mbp28"
make_case "$c" "Apple Inc." "GenuineIntel" "28000000"
run_helper "$c"
assert_limits "$c" "28000000" "32200000" "1" "28 W pre-T2 MacBook Pro clamps PL1/PL2 to 28 W / 32.2 W"

# 2. 15 W MacBook Air: clamps to 15 W / 17.25 W.
c="$test_tmp/air15"
make_case "$c" "Apple Inc." "GenuineIntel" "15000000"
run_helper "$c"
assert_limits "$c" "15000000" "17250000" "1" "15 W pre-T2 MacBook Air clamps PL1/PL2 to 15 W / 17.25 W"

# 3. 45 W 15-inch MacBookPro14,3: clamps to 45 W / 51.75 W.
c="$test_tmp/mbp45"
make_case "$c" "Apple Inc." "GenuineIntel" "45000000"
run_helper "$c"
assert_limits "$c" "45000000" "51750000" "1" "45 W pre-T2 MacBook Pro clamps PL1/PL2 to 45 W / 51.75 W"

# 4. 4.5 W Core M MacBook: clamps to 4.5 W / 5.175 W.
c="$test_tmp/corem"
make_case "$c" "Apple Inc." "GenuineIntel" "4500000"
run_helper "$c"
assert_limits "$c" "4500000" "5175000" "1" "4.5 W Core M MacBook clamps PL1/PL2 to 4.5 W / 5.175 W"

# 5. Stricter limits already in effect are never raised.
c="$test_tmp/already-lower"
make_case "$c" "Apple Inc." "GenuineIntel" "28000000"
printf '15000000\n' >"$c/rapl/constraint_0_power_limit_uw"
printf '22000000\n' >"$c/rapl/constraint_1_power_limit_uw"
run_helper "$c"
assert_limits "$c" "15000000" "22000000" "1" "stricter PL1/PL2 limits already in effect are preserved"

# 6. Zero/unset firmware limit is clamped to hardware TDP.
c="$test_tmp/zero-limit"
make_case "$c" "Apple Inc." "GenuineIntel" "28000000"
printf '0\n' >"$c/rapl/constraint_0_power_limit_uw"
printf '0\n' >"$c/rapl/constraint_1_power_limit_uw"
run_helper "$c"
assert_limits "$c" "28000000" "32200000" "1" "zero/unset RAPL limits are clamped to hardware TDP"

# 7. --wait waits for late-appearing intel-rapl:0 during boot.
c="$test_tmp/late-rapl"
make_case "$c" "Apple Inc." "GenuineIntel" "45000000" "1" "0" "0"
ready="$test_tmp/ready-rapl"
make_case "$ready" "Apple Inc." "GenuineIntel" "45000000"
rmdir "$c/rapl"
mkdir "$c/bin"
# Publish the complete fixture when the helper first waits for it.
cat >"$c/bin/sleep" <<'EOF'
#!/bin/bash
mv -T -- "$TEST_RAPL_READY" "$OMARCHY_RAPL_PATH"
EOF
chmod +x "$c/bin/sleep"
PATH="$c/bin:$PATH" TEST_RAPL_READY="$ready/rapl" TEST_WAIT_ATTEMPTS=2 run_helper "$c" --wait
assert_limits "$c" "45000000" "51750000" "1" "--wait clamps late-appearing intel-rapl:0"

# 8. --wait logs a warning and exits 0 when intel-rapl:0 never appears.
c="$test_tmp/missing-rapl"
make_case "$c" "Apple Inc." "GenuineIntel" "45000000" "1" "0" "0"
stderr_out=$(TEST_WAIT_ATTEMPTS=2 TEST_WAIT_INTERVAL=0.01 run_helper "$c" --wait 2>&1)
[[ $stderr_out == *"not present; skipping RAPL clamp"* ]] || fail "--wait warns when intel-rapl:0 never appears" "got: $stderr_out"
pass "--wait logs a warning and exits 0 when intel-rapl:0 never appears"

# 9. T2 MacBook (106b:1802) is left untouched.
c="$test_tmp/t2-mac"
make_case "$c" "Apple Inc." "GenuineIntel" "45000000" "1" "1"
run_helper "$c"
assert_limits "$c" "100000000" "125000000" "0" "T2 MacBook is skipped"

# 10. Non-Apple Intel laptop is left untouched.
c="$test_tmp/lenovo"
make_case "$c" "LENOVO" "GenuineIntel" "28000000"
run_helper "$c"
assert_limits "$c" "100000000" "125000000" "0" "non-Apple Intel laptop is skipped"

# 11. Non-Intel CPU is left untouched.
c="$test_tmp/amd"
make_case "$c" "Apple Inc." "AuthenticAMD" "28000000"
run_helper "$c"
assert_limits "$c" "100000000" "125000000" "0" "non-Intel CPU is skipped"

# 12. Desktop Intel Mac without battery is left untouched.
c="$test_tmp/imac"
make_case "$c" "Apple Inc." "GenuineIntel" "65000000" "0" "0"
run_helper "$c"
assert_limits "$c" "100000000" "125000000" "0" "desktop Intel Mac without battery is skipped"

# 13. Install leaf installs all 4 files on pre-T2 Intel MacBook and skips T2.
out_ok="$test_tmp/install-ok"
run_install_leaf "$test_tmp/mbp28" "$out_ok"
[[ -f $out_ok/mod/omarchy-apple-intel-rapl.conf ]] || fail "install leaf writes modules-load.d file"
[[ -f $out_ok/udev/99-omarchy-apple-intel-power-limit.rules ]] || fail "install leaf writes udev rule"
[[ -x $out_ok/sleep/apple-intel-power-limit ]] || fail "install leaf writes executable sleep hook"
[[ -f $out_ok/dropin/apple-intel-power-limit.conf ]] || fail "install leaf writes thermald drop-in"
pass "install leaf deploys modules-load, udev, sleep hook, and thermald drop-in on pre-T2 Intel MacBook"

out_t2="$test_tmp/install-t2"
run_install_leaf "$test_tmp/t2-mac" "$out_t2"
[[ ! -e $out_t2/udev/99-omarchy-apple-intel-power-limit.rules ]] || fail "install leaf must skip T2 MacBook"
pass "install leaf skips T2 MacBook"
