#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export OMARCHY_DMI_SYS_VENDOR="$test_tmp/vendor" OMARCHY_DMI_PRODUCT_NAME="$test_tmp/product"
export OMARCHY_MODPROBE_DIR="$test_tmp/modprobe.d"
export PATH="$ROOT/bin:$PATH"
conf="$OMARCHY_MODPROBE_DIR/google-pixelbook-eve-audio.conf"

# Even with -C, modprobe reads the host's kernel command line. Supply the
# normalized options directly so the host can't make the guard pass or fail.
modprobe() {
  [[ ${fail_probe:-0} == "0" ]] || return 42
  printf 'options snd_soc_avs %s\n' "$avs_test_options"
}
sudo() {
  [[ ${no_sudo:-0} == "0" ]] || return 1
  if [[ $1 == "modprobe" ]]; then
    avs_test_options="${root_options:-$avs_test_options}" "$@"
    return
  fi
  if [[ $1 == "ln" && -n ${pending:-} && ! -e $pending ]]; then
    return 1
  fi
  if [[ $1 == "tee" && ${fail_write:-0} == "1" ]]; then
    echo 'partial' > "$2"
    return 1
  fi
  "$@"
}
export -f modprobe sudo
export avs_test_options=ignore_fw_version=0
apply_audio() {
  echo "$1" >"$OMARCHY_DMI_SYS_VENDOR"
  echo "$2" >"$OMARCHY_DMI_PRODUCT_NAME"
  bash -eE -c 'source "$1" "${@:2}"' bash "$ROOT/install/hardware/google/fix-pixelbook-eve-audio.sh" "${@:3}"
}

apply_audio Google Atlas
apply_audio Acme Eve
apply_audio Google "Eve Pro"
[[ ! -e $OMARCHY_MODPROBE_DIR ]] || fail "the AVS workaround is exclusive to Google Eve"
pass "the AVS workaround is exclusive to Google Eve"

for option in 'obsolete_card_names=0' '"obsolete_card_names=0"' 'obsolete-card-names="0"'; do
  avs_test_options="ignore_fw_version=0 $option" apply_audio Google Eve
  [[ ! -e $conf ]] || fail "an explicit opt-out survives hardware setup" "$option"
done
pass "quoted and unquoted opt-outs survive hardware setup"

root_options=obsolete_card_names=0 apply_audio Google Eve
[[ ! -e $conf ]] || fail "a root-only opt-out survives hardware setup"
pass "a root-only opt-out survives hardware setup"

if fail_probe=1 apply_audio Google Eve; then
  fail "setup must fail if modprobe cannot read the configuration"
fi
[[ ! -e $conf ]] || fail "a failed modprobe must leave the configuration alone"
pass "setup stops on a failed modprobe even without caller pipefail"

export pending="$test_tmp/rebuild"
if fail_write=1 apply_audio Google Eve --rebuild-marker "$pending"; then
  fail "a partial write must fail setup"
fi
[[ ! -e $conf ]] || fail "a partial write must not block the next attempt"
[[ ! -e $pending ]] || fail "a failed write must not request a rebuild"
pass "a failed write leaves the destination available for a retry"

apply_audio Google Eve --rebuild-marker "$pending"
[[ -f $pending ]] || fail "a retry must record the rebuild before publishing the option"
[[ -f $conf ]] || fail "a retry creates the modprobe configuration"
grep -qx 'options snd_soc_avs obsolete_card_names=1' "$conf" ||
  fail "a retry installs the Eve option alongside unrelated AVS settings"
pass "a retry installs the Eve option alongside unrelated AVS settings"

no_sudo=1 apply_audio Google Eve
pass "a second run needs no privileges"
