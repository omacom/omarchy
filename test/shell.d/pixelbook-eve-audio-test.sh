#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'chmod 700 "$test_tmp/modprobe.d" 2>/dev/null || true; rm -rf "$test_tmp"' EXIT
export OMARCHY_DMI_SYS_VENDOR="$test_tmp/vendor" OMARCHY_DMI_PRODUCT_NAME="$test_tmp/product"
export OMARCHY_MODPROBE_DIR="$test_tmp/modprobe.d"
export PATH="$ROOT/bin:$PATH"
conf="$OMARCHY_MODPROBE_DIR/google-pixelbook-eve-audio.conf"

# Even with -C, modprobe reads the host's kernel command line. Supply the
# normalized options directly so the host can't make the guard pass or fail.
modprobe() {
  [[ $1 == "-c" && ${fail_probe:-0} == "0" ]] || return 42
  printf 'options snd_soc_avs %s\n' "$avs_test_options"
}
sudo() {
  if [[ ${no_sudo:-0} == "1" ]]; then
    echo "$1" >>"${OMARCHY_MODPROBE_DIR%/*}/sudo-attempts"
    return 1
  fi
  if [[ $1 == "sh" ]]; then
    # Only the privileged check can see inside the private directory.
    chmod 700 "$OMARCHY_MODPROBE_DIR"
    "$@"
    chmod 000 "$OMARCHY_MODPROBE_DIR"
    return
  fi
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

mkdir -p "$OMARCHY_MODPROBE_DIR"
ln -s /dev/null "$conf"
chmod 000 "$OMARCHY_MODPROBE_DIR"
avs_test_options=obsolete_card_names=0 no_sudo=1 apply_audio Google Eve
pass "a visible opt-out needs no privileges even with a private directory"
if [[ ! -x $OMARCHY_MODPROBE_DIR ]]; then
  if no_sudo=1 apply_audio Google Eve; then
    fail "failed authentication must stop the private mask lookup"
  fi
  [[ $(<"$test_tmp/sudo-attempts") == "sh" ]] || fail "the private mask lookup must prompt only once"
  pass "the private mask lookup stops after one failed authentication"
fi
apply_audio Google Eve
chmod 700 "$OMARCHY_MODPROBE_DIR"
[[ -L $conf && $(readlink "$conf") == "/dev/null" ]] || fail "setup replaced a private mask"
rm "$conf"
pass "setup respects a mask in a private modprobe directory"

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

# The existing file skips setup, but the caller still needs the effective
# value when deciding whether a boot image rebuild is pending.
(
  source "$ROOT/install/hardware/google/fix-pixelbook-eve-audio.sh"
  avs_test_options='obsolete_card_names=0 "obsolete-card-names=1"'
  [[ $(read_avs_card_names) == "enabled" ]] || fail "a quoted opt-in takes precedence"
  avs_test_options+=$'\noptions snd_soc_avs obsolete_card_names="0"'
  [[ $(read_avs_card_names) == "disabled" ]] || fail "a later opt-out takes precedence"
)
pass "the last AVS card name setting wins across options and files"
