#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
pci_root="$test_tmp/pci"
mkdir -p "$stub_bin" "$pci_root"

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
cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
if [[ $1 == cp ]]; then
  cp "$2" "$3"
  exit
fi
if [[ $1 == omarchy-boot-rebuild ]]; then
  printf 'rebuild\n' >>"$REBUILD_LOG"
  exit "${REBUILD_EXIT:-0}"
fi
if [[ $1 == install ]]; then
  shift
  install "$@"
  exit
fi
exec "$@"
SH
cat >"$stub_bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
printf 'rebuild\n' >>"$REBUILD_LOG"
exit "${REBUILD_EXIT:-0}"
SH
chmod +x "$stub_bin"/*

export HYBRID_GPU HAS_INTEL HAS_AMD
export OMARCHY_PCI_DEVICES_PATH="$pci_root"
export REBUILD_LOG="$test_tmp/rebuild.log"
export OMARCHY_NVIDIA_HYBRID_REBUILD_MARKER="$test_tmp/rebuild.marker"
: >"$REBUILD_LOG"

add_intel() {
  local driver=$1
  mkdir -p "$pci_root/0000:00:02.0" "$test_tmp/drivers/$driver"
  printf '0x8086\n' >"$pci_root/0000:00:02.0/vendor"
  printf '0x030000\n' >"$pci_root/0000:00:02.0/class"
  ln -sfn "$test_tmp/drivers/$driver" "$pci_root/0000:00:02.0/driver"
}

run_migration() {
  PATH="$stub_bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_MKINITCPIO_NVIDIA_CONF="$conf" \
    bash "$ROOT/migrations/1797756431.sh"
}

conf="$test_tmp/nvidia.conf"

HYBRID_GPU=0 HAS_INTEL=1
printf 'MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)\n' >"$conf"
run_migration
[[ $(cat "$conf") == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "an NVIDIA-only machine keeps the NVIDIA modules first" "$(cat "$conf")"
pass "an NVIDIA-only machine keeps the NVIDIA modules first"

HYBRID_GPU=1 HAS_INTEL=1 HAS_AMD=0
add_intel i915
printf 'MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)\n' >"$conf"
run_migration
[[ $(cat "$conf") == "MODULES+=(i915 nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "a hybrid Intel laptop loads i915 before NVIDIA" "$(cat "$conf")"
pass "a hybrid Intel laptop loads i915 before NVIDIA"

add_intel xe
printf 'MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)\n' >"$conf"
run_migration
[[ $(cat "$conf") == "MODULES+=(xe nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "a hybrid Intel xe laptop loads xe before NVIDIA" "$(cat "$conf")"
pass "a hybrid Intel xe laptop loads xe before NVIDIA"

HYBRID_GPU=1 HAS_INTEL=0 HAS_AMD=1
printf 'MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)\n' >"$conf"
run_migration
[[ $(cat "$conf") == "MODULES+=(amdgpu nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "a hybrid AMD laptop loads amdgpu before NVIDIA" "$(cat "$conf")"
pass "a hybrid AMD laptop loads amdgpu before NVIDIA"

HYBRID_GPU=1 HAS_INTEL=1 HAS_AMD=0
add_intel i915
printf 'MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)\nFILES+=(/crypto_keyfile.bin)\n' >"$conf"
run_migration
grep -qx 'FILES+=(/crypto_keyfile.bin)' "$conf" ||
  fail "the hybrid repair keeps extra boot settings" "$(cat "$conf")"
pass "the hybrid repair keeps extra boot settings"

: >"$REBUILD_LOG"
rm -f "$OMARCHY_NVIDIA_HYBRID_REBUILD_MARKER"
printf 'MODULES+=(i915 nvidia nvidia_modeset nvidia_uvm nvidia_drm)\n' >"$conf"
REBUILD_EXIT=1 run_migration && fail "a failed rebuild leaves the migration retryable"
REBUILD_EXIT=0 run_migration
[[ $(cat "$REBUILD_LOG") == $'rebuild\nrebuild' ]] ||
  fail "an interrupted repair rebuilds on retry" "$(cat "$REBUILD_LOG")"
pass "an interrupted repair rebuilds on retry"

: >"$REBUILD_LOG"
run_migration
[[ ! -s $REBUILD_LOG ]] ||
  fail "a later user does not rebuild after the hybrid repair is marked done" "$(cat "$REBUILD_LOG")"
pass "a later user does not rebuild after the hybrid repair is marked done"
