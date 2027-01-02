#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Run a copy that edits a scratch main.conf and records restarts instead of
# touching the real daemon.
helper="$test_tmp/omarchy-apply-bluetooth-scan-duty"
conf="$test_tmp/main.conf"
restarts="$test_tmp/restarts"
sed \
  -e "s|^conf=/etc/bluetooth/main.conf$|conf=$conf|" \
  -e "s|^\( *\)as_root systemctl try-restart bluetooth.service$|\1echo restart >>$restarts|" \
  -e 's|^    sudo "\$@"$|    "$@"|' \
  "$ROOT/bin/omarchy-apply-bluetooth-scan-duty" >"$helper"
chmod +x "$helper"
# A rewrite that stopped matching would run the copy against the real system.
grep -Fqx "conf=$conf" "$helper" || fail "the test copy edits a scratch main.conf"
grep -Fq "echo restart >>$restarts" "$helper" || fail "the test copy records restarts instead of restarting"
grep -q 'try-restart' "$helper" && fail "the test copy restarts nothing for real"
grep -Eq '^[^#]*\<sudo\>' "$helper" && fail "the test copy does not call sudo"

run_with() {
  printf '%s' "$1" >"$conf"
  rm -f "$restarts"
  "$helper" "${@:2}" >/dev/null
}

le_scan() {
  awk '
    /^[[:space:]]*\[/ { section = $0 }
    section == "[LE]" && /^[[:space:]]*Scan(Interval|Window)Discovery[[:space:]]*=/ { print }
  ' "$conf"
}

quarter=$'ScanIntervalDiscovery=0x0060\nScanWindowDiscovery=0x0018'

# Stock bluez file: commented defaults in [LE], other sections around it.
run_with $'[General]\n#Privacy = off\n\n[LE]\n#ScanIntervalDiscovery=\n#ScanWindowDiscovery=\n\n[Policy]\nAutoEnable=true\n'
[[ $(le_scan) == "$quarter" ]] || fail "the commented defaults gain a quarter scan duty in [LE]"
grep -Fx '#ScanWindowDiscovery=' "$conf" >/dev/null || fail "the commented defaults are left in place"
grep -Fx 'AutoEnable=true' "$conf" >/dev/null || fail "other sections are kept"
[[ -f $restarts ]] || fail "bluetooth restarts after the change"
pass "the scan duty is added under [LE] of the stock file"

run_with $'[LE]\nScanWindowDiscovery=0x0012\n'
[[ $(le_scan) == "ScanWindowDiscovery=0x0012" ]] || fail "an explicit scan value is the administrator's choice"
[[ ! -f $restarts ]] || fail "nothing restarts when the scan is set explicitly"
pass "an explicit scan setting is left alone"

run_with $'[LE]\nScanIntervalDiscovery=0x0060\n' --check
[[ $(le_scan) == "ScanIntervalDiscovery=0x0060" && ! -f $restarts ]] || fail "--check leaves an explicit setting alone"

status=0
run_with $'[General]\nScanWindowDiscovery=0x0012\n[LE]\n#ScanIntervalDiscovery=\n' --check || status=$?
(( status == 1 )) && [[ -z $(le_scan) && ! -f $restarts ]] || fail "--check reports an unset scan duty without applying it"

rm -f "$conf"
status=0
"$helper" --check >/dev/null || status=$?
(( status == 1 )) && [[ ! -e $conf ]] || fail "--check reports a missing configuration without creating it"
pass "--check detects when a scan setting is already in place"

# The keys in another section are not the [LE] setting.
run_with $'[General]\nScanWindowDiscovery=0x0012\n' --no-restart
[[ $(le_scan) == "$quarter" ]] || fail "a missing [LE] section is created"
[[ ! -f $restarts ]] || fail "--no-restart leaves bluetoothd running"
pass "a file without [LE] gets the section, and --no-restart restarts nothing"
