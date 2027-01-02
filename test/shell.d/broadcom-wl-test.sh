#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export PATH="$ROOT/bin:$PATH"
export OMARCHY_PKG_QUEUE_FILE="$test_tmp/packages"
OMARCHY_INSTALL="$ROOT/install"

run_logged() {
  if [[ $1 == "$OMARCHY_INSTALL/hardware/fix-bcm43xx.sh" ]]; then
    source "$1"
  fi
}

# A missing defer flag must fail before the package helper can invoke pacman.
omarchy-pkg-add() {
  [[ ${OMARCHY_PKG_DEFER:-} == "1" ]] || fail "Broadcom driver installation must be deferred"
  command omarchy-pkg-add "$@"
}

check_adapter() {
  local id=$1 expected=$2 packages
  export OMARCHY_PCI_DEVICES_PATH="$test_tmp/$id"
  if [[ $id != "absent" ]]; then
    local device="$OMARCHY_PCI_DEVICES_PATH/0000:03:00.0"
    mkdir -p "$device"
    echo 0x14e4 > "$device/vendor"
    echo "0x$id" > "$device/device"
  fi

  : > "$OMARCHY_PKG_QUEUE_FILE"
  source "$OMARCHY_INSTALL/hardware/all.sh"
  packages=$(<"$OMARCHY_PKG_QUEUE_FILE")
  [[ $packages == "$expected" ]] || fail "Unexpected packages for Broadcom $id" "$packages"
  if [[ -n $packages ]]; then
    grep -Fxq "$packages" "$OMARCHY_INSTALL/omarchy-other.packages" ||
      fail "Queued driver missing from the offline package list" "$packages"
  fi
}

for id in 43a0 43b1 4331; do
  check_adapter "$id" broadcom-wl-dkms
done
pass "BCM4360, BCM4352 and BCM4331 queue only the offline wl driver"

check_adapter 43a3 ""
check_adapter absent ""
pass "Unrelated and absent adapters queue nothing"
