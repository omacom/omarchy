#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
[[ ${TEST_HW_X86:-1} == 1 ]]
SH
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${TEST_HW_MATCH:-1} == 1 && ${1:-} == "LOQ 15IAX9E" ]]
SH
cat >"$mock_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
printf '%s\n' "${TEST_BOOT_BACKEND:-limine}"
SH
chmod +x "$mock_bin"/*

dmi_83me="$test_tmp/dmi-83me"
mkdir -p "$dmi_83me"
printf 'LENOVO\n' >"$dmi_83me/sys_vendor"
printf '83ME\n' >"$dmi_83me/product_name"

dmi_83me_sku="$test_tmp/dmi-83me-sku"
mkdir -p "$dmi_83me_sku"
printf 'LENOVO\n' >"$dmi_83me_sku/sys_vendor"
printf '83ME0001BR\n' >"$dmi_83me_sku/product_name"

dmi_other_lenovo="$test_tmp/dmi-other-lenovo"
mkdir -p "$dmi_other_lenovo"
printf 'LENOVO\n' >"$dmi_other_lenovo/sys_vendor"
printf '83GS\n' >"$dmi_other_lenovo/product_name"

dmi_other_vendor="$test_tmp/dmi-other-vendor"
mkdir -p "$dmi_other_vendor"
printf 'Dell Inc.\n' >"$dmi_other_vendor/sys_vendor"
printf '83ME\n' >"$dmi_other_vendor/product_name"

# 1. Non-83ME Lenovo skips cmdline drop-in even if omarchy-hw-match succeeds.
other_limine="$test_tmp/other-limine"
other_cmdline="$test_tmp/other-cmdline"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR="$dmi_other_lenovo" \
  OMARCHY_BOOT_LIMINE_DROPINS="$other_limine" \
  OMARCHY_BOOT_CMDLINE_DIR="$other_cmdline" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-lenovo-loq-15iax9e-acpiphp.sh"
[[ ! -e $other_limine/lenovo-loq-15iax9e-acpiphp.conf && ! -e $other_cmdline/lenovo-loq-15iax9e-acpiphp.conf ]] ||
  fail "non-83ME Lenovo model must skip acpiphp cmdline drop-in"
pass "non-83ME Lenovo model skips acpiphp cmdline drop-in"

# 2. Non-Lenovo vendor skips cmdline drop-in.
vendor_limine="$test_tmp/vendor-limine"
vendor_cmdline="$test_tmp/vendor-cmdline"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR="$dmi_other_vendor" \
  OMARCHY_BOOT_LIMINE_DROPINS="$vendor_limine" \
  OMARCHY_BOOT_CMDLINE_DIR="$vendor_cmdline" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-lenovo-loq-15iax9e-acpiphp.sh"
[[ ! -e $vendor_limine/lenovo-loq-15iax9e-acpiphp.conf && ! -e $vendor_cmdline/lenovo-loq-15iax9e-acpiphp.conf ]] ||
  fail "non-Lenovo vendor must skip acpiphp cmdline drop-in"
pass "non-Lenovo vendor skips acpiphp cmdline drop-in"

# 3. Matching 83ME writes Limine drop-in via omarchy-boot-cmdline.
limine_dir="$test_tmp/limine"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_BOOT_BACKEND="limine" \
  OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR="$dmi_83me" \
  OMARCHY_BOOT_LIMINE_DROPINS="$limine_dir" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-lenovo-loq-15iax9e-acpiphp.sh"
[[ -f $limine_dir/lenovo-loq-15iax9e-acpiphp.conf ]] ||
  fail "matching 83ME must write Limine drop-in"
grep -qxF 'KERNEL_CMDLINE[default]+=" acpiphp.disable=1"' "$limine_dir/lenovo-loq-15iax9e-acpiphp.conf" ||
  fail "Limine drop-in must set acpiphp.disable=1" "$(cat "$limine_dir/lenovo-loq-15iax9e-acpiphp.conf")"
pass "matching 83ME writes Limine cmdline drop-in"

# 4. Matching 83ME SKU variant writes systemd-boot drop-in cleanly.
sboot_dir="$test_tmp/sboot"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_BOOT_BACKEND="systemd-boot" \
  OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR="$dmi_83me_sku" \
  OMARCHY_BOOT_CMDLINE_DIR="$sboot_dir" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-lenovo-loq-15iax9e-acpiphp.sh"
[[ -f $sboot_dir/lenovo-loq-15iax9e-acpiphp.conf ]] ||
  fail "matching 83ME SKU must write systemd-boot drop-in"
grep -qxF 'acpiphp.disable=1' "$sboot_dir/lenovo-loq-15iax9e-acpiphp.conf" ||
  fail "systemd-boot drop-in must set acpiphp.disable=1" "$(cat "$sboot_dir/lenovo-loq-15iax9e-acpiphp.conf")"
pass "matching 83ME SKU writes systemd-boot cmdline drop-in"

# 5. Platform classification puts this hardware leaf on x86.
platform=""
source "$ROOT/install/helpers/logging.sh"
omarchy_leaf_platform "hardware/lenovo/fix-lenovo-loq-15iax9e-acpiphp.sh" platform ||
  fail "omarchy_leaf_platform must classify the LOQ 15IAX9E acpiphp leaf"
[[ $platform == "x86" ]] || fail "LOQ 15IAX9E acpiphp leaf must target x86" "$platform"
pass "omarchy_leaf_platform classifies LOQ 15IAX9E acpiphp leaf as x86"
