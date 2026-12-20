#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-hw-hybrid-gpu" <<'SH'
#!/bin/bash
[[ ${HYBRID_GPU:-1} == 1 ]]
SH
cat >"$stub_bin/omarchy-hw-pci" <<'SH'
#!/bin/bash
vendor=""
while (($#)); do
  case "$1" in
    --class) shift 2 ;;
    8086:*) vendor=intel; shift ;;
    1002:*) vendor=amd; shift ;;
    *) shift ;;
  esac
done
[[ $vendor == intel && ${HAS_INTEL:-0} == 1 ]] && exit 0
[[ $vendor == amd && ${HAS_AMD:-0} == 1 ]] && exit 0
exit 1
SH
chmod +x "$stub_bin"/*

write_modules() {
  local conf=$1
  HYBRID_GPU="${HYBRID_GPU:-1}" HAS_INTEL="${HAS_INTEL:-0}" HAS_AMD="${HAS_AMD:-0}" \
    PATH="$stub_bin:$PATH" bash -c '
    nvidia_modules="nvidia nvidia_modeset nvidia_uvm nvidia_drm"
    igpu_modules=""
    if omarchy-hw-hybrid-gpu; then
      omarchy-hw-pci --class 03 8086:* && igpu_modules+="i915 "
      omarchy-hw-pci --class 03 1002:* && igpu_modules+="amdgpu "
    fi
    printf "MODULES+=(%s%s)\n" "$igpu_modules" "$nvidia_modules"
  ' >"$conf"
}

# The stubs read these, so they have to be in the environment of bash -c.
export HYBRID_GPU HAS_INTEL HAS_AMD

conf="$test_tmp/nvidia.conf"

HYBRID_GPU=0 HAS_INTEL=1 write_modules "$conf"
[[ $(cat "$conf") == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "an NVIDIA-only machine keeps the NVIDIA modules first" "$(cat "$conf")"
pass "an NVIDIA-only machine keeps the NVIDIA modules first"

HYBRID_GPU=1 HAS_INTEL=1 HAS_AMD=0 write_modules "$conf"
[[ $(cat "$conf") == "MODULES+=(i915 nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "a hybrid Intel laptop loads i915 before NVIDIA" "$(cat "$conf")"
pass "a hybrid Intel laptop loads i915 before NVIDIA"

HYBRID_GPU=1 HAS_INTEL=0 HAS_AMD=1 write_modules "$conf"
[[ $(cat "$conf") == "MODULES+=(amdgpu nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "a hybrid AMD laptop loads amdgpu before NVIDIA" "$(cat "$conf")"
pass "a hybrid AMD laptop loads amdgpu before NVIDIA"

grep -q 'omarchy-hw-hybrid-gpu' "$ROOT/install/hardware/nvidia.sh" ||
  fail "NVIDIA hardware setup loads the iGPU before NVIDIA on hybrid machines"
grep -q 'i915' "$ROOT/install/hardware/nvidia.sh" ||
  fail "NVIDIA hardware setup names i915 for hybrid Intel laptops"
pass "NVIDIA hardware setup loads the iGPU before NVIDIA on hybrid machines"
