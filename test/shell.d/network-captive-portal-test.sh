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
  printf '%s\n' "${TEST_IP6_ROUTE:-}"
else
  printf '%s\n' "${TEST_IP_ROUTE:-}"
fi
SH
cat >"$status_stage/bin/ping" <<'SH'
#!/bin/bash
exit 1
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
  TEST_IP_ROUTE='[{"dev":"eth0"}]' \
  TEST_IP6_ROUTE='[{"dev":"wlan0"}]' \
  TEST_NMCLI_STATUS=$'eth0:ethernet:connecting (externally):portal:none\nwlan0:wifi:connected (externally):none:portal' \
  "$ROOT/bin/omarchy-network-status" --verbose)
grep -qx $'portal_iface\twlan0' <<<"$out" || fail "only the activated external link reports a portal" "$out"
pass "only the activated external link reports a portal"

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
