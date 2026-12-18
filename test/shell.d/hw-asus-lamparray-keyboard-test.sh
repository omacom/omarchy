#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detect="$ROOT/bin/omarchy-hw-asus-lamparray-keyboard"
setter="$ROOT/bin/omarchy-theme-set-keyboard-asus-lamparray"

require_command python3

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# A HID device under a fake sysfs, with a report descriptor from hex bytes.
hid_device() {
  local sys=$1 name=$2 descriptor=$3
  mkdir -p "$sys/bus/hid/devices/$name"
  printf '%b' "$(sed 's/\(..\)/\\x\1/g' <<<"$descriptor")" >"$sys/bus/hid/devices/$name/report_descriptor"
}

lamparray=05590901a101   # Usage Page (Lighting and Illumination), Usage (LampArray), Collection
keyboard=05010906a101    # Usage Page (Generic Desktop), Usage (Keyboard), Collection

sys="$test_tmp/i2c"
hid_device "$sys" 0018:0B05:19B6.0001 "$keyboard"
hid_device "$sys" 0018:0B05:19B6.0002 "$lamparray"
OMARCHY_SYS_ROOT=$sys bash "$detect" || fail "the I2C LampArray keyboard is detected"
pass "the I2C LampArray keyboard is detected"

sys="$test_tmp/usb"
hid_device "$sys" 0003:0B05:19B6.0001 "$lamparray"
! OMARCHY_SYS_ROOT=$sys bash "$detect" || fail "the USB ROG N-Key keyboard with the same ID is left to asusctl"
pass "the USB ROG N-Key keyboard with the same ID is left to asusctl"

sys="$test_tmp/plain"
hid_device "$sys" 0018:0B05:19B6.0001 "$keyboard"
! OMARCHY_SYS_ROOT=$sys bash "$detect" || fail "an I2C keyboard without a LampArray is not detected"
pass "an I2C keyboard without a LampArray is not detected"

# The setter's report bytes and its hidraw lookup, without the laptop.
sys="$test_tmp/hidraw"
mkdir -p "$sys/devices/usb/0003:0B05:19B6.0001" "$sys/devices/i2c/0018:0B05:19B6.0002" "$sys/class/hidraw/hidraw0" "$sys/class/hidraw/hidraw1"
ln -s "$sys/devices/usb/0003:0B05:19B6.0001" "$sys/class/hidraw/hidraw0/device"
ln -s "$sys/devices/i2c/0018:0B05:19B6.0002" "$sys/class/hidraw/hidraw1/device"

result=$(python3 -I - "$setter" "$sys" <<'PY'
import importlib.machinery, importlib.util, sys
loader = importlib.machinery.SourceFileLoader("setter", sys.argv[1])
spec = importlib.util.spec_from_loader("setter", loader)
setter = importlib.util.module_from_spec(spec)
loader.exec_module(setter)
print(setter.reports("#FF8000\n"))
print(setter.reports("not-a-color"))
print(setter.keyboard(sys.argv[2]))
PY
)

expected="[[11, 0], [5, 1, 0, 0, 0, 0, 255, 128, 0, 255]]
None
/dev/hidraw1"
[[ $result == "$expected" ]] || fail "the theme color becomes LampArrayControl + LampRangeUpdate on the I2C hidraw node" "$result"
pass "the theme color becomes LampArrayControl + LampRangeUpdate on the I2C hidraw node"
