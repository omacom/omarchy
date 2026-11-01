#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/vulkan.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CALL_LOG"
SH
# vulkan.sh asks the platform too; answer for the fixture, not the host.
cat >"$stub_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$stub_bin"/*

add_pci() {
  local dir=$1 bdf=$2 vendor=$3 device=$4 class=$5 driver=${6:-}
  mkdir -p "$dir/$bdf"
  printf '%s\n' "$vendor" >"$dir/$bdf/vendor"
  printf '%s\n' "$device" >"$dir/$bdf/device"
  printf '%s\n' "$class" >"$dir/$bdf/class"
  if [[ -n $driver ]]; then
    ln -s "../../../bus/pci/drivers/$driver" "$dir/$bdf/driver"
  fi
}

run_vulkan() {
  local pci_dir=$1
  local call_log="$test_tmp/calls.log"
  : >"$call_log"
  CALL_LOG="$call_log" OMARCHY_PCI_DEVICES_PATH="$pci_dir" PATH="$stub_bin:$ROOT/bin:$PATH" \
    bash -c 'source "$1"' bash "$leaf"
  cat "$call_log"
}

virtio="$test_tmp/virtio"
add_pci "$virtio" 0000:00:02.0 0x1af4 0x1050 0x030000 virtio-pci
got=$(run_vulkan "$virtio")
[[ $got == "vulkan-virtio" ]] || fail "virtio GPU installs vulkan-virtio, got: $got"
pass "virtio GPU installs vulkan-virtio"

virtio3d="$test_tmp/virtio3d"
add_pci "$virtio3d" 0000:00:02.0 0x1af4 0x1050 0x030200 virtio-pci
got=$(run_vulkan "$virtio3d")
[[ $got == "vulkan-virtio" ]] || fail "virtio 3D controller installs vulkan-virtio, got: $got"
pass "virtio 3D controller installs vulkan-virtio"

intel="$test_tmp/intel"
add_pci "$intel" 0000:00:02.0 0x8086 0x46a6 0x030000 i915
got=$(run_vulkan "$intel")
[[ $got == "vulkan-intel" ]] || fail "Intel GPU still installs vulkan-intel, got: $got"
pass "Intel GPU still installs vulkan-intel"

none="$test_tmp/none"
add_pci "$none" 0000:00:00.0 0x8086 0x1234 0x060000
got=$(run_vulkan "$none")
[[ -z $got ]] || fail "no display controller installs nothing, got: $got"
pass "no display controller installs nothing"

bus="$test_tmp/bus"
add_pci "$bus" 0000:3d:00.0 0x8086 0xabcd 0x010802
got=$(run_vulkan "$bus")
[[ -z $got ]] || fail "PCI bus id 3d must not select a Vulkan driver, got: $got"
pass "PCI bus id 3d does not select a Vulkan driver"
