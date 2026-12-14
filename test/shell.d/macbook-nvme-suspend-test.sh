#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/apple/fix-suspend-nvme.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
calls="$test_tmp/calls.log"
dmi_product="$test_tmp/product_name"
nvme_sysfs="$test_tmp/sys/class/nvme"
installed_helper="$test_tmp/etc/omarchy/hardware/macbook-nvme-suspend"
unit_file="$test_tmp/etc/systemd/system/omarchy-nvme-suspend-fix.service"
mkdir -p "$stub_bin" "$(dirname "$unit_file")"
: >"$calls"

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash

printf 'sudo' >>"$TEST_LOG"
printf '\t%s' "$@" >>"$TEST_LOG"
printf '\n' >>"$TEST_LOG"
"$@"
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash

printf 'systemctl' >>"$TEST_LOG"
printf '\t%s' "$@" >>"$TEST_LOG"
printf '\n' >>"$TEST_LOG"
SH

cat >"$stub_bin/findmnt" <<'SH'
#!/bin/bash

printf '/dev/mapper/root[/@]\n'
SH

cat >"$stub_bin/lsblk" <<'SH'
#!/bin/bash

[[ $* == "-rsno NAME,TYPE /dev/mapper/root" ]] || exit 1
printf '%s\n' "${TEST_LSBLK:-root crypt
sda2 part
sda disk}"
SH

cat >"$stub_bin/install" <<'SH'
#!/bin/bash

mode=0755
while (($#)); do
  case "$1" in
    -D) shift ;;
    -m) mode=$2; shift 2 ;;
    *) break ;;
  esac
done
source=$1
target=$2
mkdir -p "$(dirname "$target")"
cp "$source" "$target"
chmod "$mode" "$target"
SH

chmod +x "$stub_bin"/*

invoke_leaf() {
  PATH="$stub_bin:$PATH" TEST_LOG="$calls" \
    OMARCHY_INSTALL="$ROOT/install" \
    OMARCHY_MACBOOK_DMI_PRODUCT="$dmi_product" \
    OMARCHY_MACBOOK_ROOT_DISK="${TEST_ROOT_DISK-nvme0n1}" \
    OMARCHY_MACBOOK_NVME_SYSFS="$nvme_sysfs" \
    OMARCHY_MACBOOK_NVME_HELPER="$installed_helper" \
    OMARCHY_MACBOOK_NVME_UNIT="$unit_file" \
    bash -euo pipefail -c 'source "$1"' bash "$leaf" >/dev/null
}

mkdir -p "$nvme_sysfs/nvme0/device" "$nvme_sysfs/nvme1/device"
mkdir -p "$nvme_sysfs/nvme0/nvme0n1" "$nvme_sysfs/nvme1/nvme1n1"
printf '1\n' >"$nvme_sysfs/nvme0/device/d3cold_allowed"
printf '1\n' >"$nvme_sysfs/nvme1/device/d3cold_allowed"
printf '0x106b\n' >"$nvme_sysfs/nvme0/device/vendor"
printf '0x106b\n' >"$nvme_sysfs/nvme1/device/vendor"
printf 'MacBookPro13,2\n' >"$dmi_product"
invoke_leaf

[[ -x $installed_helper ]] || fail "MacBook NVMe helper is installed"
grep -Fxq "ExecStart=$installed_helper" "$unit_file" ||
  fail "NVMe service executes the installed helper"
! grep -q '0000.*01.*00.0' "$unit_file" ||
  fail "NVMe service never hard-codes the Radeon PCI address"
grep -Fq $'systemctl\tenable\t--now\tomarchy-nvme-suspend-fix.service' "$calls" ||
  fail "NVMe service is enabled and applied immediately"
pass "an affected Mac with an Apple root controller installs the NVMe service"

invoke_helper() {
  PATH="$stub_bin:$PATH" OMARCHY_MACBOOK_NVME_SYSFS="$nvme_sysfs" \
    OMARCHY_MACBOOK_ROOT_DISK="${TEST_ROOT_DISK-nvme0n1}" \
    OMARCHY_MACBOOK_DMI_PRODUCT="$dmi_product" \
    "$installed_helper" "$@"
}

target=$(invoke_helper --print-target)
[[ $target == "$nvme_sysfs/nvme0/device/d3cold_allowed" ]] || fail "probe finds only the root controller"
[[ $(<"$target") == 1 ]] || fail "target probe never writes D3cold"
pass "installer target probe is read-only"

for model in MacBookPro13,3 MacBookPro14,3 MacBook8,1; do
  printf '%s\n' "$model" >"$dmi_product"
  invoke_helper >/dev/null
  [[ -z $(invoke_helper --print-target) && $(<"$target") == 1 ]] || fail "$model must skip the quirk"
done
printf 'MacBookPro13,2\n' >"$dmi_product"
printf '0x144d\n' >"$nvme_sysfs/nvme0/device/vendor"
invoke_helper >/dev/null
[[ -z $(invoke_helper --print-target) && $(<"$target") == 1 ]] || fail "Samsung root stays unchanged"
rm "$nvme_sysfs/nvme0/device/vendor"
invoke_helper >/dev/null
[[ -z $(invoke_helper --print-target) && $(<"$target") == 1 ]] || fail "unknown controller stays unchanged"
printf '0x106b\n' >"$nvme_sysfs/nvme0/device/vendor"
pass "model and Apple controller checks apply on every boot"

invoke_helper >/dev/null
[[ $(<"$nvme_sysfs/nvme0/device/d3cold_allowed") == 0 ]] ||
  fail "first NVMe controller has D3cold disabled"
[[ $(<"$nvme_sysfs/nvme1/device/d3cold_allowed") == 1 ]] ||
  fail "unrelated NVMe controller is unchanged"
pass "NVMe helper changes only the root controller"

printf '1\n' >"$nvme_sysfs/nvme0/device/d3cold_allowed"
TEST_ROOT_DISK=nvme1n1 invoke_helper >/dev/null
[[ $(<"$nvme_sysfs/nvme0/device/d3cold_allowed") == 1 ]] || fail "old root controller is unchanged"
[[ $(<"$nvme_sysfs/nvme1/device/d3cold_allowed") == 0 ]] || fail "new root controller is selected"
pass "helper resolves the current root on every invocation"

printf '1\n' >"$nvme_sysfs/nvme1/device/d3cold_allowed"
for disk in sda nvme9n1 nvme0n1p1 '../nvme0n1' $'nvme0n1\nnvme1n1'; do
  TEST_ROOT_DISK="$disk" invoke_helper >/dev/null
  [[ $(<"$nvme_sysfs/nvme0/device/d3cold_allowed") == 1 && $(<"$nvme_sysfs/nvme1/device/d3cold_allowed") == 1 ]] ||
    fail "unsupported, missing or ambiguous root never changes controllers"
done
pass "non-NVMe, missing, malformed and ambiguous root targets are no-ops"

TEST_ROOT_DISK="" TEST_LSBLK=$'root crypt\nnvme1n1p2 part\nnvme1n1 disk' invoke_helper >/dev/null
[[ $(<"$nvme_sysfs/nvme0/device/d3cold_allowed") == 1 && $(<"$nvme_sysfs/nvme1/device/d3cold_allowed") == 0 ]] ||
  fail "encrypted NVMe root resolves to its controller"
pass "encrypted Btrfs root resolves without lsblk tree glyphs"

printf '1\n' >"$nvme_sysfs/nvme1/device/d3cold_allowed"
TEST_ROOT_DISK="" TEST_LSBLK=$'root crypt\nnvme0n1 disk\nnvme1n1 disk' invoke_helper >/dev/null
[[ $(<"$nvme_sysfs/nvme0/device/d3cold_allowed") == 1 && $(<"$nvme_sysfs/nvme1/device/d3cold_allowed") == 1 ]] ||
  fail "multi-disk root must not select the first ancestor"
pass "multiple root disk ancestors are left unchanged"

mkdir -p "$nvme_sysfs/nvme1/nvme0n1"
invoke_helper >/dev/null
[[ $(<"$nvme_sysfs/nvme0/device/d3cold_allowed") == 1 && $(<"$nvme_sysfs/nvme1/device/d3cold_allowed") == 1 ]] ||
  fail "ambiguous namespace ancestry never changes controllers"
rmdir "$nvme_sysfs/nvme1/nvme0n1"
pass "ambiguous sysfs namespace ownership is left unchanged"

mv "$nvme_sysfs/nvme0/device/d3cold_allowed" "$test_tmp/saved-setting"
invoke_helper >/dev/null
[[ ! -e $nvme_sysfs/nvme0/device/d3cold_allowed && $(<"$nvme_sysfs/nvme1/device/d3cold_allowed") == 1 ]] ||
  fail "missing root control never falls back to a different controller"
TEST_ROOT_DISK=nvme0n1 invoke_leaf
[[ ! -e $unit_file ]] || fail "missing root control retires the stale service"
mv "$test_tmp/saved-setting" "$nvme_sysfs/nvme0/device/d3cold_allowed"
pass "missing root control does not fall back and retires the stale service"

# Exercise the exact legacy unit and preserve local changes on hardware replay.
legacy_unit() {
  cat >"$unit_file" <<'EOF'
[Unit]
Description=Omarchy NVMe Suspend Fix for MacBook

[Service]
ExecStart=/bin/bash -c 'echo 0 > /sys/bus/pci/devices/0000\:01\:00.0/d3cold_allowed'

[Install]
WantedBy=multi-user.target
EOF
}

for disk in sda nvme0n1; do
  printf 'MacBookPro13,3\n' >"$dmi_product"
  printf '0x144d\n' >"$nvme_sysfs/nvme0/device/vendor"
  legacy_unit
  : >"$calls"
  TEST_ROOT_DISK=$disk invoke_leaf
  [[ ! -e $unit_file && -f $unit_file.disabled-mbp-nvme ]] || fail "13,3 retires the old GPU write on $disk"
  grep -Fq $'systemctl\tdisable\t--now\tomarchy-nvme-suspend-fix.service' "$calls" ||
    fail "old fixed-address service is disabled"
  [[ $(<"$target") == 1 ]] || fail "Samsung controller stays unchanged on 13,3"
done
pass "13,3 retires the legacy service for both USB and internal NVMe roots"

printf 'MacBookPro13,2\n' >"$dmi_product"
printf '0x106b\n' >"$nvme_sysfs/nvme0/device/vendor"
legacy_unit
TEST_ROOT_DISK="" invoke_leaf
[[ ! -e $unit_file ]] || fail "external USB root skips even an eligible internal controller"
pass "USB boot does not redirect the quirk to the internal drive"

legacy_unit
mkdir "$unit_file.d"
: >"$calls"
invoke_leaf
[[ -f $unit_file && ! -s $calls ]] || fail "unit with drop-ins stays untouched"
rmdir "$unit_file.d"
printf '# local change\n' >>"$unit_file"
invoke_leaf
[[ ! -s $calls ]] || fail "an edited unit stays untouched"
pass "custom units and drop-ins are preserved"

printf 'ThinkPad X1\n' >"$dmi_product"
rm -f "$unit_file" "$installed_helper"
invoke_leaf
[[ ! -e $unit_file && ! -e $installed_helper && ! -s $calls ]] || fail "non-Apple hardware is left unchanged"
pass "unrelated hardware skips the MacBook NVMe fix"
