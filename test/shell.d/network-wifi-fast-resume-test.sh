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

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

sys_net="$tmpdir/sys-net"
call_log="$tmpdir/helper-calls"
mock_helper="$tmpdir/mock-helper"
mkdir -p "$sys_net/wlan0/wireless" "$sys_net/eth0"

cat >"$mock_helper" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$call_log"
SH
chmod +x "$mock_helper"

run_hook() {
  local iface="$1" action="$2"
  : >"$call_log"
  OMARCHY_SYS_CLASS_NET="$sys_net" OMARCHY_WIFI_FAST_RESUME_HELPER="$mock_helper" \
    "$hook" "$iface" "$action"
}

for action in down pre-down dhcp4-change connectivity-change vpn-up; do
  run_hook wlan0 "$action" || fail "dispatcher exits cleanly for $action"
  [[ -z $(<"$call_log") ]] ||
    fail "dispatcher does not invoke helper on $action" "calls: $(<"$call_log")"
done
pass "dispatcher ignores non-up actions on wireless interfaces"

run_hook eth0 up || fail "dispatcher exits cleanly for non-wireless up"
[[ -z $(<"$call_log") ]] ||
  fail "dispatcher ignores non-wireless interface on up" "calls: $(<"$call_log")"
pass "dispatcher ignores non-wireless interfaces on up"

run_hook wlan0 up || fail "dispatcher invokes helper on wireless up"
[[ $(<"$call_log") == "record wlan0" ]] ||
  fail "dispatcher invokes helper with 'record wlan0' on wireless up" "calls: $(<"$call_log")"
pass "dispatcher invokes helper with 'record wlan0' on wireless up"

python3 "$ROOT/test/shell.d/fixtures/network-wifi-fast-resume/test_wifi_fast_resume.py" -v
pass "Wi-Fi fast-resume helper unit tests pass"
