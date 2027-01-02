#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

detector="$test_tmp/omarchy-hw-fingerprint"
platform_root_copy "$ROOT/bin/omarchy-hw-fingerprint" "$detector" "$test_tmp/no-platform"

make_usb_dev() {
  local dir="$1" vid="$2" pid="$3" driver="${4:-}"
  local dev_name="${dir##*/}"
  mkdir -p "$dir/$dev_name:1.0"
  printf '%s\n' "$vid" >"$dir/idVendor"
  printf '%s\n' "$pid" >"$dir/idProduct"
  if [[ -n $driver ]]; then
    mkdir -p "$test_tmp/drivers/$driver"
    ln -s "$test_tmp/drivers/$driver" "$dir/$dev_name:1.0/driver"
  fi
}

usb_dir="$test_tmp/usb-verimark"
make_usb_dev "$usb_dir/1-3" "047d" "8054"
OMARCHY_USB_DEVICES_PATH="$usb_dir" bash "$detector" ||
  fail "driverless Kensington VeriMark (047d:8054) is detected"
pass "driverless Kensington VeriMark (047d:8054) is detected"

usb_dir="$test_tmp/usb-verimark-bound"
make_usb_dev "$usb_dir/1-3" "047d" "8054" "usbhid"
if OMARCHY_USB_DEVICES_PATH="$usb_dir" bash "$detector"; then
  fail "Kensington VeriMark (047d:8054) with a kernel driver bound is rejected"
fi
pass "Kensington VeriMark (047d:8054) with a kernel driver bound is rejected"

usb_dir="$test_tmp/usb-kensington-other"
make_usb_dev "$usb_dir/1-3" "047d" "1020"
if OMARCHY_USB_DEVICES_PATH="$usb_dir" bash "$detector"; then
  fail "other Kensington USB devices (047d:1020) are not matched"
fi
pass "other Kensington USB devices (047d:1020) are not matched"
