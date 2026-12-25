#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

# The host's platform readers (Touch ID on a Mac) must not answer for the
# USB fixtures.
platform_root_copy "$ROOT/bin/omarchy-hw-fingerprint" "$tmp_dir/omarchy-hw-fingerprint" "$tmp_dir/platform"

check_reader() {
  local expected=$1 description=$2 id=$3 product=$4
  local dev="$tmp_dir/devices/1-0" driver interface=0 status=0
  shift 4

  rm -rf "$dev"
  mkdir -p "$dev"
  printf '%s\n' "${id%:*}" >"$dev/idVendor"
  printf '%s\n' "${id#*:}" >"$dev/idProduct"
  [[ -n $product ]] && printf '%s\n' "$product" >"$dev/product"

  # A sysfs driver link must resolve for the detector to count it.
  for driver in "$@"; do
    mkdir -p "$tmp_dir/drivers/$driver" "$dev/1-0:1.$interface"
    ln -s "$tmp_dir/drivers/$driver" "$dev/1-0:1.$interface/driver"
    (( ++interface ))
  done

  OMARCHY_USB_DEVICES_PATH="$tmp_dir/devices" "$tmp_dir/omarchy-hw-fingerprint" || status=$?
  (( status == expected )) || fail "$description" "expected exit $expected, got $status"
  pass "$description"
}

check_reader 0 "Realtek's spaced product name alone identifies a reader" 1234:fa03 "Realtek USB2.0 Finger Print Bridge"
check_reader 1 "unrelated words between finger and print do not identify a reader" 1234:5678 "Five Finger USB Printer" usblp
check_reader 0 "a Realtek reader needs no product descriptor" 2541:fa03 ""
check_reader 1 "a kernel driver rules out a Realtek vendor guess" 2541:fa03 "" usbhid

check_reader 0 "an FPC reader is detected by its product string" 10a5:a305 "FPC L:0000 FW:1425046"
check_reader 1 "a generic 10a5 USB device is not detected" 10a5:1234 "Generic USB Device"
check_reader 0 "an FPC reader is detected by its sensor-controller string" 10a5:9800 "FPC Sensor Controller L:0002 FW:25.26.23.14"
check_reader 1 "an FPC token mid-string is not detected" 0bda:5842 "USB2.0 FPC Camera"
check_reader 0 "a reader is detected by an existing product-name match" 1234:5678 "Goodix Fingerprint USB Device"
check_reader 0 "a reader is detected by an existing vendor match" 27c6:1234 ""
check_reader 1 "a vendor guess bound to a kernel driver is rejected" 27c6:1234 "" uvcvideo
check_reader 0 "a vendor guess claimed through usbfs is still detected" 27c6:1234 "" usbfs
check_reader 1 "a real driver alongside a usbfs claim is still rejected" 27c6:1234 "" usbfs uvcvideo
check_reader 0 "a self-named reader is detected with a driver bound" 27c6:1234 "Goodix Fingerprint USB Device" uvcvideo
check_reader 1 "a machine with no matching USB devices detects nothing" 1234:5678 "Generic USB Device"
