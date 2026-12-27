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
# The hardware probes install/hardware/nvidia.sh gates on, so the real
# installer script runs against a controlled machine identity.
for probe in omarchy-hw-nvidia omarchy-hw-nvidia-gsp omarchy-hw-x86; do
  cat >"$stub_bin/$probe" <<'SH'
#!/bin/bash
exit 0
SH
done
for probe in omarchy-hw-aarch64-n1x omarchy-hw-nvidia-without-gsp omarchy-pkg-present omarchy-battery-present; do
  cat >"$stub_bin/$probe" <<'SH'
#!/bin/bash
exit 1
SH
done
cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
exit 0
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

# The installer writes the same order the migration repairs, so a regression
# in install/hardware/nvidia.sh itself must fail here too. The script's only
# fixed paths outside OMARCHY_MKINITCPIO_NVIDIA_CONF are the modprobe and
# mkinitcpio directories; point those at the scratch tree, the way the
# platform tests remap /usr/share/omarchy-platform, and run the real script.
installer_etc="$test_tmp/etc"
installer_copy="$test_tmp/nvidia-install.sh"
sed -e "s|/etc/modprobe.d|$installer_etc/modprobe.d|g" \
  -e "s|/etc/mkinitcpio.conf.d|$installer_etc/mkinitcpio.conf.d|g" \
  "$ROOT/install/hardware/nvidia.sh" >"$installer_copy"

run_installer() {
  PATH="$stub_bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_MKINITCPIO_NVIDIA_CONF="$conf" \
    bash "$installer_copy"
}

rm -f "$conf"
HYBRID_GPU=1 HAS_INTEL=1 HAS_AMD=0
add_intel i915
run_installer
[[ $(cat "$conf") == "MODULES+=(i915 nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "the installer loads i915 before NVIDIA on a hybrid Intel laptop" "$(cat "$conf")"
pass "the installer loads i915 before NVIDIA on a hybrid Intel laptop"

rm -f "$conf"
add_intel xe
run_installer
[[ $(cat "$conf") == "MODULES+=(xe nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "the installer loads xe before NVIDIA on a hybrid Intel xe laptop" "$(cat "$conf")"
pass "the installer loads xe before NVIDIA on a hybrid Intel xe laptop"

rm -f "$conf"
HYBRID_GPU=1 HAS_INTEL=0 HAS_AMD=1
run_installer
[[ $(cat "$conf") == "MODULES+=(amdgpu nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "the installer loads amdgpu before NVIDIA on a hybrid AMD laptop" "$(cat "$conf")"
pass "the installer loads amdgpu before NVIDIA on a hybrid AMD laptop"

rm -f "$conf"
HYBRID_GPU=0
run_installer
[[ $(cat "$conf") == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "the installer keeps NVIDIA first on a non-hybrid machine" "$(cat "$conf")"
pass "the installer keeps NVIDIA first on a non-hybrid machine"

[[ $(cat "$installer_etc/modprobe.d/nvidia.conf") == "options nvidia_drm modeset=1" ]] ||
  fail "the installer still writes the modprobe early-KMS option" "$(cat "$installer_etc/modprobe.d/nvidia.conf")"
pass "the installer still writes the modprobe early-KMS option"
