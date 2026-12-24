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

# N1x stays owned by hardware/n1x.sh even when the opt-in CachyOS GPU switch
# is set: the NVIDIA leaf must not install or configure anything there.
n1x_root="$tmp_dir/n1x-root"
mkdir -p "$n1x_root/install/hardware/nvidia" "$n1x_root/install/helpers" "$n1x_root/etc/modprobe.d" \
  "$n1x_root/etc/mkinitcpio.conf.d" "$n1x_root/bin"
cp "$ROOT/install/hardware/nvidia.sh" "$n1x_root/install/hardware/nvidia.sh"
cp "$ROOT/install/hardware/nvidia/cachyos.sh" "$n1x_root/install/hardware/nvidia/cachyos.sh"
cp "$ROOT/install/helpers/gpu-backend.sh" "$n1x_root/install/helpers/gpu-backend.sh"
sed -i -e "s|/etc/|$n1x_root/etc/|g" -e "s|/usr/lib/modules|$tmp_dir/modules|g" "$n1x_root/install/hardware/nvidia.sh"
printf '#!/bin/bash\nexit 0\n' >"$n1x_root/bin/omarchy-hw-aarch64-n1x"
printf '#!/bin/bash\nexit 0\n' >"$n1x_root/bin/omarchy-hw-nvidia"
# shellcheck disable=SC2016 # stub script literal
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"$tmp_dir/n1x-pkg-add.log"\nexit 0\n' >"$n1x_root/bin/omarchy-pkg-add"
chmod +x "$n1x_root/bin"/*
: >"$tmp_dir/n1x-pkg-add.log"
n1x_out=$(env OMARCHY_GPU_BACKEND=cachyos OMARCHY_GPU_ETC_DIR="$n1x_root/etc" \
  OMARCHY_GPU_VAR_DIR="$n1x_root/var/lib/omarchy/gpu-backend" \
  PATH="$n1x_root/bin:$ROOT/bin:$PATH" \
  bash -c 'source "$1"' bash "$n1x_root/install/hardware/nvidia.sh" 2>&1) ||
  fail "N1x dispatch exits cleanly under the CachyOS switch" "$n1x_out"
[[ $n1x_out == *"NVIDIA N1x platform detected"* ]] ||
  fail "N1x dispatch keeps its platform message under the CachyOS switch" "$n1x_out"
[[ ! -s $tmp_dir/n1x-pkg-add.log ]] || fail "N1x dispatch installs no packages under the CachyOS switch"
[[ ! -e $n1x_root/etc/modprobe.d/nvidia.conf && ! -e $n1x_root/etc/mkinitcpio.conf.d/nvidia.conf ]] ||
  fail "N1x dispatch writes no NVIDIA config under the CachyOS switch"
[[ ! -e $n1x_root/etc/omarchy/gpu-backend && ! -e $n1x_root/var/lib/omarchy/gpu-backend/state ]] ||
  fail "N1x dispatch writes no CachyOS marker or state"
pass "N1x remains owned by hardware/n1x.sh under both arch and the opt-in CachyOS switch"
