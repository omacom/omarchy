#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mock_bin="$tmp/bin"
dmi_dir="$tmp/dmi"
limine_dir="$tmp/limine-entry-tool.d"
cmdline_dir="$tmp/cmdline.d"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
[[ ${TEST_IS_X86:-1} == "1" ]]
SH
cat >"$mock_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
printf '%s\n' $TEST_BOOT_MANAGED
SH
chmod +x "$mock_bin/omarchy-hw-x86" "$mock_bin/omarchy-boot-backend"

set_dmi() {
  rm -rf "$dmi_dir"
  mkdir -p "$dmi_dir"
  printf '%s\n' "$1" >"$dmi_dir/sys_vendor"
  printf '%s\n' "$2" >"$dmi_dir/product_name"
  printf '%s\n' "$3" >"$dmi_dir/board_name"
}

run_leaf() {
  TEST_IS_X86="${1:-1}" TEST_BOOT_MANAGED="${2:-limine}" \
    OMARCHY_DMI_DIR="$dmi_dir" \
    OMARCHY_BOOT_LIMINE_DROPINS="$limine_dir" \
    OMARCHY_BOOT_CMDLINE_DIR="$cmdline_dir" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_PATH="$ROOT" \
    bash -euo pipefail -c 'source "$1"' bash "$ROOT/install/hardware/minisforum/fix-minisforum-v3-display.sh"
}

# Missing DMI directory is rejected cleanly without writing boot drop-ins.
rm -rf "$dmi_dir" "$limine_dir" "$cmdline_dir"
run_leaf 1 limine
[[ ! -e $limine_dir && ! -e $cmdline_dir ]] || fail "missing DMI files must not write boot drop-ins"
pass "missing DMI files are ignored cleanly"

# Generic "V3" product names on other vendors or other Minisforum boards must not match.
for case_spec in \
  "Micro Computer (HK) Tech Limited|MS-S1 MAX|SHWSA" \
  "Micro Computer (HK) Tech Limited|UM790 V3|F7BSC" \
  "Acer|V3|HPPAC"; do
  IFS='|' read -r vendor product board <<<"$case_spec"
  set_dmi "$vendor" "$product" "$board"
  run_leaf 1 "limine systemd-boot"
  [[ ! -e $limine_dir && ! -e $cmdline_dir ]] ||
    fail "non-Minisforum-V3 DMI ($case_spec) must not write boot drop-ins"
done
pass "short product_name V3 does not false-match other vendors or Minisforum boards"

# Matching DMI on non-x86 is rejected.
set_dmi "Micro Computer (HK) Tech Limited" "V3" "HPPAC"
run_leaf 0 "limine systemd-boot"
[[ ! -e $limine_dir && ! -e $cmdline_dir ]] || fail "non-x86 must not write boot drop-ins"
pass "Minisforum V3 display quirk stays gated to x86"

# Matching Minisforum V3 on x86 writes the expected parameters for both managed boot loaders.
run_leaf 1 "limine systemd-boot"
[[ $(<"$limine_dir/minisforum-v3-display.conf") == 'KERNEL_CMDLINE[default]+=" amdgpu.sg_display=0 amdgpu.dcdebugmask=0x2"' ]] ||
  fail "Limine drop-in carries amdgpu.sg_display=0 amdgpu.dcdebugmask=0x2" "$(cat "$limine_dir/minisforum-v3-display.conf")"
[[ $(<"$cmdline_dir/minisforum-v3-display.conf") == "amdgpu.sg_display=0 amdgpu.dcdebugmask=0x2" ]] ||
  fail "systemd-boot drop-in carries amdgpu.sg_display=0 amdgpu.dcdebugmask=0x2" "$(cat "$cmdline_dir/minisforum-v3-display.conf")"
pass "Minisforum V3 on x86 writes amdgpu display parameters to managed boot loaders"
