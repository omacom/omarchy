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
  local desc=$1 pci_dir=$2 expected=$3
  local call_log="$test_tmp/calls.log"
  : >"$call_log"
  CALL_LOG="$call_log" OMARCHY_PCI_DEVICES_PATH="$pci_dir" PATH="$stub_bin:$ROOT/bin:$PATH" \
    bash -c 'source "$1"' bash "$leaf" || fail "$desc" "vulkan.sh exited non-zero"
  local actual
  actual=$(cat "$call_log")
  [[ $actual == "$expected" ]] || fail "$desc" "expected: [$expected], actual: [$actual]"
  pass "$desc"
}

# Pre-Gen7 Intel GMA X3100 (GME965 primary 2a12 + companion 0380 function 2a13) has no Vulkan driver.
gma_x3100="$test_tmp/gma-x3100"
add_pci "$gma_x3100" 0000:00:02.0 0x8086 0x2a12 0x030000 i915
add_pci "$gma_x3100" 0000:00:02.1 0x8086 0x2a13 0x038000
assert_vulkan "pre-Gen7 GMA X3100 with companion 0380 display function skips vulkan-intel" "$gma_x3100" ""

# Pre-Gen7 Ironlake (Gen5) and Sandy Bridge (Gen6) have no Vulkan driver.
snb="$test_tmp/snb"
add_pci "$snb" 0000:00:02.0 0x8086 0x0126 0x030000 i915
assert_vulkan "Gen6 Sandy Bridge skips vulkan-intel" "$snb" ""

ilk="$test_tmp/ilk"
add_pci "$ilk" 0000:00:02.0 0x8086 0x0046 0x030000 i915
assert_vulkan "Gen5 Ironlake skips vulkan-intel" "$ilk" ""

# PowerVR Cedarview (gma500) shares 0x0be1 with Ponte Vecchio (xe); driver distinguishes them.
cdv="$test_tmp/cdv"
add_pci "$cdv" 0000:00:02.0 0x8086 0x0be1 0x030000 gma500
assert_vulkan "PowerVR Cedarview bound to gma500 skips vulkan-intel" "$cdv" ""

cdv_unbound="$test_tmp/cdv-unbound"
add_pci "$cdv_unbound" 0000:00:02.0 0x8086 0x0be2 0x030000
assert_vulkan "unbound PowerVR Cedarview (0x0be2, e.g. nomodeset) skips vulkan-intel" "$cdv_unbound" ""

pvc="$test_tmp/pvc"
add_pci "$pvc" 0000:03:00.0 0x8086 0x0be1 0x038000 xe
assert_vulkan "Ponte Vecchio bound to xe still gets vulkan-intel" "$pvc" "vulkan-intel"

# Gen7+ (Ivy Bridge hasvk, Panther Lake anv) must install vulkan-intel.
ivb="$test_tmp/ivb"
add_pci "$ivb" 0000:00:02.0 0x8086 0x0166 0x030000 i915
assert_vulkan "Gen7 Ivy Bridge installs vulkan-intel" "$ivb" "vulkan-intel"

ptl="$test_tmp/ptl"
add_pci "$ptl" 0000:00:02.0 0x8086 0xb080 0x030000 xe
assert_vulkan "Panther Lake installs vulkan-intel" "$ptl" "vulkan-intel"

# Hybrid Sandy Bridge + discrete Intel Arc installs vulkan-intel.
hybrid="$test_tmp/hybrid"
add_pci "$hybrid" 0000:00:02.0 0x8086 0x0102 0x030000 i915
add_pci "$hybrid" 0000:01:00.0 0x8086 0x56a6 0x030000 xe
assert_vulkan "Sandy Bridge plus discrete Arc installs vulkan-intel" "$hybrid" "vulkan-intel"

# Non-Intel GPU paths remain intact.
amd="$test_tmp/amd"
add_pci "$amd" 0000:03:00.0 0x1002 0x744c 0x030000 amdgpu
assert_vulkan "AMD GPU installs vulkan-radeon" "$amd" "vulkan-radeon"

# bin/omarchy-hw-vulkan must probe the loader, not the manifest: a manifest
# alone passed machines whose driver could not enumerate a device at all.
ROOT="$ROOT" TEST_TMP="$test_tmp" python3 -I -B - <<'PY' || fail "omarchy-hw-vulkan probes the loader, not the manifest"
import importlib.machinery
import importlib.util
import os
import tempfile
from pathlib import Path

path = os.environ["ROOT"] + "/bin/omarchy-hw-vulkan"
loader = importlib.machinery.SourceFileLoader("hw_vulkan", path)
spec = importlib.util.spec_from_loader(loader.name, loader)
detector = importlib.util.module_from_spec(spec)
loader.exec_module(detector)

assert detector.main(["unexpected-arg"]) == 2

empty = Path(tempfile.mkdtemp(dir=os.environ["TEST_TMP"]))
with_icd = Path(tempfile.mkdtemp(dir=os.environ["TEST_TMP"]))
broken_icd = with_icd / "broken.json"
broken_icd.write_text(
    '{"file_format_version":"1.0.0","ICD":{"library_path":"/nonexistent-omarchy-vulkan.so","api_version":"1.0.0"}}'
)
os.environ["VK_DRIVER_FILES"] = str(broken_icd)
assert detector.main([], icd_dir=with_icd) == 2
assert detector.main([], icd_dir=empty) == 1

# A driver found by the loader can work without a packaged manifest.
detector.physical_device_count = lambda: 1
assert detector.main([], icd_dir=empty) == 0
PY
pass "omarchy-hw-vulkan probes the loader, not the manifest"
