#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
export OMARCHY_PCI_DEVICES_PATH="$tmp_dir/pci" OMARCHY_DRM_PATH="$tmp_dir/drm"
unset AQ_DRM_DEVICES

assert_display() {
  local description=$1 expected=$2 status=0
  "$ROOT/bin/omarchy-hw-nvidia-display" || status=$?
  (( status == expected )) || fail "$description" "expected status $expected, got $status"
  pass "$description"
}

# ProArt Strix Point hybrid: the AMD display controller has no boot_vga
# attribute, and the NVIDIA card is not the firmware's boot GPU.
mkdir -p "$tmp_dir/pci/amd" "$tmp_dir/pci/nvidia" "$tmp_dir/dev" \
  "$tmp_dir/drm"/{card2/device,card11/device,card2-eDP-1,card11-HDMI-A-1}
printf '0x038000\n' >"$tmp_dir/pci/amd/class"
printf '0x030000\n' >"$tmp_dir/pci/nvidia/class"
printf '0x1002\n' >"$tmp_dir/pci/amd/vendor"
printf '0x10de\n' >"$tmp_dir/pci/nvidia/vendor"
printf '0\n' >"$tmp_dir/pci/nvidia/boot_vga"
ln -s "$tmp_dir/pci/amd/vendor" "$tmp_dir/drm/card2/device/vendor"
ln -s "$tmp_dir/pci/nvidia/vendor" "$tmp_dir/drm/card11/device/vendor"
printf 'connected\n' >"$tmp_dir/drm/card2-eDP-1/status"
printf 'disconnected\n' >"$tmp_dir/drm/card11-HDMI-A-1/status"
assert_display "AMD panel decides when no GPU claims boot_vga" 1

printf 'connected\n' >"$tmp_dir/drm/card11-HDMI-A-1/status"
assert_display "a docked NVIDIA output leaves AMD primary" 1

touch "$tmp_dir/dev/card2" "$tmp_dir/dev/card11"
ln -s card11 "$tmp_dir/dev/discrete"
AQ_DRM_DEVICES="$tmp_dir/dev/missing:$tmp_dir/dev/discrete:$tmp_dir/dev/card2" \
  assert_display "first available explicit GPU takes precedence over the panel" 0

printf 'disconnected\n' >"$tmp_dir/drm/card2-eDP-1/status"
printf '1\n' >"$tmp_dir/pci/amd/boot_vga"
assert_display "without a connected panel the boot GPU still decides" 1

printf '0\n' >"$tmp_dir/pci/amd/boot_vga"
printf '1\n' >"$tmp_dir/pci/nvidia/boot_vga"
assert_display "NVIDIA can still be the boot GPU" 0

mkdir -p "$tmp_dir/drm/card11-eDP-1"
printf 'connected\n' >"$tmp_dir/drm/card11-eDP-1/status"
printf '1\n' >"$tmp_dir/pci/amd/boot_vga"
printf '0\n' >"$tmp_dir/pci/nvidia/boot_vga"
assert_display "an NVIDIA panel takes precedence over an AMD boot GPU" 0
AQ_DRM_DEVICES="$tmp_dir/dev/card2" \
  assert_display "an explicit AMD GPU takes precedence over an NVIDIA panel" 1

touch "$tmp_dir/dev/card0"
mkdir -p "$tmp_dir/drm/card0/device"
AQ_DRM_DEVICES="$tmp_dir/dev/card0:$tmp_dir/dev/card11" \
  assert_display "a primary card without a PCI vendor does not inherit NVIDIA settings" 1
