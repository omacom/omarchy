#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

pci_dir="$tmp_dir/pci"
acpi_dir="$tmp_dir/acpi"

reset_hw() {
  rm -rf "$pci_dir" "$acpi_dir"
  mkdir -p "$pci_dir" "$acpi_dir"
}

add_pci() {
  local slot=$1 vendor=$2 device=$3
  mkdir -p "$pci_dir/$slot"
  printf '%s\n' "$vendor" >"$pci_dir/$slot/vendor"
  printf '%s\n' "$device" >"$pci_dir/$slot/device"
}

add_acpi() {
  local name=$1 hid=$2 status=${3:-}
  mkdir -p "$acpi_dir/$name"
  printf '%s\n' "$hid" >"$acpi_dir/$name/hid"
  if [[ -n $status ]]; then
    printf '%s\n' "$status" >"$acpi_dir/$name/status"
  fi
}

detect() {
  PATH="$ROOT/bin:$PATH" \
    OMARCHY_PCI_DEVICES_PATH="$pci_dir" \
    OMARCHY_ACPI_DEVICES_PATH="$acpi_dir" \
    "$ROOT/bin/omarchy-hw-ipu7-camera"
}

assert_match() {
  if detect; then pass "$1"; else fail "$1"; fi
}

assert_no_match() {
  if detect; then fail "$1"; else pass "$1"; fi
}

# ThinkPad X9-15p Gen 1 / X1 Carbon Gen 14: Panther Lake IPU7 with disabled OVTI08F4 stub and active TBE20A0 (IMX471).
reset_hw
add_pci 0000:00:05.0 0x8086 0xb05d
add_acpi OVTI08F4:00 OVTI08F4 0
add_acpi TBE20A0:00 TBE20A0 15
assert_match "Panther Lake with disabled OVTI08F4 stub and active TBE20A0 matches"

# Active OV08X40 on Panther Lake and Lunar Lake.
reset_hw
add_pci 0000:00:05.0 0x8086 0xb05d
add_acpi OVTI08F4:00 OVTI08F4 15
assert_match "Panther Lake with active OVTI08F4 matches"

reset_hw
add_pci 0000:00:05.0 0x8086 0x645d
add_acpi OVTI08F4:00 OVTI08F4
assert_match "Lunar Lake with OVTI08F4 and absent _STA matches"

# Disabled TBE20A0 or OVTI08F4 stubs must not match.
reset_hw
add_pci 0000:00:05.0 0x8086 0xb05d
add_acpi OVTI08F4:00 OVTI08F4 0
add_acpi TBE20A0:00 TBE20A0 0
assert_no_match "Panther Lake with only disabled OVTI08F4 and TBE20A0 stubs does not match"

# TBE20A0 on Lunar Lake is not matched (Panther Lake only).
reset_hw
add_pci 0000:00:05.0 0x8086 0x645d
add_acpi TBE20A0:00 TBE20A0 15
assert_no_match "Lunar Lake with TBE20A0 does not match"

# Meteor Lake IPU6 (8086:7d19) and USB-camera laptops without IPU7 must not match.
reset_hw
add_pci 0000:00:05.0 0x8086 0x7d19
add_acpi OVTI08F4:00 OVTI08F4 15
assert_no_match "Meteor Lake IPU6 with OVTI08F4 does not match"

reset_hw
add_acpi OVTI08F4:00 OVTI08F4 0
assert_no_match "USB-camera laptop with disabled OVTI08F4 stub does not match"

# Bare-metal wiring check through install/hardware/intel/ipu7-camera.sh and bin/omarchy-install-camera.
shim="$tmp_dir/shim"
calls="$tmp_dir/calls"
mkdir -p "$shim"
cat >"$shim/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$shim/omarchy-hw-x86" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$shim/omarchy-pkg-present" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$shim/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'pkg-add %s\n' "$*" >>"$CALLS"
SH
cat >"$shim/omarchy-chromium-add-feature" <<'SH'
#!/bin/bash
printf 'chromium-feature %s\n' "$*" >>"$CALLS"
SH
chmod +x "$shim"/*

reset_hw
add_pci 0000:00:05.0 0x8086 0xb05d
add_acpi OVTI08F4:00 OVTI08F4 0
add_acpi TBE20A0:00 TBE20A0 15
: >"$calls"

CALLS="$calls" \
  PATH="$shim:$ROOT/bin:$PATH" \
  OMARCHY_PCI_DEVICES_PATH="$pci_dir" \
  OMARCHY_ACPI_DEVICES_PATH="$acpi_dir" \
  OMARCHY_INSTALL_USER=1 \
  bash "$ROOT/install/hardware/intel/ipu7-camera.sh"

CALLS="$calls" \
  PATH="$shim:$ROOT/bin:$PATH" \
  OMARCHY_PCI_DEVICES_PATH="$pci_dir" \
  OMARCHY_ACPI_DEVICES_PATH="$acpi_dir" \
  "$ROOT/bin/omarchy-install-camera"

grep -q 'pkg-add .*intel-ipu7-camera' "$calls" &&
  pass "ipu7-camera.sh installs intel-ipu7-camera on Panther Lake TBE20A0" ||
  fail "ipu7-camera.sh installs intel-ipu7-camera on Panther Lake TBE20A0" "$(cat "$calls")"

grep -q 'chromium-feature WebRtcPipeWireCamera' "$calls" &&
  pass "omarchy-install-camera enables WebRtcPipeWireCamera on Panther Lake TBE20A0" ||
  fail "omarchy-install-camera enables WebRtcPipeWireCamera on Panther Lake TBE20A0" "$(cat "$calls")"
