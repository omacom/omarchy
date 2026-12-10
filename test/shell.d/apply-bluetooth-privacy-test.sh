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
  -e "s|^\( *\)as_root systemctl try-restart bluetooth.service$|\1echo restart >>$restarts|" \
  -e 's|^    sudo "\$@"$|    "$@"|' \
  "$ROOT/bin/omarchy-apply-bluetooth-privacy" >"$helper"
chmod +x "$helper"
# A rewrite that stopped matching would run the copy against the real system.
grep -Fqx "conf=$conf" "$helper" || fail "the test copy edits a scratch main.conf"
grep -Fq "echo restart >>$restarts" "$helper" || fail "the test copy records restarts instead of restarting"
grep -q 'try-restart' "$helper" && fail "the test copy restarts nothing for real"
grep -Eq '^[^#]*\<sudo\>' "$helper" && fail "the test copy does not call sudo"

# systemctl answers whether bluetoothd is running and since when; the restart
# itself is the stub above.
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
[[ $1 == "is-active" ]] && exit "${MOCK_INACTIVE:-0}"
[[ $1 == "show" ]] && echo "${MOCK_STARTED:-}"
exit 0
SH
chmod +x "$test_tmp/bin/systemctl"

run_with() {
  printf '%s' "$1" >"$conf"
  rm -f "$restarts"
  PATH="$test_tmp/bin:$PATH" "$helper" >/dev/null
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

# A restart refused or interrupted after the write: the daemon predates the file.
MOCK_STARTED=$(LC_ALL=C date -u -d '-1 hour' '+%a %Y-%m-%d %H:%M:%S.%6N UTC') run_with $'[General]\nPrivacy = device\n'
[[ -f $restarts ]] || fail "a later run restarts a daemon that started before the change"
MOCK_STARTED=$(LC_ALL=C date -u -d '+1 hour' '+%a %Y-%m-%d %H:%M:%S.%6N UTC') run_with $'[General]\nPrivacy = device\n'
[[ ! -f $restarts ]] || fail "nothing restarts once the daemon has read the change"
printf '[General]\nPrivacy = device\n' >"$conf"
touch -d '@1700000000.800000' "$conf"
rm -f "$restarts"
MOCK_STARTED='Tue 2023-11-14 22:13:20.265829 UTC' PATH="$test_tmp/bin:$PATH" "$helper" >/dev/null
[[ -f $restarts ]] || fail "a daemon that started earlier in the same second as the change is restarted"
pass "a later run finishes a restart that did not happen"

run_with $'[ General ]\nPrivacy = off\n'
[[ $(general_privacy) == "Privacy = device" ]] || fail "[ General ] is another group to BlueZ"
pass "only a [General] header counts as [General]"

ln -s main.conf.real "$test_tmp/main.conf.link"
printf '[General]\n' >"$test_tmp/main.conf.real"
cp "$helper" "$helper.link"
sed -i "s|^conf=$conf\$|conf=$test_tmp/main.conf.link|" "$helper.link"
PATH="$test_tmp/bin:$PATH" "$helper.link" >/dev/null
[[ -L $test_tmp/main.conf.link ]] || fail "a symlinked main.conf stays a symlink"
grep -Fqx 'Privacy = device' "$test_tmp/main.conf.real" || fail "the symlink's target gets the setting"
pass "a symlinked main.conf is edited through the link"

run_with $'[General]\nPrivacy = network\n'
[[ $(general_privacy) == "Privacy = network" ]] || fail "another privacy mode is respected"
[[ ! -f $restarts ]] || fail "nothing restarts when privacy is already on"
pass "an existing privacy mode is left alone"

# Privacy in another section is not the [General] setting.
run_with $'[LE]\nPrivacy = off\n'
[[ $(general_privacy) == "Privacy = device" ]] || fail "a missing [General] section is created"
pass "a file without [General] gets the section"
