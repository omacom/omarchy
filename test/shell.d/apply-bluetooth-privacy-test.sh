#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Run a copy that edits a scratch main.conf and records restarts instead of
# touching the real daemon.
helper="$test_tmp/omarchy-apply-bluetooth-privacy"
conf="$test_tmp/main.conf"
restarts="$test_tmp/restarts"
sed \
  -e "s|^conf=/etc/bluetooth/main.conf$|conf=$conf|" \
  -e "s|^  as_root systemctl try-restart bluetooth.service$|  echo restart >>$restarts|" \
  -e 's|^    sudo "\$@"$|    "$@"|' \
  "$ROOT/bin/omarchy-apply-bluetooth-privacy" >"$helper"
chmod +x "$helper"
# A rewrite that stopped matching would run the copy against the real system.
grep -Fqx "conf=$conf" "$helper" || fail "the test copy edits a scratch main.conf"
grep -Fq "echo restart >>$restarts" "$helper" || fail "the test copy records restarts instead of restarting"
grep -Fq 'sudo "$@"' "$helper" && fail "the test copy does not call sudo"

run_with() {
  printf '%s' "$1" >"$conf"
  rm -f "$restarts"
  "$helper" >/dev/null
}

general_privacy() {
  awk '
    /^[[:space:]]*\[/ { section = $0 }
    section == "[General]" && /^[[:space:]]*Privacy[[:space:]]*=/ { print }
  ' "$conf"
}

# Stock bluez file: only a commented default, other sections follow.
run_with $'[General]\n#Privacy = off\nJustWorksRepairing = always\n\n[Policy]\nAutoEnable=true\n'
[[ $(general_privacy) == "Privacy = device" ]] || fail "a commented default gains Privacy = device in [General]"
grep -Fx '#Privacy = off' "$conf" >/dev/null || fail "the commented default is left in place"
grep -Fx 'AutoEnable=true' "$conf" >/dev/null || fail "other sections are kept"
[[ -f $restarts ]] || fail "bluetooth restarts after the change"
pass "privacy is added under [General] of the stock file"

run_with $'[General]\nPrivacy = off\n'
[[ $(general_privacy) == "Privacy = off" ]] || fail "an explicit off is the administrator's choice"
[[ ! -f $restarts ]] || fail "nothing restarts when privacy is set explicitly"
pass "an explicit Privacy = off is left alone"

run_with $'[General]\nPrivacy = network\n'
[[ $(general_privacy) == "Privacy = network" ]] || fail "another privacy mode is respected"
[[ ! -f $restarts ]] || fail "nothing restarts when privacy is already on"
pass "an existing privacy mode is left alone"

# Privacy in another section is not the [General] setting.
run_with $'[LE]\nPrivacy = off\n'
[[ $(general_privacy) == "Privacy = device" ]] || fail "a missing [General] section is created"
pass "a file without [General] gets the section"
