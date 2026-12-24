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
cat >"$stub_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$stub_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
[[ ${TEST_ARCH:-x86_64} == x86_64 ]]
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

assert_vulkan() {
  local desc=$1 pci_dir=$2 expected=$3 arch=${4:-x86_64}
  local call_log="$test_tmp/calls.log"
  : >"$call_log"
  CALL_LOG="$call_log" TEST_ARCH="$arch" OMARCHY_PCI_DEVICES_PATH="$pci_dir" PATH="$stub_bin:$ROOT/bin:$PATH" \
    bash -c 'source "$1"' bash "$leaf" || fail "$desc" "vulkan.sh exited non-zero"
  local actual
  actual=$(cat "$call_log")
  [[ $actual == "$expected" ]] || fail "$desc" "expected: [$expected], actual: [$actual]"
  pass "$desc"
}

# Intel Vulkan is owned by the Intel GPU profile leaf so its package plan is
# planned and installed once, not duplicated across two hardware leaves.
intel="$test_tmp/intel"
add_pci "$intel" 0000:03:00.0 0x8086 0x56a5 0x030000 i915
assert_vulkan "vulkan.sh leaves Intel Vulkan to the Intel GPU profile on x86" "$intel" "" x86_64
assert_vulkan "vulkan.sh keeps vulkan-intel on non-x86 where the Intel leaf is skipped" "$intel" "vulkan-intel" aarch64

intel_pregen7="$test_tmp/intel-pregen7"
add_pci "$intel_pregen7" 0000:00:02.0 0x8086 0x0126 0x030000 i915
assert_vulkan "vulkan.sh skips pre-Gen7 Intel Vulkan on non-x86" "$intel_pregen7" "" aarch64

# Non-Intel GPU paths remain intact.
amd="$test_tmp/amd"
add_pci "$amd" 0000:03:00.0 0x1002 0x744c 0x030000 amdgpu
assert_vulkan "AMD GPU installs vulkan-radeon" "$amd" "vulkan-radeon"
