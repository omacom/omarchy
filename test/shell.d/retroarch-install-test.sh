#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"

# Packages are not installed and no file manager opens here; vulkaninfo reports
# whatever device the case asks for, or fails the way it does when no device
# enumerates.
for command in omarchy-pkg-add omarchy-pkg-add-curated folio; do
  printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/$command"
done
cat >"$tmp/bin/vulkaninfo" <<'SH'
#!/bin/bash
[[ -n ${VULKAN_DEVICE_TYPE:-} ]] || exit 1
echo "GPU0:"
echo "	deviceType         = PHYSICAL_DEVICE_TYPE_$VULKAN_DEVICE_TYPE"
for ((line = 0; line < ${VULKAN_SUMMARY_TAIL:-0}; line++)); do
  echo "	driverInfo         = Mesa 26.2.2"
done
exit "${VULKAN_EXIT:-0}"
SH
chmod +x "$tmp/bin/"*

video_driver_for() (
  local home
  home=$(mktemp -d "$tmp/home.XXXXXX") || return 1

  export SHELLOPTS
  HOME="$home" VULKAN_DEVICE_TYPE=$1 PATH="$tmp/bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-install-gaming-retroarch" >/dev/null || return 1
  sed -n 's/^video_driver = "\(.*\)"$/\1/p' "$home/.config/retroarch/retroarch.cfg"
)

for type in INTEGRATED_GPU DISCRETE_GPU VIRTUAL_GPU; do
  [[ $(video_driver_for "$type") == "vulkan" ]] || fail "RetroArch uses Vulkan on a $type"
done
pass "RetroArch uses Vulkan when a GPU provides a Vulkan device"

# Lavapipe enumerates as a CPU device: RetroArch would start, but software
# Vulkan is far slower than the GPU's OpenGL.
[[ $(video_driver_for CPU) == "glcore" ]] || fail "RetroArch skips a CPU-only Vulkan device"
pass "RetroArch skips a CPU-only Vulkan device"

[[ $(video_driver_for "") == "glcore" ]] || fail "RetroArch falls back to glcore without a Vulkan device"
pass "RetroArch falls back to glcore without a Vulkan device"

[[ $(VULKAN_EXIT=1 VULKAN_SUMMARY_TAIL=200000 video_driver_for INTEGRATED_GPU) == "vulkan" ]] ||
  fail "RetroArch keeps Vulkan when a listed GPU is followed by a long summary and a probe failure"
pass "RetroArch keeps Vulkan when a listed GPU is followed by a long summary and a probe failure"
