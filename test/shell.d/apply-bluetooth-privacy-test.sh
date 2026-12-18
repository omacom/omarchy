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
  local content=$1
  shift
  printf '%s' "$content" >"$conf"
  rm -f "$restarts"
  PATH="$test_tmp/bin:$PATH" "$helper" "$@" >/dev/null
}

general_key() {
  awk -v key="$1" '
    /^[[:space:]]*\[/ { section = $0; gsub(/^[[:space:]]+|[[:space:]]+$/, "", section) }
    section == "[General]" && $0 ~ "^[[:space:]]*" key "[[:space:]]*=" { print }
  ' "$conf"
}

general_privacy() {
  general_key Privacy
}

# Stock bluez file: only a commented default, other sections follow.
run_with $'[General]\n#Privacy = off\nJustWorksRepairing = always\n\n[Policy]\nAutoEnable=true\n'
[[ $(general_privacy) == "Privacy = device" ]] || fail "a commented default gains Privacy = device in [General]"
[[ $(general_key PairableTimeout) == "PairableTimeout = 60" ]] || fail "stock file gains PairableTimeout = 60"
[[ $(general_key DiscoverableTimeout) == "DiscoverableTimeout = 180" ]] || fail "stock file gains DiscoverableTimeout = 180"
grep -Fx '#Privacy = off' "$conf" >/dev/null || fail "the commented default is left in place"
grep -Fx 'AutoEnable=true' "$conf" >/dev/null || fail "other sections are kept"
[[ -f $restarts ]] || fail "bluetooth restarts after the change"
pass "privacy and bounded timeouts are added under [General] of the stock file"

# Explicit Privacy = off without timeouts keeps Privacy = off and adds bounded timeouts.
run_with $'[General]\nPrivacy = off\n'
[[ $(general_privacy) == "Privacy = off" ]] || fail "an explicit off is the administrator's choice"
[[ $(general_key PairableTimeout) == "PairableTimeout = 60" ]] || fail "Privacy = off still gains PairableTimeout = 60"
[[ $(general_key DiscoverableTimeout) == "DiscoverableTimeout = 180" ]] || fail "Privacy = off still gains DiscoverableTimeout = 180"
[[ -f $restarts ]] || fail "bluetooth restarts after adding missing timeouts"
pass "an explicit Privacy = off is left alone while missing timeouts are added"

# Explicit Privacy = off with explicit timeouts leaves file untouched and does not restart.
run_with $'[General]\nPrivacy = off\nPairableTimeout = 60\nDiscoverableTimeout = 180\n'
[[ $(general_privacy) == "Privacy = off" ]] || fail "an explicit off with timeouts stays off"
[[ ! -f $restarts ]] || fail "nothing restarts when privacy and timeouts are already set"
pass "an explicit Privacy = off with timeouts causes no restart"

# Existing Privacy = device without timeouts fails --check, adds timeouts, and passes --check afterwards.
printf '[General]\nPrivacy = device\n' >"$conf"
if PATH="$test_tmp/bin:$PATH" "$helper" --check; then
  fail "--check fails when Privacy = device is present without bounded timeouts"
fi
rm -f "$restarts"
PATH="$test_tmp/bin:$PATH" "$helper" >/dev/null
[[ $(general_privacy) == "Privacy = device" ]] || fail "existing Privacy = device is preserved"
[[ $(general_key PairableTimeout) == "PairableTimeout = 60" ]] || fail "existing Privacy = device gains PairableTimeout = 60"
[[ $(general_key DiscoverableTimeout) == "DiscoverableTimeout = 180" ]] || fail "existing Privacy = device gains DiscoverableTimeout = 180"
[[ -f $restarts ]] || fail "bluetooth restarts when adding timeouts alongside existing Privacy = device"
PATH="$test_tmp/bin:$PATH" "$helper" --check || fail "--check succeeds once Privacy and timeouts are present"
pass "existing Privacy = device without timeouts fails --check, adds timeouts, then passes --check"

# A restart refused or interrupted after the write: the daemon predates the file.
MOCK_STARTED=$(LC_ALL=C date -u -d '-1 hour' '+%a %Y-%m-%d %H:%M:%S.%6N UTC') \
  run_with $'[General]\nPrivacy = device\nPairableTimeout = 60\nDiscoverableTimeout = 180\n'
[[ -f $restarts ]] || fail "a later run restarts a daemon that started before the change"
MOCK_STARTED=$(LC_ALL=C date -u -d '-1 hour' '+%a %Y-%m-%d %H:%M:%S.%6N UTC') \
  PATH="$test_tmp/bin:$PATH" "$helper" --check && fail "--check fails when daemon predates main.conf"
MOCK_STARTED=$(LC_ALL=C date -u -d '+1 hour' '+%a %Y-%m-%d %H:%M:%S.%6N UTC') \
  run_with $'[General]\nPrivacy = device\nPairableTimeout = 60\nDiscoverableTimeout = 180\n'
[[ ! -f $restarts ]] || fail "nothing restarts once the daemon has read the change"
printf '[General]\nPrivacy = device\nPairableTimeout = 60\nDiscoverableTimeout = 180\n' >"$conf"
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
grep -Fqx 'PairableTimeout = 60' "$test_tmp/main.conf.real" || fail "the symlink's target gets PairableTimeout"
pass "a symlinked main.conf is edited through the link"

# Existing Privacy = network without timeouts preserves Privacy = network and adds timeouts; with timeouts does nothing.
run_with $'[General]\nPrivacy = network\n'
[[ $(general_privacy) == "Privacy = network" ]] || fail "another privacy mode is respected"
[[ $(general_key PairableTimeout) == "PairableTimeout = 60" ]] || fail "Privacy = network gains PairableTimeout = 60"
[[ -f $restarts ]] || fail "bluetooth restarts when adding timeouts to Privacy = network"
run_with $'[General]\nPrivacy = network\nPairableTimeout = 60\nDiscoverableTimeout = 180\n'
[[ $(general_privacy) == "Privacy = network" ]] || fail "another privacy mode with timeouts is respected"
[[ ! -f $restarts ]] || fail "nothing restarts when privacy and timeouts are already on"
pass "an existing privacy mode is left alone"

# Privacy in another section is not the [General] setting.
run_with $'[LE]\nPrivacy = off\n'
[[ $(general_privacy) == "Privacy = device" ]] || fail "a missing [General] section is created"
[[ $(general_key PairableTimeout) == "PairableTimeout = 60" ]] || fail "a created [General] section gets PairableTimeout"
pass "a file without [General] gets the section"

# --timeouts-only adds timeouts without touching unset Privacy and honors --no-restart.
run_with $'[General]\n#Privacy = off\n#PairableTimeout = 0\n#DiscoverableTimeout = 180\n' --timeouts-only --no-restart
[[ -z $(general_privacy) ]] || fail "--timeouts-only does not add Privacy = device"
[[ $(general_key PairableTimeout) == "PairableTimeout = 60" ]] || fail "--timeouts-only adds PairableTimeout = 60"
[[ $(general_key DiscoverableTimeout) == "DiscoverableTimeout = 180" ]] || fail "--timeouts-only adds DiscoverableTimeout = 180"
[[ ! -f $restarts ]] || fail "--timeouts-only --no-restart does not restart bluetoothd"
PATH="$test_tmp/bin:$PATH" "$helper" --timeouts-only --check || fail "--timeouts-only --check passes once timeouts are set"
if PATH="$test_tmp/bin:$PATH" "$helper" --check; then
  fail "default --check still fails when Privacy is unset"
fi
pass "--timeouts-only sets bounded timeouts without touching Privacy"

# Explicit admin values, including PairableTimeout = 0 opt-out, are preserved verbatim.
run_with $'[General]\nPrivacy = device\nPairableTimeout = 0\nDiscoverableTimeout = 300\n'
[[ $(general_key PairableTimeout) == "PairableTimeout = 0" ]] || fail "explicit PairableTimeout = 0 opt-out is preserved"
[[ $(general_key DiscoverableTimeout) == "DiscoverableTimeout = 300" ]] || fail "explicit DiscoverableTimeout is preserved"
[[ ! -f $restarts ]] || fail "explicit timeouts including 0 cause no rewrite or restart"
pass "explicit pairing and discovery timeouts (including 0) are left alone"
