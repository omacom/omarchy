#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

export PATH="$ROOT/bin:$PATH"

# Verify leaf wiring and x86 platform classification.
grep -q 'run_logged .*hardware/beelink/ser5.sh' "$ROOT/install/hardware/all.sh" ||
  fail "hardware/all.sh runs hardware/beelink/ser5.sh"
pass "hardware/all.sh runs hardware/beelink/ser5.sh"

# shellcheck source=../../install/helpers/logging.sh
source "$ROOT/install/helpers/logging.sh"
leaf_platform=""
omarchy_leaf_platform "hardware/beelink/ser5.sh" leaf_platform ||
  fail "omarchy_leaf_platform classifies hardware/beelink/ser5.sh"
[[ $leaf_platform == "x86" ]] ||
  fail "hardware/beelink/ser5.sh is classified as x86" "got: $leaf_platform"
pass "omarchy_leaf_platform classifies hardware/beelink/ser5.sh as x86"

make_fixture() {
  local dir=$1 vendor=$2 product=$3 chassis=$4 gpu_dev=$5
  rm -rf "$dir"
  mkdir -p \
    "$dir/dmi" \
    "$dir/sys/bus/pci/devices/0000:01:00.0/power" \
    "$dir/sys/bus/pci/devices/0000:04:00.0" \
    "$dir/sys/bus/pci/devices/0000:04:00.6" \
    "$dir/sys/bus/hdaudio/devices/hdaudioC2D0" \
    "$dir/sys/module/snd_hda_intel/parameters" \
    "$dir/etc/udev/rules.d" \
    "$dir/etc/modprobe.d" \
    "$dir/acpi/lid" \
    "$dir/input"

  printf '%s\n' "$vendor" >"$dir/dmi/sys_vendor"
  printf '%s\n' "$product" >"$dir/dmi/product_name"
  printf '%s\n' "$chassis" >"$dir/dmi/chassis_type"

  # Realtek RTL8111/8168 Gigabit NIC
  printf '0x10ec\n' >"$dir/sys/bus/pci/devices/0000:01:00.0/vendor"
  printf '0x8168\n' >"$dir/sys/bus/pci/devices/0000:01:00.0/device"
  printf '0x020000\n' >"$dir/sys/bus/pci/devices/0000:01:00.0/class"
  printf 'on\n' >"$dir/sys/bus/pci/devices/0000:01:00.0/power/control"

  # AMD GPU
  printf '0x1002\n' >"$dir/sys/bus/pci/devices/0000:04:00.0/vendor"
  printf '%s\n' "$gpu_dev" >"$dir/sys/bus/pci/devices/0000:04:00.0/device"
  printf '0x030000\n' >"$dir/sys/bus/pci/devices/0000:04:00.0/class"

  # AMD Ryzen HD Audio + Realtek ALC897 codec
  printf '0x1022\n' >"$dir/sys/bus/pci/devices/0000:04:00.6/vendor"
  printf '0x15e3\n' >"$dir/sys/bus/pci/devices/0000:04:00.6/device"
  printf '0x040300\n' >"$dir/sys/bus/pci/devices/0000:04:00.6/class"
  printf '0x10ec0897\n' >"$dir/sys/bus/hdaudio/devices/hdaudioC2D0/vendor_id"
  printf '10\n' >"$dir/sys/module/snd_hda_intel/parameters/power_save"
  printf 'Y\n' >"$dir/sys/module/snd_hda_intel/parameters/power_save_controller"
}

run_detector() {
  local dir=$1
  OMARCHY_DMI_PATH="$dir/dmi" \
    OMARCHY_PCI_DEVICES_PATH="$dir/sys/bus/pci/devices" \
    "$ROOT/bin/omarchy-hw-beelink-ser5"
}

run_leaf() {
  local dir=$1
  (
    export OMARCHY_DMI_PATH="$dir/dmi"
    export OMARCHY_DMI_CHASSIS_TYPE_PATH="$dir/dmi/chassis_type"
    export OMARCHY_ACPI_LID_PATH="$dir/acpi/lid"
    export OMARCHY_INPUT_CLASS_PATH="$dir/input"
    export OMARCHY_PCI_DEVICES_PATH="$dir/sys/bus/pci/devices"
    export OMARCHY_HDA_DEVICES_PATH="$dir/sys/bus/hdaudio/devices"
    export OMARCHY_UDEV_RULES_DIR="$dir/etc/udev/rules.d"
    export OMARCHY_MODPROBE_DIR="$dir/etc/modprobe.d"
    export OMARCHY_SYS_ROOT="$dir/sys"
    # shellcheck source=../../install/hardware/beelink/ser5.sh
    source "$ROOT/install/hardware/beelink/ser5.sh"
  )
}

# 1. Exact Beelink SER5 (AZW SER + chassis 35 + Lucienne 1002:164c) matches.
make_fixture "$tmp/ser5" "AZW" "SER" "35" "0x164c"
run_detector "$tmp/ser5" || fail "Beelink SER5 Lucienne fixture matches detector"
pass "Beelink SER5 Lucienne fixture matches detector"

# 2. Other AZW SER generations (e.g. SER8 Phoenix/Hawk Point 1002:15bf) do not match.
make_fixture "$tmp/ser8" "AZW" "SER" "35" "0x15bf"
! run_detector "$tmp/ser8" || fail "non-Lucienne AZW SER must not match"
pass "non-Lucienne AZW SER does not match"

# 3. Non-Mini-PC chassis or other vendor does not match.
make_fixture "$tmp/laptop" "AZW" "SER" "10" "0x164c"
! run_detector "$tmp/laptop" || fail "laptop chassis must not match"
pass "laptop chassis does not match"

# 4. Leaf applies udev rule, modprobe drop-in, and live sysfs writes on SER5.
run_leaf "$tmp/ser5"
pm_rule="$tmp/ser5/etc/udev/rules.d/71-omarchy-beelink-ser5-pm.rules"
audio_conf="$tmp/ser5/etc/modprobe.d/omarchy-beelink-ser5-audio.conf"
[[ -f $pm_rule ]] || fail "udev runtime PM rule created on SER5"
[[ -f $audio_conf ]] || fail "HDA audio modprobe drop-in created on SER5"
[[ $(<"$tmp/ser5/sys/bus/pci/devices/0000:01:00.0/power/control") == "auto" ]] ||
  fail "r8169 power/control set to auto live"
[[ $(<"$tmp/ser5/sys/module/snd_hda_intel/parameters/power_save") == "0" ]] ||
  fail "snd_hda_intel power_save set to 0 live"
[[ $(<"$tmp/ser5/sys/module/snd_hda_intel/parameters/power_save_controller") == "N" ]] ||
  fail "snd_hda_intel power_save_controller set to N live"
pass "SER5 leaf writes udev/modprobe drop-ins and updates live sysfs"

# 5. Rerunning preserves administrator overrides (including empty opt-out files)
#    and does not overwrite live sysfs when opted out.
printf '# custom admin override\n' >"$pm_rule"
printf 'on\n' >"$tmp/ser5/sys/bus/pci/devices/0000:01:00.0/power/control"
: >"$audio_conf"
printf '10\n' >"$tmp/ser5/sys/module/snd_hda_intel/parameters/power_save"
run_leaf "$tmp/ser5"
[[ $(<"$pm_rule") == "# custom admin override" ]] ||
  fail "existing admin udev rule is preserved on rerun"
[[ $(<"$tmp/ser5/sys/bus/pci/devices/0000:01:00.0/power/control") == "on" ]] ||
  fail "admin udev opt-out skips live PCI power/control write"
[[ ! -s $audio_conf ]] ||
  fail "empty admin audio opt-out file is preserved on rerun"
[[ $(<"$tmp/ser5/sys/module/snd_hda_intel/parameters/power_save") == "10" ]] ||
  fail "admin audio opt-out skips live power_save write"
pass "rerunning SER5 leaf preserves administrator overrides and skips live sysfs writes"

# 6. Non-matching hardware receives no files or sysfs changes.
run_leaf "$tmp/ser8"
[[ ! -e $tmp/ser8/etc/udev/rules.d/71-omarchy-beelink-ser5-pm.rules ]] ||
  fail "non-matching hardware must not receive udev rule"
[[ ! -e $tmp/ser8/etc/modprobe.d/omarchy-beelink-ser5-audio.conf ]] ||
  fail "non-matching hardware must not receive audio drop-in"
[[ $(<"$tmp/ser8/sys/bus/pci/devices/0000:01:00.0/power/control") == "on" ]] ||
  fail "non-matching hardware sysfs must stay unchanged"
pass "non-matching hardware is left untouched"
