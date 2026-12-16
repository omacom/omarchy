#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

ucsi="$test_tmp/ucsi"
psy="$test_tmp/power_supply"
mkdir -p "$ucsi/USBC000:00" "$psy/ucsi-source-psy-USBC000:001" "$psy/ucsi-source-psy-USBC000:002"

run_apply() {
  : >"$ucsi/USBC000:00/command"
  OMARCHY_YOGA_PRO9_N1X_UCSI_DIR="$ucsi" \
    OMARCHY_YOGA_PRO9_N1X_POWER_SUPPLY_DIR="$psy" \
    OMARCHY_YOGA_PRO9_N1X_WAIT_SECONDS=0 \
    "$ROOT/bin/omarchy-apply-yoga-pro9-n1x-power" >/dev/null
}

echo 0 >"$psy/ucsi-source-psy-USBC000:001/online"
echo 1 >"$psy/ucsi-source-psy-USBC000:002/online"
run_apply
[[ $(<"$ucsi/USBC000:00/command") == "0x820003" ]] ||
  fail "charger on connector 2 must reset connector 2" "$(<"$ucsi/USBC000:00/command")"
pass "resets the connector the charger is on"

echo 0 >"$psy/ucsi-source-psy-USBC000:002/online"
run_apply
[[ ! -s $ucsi/USBC000:00/command ]] || fail "on battery nothing must be written"
pass "does nothing on battery"

mkdir -p "$ucsi/USBC000:01" "$psy/ucsi-source-psy-USBC000:012"
: >"$ucsi/USBC000:01/command"
echo 1 >"$psy/ucsi-source-psy-USBC000:012/online"
run_apply
[[ ! -s $ucsi/USBC000:00/command && $(<"$ucsi/USBC000:01/command") == "0x820003" ]] ||
  fail "charger on the second controller must reset its connector 2"
pass "resets the connector on the controller that owns the charger"

rm -rf "$ucsi/USBC000:00" "$ucsi/USBC000:01"
OMARCHY_YOGA_PRO9_N1X_UCSI_DIR="$ucsi" OMARCHY_YOGA_PRO9_N1X_POWER_SUPPLY_DIR="$psy" \
  OMARCHY_YOGA_PRO9_N1X_WAIT_SECONDS=0 "$ROOT/bin/omarchy-apply-yoga-pro9-n1x-power" 2>/dev/null ||
  fail "a missing UCSI interface must not fail the boot service"
pass "exits cleanly without a UCSI interface"
