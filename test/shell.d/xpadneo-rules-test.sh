#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

rules="$ROOT/etc/udev/rules.d/60-xpadneo.rules"
udevadm verify --no-style "$rules" || fail "the xpadneo rule parses"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# Simulate a Bluetooth gamepad on /dev/null. Let udev evaluate the matches,
# pointing the driver test at a fixture and recording sysfs writes as properties.
simulate_bind() {
  printf 'ENV{BUS}="hid", ENV{DEVICE}="%s"\n' "$1" >"$tmp/59-gamepad.rules"
  if [[ ${2:-} == "claimed" ]]; then
    echo 'ENV{ID_XPADNEO_SUPPORTED}="1"' >>"$tmp/59-gamepad.rules"
  fi
  udevadm test --action=bind --extra-rules-dir="$tmp" --json=short /sys/class/mem/null 2>"$tmp/log" |
    jq -r '.properties[]' || fail "udev simulates a bind" "$(<"$tmp/log")"
}

sed -e 's/SUBSYSTEM==/ENV{BUS}==/g; s/KERNEL==/ENV{DEVICE}==/g' \
  -e "s|/sys/bus/hid/drivers/xpadneo/bind|$tmp/bind|g" \
  -e 's|ATTR{driver/unbind}|ENV{DETACH}|g; s|ATTR{\[drivers/hid:xpadneo\]bind}|ENV{ATTACH}|g' \
  "$rules" >"$tmp/60-xpadneo.rules"

devices=(0005:045E:0B13.0001 0005:0B05:1ABD.0001)
for device in "${devices[@]}"; do
  event=$(simulate_bind "$device")
  [[ $event != *ID_XPADNEO_SUPPORTED=* && $event != *DETACH=* ]] || fail "no driver leaves $device alone" "$event"
done
event=$(simulate_bind "${devices[0]}" claimed)
[[ $event != *DETACH=* ]] || fail "a stale claim cannot detach the fallback driver" "$event"

touch "$tmp/bind"
for device in "${devices[@]}"; do
  event=$(simulate_bind "$device")
  [[ $event == *ID_XPADNEO_SUPPORTED=1* && $event == *DETACH=null* && $event == *ATTACH=null* ]] ||
    fail "a registered xpadneo driver takes over $device" "$event"
done
pass "udev rebinds the gamepad only when xpadneo is registered"
