#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

hook="$ROOT/etc/NetworkManager/dispatcher.d/90-omarchy-wifi-fast-resume"
helper="$ROOT/bin/omarchy-network-wifi-fast-resume"
service="$ROOT/etc/systemd/system/omarchy-wifi-fast-resume.service"

[[ -x $hook ]] || fail "90-omarchy-wifi-fast-resume dispatcher script is executable"
pass "90-omarchy-wifi-fast-resume dispatcher script is executable"
[[ -x $helper ]] || fail "omarchy-network-wifi-fast-resume helper is executable"
pass "omarchy-network-wifi-fast-resume helper is executable"
[[ -f $service ]] || fail "omarchy-wifi-fast-resume.service exists"
pass "omarchy-wifi-fast-resume.service exists"

for unit in systemd-suspend systemd-hibernate systemd-hybrid-sleep systemd-suspend-then-hibernate; do
  dropin="$ROOT/etc/systemd/system/${unit}.service.d/20-omarchy-wifi-fast-resume.conf"
  [[ -f $dropin ]] || fail "missing drop-in $dropin"
done
pass "all four sleep service drop-ins exist"

for action in down pre-down dhcp4-change connectivity-change vpn-up; do
  "$hook" wlan0 "$action" || fail "dispatcher ignores $action"
done
pass "dispatcher ignores non-up actions"

python3 "$ROOT/test/shell.d/fixtures/network-wifi-fast-resume/test_wifi_fast_resume.py" -v
pass "Wi-Fi fast-resume helper unit tests pass"
