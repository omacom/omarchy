#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/vulkan.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
echo "Unexpected package-manager call: ${0##*/}" >&2
exit 1
SH
ln -s pacman "$stub_bin/sudo"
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
  local queue="$test_tmp/queue" actual
  : >"$queue"
  PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$pci_dir" \
    OMARCHY_DRM_DEVICES="$test_tmp/drm" OMARCHY_ACPI_DEVICES="$test_tmp/acpi" \
    OMARCHY_PKG_QUEUE_FILE="$queue" \
    bash -e -c 'source "$1"' bash "$leaf" || fail "$desc" "vulkan.sh exited non-zero"
  actual=$(cat "$queue")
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

kepler="$test_tmp/kepler"
add_pci "$kepler" 0000:01:00.0 0x10de 0x0fea 0x030000
assert_vulkan "Kepler alone queues vulkan-nouveau" "$kepler" "vulkan-nouveau"
add_pci "$kepler" 0000:00:02.0 0x8086 0x0412 0x030000 i915
assert_vulkan "Intel and Kepler keep the Intel Vulkan provider" "$kepler" "vulkan-intel"

for device in 0x1340 0x1e00; do
  supported="$test_tmp/nvidia-$device"
  add_pci "$supported" 0000:01:00.0 0x10de "$device" 0x030000
  assert_vulkan "NVIDIA $device leaves Vulkan to nvidia.sh" "$supported" ""
done

mkdir -p "$test_tmp/no-gpu"
assert_vulkan "No GPU queues no Vulkan provider" "$test_tmp/no-gpu" ""
