#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export PATH="$ROOT/bin:$PATH"
export OMARCHY_BOOT_CMDLINE_DIR="$tmp/cmdline" OMARCHY_BOOT_LIMINE_DROPINS="$tmp/limine"

# Exercise the model predicates and the real boot drop-in writer without
# depending on the test machine's DMI, graphics hardware, or boot loader.
omarchy-hw-match() { grep -qi -- "$1" <<<"$product"; }
omarchy-hw-intel-ptl() { [[ $gpu == "ptl" ]]; }
omarchy-boot-backend() { echo systemd-boot; }
export -f omarchy-hw-match omarchy-hw-intel-ptl omarchy-boot-backend

check_mode() {
  export product=$1 gpu=$2
  local expected=${3:-} file=$OMARCHY_BOOT_CMDLINE_DIR/asus-ptl-display-backlight.conf
  rm -f "$file"
  source "$ROOT/install/hardware/asus/fix-asus-ptl-display-backlight.sh"
  if [[ -n $expected ]]; then
    [[ -f $file && $(<"$file") == "xe.enable_dpcd_backlight=$expected" ]] || fail "$product needs AUX mode $expected"
  else
    [[ ! -e $file ]] || fail "$product ($gpu) must keep the default backlight mode"
  fi
}

check_mode 'ROG Zephyrus G16 GU606AX' ptl 2
check_mode 'ROG Zephyrus G16 GU606AR' ptl
check_mode 'ROG Zephyrus G16 GU605MY' ptl
check_mode 'ROG Zephyrus G16 GU606AX' other
pass "only the tested G16 GU606AX with Panther Lake graphics gets VESA AUX"

check_mode 'ASUS ExpertBook B9406' ptl 1
check_mode 'ASUS Zenbook UX5406AA' ptl 1
pass "the ExpertBook and Zenbook keep automatic AUX selection"
