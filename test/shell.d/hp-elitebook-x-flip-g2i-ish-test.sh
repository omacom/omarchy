#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-pci" <<'SH'
#!/bin/bash
[[ ${TEST_HAS_ISH:-1} == "1" && ${1:-} == "8086:e445" ]]
SH
cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == "1" ]]
SH
chmod +x "$mock_bin"/*

dmi_flip="$test_tmp/dmi-flip"
mkdir -p "$dmi_flip"
printf 'HP\n' >"$dmi_flip/sys_vendor"
printf '8E86\n' >"$dmi_flip/board_name"
printf '103C_5336AN HP EliteBook x360\n' >"$dmi_flip/product_family"

dmi_clamshell="$test_tmp/dmi-clamshell"
mkdir -p "$dmi_clamshell"
printf 'HP\n' >"$dmi_clamshell/sys_vendor"
printf '8E86\n' >"$dmi_clamshell/board_name"
printf '103C_5336AN HP EliteBook\n' >"$dmi_clamshell/product_family"

setup_firmware() {
  local dir="$1"
  mkdir -p "$dir/HP/ish" "$dir/intel/ish"
  printf 'hp-ptl-ish\n' >"$dir/HP/ish/ish_ptl_12128606_581.7779.0.bin.zst"
}

setup_pci_ish() {
  local root="$1"
  mkdir -p "$root/pci/0000:00:12.0" "$root/driver"
  printf '0x8086\n' >"$root/pci/0000:00:12.0/vendor"
  printf '0xe445\n' >"$root/pci/0000:00:12.0/device"
  ln -s "$root/driver" "$root/pci/0000:00:12.0/driver"
  : >"$root/driver/unbind"
  : >"$root/driver/bind"
}

# 1. Non-Flip product_family skips creating the x360 firmware alias.
fw_other="$test_tmp/fw-other"
setup_firmware "$fw_other"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=1 \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_DMI_DIR="$dmi_clamshell" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_FIRMWARE_DIR="$fw_other" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-elitebook-x-flip-g2i-ish.sh"
[[ ! -e $fw_other/updates/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst ]] ||
  fail "non-Flip product_family must not install x360 ISH alias"
pass "non-Flip product_family skips ISH alias"

# 2. Chroot install on X Flip G2i creates the symlink and skips live PCI rebind.
fw_chroot="$test_tmp/fw-chroot"
pci_chroot="$test_tmp/sys-chroot"
setup_firmware "$fw_chroot"
setup_pci_ish "$pci_chroot"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=1 \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_DMI_DIR="$dmi_flip" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_FIRMWARE_DIR="$fw_chroot" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_PCI_DEVICES_DIR="$pci_chroot/pci" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_IIO_DEVICES_DIR="$test_tmp/iio-empty" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-elitebook-x-flip-g2i-ish.sh"
link="$fw_chroot/updates/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst"
[[ -L $link ]] || fail "chroot install must create ISH symlink"
[[ $(readlink "$link") == "$fw_chroot/HP/ish/ish_ptl_12128606_581.7779.0.bin.zst" ]] ||
  fail "ISH symlink must target HP Panther Lake firmware" "$(readlink "$link")"
[[ ! -s $pci_chroot/driver/unbind && ! -s $pci_chroot/driver/bind ]] ||
  fail "chroot install must not rebind live PCI driver"
pass "chroot install creates symlink without rebinding PCI"

# 3. Skip override once linux-firmware ships the alias directly.
fw_upstream="$test_tmp/fw-upstream"
setup_firmware "$fw_upstream"
ln -s "../../HP/ish/ish_ptl_12128606_581.7779.0.bin.zst" \
  "$fw_upstream/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=1 \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_DMI_DIR="$dmi_flip" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_FIRMWARE_DIR="$fw_upstream" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-elitebook-x-flip-g2i-ish.sh"
[[ ! -e $fw_upstream/updates/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst ]] ||
  fail "must skip updates override when linux-firmware already ships alias"
pass "skips updates override when linux-firmware already provides alias"

# 4. Live run with no IIO devices creates symlink and rebinds 8086:e445.
fw_live="$test_tmp/fw-live"
pci_live="$test_tmp/sys-live"
setup_firmware "$fw_live"
setup_pci_ish "$pci_live"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_DMI_DIR="$dmi_flip" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_FIRMWARE_DIR="$fw_live" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_PCI_DEVICES_DIR="$pci_live/pci" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_IIO_DEVICES_DIR="$test_tmp/iio-missing" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-elitebook-x-flip-g2i-ish.sh"
[[ -L $fw_live/updates/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst ]] ||
  fail "live run must create ISH symlink"
[[ $(<"$pci_live/driver/unbind") == "0000:00:12.0" ]] ||
  fail "live run must unbind ISH device" "$(cat "$pci_live/driver/unbind")"
[[ $(<"$pci_live/driver/bind") == "0000:00:12.0" ]] ||
  fail "live run must rebind ISH device" "$(cat "$pci_live/driver/bind")"
pass "live run creates symlink and rebinds ISH when no IIO devices exist"

# 5. Live run skips rebind when IIO devices are already present.
fw_present="$test_tmp/fw-present"
pci_present="$test_tmp/sys-present"
iio_present="$test_tmp/iio-present"
setup_firmware "$fw_present"
setup_pci_ish "$pci_present"
mkdir -p "$iio_present/iio:device0"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_IN_CHROOT=0 \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_DMI_DIR="$dmi_flip" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_FIRMWARE_DIR="$fw_present" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_PCI_DEVICES_DIR="$pci_present/pci" \
  OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_IIO_DEVICES_DIR="$iio_present" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-elitebook-x-flip-g2i-ish.sh"
[[ -L $fw_present/updates/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst ]] ||
  fail "live run must still create ISH symlink"
[[ ! -s $pci_present/driver/unbind && ! -s $pci_present/driver/bind ]] ||
  fail "live run must not rebind when IIO devices already exist"
pass "live run skips rebind when IIO devices already exist"
