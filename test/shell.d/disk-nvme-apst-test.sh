#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "running as root; skipping mocked sysfs checks because root ignores caller overrides"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

add_nvme_ctrl() {
  local root=$1 dev=$2 qos=${3:-}
  local dev_dir="$root/nvme/$dev"
  mkdir -p "$dev_dir"
  if [[ -n $qos ]]; then
    mkdir -p "$dev_dir/power"
    printf '%s\n' "$qos" >"$dev_dir/power/pm_qos_latency_tolerance_us"
  fi
}

add_power_supply() {
  local root=$1 name=$2 type=$3 online=${4:-} scope=${5:-}
  mkdir -p "$root/ps/$name"
  printf '%s\n' "$type" >"$root/ps/$name/type"
  [[ -z $online ]] || printf '%s\n' "$online" >"$root/ps/$name/online"
  [[ -z $scope ]] || printf '%s\n' "$scope" >"$root/ps/$name/scope"
}

set_default_ps_latency() {
  local root=$1 val=$2
  mkdir -p "$root/modules/nvme_core/parameters"
  printf '%s\n' "$val" >"$root/modules/nvme_core/parameters/default_ps_max_latency_us"
}

run_nvme_apst() {
  local root=$1
  shift
  OMARCHY_NVME_PATH="$root/nvme" \
    OMARCHY_POWER_SUPPLY_PATH="$root/ps" \
    OMARCHY_SYS_MODULE_PATH="$root/modules" \
    OMARCHY_NVME_APST_LOCK="$root/lock" \
    "$ROOT/bin/omarchy-disk-nvme-apst" "$@"
}

read_qos() {
  cat "$1/nvme/$2/power/pm_qos_latency_tolerance_us"
}

# 1. Desktop (no system battery, only a Bluetooth Device battery) caps at 15000.
case_dir="$test_tmp/desktop"
mkdir -p "$case_dir/nvme" "$case_dir/ps" "$case_dir/modules"
add_nvme_ctrl "$case_dir" nvme0 100000
add_power_supply "$case_dir" hidpp_battery_0 Battery "" Device
set_default_ps_latency "$case_dir" 100000
run_nvme_apst "$case_dir" auto
[[ $(read_qos "$case_dir" nvme0) == "15000" ]] ||
  fail "desktop without a system battery caps NVMe APST at 15000" "$(read_qos "$case_dir" nvme0)"
pass "desktop without a system battery caps NVMe APST at 15000"

# 2. Laptop on AC (including multi-port USB-C with one offline, one online) caps at 15000.
case_dir="$test_tmp/ac-usbc"
mkdir -p "$case_dir/nvme" "$case_dir/ps" "$case_dir/modules"
add_nvme_ctrl "$case_dir" nvme0 100000
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
add_power_supply "$case_dir" usbc1 USB 0 System
add_power_supply "$case_dir" usbc2 USB 1 System
set_default_ps_latency "$case_dir" 100000
run_nvme_apst "$case_dir" auto
[[ $(read_qos "$case_dir" nvme0) == "15000" ]] ||
  fail "laptop with any online USB-C/Mains supply caps NVMe APST at 15000" "$(read_qos "$case_dir" nvme0)"
pass "laptop with any online USB-C or Mains supply caps NVMe APST at 15000"

# 3. Laptop on battery restores 15000 -> 100000 and keeps 100000 at 100000.
case_dir="$test_tmp/battery"
mkdir -p "$case_dir/nvme" "$case_dir/ps" "$case_dir/modules"
add_nvme_ctrl "$case_dir" nvme0 15000
add_nvme_ctrl "$case_dir" nvme1 100000
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
set_default_ps_latency "$case_dir" 100000
run_nvme_apst "$case_dir" auto
[[ $(read_qos "$case_dir" nvme0) == "100000" && $(read_qos "$case_dir" nvme1) == "100000" ]] ||
  fail "battery mode restores NVMe APST to 100000" "$(read_qos "$case_dir" nvme0) / $(read_qos "$case_dir" nvme1)"
pass "battery mode restores NVMe APST to 100000"

# 4. Plugging back into AC switches 100000 -> 15000.
printf '1\n' >"$case_dir/ps/AC0/online"
run_nvme_apst "$case_dir" auto
[[ $(read_qos "$case_dir" nvme0) == "15000" && $(read_qos "$case_dir" nvme1) == "15000" ]] ||
  fail "plugging into AC switches NVMe APST back to 15000" "$(read_qos "$case_dir" nvme0) / $(read_qos "$case_dir" nvme1)"
pass "plugging into AC switches NVMe APST back to 15000"

# 5. Custom nvme_core.default_ps_max_latency_us leaves controllers untouched in auto mode.
for custom_param in 0 50000; do
  case_dir="$test_tmp/custom-param-$custom_param"
  mkdir -p "$case_dir/nvme" "$case_dir/ps" "$case_dir/modules"
  add_nvme_ctrl "$case_dir" nvme0 100000
  add_power_supply "$case_dir" BAT0 Battery
  add_power_supply "$case_dir" AC0 Mains 1
  set_default_ps_latency "$case_dir" "$custom_param"
  run_nvme_apst "$case_dir" auto
  [[ $(read_qos "$case_dir" nvme0) == "100000" ]] ||
    fail "custom default_ps_max_latency_us=$custom_param leaves auto mode inert" "$(read_qos "$case_dir" nvme0)"
done
pass "custom nvme_core.default_ps_max_latency_us leaves auto mode inert"

# 6. Manual runtime override is preserved while sibling at default updates.
case_dir="$test_tmp/manual-override"
mkdir -p "$case_dir/nvme" "$case_dir/ps" "$case_dir/modules"
add_nvme_ctrl "$case_dir" nvme0 0
add_nvme_ctrl "$case_dir" nvme1 5000
add_nvme_ctrl "$case_dir" nvme2 15000
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
set_default_ps_latency "$case_dir" 100000
run_nvme_apst "$case_dir" auto
[[ $(read_qos "$case_dir" nvme0) == "0" &&
   $(read_qos "$case_dir" nvme1) == "5000" &&
   $(read_qos "$case_dir" nvme2) == "100000" ]] ||
  fail "auto mode preserves manual runtime overrides" "$(read_qos "$case_dir" nvme0) / $(read_qos "$case_dir" nvme1) / $(read_qos "$case_dir" nvme2)"
pass "auto mode preserves manual runtime overrides while updating defaults"

# 7. Non-APST controller without pm_qos_latency_tolerance_us is skipped cleanly.
case_dir="$test_tmp/non-apst"
mkdir -p "$case_dir/nvme" "$case_dir/ps" "$case_dir/modules"
add_nvme_ctrl "$case_dir" nvme0
add_nvme_ctrl "$case_dir" nvme1 100000
add_power_supply "$case_dir" AC0 Mains 1
set_default_ps_latency "$case_dir" 100000
run_nvme_apst "$case_dir" auto
[[ $(read_qos "$case_dir" nvme1) == "15000" ]] ||
  fail "non-APST sibling controller does not block updates" "$(read_qos "$case_dir" nvme1)"
pass "non-APST controller is skipped cleanly"

# 8. Single-device targeting and argument validation.
case_dir="$test_tmp/single-dev"
mkdir -p "$case_dir/nvme" "$case_dir/ps" "$case_dir/modules"
add_nvme_ctrl "$case_dir" nvme0 15000
add_nvme_ctrl "$case_dir" nvme1 15000
add_power_supply "$case_dir" BAT0 Battery
set_default_ps_latency "$case_dir" 100000
run_nvme_apst "$case_dir" auto nvme1
[[ $(read_qos "$case_dir" nvme0) == "15000" && $(read_qos "$case_dir" nvme1) == "100000" ]] ||
  fail "single-device targeting updates only the named controller" "$(read_qos "$case_dir" nvme0) / $(read_qos "$case_dir" nvme1)"
if run_nvme_apst "$case_dir" bogus 2>/dev/null ||
   run_nvme_apst "$case_dir" auto ../nvme0 2>/dev/null ||
   run_nvme_apst "$case_dir" auto sda 2>/dev/null; then
  fail "invalid mode or device name must be rejected"
fi
pass "single-device targeting and argument validation work"

# 9. USB-PD PPS charging (online=2) caps at 15000; unplugging restores 100000,
#    and a Device-scoped USB supply with online=2 does not count as AC.
case_dir="$test_tmp/usb-pd-pps"
mkdir -p "$case_dir/nvme" "$case_dir/ps" "$case_dir/modules"
add_nvme_ctrl "$case_dir" nvme0 100000
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" tcpm-port0 USB_PD 2 System
set_default_ps_latency "$case_dir" 100000
run_nvme_apst "$case_dir" auto
[[ $(read_qos "$case_dir" nvme0) == "15000" ]] ||
  fail "USB-PD PPS charging (online=2) caps NVMe APST at 15000" "$(read_qos "$case_dir" nvme0)"
printf '0\n' >"$case_dir/ps/tcpm-port0/online"
add_power_supply "$case_dir" accessory-usb USB 2 Device
run_nvme_apst "$case_dir" auto
[[ $(read_qos "$case_dir" nvme0) == "100000" ]] ||
  fail "unplugging USB-PD PPS restores 100000 even with Device-scoped online=2" "$(read_qos "$case_dir" nvme0)"
pass "USB-PD PPS online=2 caps at 15000 and ignores Device-scoped supplies"

# 10. udev rule parses cleanly with udevadm verify.
udevadm verify "$ROOT/etc/udev/rules.d/60-omarchy-nvme-tuning.rules" >/dev/null ||
  fail "60-omarchy-nvme-tuning.rules failed udevadm verify"
pass "60-omarchy-nvme-tuning.rules passes udevadm verify"
