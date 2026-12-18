#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
OMARCHY_VIVOBOOK_S3607NA_SLEEP_CONFIG_DIR="$tmp/sleep.conf.d"
OMARCHY_VIVOBOOK_S3607NA_MKINITCPIO_DIR="$tmp/mkinitcpio.conf.d"
OMARCHY_VIVOBOOK_S3607NA_FIRMWARE_ROOT="$tmp/firmware"
script="$ROOT/install/hardware/asus/vivobook-s16-s3607na.sh"

omarchy-hw-aarch64-qualcomm() { [[ $platform == "qualcomm" ]]; }
omarchy-hw-match-device-tree() { [[ $1 == "$board" ]]; }
omarchy-pkg-add() { printf '%s %s\n' "${OMARCHY_PKG_DEFER:-0}" "$*" >"$tmp/packages"; }

platform=qualcomm
board=asus,vivobook-s16-s3607qa
source "$script"
[[ ! -e $tmp/packages && ! -e $tmp/sleep.conf.d && ! -e $tmp/mkinitcpio.conf.d ]] || fail "leaves the X1 Vivobook alone"

platform=other
board=asus,vivobook-s16-s3607na
source "$script"
[[ ! -e $tmp/packages && ! -e $tmp/sleep.conf.d && ! -e $tmp/mkinitcpio.conf.d ]] || fail "skips other platforms"
pass "only targets the Qualcomm S3607NA"

platform=qualcomm
source "$script"
source "$script"
[[ $(<"$tmp/packages") == "1 asus-zenbook-a14-ux3407na-audio asus-vivobook-s16-s3607na-firmware" ]] || fail "queues the four-stream topology and board firmware"
[[ $(<"$tmp/sleep.conf.d/60-vivobook-s3607na.conf") == $'[Sleep]\nSuspendState=freeze' ]] || fail "chooses suspend-to-idle"
pass "queues the S3607NA audio topology and selects suspend-to-idle on repeated setup"

fw="$tmp/firmware/qcom/glymur/ASUSTeK/S3607NA"
mkdir -p "$fw"
touch "$fw"/{usb4-router-legacy.bin.xz,usb4-router-v2.bin,usb4-router-v2.bin.xz,qcadsp8480.mbn.zst}
MODULES=(existing)
FILES=(existing)
source "$tmp/mkinitcpio.conf.d/vivobook-s16-s3607na-initramfs.conf"
[[ " ${MODULES[*]} " == *" thunderbolt_qcom? "* && ${MODULES[0]} == existing ]] || fail "adds the router driver"
[[ ${FILES[*]} == "existing $fw/usb4-router-legacy.bin.xz $fw/usb4-router-v2.bin $fw/qcadsp8480.mbn.zst" ]] ||
  fail "includes each available file once, preferring plain firmware"
pass "stages the ASUS USB4 router and DSP firmware for early boot"
