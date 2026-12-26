#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detector="$ROOT/bin/omarchy-hw-intel-ipu3"
leaf="$ROOT/install/hardware/intel/ipu3-camera.sh"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"

pci="$test_tmp/pci"

make_pci_device() {
  local slot="$1" driver="${2-}"

  mkdir -p "$pci/$slot"
  [[ -n $driver ]] || return 0
  ln -sfn "../../../bus/pci/drivers/$driver" "$pci/$slot/driver"
}

rm -rf "$pci" && make_pci_device 0000:00:02.0 i915 && make_pci_device 0000:00:14.3 ipu3-cio2
OMARCHY_PCI_DEVICES_PATH="$pci" bash "$detector" ||
  fail "the detector matches a controller bound to ipu3-cio2"
pass "the detector matches a controller bound to ipu3-cio2"

rm -rf "$pci" && make_pci_device 0000:00:05.0 ipu3-imgu
OMARCHY_PCI_DEVICES_PATH="$pci" bash "$detector" ||
  fail "the detector matches a controller bound to ipu3-imgu"
pass "the detector matches a controller bound to ipu3-imgu"

rm -rf "$pci" && make_pci_device 0000:00:05.0 intel-ipu6
OMARCHY_PCI_DEVICES_PATH="$pci" bash "$detector" &&
  fail "the detector rejects a controller bound to another driver"
pass "the detector rejects a controller bound to another driver"

rm -rf "$pci" && make_pci_device 0000:00:05.0
OMARCHY_PCI_DEVICES_PATH="$pci" bash "$detector" &&
  fail "the detector rejects an unbound controller"
pass "the detector rejects an unbound controller"

rm -rf "$pci" && mkdir -p "$pci"
OMARCHY_PCI_DEVICES_PATH="$pci" bash "$detector" &&
  fail "the detector rejects a machine with no camera controller"
pass "the detector rejects a machine with no camera controller"

call_log="$test_tmp/calls.log"

cat >"$test_tmp/bin/omarchy-hw-surface" <<'SH'
#!/bin/bash
[[ ${TEST_IS_SURFACE:-yes} == yes ]]
SH

cat >"$test_tmp/bin/omarchy-hw-intel-ipu3" <<'SH'
#!/bin/bash
[[ ${TEST_HAS_IPU3:-yes} == yes ]]
SH

cat >"$test_tmp/bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'pkg-add %s\n' "$*" >>"$CALL_LOG"
SH

chmod +x "$test_tmp/bin"/*

run_leaf() {
  : >"$call_log"
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
    CALL_LOG="$call_log" \
    OMARCHY_PATH="$ROOT" \
    TEST_IS_SURFACE="${1-yes}" \
    TEST_HAS_IPU3="${2-yes}" \
    bash -euo pipefail -c 'source "$1"' bash "$leaf"
}

run_leaf || fail "the leaf sets up the camera on an IPU3 Surface"
grep -q 'pkg-add libcamera pipewire-libcamera gst-plugin-libcamera' "$call_log" ||
  fail "the leaf installs the libcamera stack" "$(<"$call_log")"
grep -q 'WebRtcPipeWireCamera' "$call_log" &&
  fail "the leaf does not enable the Chromium PipeWire camera flag" "$(<"$call_log")"
pass "the leaf installs the libcamera stack on an IPU3 Surface"

run_leaf no yes || fail "the leaf no-ops on IPU3 hardware that is not a Surface"
[[ -s $call_log ]] && fail "the leaf no-ops on IPU3 hardware that is not a Surface" "$(<"$call_log")"
pass "the leaf no-ops on IPU3 hardware that is not a Surface"

run_leaf yes no || fail "the leaf no-ops on a Surface without IPU3"
[[ -s $call_log ]] && fail "the leaf no-ops on a Surface without IPU3" "$(<"$call_log")"
pass "the leaf no-ops on a Surface without IPU3"
