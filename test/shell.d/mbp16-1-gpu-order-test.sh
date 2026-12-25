#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${TEST_HW_MATCH:-1} == 1 && ${1:-} == "MacBookPro16,1" ]]
SH
cat >"$mock_bin/omarchy-boot-cmdline" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_CMDLINE_LOG"
SH
cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_UDEVADM_LOG"
SH
cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == 1 ]]
SH
chmod +x "$mock_bin"/*

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

# 1. Non-MacBookPro16,1 machines are left untouched.
other_root="$test_tmp/other"
other_cmdline="$test_tmp/other-cmdline.log"
other_udevadm="$test_tmp/other-udevadm.log"
: >"$other_cmdline"
: >"$other_udevadm"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_HW_MATCH=0 TEST_IN_CHROOT=0 \
  TEST_CMDLINE_LOG="$other_cmdline" TEST_UDEVADM_LOG="$other_udevadm" \
  OMARCHY_MBP16_1_MKINITCPIO_CONF_DIR="$other_root/mkinitcpio.conf.d" \
  OMARCHY_MBP16_1_MODPROBE_CONF_DIR="$other_root/modprobe.d" \
  OMARCHY_MBP16_1_UDEV_RULES_DIR="$other_root/udev/rules.d" \
  OMARCHY_MBP16_1_LIBEXEC_DIR="$other_root/libexec" \
  OMARCHY_MBP16_1_RUN_UDEV_DIR="$run_udev" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-mbp16-1-gpu-order.sh"
[[ ! -e $other_root && ! -s $other_cmdline && ! -s $other_udevadm ]] ||
  fail "non-MacBookPro16,1 install must be a no-op"
pass "non-MacBookPro16,1 machines are left untouched"

# 2. Chroot install writes all artifacts without running live udevadm commands.
chroot_root="$test_tmp/chroot"
chroot_cmdline="$test_tmp/chroot-cmdline.log"
chroot_udevadm="$test_tmp/chroot-udevadm.log"
: >"$chroot_cmdline"
: >"$chroot_udevadm"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_HW_MATCH=1 TEST_IN_CHROOT=1 \
  TEST_CMDLINE_LOG="$chroot_cmdline" TEST_UDEVADM_LOG="$chroot_udevadm" \
  OMARCHY_MBP16_1_MKINITCPIO_CONF_DIR="$chroot_root/mkinitcpio.conf.d" \
  OMARCHY_MBP16_1_MODPROBE_CONF_DIR="$chroot_root/modprobe.d" \
  OMARCHY_MBP16_1_UDEV_RULES_DIR="$chroot_root/udev/rules.d" \
  OMARCHY_MBP16_1_LIBEXEC_DIR="$chroot_root/libexec" \
  OMARCHY_MBP16_1_RUN_UDEV_DIR="$run_udev" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-mbp16-1-gpu-order.sh"
grep -qxF "set mbp16-1-gpu-order apple_gmux.force_igd=1" "$chroot_cmdline" ||
  fail "install must set apple_gmux.force_igd=1"
[[ -x $chroot_root/libexec/omarchy-mbp16-1-disable-ghost-edp ]] ||
  fail "install must create executable helper"
[[ -f $chroot_root/udev/rules.d/85-omarchy-mbp16-1-ghost-edp.rules ]] ||
  fail "install must create ghost-eDP udev rule"
grep -Fq "85-omarchy-mbp16-1-ghost-edp.rules" "$chroot_root/mkinitcpio.conf.d/mbp16-1-gpu-order.conf" ||
  fail "mkinitcpio drop-in must bundle udev rule"
grep -Fq "omarchy-mbp16-1-disable-ghost-edp" "$chroot_root/mkinitcpio.conf.d/mbp16-1-gpu-order.conf" ||
  fail "mkinitcpio drop-in must bundle helper"
grep -Fq "softdep i915 pre: apple_gmux" "$chroot_root/modprobe.d/mbp16-1-gpu-order.conf" ||
  fail "modprobe drop-in must keep softdep"
[[ ! -s $chroot_udevadm ]] || fail "chroot install must skip live udevadm calls" "$(cat "$chroot_udevadm")"
pass "chroot install writes boot, udev, and helper files without calling udevadm"

# 3. Live run reloads udev and triggers card*-eDP-* change events.
live_root="$test_tmp/live"
live_cmdline="$test_tmp/live-cmdline.log"
live_udevadm="$test_tmp/live-udevadm.log"
: >"$live_cmdline"
: >"$live_udevadm"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_HW_MATCH=1 TEST_IN_CHROOT=0 \
  TEST_CMDLINE_LOG="$live_cmdline" TEST_UDEVADM_LOG="$live_udevadm" \
  OMARCHY_MBP16_1_MKINITCPIO_CONF_DIR="$live_root/mkinitcpio.conf.d" \
  OMARCHY_MBP16_1_MODPROBE_CONF_DIR="$live_root/modprobe.d" \
  OMARCHY_MBP16_1_UDEV_RULES_DIR="$live_root/udev/rules.d" \
  OMARCHY_MBP16_1_LIBEXEC_DIR="$live_root/libexec" \
  OMARCHY_MBP16_1_RUN_UDEV_DIR="$run_udev" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-mbp16-1-gpu-order.sh"
grep -qxF "control --reload" "$live_udevadm" || fail "live run must reload udev" "$(cat "$live_udevadm")"
grep -qxF "trigger --action=change --subsystem-match=drm --sysname-match=card*-eDP-*" "$live_udevadm" ||
  fail "live run must trigger card*-eDP-* change events" "$(cat "$live_udevadm")"
pass "live run reloads udev and triggers card*-eDP-* change events"

# 4. Helper behavior against fake sysfs trees.
helper="$live_root/libexec/omarchy-mbp16-1-disable-ghost-edp"

make_case() {
  local dir=$1 dmi=$2 cmdline=$3 igpu_status=$4 igpu_edid_mode=$5 dgpu_status=$6 dgpu_edid_mode=$7
  rm -rf "$dir"
  mkdir -p "$dir/sys/class/dmi/id" \
    "$dir/sys/bus/pci/drivers/i915/0000:00:02.0/drm/card1/card1-eDP-1" \
    "$dir/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2" \
    "$dir/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-DP-4"
  printf '%s\n' "$dmi" >"$dir/sys/class/dmi/id/product_name"
  printf '%s\n' "$cmdline" >"$dir/cmdline"
  printf '%s\n' "$igpu_status" >"$dir/sys/bus/pci/drivers/i915/0000:00:02.0/drm/card1/card1-eDP-1/status"
  if [[ $igpu_edid_mode == "binary" ]]; then
    # Start with a NUL byte like a real EDID header (\x00\xff\xff...) to verify binary-safe reading.
    printf '\000\377\377\377\377\377\377\000' >"$dir/sys/bus/pci/drivers/i915/0000:00:02.0/drm/card1/card1-eDP-1/edid"
  else
    : >"$dir/sys/bus/pci/drivers/i915/0000:00:02.0/drm/card1/card1-eDP-1/edid"
  fi
  printf '%s\n' "$dgpu_status" >"$dir/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2/status"
  if [[ $dgpu_edid_mode == "binary" ]]; then
    printf '\000\377\377\377\377\377\377\000' >"$dir/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2/edid"
  else
    : >"$dir/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2/edid"
  fi
  printf 'connected\n' >"$dir/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-DP-4/status"
  : >"$dir/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-DP-4/edid"
}

# 4a. Happy path: forces off AMD ghost eDP-2, leaves Intel eDP-1 and AMD DP-4 untouched.
c="$test_tmp/case-happy"
make_case "$c" "MacBookPro16,1" "quiet apple_gmux.force_igd=1" "connected" "binary" "connected" "empty"
SYSFS_ROOT="$c/sys" PROC_CMDLINE="$c/cmdline" "$helper"
[[ $(cat "$c/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2/status") == "off" ]] ||
  fail "helper must write off to AMD ghost eDP-2"
[[ $(cat "$c/sys/bus/pci/drivers/i915/0000:00:02.0/drm/card1/card1-eDP-1/status") == "connected" ]] ||
  fail "helper must not touch Intel eDP-1"
[[ $(cat "$c/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-DP-4/status") == "connected" ]] ||
  fail "helper must not touch AMD external DP-4"
pass "helper forces off AMD ghost eDP-2 while preserving Intel eDP-1 and AMD DP-4"

# 4b. Refuses when apple_gmux.force_igd is absent.
c="$test_tmp/case-no-cmdline"
make_case "$c" "MacBookPro16,1" "quiet splash" "connected" "binary" "connected" "empty"
SYSFS_ROOT="$c/sys" PROC_CMDLINE="$c/cmdline" "$helper"
[[ $(cat "$c/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2/status") == "connected" ]] ||
  fail "helper must refuse without apple_gmux.force_igd=1"
pass "helper refuses when apple_gmux.force_igd=1 is absent"

# 4c. Refuses when Intel eDP-1 has no EDID (fail-safe against broken gmux switch).
c="$test_tmp/case-no-igpu-edid"
make_case "$c" "MacBookPro16,1" "quiet apple_gmux.force_igd=1" "connected" "empty" "connected" "empty"
SYSFS_ROOT="$c/sys" PROC_CMDLINE="$c/cmdline" "$helper"
[[ $(cat "$c/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2/status") == "connected" ]] ||
  fail "helper must refuse when Intel eDP-1 has no EDID"
pass "helper refuses when Intel eDP-1 has no EDID"

# 4d. Refuses when AMD eDP-2 has a live EDID.
c="$test_tmp/case-dgpu-has-edid"
make_case "$c" "MacBookPro16,1" "quiet apple_gmux.force_igd=1" "connected" "binary" "connected" "binary"
SYSFS_ROOT="$c/sys" PROC_CMDLINE="$c/cmdline" "$helper"
[[ $(cat "$c/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2/status") == "connected" ]] ||
  fail "helper must refuse when AMD eDP-2 has a live EDID"
pass "helper refuses when AMD eDP-2 has a live EDID"

# 4e. Refuses on non-MacBookPro16,1 DMI.
c="$test_tmp/case-wrong-dmi"
make_case "$c" "MacBookPro16,2" "quiet apple_gmux.force_igd=1" "connected" "binary" "connected" "empty"
SYSFS_ROOT="$c/sys" PROC_CMDLINE="$c/cmdline" "$helper"
[[ $(cat "$c/sys/bus/pci/drivers/amdgpu/0000:03:00.0/drm/card2/card2-eDP-2/status") == "connected" ]] ||
  fail "helper must refuse on non-MacBookPro16,1 DMI"
pass "helper refuses on non-MacBookPro16,1 DMI"
