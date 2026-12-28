#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

assert_fails() {
  local description="${@: -1}"
  if "${@:1:$#-1}" >/dev/null 2>&1; then fail "$description"; else pass "$description"; fi
}

# Without n1x_carveout_memmap in the kernel it boots, the Surface Laptop Ultra's
# GPU resets the SoC, so the helper has to fail and leave the stack unloaded.
gpu_modules() {
  local product=$1 shim="$tmp_dir/gpu-bin"
  mkdir -p "$shim"
  # omarchy-hw-match reads the fixed /sys/class/dmi/id.
  printf '#!/bin/bash\ngrep -qi -- "$1" <<<%q\n' "$product" >"$shim/omarchy-hw-match"
  chmod +x "$shim/omarchy-hw-match"
  PATH="$shim:$ROOT/bin:$PATH" OMARCHY_KERNEL_MODULES_DIR="$tmp_dir/modules" "$ROOT/bin/omarchy-n1x-gpu-modules" 2>/dev/null
}
write_kernel() {
  mkdir -p "$tmp_dir/modules/$1/updates/dkms"
  printf '%s\n' "$2" >"$tmp_dir/modules/$1/pkgbase"
}
surface="Microsoft Surface Laptop Ultra"
nvidia_stack="nvidia nvidia_modeset nvidia_uvm nvidia_drm"

write_kernel 7.3-omarchy linux-omarchy
write_kernel 7.3-other linux-other
touch "$tmp_dir/modules/7.3-other/updates/dkms/n1x_carveout_memmap.ko.zst"
assert_fails gpu_modules "$surface" "a Surface Laptop Ultra without n1x_carveout_memmap for linux-omarchy keeps the GPU off"

touch "$tmp_dir/modules/7.3-omarchy/updates/dkms/n1x_carveout_memmap.ko.old"
mkdir -p "$tmp_dir/modules/7.3-omarchy/updates/dkms/n1x_carveout_memmap.ko"
assert_fails gpu_modules "$surface" "a Surface Laptop Ultra ignores non-module files and directories named n1x_carveout_memmap.ko*"
rm -rf "$tmp_dir/modules/7.3-omarchy/updates/dkms/n1x_carveout_memmap.ko.old" "$tmp_dir/modules/7.3-omarchy/updates/dkms/n1x_carveout_memmap.ko"

[[ $(gpu_modules "XPS 16 DX16263") == "$nvidia_stack" ]] &&
  pass "other N1x laptops load the NVIDIA stack alone" ||
  fail "other N1x laptops load the NVIDIA stack alone"

mv "$tmp_dir/modules/7.3-other/updates/dkms/n1x_carveout_memmap.ko.zst" "$tmp_dir/modules/7.3-omarchy/updates/dkms/"
[[ $(gpu_modules "$surface") == "n1x_carveout_memmap $nvidia_stack" ]] &&
  pass "a Surface Laptop Ultra loads n1x_carveout_memmap before the NVIDIA stack" ||
  fail "a Surface Laptop Ultra loads n1x_carveout_memmap before the NVIDIA stack"
