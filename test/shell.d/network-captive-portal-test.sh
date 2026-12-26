#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const network = requireFromRoot('shell/plugins/panels/network/Model.js')
const states = { Unknown: 0, None: 1, Portal: 2, Limited: 3, Full: 4 }

for (const kind of ['wifi', 'ethernet']) {
  for (const [native, expected] of [
    ['Unknown', 'unknown'], ['None', 'none'], ['Portal', 'portal'],
    ['Limited', 'limited'], ['Full', 'full']
  ]) {
    assertEqual(network.connectivityState(kind, states[native], states, true, true), expected,
      `${kind} maps native ${native} connectivity without confusing an outage with a portal`)
  }
  assertEqual(network.connectivityState(kind, states.Limited, states, true, false), 'unknown',
    `${kind} does not call a fresh link's passing Limited state an outage`)
  assertEqual(network.connectivityState(kind, states.Portal, states, true, false), 'portal',
    `${kind} reports a portal at once, since only a finished probe finds one`)
  assertEqual(network.connectivityState(kind, 99, states, true), 'unknown', `${kind} handles unknown connectivity`)
  assertEqual(network.connectivityState(kind, states.Limited, states, true, false, 'eth1'), 'portal',
    `${kind} promotes Limited to portal immediately when a link reports portal`)
  assertEqual(network.connectivityState(kind, states.Limited, states, true, true, 'eth1'), 'portal',
    `${kind} promotes settled Limited to portal when a link reports portal`)
  assertEqual(network.connectivityState(kind, states.Unknown, states, true, false, 'eth1'), 'portal',
    `${kind} promotes Unknown to portal when a link reports portal`)
  assertEqual(network.connectivityState(kind, states.Full, states, true, false, 'eth1'), 'full',
    `${kind} never lets a per-link portal override Full global connectivity`)
  for (const native of Object.values(states)) {
    assertEqual(network.connectivityState(kind, native, states, false, true, 'eth1'), 'unknown', `${kind} ignores stale results with probing disabled (${native})`)
  }
}
assertEqual(network.connectivityState('disconnected', states.Limited, states, true, true, 'eth1'), 'none',
  'disconnect clears per-link portal state')
for (const native of Object.values(states)) {
  assertEqual(network.connectivityState('disconnected', native, states, true), 'none', `disconnect clears stale connectivity (${native})`)
}
for (const state of ['portal', 'limited']) {
  assertEqual(network.connectionIcon('wifi', 80, state), '󰤩', `${state} uses a blocked Wi-Fi icon`)
  assertEqual(network.connectionIcon('ethernet', 80, state), '󰈂', `${state} uses a blocked Ethernet icon`)
  assertEqual(network.connectionIcon('disconnected', 80, state), '󰤮', `${state} does not override the disconnected icon`)
}
for (const state of ['full', 'unknown', 'none', undefined]) {
  for (const signal of [-1, 0, 20, 40, 60, 80, 100]) {
    assertEqual(network.connectionIcon('wifi', signal, state), network.wifiIconFor(signal), `${state} preserves Wi-Fi strength ${signal}`)
  }
  assertEqual(network.connectionIcon('ethernet', -1, state), '󰈀', `${state} preserves the Ethernet icon`)
}
const url = new URL(network.captivePortalUrl)
assertEqual(url.protocol, 'http:', 'browser entry point uses plain HTTP so a portal can intercept it')
assertEqual(url.hostname, 'ping.omacom.io', 'browser entry point is fixed rather than portal-supplied')
assertEqual(url.username + url.password, '', 'browser entry point contains no credentials')
JS

# The browser must open the URL NetworkManager probes, or a portal that only
# intercepts the probed host would never show its sign-in page.
nm_conf="$ROOT/etc/NetworkManager/conf.d/omarchy-connectivity.conf"
nm_uri=$(sed -n 's/^uri=//p' "$nm_conf")
panel_uri=$(sed -n 's/^var captivePortalUrl = "\(.*\)"$/\1/p' "$ROOT/shell/plugins/panels/network/Model.js")
[[ -n $nm_uri && $nm_uri == "$panel_uri" ]] || fail "NetworkManager probes the URL the panel opens ($nm_uri vs $panel_uri)"
pass "NetworkManager probes the URL the panel opens"
[[ $(sed -n 's/^response=\(.*\)$/[\1]/p' "$nm_conf") == "[]" ]] || fail "NetworkManager expects the endpoint's empty 204"
pass "NetworkManager expects the endpoint's empty 204"

# omarchy-network-status --verbose emits portal_iface only when the active
# default-route Wi-Fi or Ethernet link reports portal connectivity (so Sign in
# opens on a route that can actually reach the portal).
status_stage=$(mktemp -d)
trap 'rm -rf "$status_stage"' EXIT
mkdir -p "$status_stage/bin"
cat >"$status_stage/bin/ip" <<'SH'
#!/bin/bash
if [[ $1 == "-6" ]]; then
  [[ $* == "-6 -j route get 2606:4700:4700::1111" ]] || exit 2
  [[ -z ${TEST_CALLS:-} ]] || echo ipv6 >>"$TEST_CALLS"
  printf '%s\n' "${TEST_IP6_ROUTE:-}"
elif [[ $2 == "addr" ]]; then
  echo '[{"addr_info":[{"family":"inet","local":"10.0.0.2","prefixlen":8},{"family":"inet","local":"192.168.77.10","prefixlen":24},
    {"family":"inet","local":"192.0.0.5","prefixlen":32},{"family":"inet","local":"192.0.0.8","prefixlen":32},
    {"family":"inet6","local":"2001:db8:1::2","prefixlen":48},{"family":"inet6","local":"2001:db8::2","prefixlen":64}]}]'
else
  [[ $* == "-j route get 1.1.1.1" ]] || exit 2
  printf '%s\n' "${TEST_IP_ROUTE:-}"
fi
SH
cat >"$status_stage/bin/ping" <<'SH'
#!/bin/bash
[[ -n ${TEST_CALLS:-} ]] || exit 1
echo "$*" >>"$TEST_CALLS"
[[ -z ${DROP_PINGS:-} ]] || exit 1
case "${!#}" in
  fe80::1%test0|fe80::1%clat0|192.168.77.1) echo 'time=2.50 ms' ;;
  2606:4700:4700::1111|1.1.1.1) echo 'time=7.25 ms' ;;
  *) exit 1 ;;
esac
SH
cat >"$status_stage/bin/nmcli" <<'SH'
#!/bin/bash
if [[ ${LC_ALL:-} != "C" || $* != "-t -f DEVICE,TYPE,STATE,IP4-CONNECTIVITY,IP6-CONNECTIVITY device status" ]]; then
  echo "unexpected nmcli call: LC_ALL=${LC_ALL:-} args=$*" >&2
  exit 2
fi
printf '%s\n' "${TEST_NMCLI_STATUS:-}"
SH
chmod +x "$status_stage/bin/ip" "$status_stage/bin/ping" "$status_stage/bin/nmcli"

out=$(PATH="$status_stage/bin:$ROOT/bin:$PATH" \
  TEST_IP_ROUTE='[{"dev":"eth1","gateway":"192.168.77.1","prefsrc":"192.168.77.10"}]' \
  TEST_NMCLI_STATUS=$'eth0:ethernet:connected:limited:none\neth1:ethernet:connected:portal:none' \
  "$ROOT/bin/omarchy-network-status" --verbose)
grep -qx $'prefix\t24' <<<"$out" || fail "prefix belongs to the selected source address" "$out"
grep -qx $'portal_iface\teth1' <<<"$out" || fail "omarchy-network-status emits portal_iface when the default-route link reports portal" "$out"
pass "omarchy-network-status emits portal_iface when the default-route link reports portal"

out=$(PATH="$status_stage/bin:$ROOT/bin:$PATH" \
  TEST_IP_ROUTE='[{"dev":"eth0","gateway":"10.0.0.1","prefsrc":"10.0.0.2"}]' \
  TEST_NMCLI_STATUS=$'eth0:ethernet:connected:limited:none\neth1:ethernet:connected:portal:none' \
  "$ROOT/bin/omarchy-network-status" --verbose)
! grep -q '^portal_iface' <<<"$out" || fail "omarchy-network-status ignores portal on a non-default-route link" "$out"
pass "omarchy-network-status ignores portal on a non-default-route link"

out=$(PATH="$status_stage/bin:$ROOT/bin:$PATH" \
  TEST_IP_ROUTE='' \
  TEST_IP6_ROUTE='[{"dev":"wlan0","gateway":"fe80::1"}]' \
  TEST_NMCLI_STATUS=$'wlan0:wifi:connected:none:portal' \
  "$ROOT/bin/omarchy-network-status" --verbose)
grep -qx $'portal_iface\twlan0' <<<"$out" || fail "omarchy-network-status emits portal_iface for an IPv6-only default-route portal" "$out"
pass "omarchy-network-status emits portal_iface for an IPv6-only default-route portal"

out=$(PATH="$status_stage/bin:$ROOT/bin:$PATH" \
  TEST_IP_ROUTE='[{"dev":"eth0","gateway":"10.0.0.1","prefsrc":"10.0.0.2"}]' \
  TEST_IP6_ROUTE='[{"dev":"wlan0","gateway":"fe80::1"}]' \
  TEST_NMCLI_STATUS=$'eth0:ethernet:connected:limited:none\nwlan0:wifi:connected:none:portal' \
  "$ROOT/bin/omarchy-network-status" --verbose)
grep -qx $'portal_iface\twlan0' <<<"$out" || fail "IPv6 default-route portal still appears with a limited IPv4 default route" "$out"
pass "IPv6 default-route portal still appears with a limited IPv4 default route"

out=$(PATH="$status_stage/bin:$ROOT/bin:$PATH" \
  TEST_IP_ROUTE='[{"dev":"eth0","gateway":"10.0.0.1","prefsrc":"10.0.0.2"}]' \
  TEST_IP6_ROUTE='[{"dev":"wlan0","gateway":"fe80::1"}]' \
  TEST_NMCLI_STATUS=$'eth0:ethernet:connected:limited:portal\nwlan0:wifi:connected:portal:limited' \
  "$ROOT/bin/omarchy-network-status" --verbose)
! grep -q '^portal_iface' <<<"$out" || fail "portal state must match the address family of the route" "$out"
pass "portal state must match the address family of the route"

out=$(PATH="$status_stage/bin:$ROOT/bin:$PATH" \
  TEST_IP_ROUTE='[{"dev":"wg0","gateway":"10.0.0.1","prefsrc":"10.0.0.2"}]' \
  TEST_NMCLI_STATUS=$'eth0:ethernet:connected:limited:none\nwg0:wireguard:connected:portal:none' \
  "$ROOT/bin/omarchy-network-status" --verbose)
! grep -q '^portal_iface' <<<"$out" || fail "omarchy-network-status ignores non-Wi-Fi/Ethernet portal states" "$out"
pass "omarchy-network-status ignores non-Wi-Fi/Ethernet portal states"

# Exercise the same routes in the compact status and panel details.
export PATH="$status_stage/bin:$ROOT/bin:$PATH" TEST_CALLS="$status_stage/calls"
v4='[{"dev":"test0","prefsrc":"192.168.77.10","gateway":"192.168.77.1"}]'
v6='[{"dev":"test0","prefsrc":"2001:db8::2","gateway":"fe80::1"}]'
clat='[{"dev":"clat0","prefsrc":"192.0.0.5","via":{"family":"inet6","host":"fe80::1"}}]'

check_route() {
  local name=$1 dev=$2 ip=$3 prefix=$4 gateway=$5 probe=$6 status details field
  : >"$TEST_CALLS"
  status=$(omarchy-network-status)
  [[ $status == $'ethernet\t'"$dev"$'\t\t' ]] || fail "$name status" "$status"
  if [[ $dev == "test0" && $probe == "1.1.1.1" && -s $TEST_CALLS ]]; then
    fail "$name queried IPv6 for ordinary IPv4 status"
  fi
  details=$(omarchy-network-status --verbose)
  for field in "iface $dev" "ip $ip" "prefix $prefix" "gateway $gateway" "router_ping_ms 2.50" "internet_ping_ms 7.25"; do
    grep -Fxq "${field/ /$'\t'}" <<<"$details" || fail "$name $field" "$details"
  done
  grep -Fxq -- "-n -c 1 -W 1 $probe" "$TEST_CALLS" || fail "$name internet probe"
  if [[ $gateway == *:* ]]; then
    grep -Fxq -- "-n -c 1 -W 1 fe80::1%$dev" "$TEST_CALLS" || fail "$name router scope"
  fi
  if [[ $probe == *:* ]]; then
    ! grep -Fq ' 1.1.1.1' "$TEST_CALLS" || fail "$name sent an IPv4 probe"
  fi
  pass "$name selects the routed address, prefix, gateway and latency probes"
}

TEST_IP_ROUTE=$v4 check_route ipv4 test0 192.168.77.10 24 192.168.77.1 1.1.1.1
export TEST_IP6_ROUTE=$v6
TEST_IP_ROUTE=$v4 check_route dual-stack test0 192.168.77.10 24 192.168.77.1 1.1.1.1
TEST_IP_ROUTE='[{"dev":"test0","prefsrc":"192.0.0.8","gateway":"192.168.77.1"}]' \
  check_route outside-clat test0 192.0.0.8 32 192.168.77.1 1.1.1.1
TEST_IP_ROUTE=$clat TEST_IP6_ROUTE='' check_route clat-only clat0 192.0.0.5 32 fe80::1 1.1.1.1

check_ipv6() {
  check_route "$1" test0 2001:db8::2 64 "${2:-fe80::1}" 2606:4700:4700::1111
}

check_ipv6 ipv6
TEST_IP_ROUTE='[]' check_ipv6 empty-v4
TEST_IP_ROUTE=$clat check_ipv6 clat
TEST_IP_ROUTE='[{"dev":"clat0","prefsrc":"192.0.0.7"}]' check_ipv6 clat-address
TEST_IP_ROUTE="${clat/192.0.0.5/192.0.2.2}" check_ipv6 via-ipv6
TEST_IP6_ROUTE="${v6/prefsrc/src}" check_ipv6 ipv6-src
TEST_IP6_ROUTE="${v6/fe80::1/fe80::1%test0}" check_ipv6 ipv6-scoped fe80::1%test0

out=$(TEST_IP6_ROUTE='[{"dev":"test0","prefsrc":"2001:db8::2"}]' omarchy-network-status --verbose)
grep -qx $'ip\t2001:db8::2' <<<"$out" && grep -qx $'gateway\t' <<<"$out" || fail "IPv6 on-link address" "$out"
! grep -q '^router_ping_ms' <<<"$out" || fail "an on-link route must not invent a router ping"
pass "an IPv6 on-link route needs no gateway"

out=$(DROP_PINGS=1 omarchy-network-status --verbose)
for sample in router_ping_ms internet_ping_ms; do
  grep -qx "$sample"$'\t' <<<"$out" || fail "missing empty $sample" "$out"
done
pass "unanswered IPv6 probes remain failed samples"

unset TEST_IP6_ROUTE
[[ $(omarchy-network-status) == $'disconnected\t\t\t' ]] || fail "no route in either family means disconnected"
[[ -z $(omarchy-network-status --verbose) ]] || fail "an offline link has no route details"
pass "a missing route in both families remains disconnected"
