#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export OMARCHY_DMI_SYS_VENDOR="$test_tmp/vendor" OMARCHY_DMI_PRODUCT_NAME="$test_tmp/product"
export OMARCHY_MODPROBE_DIR="$test_tmp/modprobe.d"
export PATH="$ROOT/bin:$PATH"
conf="$OMARCHY_MODPROBE_DIR/google-pixelbook-eve-audio.conf"

# Run the setup leaf against real modprobe configuration in a private directory.
sudo() { "$@"; }
apply_audio() {
  echo "$1" >"$OMARCHY_DMI_SYS_VENDOR"
  echo "$2" >"$OMARCHY_DMI_PRODUCT_NAME"
  source "$ROOT/install/hardware/google/fix-pixelbook-eve-audio.sh"
}

apply_audio Google Atlas
apply_audio Acme Eve
apply_audio Google "Eve Pro"
[[ ! -e $OMARCHY_MODPROBE_DIR ]] || fail "the AVS workaround is exclusive to Google Eve"
pass "the AVS workaround is exclusive to Google Eve"

mkdir -p "$OMARCHY_MODPROBE_DIR"
echo 'options snd-soc-avs ignore_fw_version=0 obsolete_card_names=0' >"$OMARCHY_MODPROBE_DIR/admin.conf"
apply_audio Google Eve
[[ ! -e $conf ]] || fail "an explicit opt-out survives hardware setup"
pass "an explicit opt-out survives hardware setup"

echo 'options snd_soc_avs ignore_fw_version=0' >"$OMARCHY_MODPROBE_DIR/admin.conf"
apply_audio Google Eve
apply_audio Google Eve
modprobe -C "$OMARCHY_MODPROBE_DIR" --showconfig | grep -x 'options snd_soc_avs obsolete_card_names=1' >/dev/null ||
  fail "modprobe picks up the Eve option alongside unrelated AVS settings"
pass "modprobe picks up the Eve option alongside unrelated AVS settings"
