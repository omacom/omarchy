#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
device="$scratch/usb/3-8"
smartcard="$device/3-8:1.0"
fingerprint="$device/3-8:1.1"

mkdir -p "$smartcard" "$fingerprint"
printf '%s\n' 0a5c > "$device/idVendor"
printf '%s\n' 5865 > "$device/idProduct"
printf '%s\n' 58200 > "$device/product"
printf '%s\n' 'Broadcom ControlVault 3+ SmartCard' > "$smartcard/interface"

platform_root_copy "$ROOT/bin/omarchy-hw-fingerprint" "$scratch/detect" "$scratch/no-platform"
export OMARCHY_USB_DEVICES_PATH="$scratch/usb"

if "$scratch/detect"; then
  fail "a composite device with only a smartcard descriptor was detected"
fi

printf '%s\n' 'Broadcom ControlVault 3+ w/FingerPrint' > "$fingerprint/interface"
"$scratch/detect" || fail "a reader named only by one USB interface was missed"
pass "USB fingerprint detection uses the interface descriptor of a composite device"
