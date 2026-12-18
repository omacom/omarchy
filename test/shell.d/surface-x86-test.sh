#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

stubs="$work/stubs"
mkdir -p "$stubs"
cat >"$stubs/omarchy-hw-surface" <<'SH'
#!/bin/bash
exit "${FAKE_SURFACE:-1}"
SH
cat >"$stubs/omarchy-hw-x86" <<'SH'
#!/bin/bash
exit "${FAKE_X86:-1}"
SH
cat >"$stubs/omarchy-hw-match" <<'SH'
#!/bin/bash
grep -qi -- "$1" <<<"${FAKE_PRODUCT:-}"
SH
cat >"$stubs/lsmod" <<'SH'
#!/bin/bash
printf 'pinctrl_tigerlake 32768 0 -\n'
SH
cat >"$stubs/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$STUB_PKG_LOG"
SH
chmod +x "$stubs"/*

mkinitcpio_dir="$work/mkinitcpio.conf.d"
product_file="$work/product_name"
printf 'Surface Laptop Studio 2\n' >"$product_file"

# fix-surface-keyboard.sh appends Surface modules without overwriting nvidia.conf
# and does not warn that Surface Laptop Studio 2 is untested.
out=$(
  FAKE_SURFACE=0 FAKE_X86=0 \
    OMARCHY_SURFACE_MKINITCPIO_DIR="$mkinitcpio_dir" \
    OMARCHY_SURFACE_PRODUCT_NAME_FILE="$product_file" \
    PATH="$stubs:$PATH" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/fix-surface-keyboard.sh"
)
[[ $out != *"Untested Surface Device"* ]] ||
  fail "fix-surface-keyboard.sh recognizes Surface Laptop Studio 2 without warning" "$out"
grep -qx 'MODULES+=(pinctrl_tigerlake surface_aggregator surface_aggregator_registry surface_aggregator_hub surface_hid_core surface_hid surface_kbd intel_lpss_pci 8250_dw)' \
  "$mkinitcpio_dir/surface_device_modules.conf" ||
  fail "fix-surface-keyboard.sh appends MODULES+= instead of overwriting earlier drop-ins"
pass "fix-surface-keyboard.sh appends modules and recognizes Surface Laptop Studio 2"

# surface-laptop-studio-2.sh queues iptsd only on x86 Surface Laptop Studio 2.
export STUB_PKG_LOG="$work/pkgs.log"
: >"$STUB_PKG_LOG"
FAKE_SURFACE=0 FAKE_X86=0 FAKE_PRODUCT="Surface Laptop Studio 2" \
  PATH="$stubs:$PATH" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/microsoft/surface-laptop-studio-2.sh" >/dev/null
grep -qx 'iptsd' "$STUB_PKG_LOG" ||
  fail "surface-laptop-studio-2.sh installs iptsd on Surface Laptop Studio 2"

: >"$STUB_PKG_LOG"
FAKE_SURFACE=0 FAKE_X86=0 FAKE_PRODUCT="Surface Laptop 5" \
  PATH="$stubs:$PATH" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/microsoft/surface-laptop-studio-2.sh" >/dev/null
[[ ! -s $STUB_PKG_LOG ]] ||
  fail "surface-laptop-studio-2.sh stays inactive on other Surface models"

: >"$STUB_PKG_LOG"
FAKE_SURFACE=0 FAKE_X86=1 FAKE_PRODUCT="Surface Laptop Studio 2" \
  PATH="$stubs:$PATH" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/microsoft/surface-laptop-studio-2.sh" >/dev/null
[[ ! -s $STUB_PKG_LOG ]] ||
  fail "surface-laptop-studio-2.sh stays inactive off x86"
pass "surface-laptop-studio-2.sh installs iptsd only on x86 Surface Laptop Studio 2"
