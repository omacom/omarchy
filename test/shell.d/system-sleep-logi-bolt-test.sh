#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

driver="$test_tmp/drivers/usbhid"
mkdir -p "$driver" "$test_tmp/devices/"{3-2.3.3,3-9}
echo 046d | tee "$test_tmp/devices/"{3-2.3.3,3-9}/idVendor >/dev/null
echo c548 >"$test_tmp/devices/3-2.3.3/idProduct"
echo c52b >"$test_tmp/devices/3-9/idProduct"
touch "$driver/"{3-2.3.3,3-9}:1.0

hook() {
  rm -f "$driver/"{bind,unbind}
  OMARCHY_USB_BUS_PATH="$test_tmp" OMARCHY_SLEEP_RUN_DIR="$test_tmp" \
    bash "$ROOT/default/systemd/system-sleep/logi-bolt-receiver" "$1" suspend
}

hook pre
[[ $(cat "$driver/unbind") == "3-2.3.3:1.0" && ! -e $driver/bind ]] ||
  fail "only the Bolt receiver's keyboard interface is released for sleep"

rm "$driver/3-2.3.3:1.0"
hook post
[[ $(cat "$driver/bind") == "3-2.3.3:1.0" && ! -e $driver/unbind ]] ||
  fail "the Bolt receiver's keyboard interface comes back after sleep"

hook pre
hook post
[[ ! -e $driver/bind ]] || fail "a keyboard interface already unbound before sleep stays unbound"

touch "$driver/3-2.3.3:1.0"
hook pre
hook post
[[ ! -e $driver/bind ]] || fail "a receiver plugged in again during sleep is left alone"

pass "a Logi Bolt receiver's keyboard interface is released only for sleep"
