#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

dtb_dir="$tmp/dtbs/linux-omarchy/qcom"
proc_dir="$tmp/proc"
uki_conf="$tmp/uki.conf"
stub="$tmp/linuxaa64.efi.stub"
mkdir -p "$dtb_dir" "$proc_dir/device-tree"
: >"$stub"

# Write a minimal synthetic DTB carrying a single FDT_PROP (token 3) with the
# given NUL-separated compatible strings.
write_dtb() {
  python3 - "$@" <<'PY'
import struct
import sys

path = sys.argv[1]
compat = b"".join(s.encode() + b"\x00" for s in sys.argv[2:])
prop = struct.pack(">III", 3, len(compat), 0) + compat
with open(path, "wb") as f:
    f.write(b"\xd0\x0d\xfe\xed" + b"\x00" * 36 + prop)
PY
}

write_dtb "$dtb_dir/x1p42100-asus-zenbook-14-ux3480qa.dtb" "asus,zenbook-14-ux3480qa" "qcom,x1p42100"
write_dtb "$dtb_dir/x1p42100-other-board.dtb" "other,prefix" "asus,zenbook-14-ux3480qa" "qcom,x1p42100"
write_dtb "$dtb_dir/x1e80100-lenovo-yoga-slim7x.dtb" "lenovo,yoga-slim7x" "qcom,x1e80100"
write_dtb "$dtb_dir/x1e80100-lenovo-yoga-slim7x-el2.dtb" "lenovo,yoga-slim7x" "qcom,x1e80100"

printf '%s\0' "asus,zenbook-14-ux3480qa" "qcom,x1p42100" >"$proc_dir/device-tree/compatible"

run_update() {
  OMARCHY_QUALCOMM_DTB_ROOT="$tmp/dtbs" \
    OMARCHY_QUALCOMM_UKI_CONFIG="$uki_conf" \
    OMARCHY_QUALCOMM_UKI_STUB="$stub" \
    OMARCHY_PROC_ROOT="$proc_dir" \
    "$ROOT/bin/omarchy-update-qualcomm-device-trees" "$@"
}

# Exact FDT_PROP length matching picks the Zenbook DTB and ignores the longer
# compatible list that ends with the same strings, as well as *-el2.dtb files.
out=$(run_update --install)
grep -Fqx "DeviceTree=$dtb_dir/x1p42100-asus-zenbook-14-ux3480qa.dtb" "$uki_conf" ||
  fail "exact compatible match sets DeviceTree=" "$(<"$uki_conf")"
grep -Fq "DeviceTreeAuto=" "$uki_conf" || fail "DeviceTreeAuto= was written" "$(<"$uki_conf")"
! grep -Fq -- "-el2.dtb" "$uki_conf" || fail "*-el2.dtb must stay out of DeviceTreeAuto=" "$(<"$uki_conf")"
grep -Fq "Listed 3 device trees" <<<"$out" || fail "reports 3 non-el2 device trees" "$out"
pass "matches exact FDT_PROP compatible bytes without matching longer suffixes"

# Ambiguous match (two DTBs with identical compatible) omits DeviceTree=.
write_dtb "$dtb_dir/x1p42100-duplicate.dtb" "asus,zenbook-14-ux3480qa" "qcom,x1p42100"
run_update >/dev/null
! grep -Fq "DeviceTree=" "$uki_conf" || fail "ambiguous match must omit DeviceTree=" "$(<"$uki_conf")"
rm -f "$dtb_dir/x1p42100-duplicate.dtb"
pass "omits DeviceTree= when more than one DTB matches"

# Non-build Limine hook callers (limine-install, limine-snapper-sync) skip the
# refresh, while boot-image build callers run it.
HOOK_CALLER=limine-install run_update >/dev/null
! grep -Fq "DeviceTree=" "$uki_conf" || fail "HOOK_CALLER=limine-install must not refresh uki.conf" "$(<"$uki_conf")"
HOOK_CALLER=limine-snapper-sync run_update >/dev/null
! grep -Fq "DeviceTree=" "$uki_conf" || fail "HOOK_CALLER=limine-snapper-sync must not refresh uki.conf" "$(<"$uki_conf")"
HOOK_CALLER=limine-mkinitcpio-install run_update >/dev/null
grep -Fqx "DeviceTree=$dtb_dir/x1p42100-asus-zenbook-14-ux3480qa.dtb" "$uki_conf" ||
  fail "HOOK_CALLER=limine-mkinitcpio-install refreshes uki.conf" "$(<"$uki_conf")"
pass "skips non-build Limine hook callers and runs for limine-mkinitcpio-install"

# systemd-boot rebuilds invoke pre-hooks with HOOK_CALLER=omarchy-boot-rebuild.
rm -f "$dtb_dir/x1e80100-lenovo-yoga-slim7x.dtb"
write_dtb "$dtb_dir/x1e80100-hp-omnibook-x.dtb" "hp,omnibook-x" "qcom,x1e80100"
HOOK_CALLER=omarchy-boot-rebuild run_update >/dev/null
! grep -Fq "x1e80100-lenovo-yoga-slim7x.dtb" "$uki_conf" ||
  fail "HOOK_CALLER=omarchy-boot-rebuild drops removed DTBs from uki.conf" "$(<"$uki_conf")"
grep -Fq "$dtb_dir/x1e80100-hp-omnibook-x.dtb" "$uki_conf" ||
  fail "HOOK_CALLER=omarchy-boot-rebuild adds new DTBs to uki.conf" "$(<"$uki_conf")"
pass "refreshes uki.conf for HOOK_CALLER=omarchy-boot-rebuild"

# Without the closing marker, the following settings might belong to the user.
cp "$uki_conf" "$tmp/complete"
sed -i '$d' "$uki_conf"
printf '%s\n' '[UKI]' 'Splash=/boot/custom.bmp' >>"$uki_conf"
cp "$uki_conf" "$tmp/before"
run_update >/dev/null 2>&1
cmp -s "$tmp/before" "$uki_conf" || fail "refresh leaves an unterminated block and later settings intact" "$(<"$uki_conf")"
cat "$tmp/complete" >>"$uki_conf"
cp "$uki_conf" "$tmp/before"
run_update >/dev/null 2>&1
cmp -s "$tmp/before" "$uki_conf" || fail "a second block cannot close the unfinished one"
pass "leaves uki.conf alone when the device tree block has no end marker"

cp "$tmp/complete" "$uki_conf"
# Hardware setup refreshes the Qualcomm list before the Surface leaf runs.
# A successful LCD override makes the LCD tree the running tree on the next pass.
lcd="$dtb_dir/mahua-microsoft-surface-pro-12th-edition-lcd.dtb"
pro=microsoft,surface-pro-12th-edition
write_dtb "$lcd" "$pro-lcd" "$pro" qcom,mahua
write_dtb "$dtb_dir/mahua-microsoft-surface-pro-12th-edition.dtb" "$pro" qcom,mahua
mkdir -p "$tmp/drm/card0-eDP-1"
printf '\x00\xff\xff\xff\xff\xff\xff\x00\x30\xe4\xcf\x07' >"$tmp/drm/card0-eDP-1/edid" # LGD07CF

apply_surface() (
  printf '%s\0' "$@" qcom,mahua >"$proc_dir/device-tree/compatible"
  run_update --install >/dev/null
  OMARCHY_SURFACE_PRO12E_UKI_CONFIG=$uki_conf
  OMARCHY_SURFACE_PRO12E_DRM_ROOT=$tmp/drm
  OMARCHY_SURFACE_PRO12E_MKINITCPIO_DIR=$tmp/mkinitcpio
  OMARCHY_QUALCOMM_DTB_ROOT=$tmp/dtbs
  omarchy-hw-aarch64-qualcomm() { :; }
  omarchy-hw-match-device-tree() { grep -Fxq "$1" < <(tr '\0' '\n' <"$proc_dir/device-tree/compatible"); }
  omarchy-pkg-add() { :; }
  surface-pro-12th-edition-usb4-firmware() { :; }
  source "$ROOT/install/hardware/microsoft/surface-pro-12th-edition.sh"
)

apply_surface "$pro-lcd" "$pro"
grep -Fq "DeviceTreeAuto=" "$uki_conf" || fail "a correctly detected LCD keeps automatic selection" "$(<"$uki_conf")"
apply_surface "$pro"
grep -Fqx "DeviceTree=$lcd" "$uki_conf" || fail "pin the LCD tree after an OLED boot" "$(<"$uki_conf")"
cp "$uki_conf" "$tmp/pinned"
apply_surface "$pro-lcd" "$pro"
cmp -s "$tmp/pinned" "$uki_conf" || fail "reapplying hardware must keep the Surface LCD pin alone" "$(<"$uki_conf")"
pass "keeps the Surface Pro LCD override after booting the pinned tree"

sed -i '$d' "$uki_conf"
printf '%s\n' '[UKI]' 'Cmdline=quiet' >>"$uki_conf"
apply_surface "$pro-lcd" "$pro"
grep -Fxq 'Cmdline=quiet' "$uki_conf" || fail "a Qualcomm block cannot close an unfinished Surface override"
pass "preserves settings after an unfinished Surface override"
