#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SCRIPT="$ROOT/shell/plugins/panels/network/bin/omarchy-network-hotspot"

require_command bash
[[ -x $SCRIPT ]] || fail "the hotspot script ships with the network panel"

# The script is the contract the panel and the CLI share, so every assertion
# here runs the real file rather than a copy of its logic.
pass "hotspot script is present and executable"

bash -n "$SCRIPT" || fail "the hotspot script parses"
pass "hotspot script parses"

# Usage/verb errors must not reach NetworkManager. A typo that silently
# started or stopped the hotspot would be worse than a loud failure.
out=$(HOTSPOT_STATE_FILE=/tmp/hs-unused.state "$SCRIPT" bogus 2>&1 || true)
case "$out" in
  *Usage:*) pass "an unknown verb prints usage" ;;
  *) fail "an unknown verb prints usage" "$out" ;;
esac

out=$(HOTSPOT_STATE_FILE=/tmp/hs-unused.state "$SCRIPT" start --ssid '' 2>&1 || true)
case "$out" in
  *"SSID cannot be empty"*) pass "an empty SSID is refused" ;;
  *) fail "an empty SSID is refused" "$out" ;;
esac

long_ssid=$(printf 'x%.0s' {1..33})
out=$(HOTSPOT_STATE_FILE=/tmp/hs-unused.state "$SCRIPT" start --ssid "$long_ssid" 2>&1 || true)
case "$out" in
  *"32 bytes or fewer"*) pass "an over-long SSID is refused" ;;
  *) fail "an over-long SSID is refused" "$out" ;;
esac

out=$(HOTSPOT_STATE_FILE=/tmp/hs-unused.state "$SCRIPT" start --band 5 2>&1 || true)
case "$out" in
  *"Unsupported band"*) pass "an unsupported band is refused" ;;
  *) fail "an unsupported band is refused" "$out" ;;
esac

# qr must never fall back to self-detection: omarchy-network-qr would happily
# encode whatever station the machine is joined to, which is the opposite of
# what a guest needs. Refusing while inactive is the guard.
out=$(HOTSPOT_STATE_FILE=/tmp/hs-unused.state NMCLI=/bin/true QR=/bin/echo "$SCRIPT" qr 2>&1 || true)
case "$out" in
  *"not running"*) pass "qr refuses while the hotspot is off" ;;
  *"meta"*) fail "qr refuses while the hotspot is off" "qr printed a matrix while inactive: $out" ;;
  *) fail "qr refuses while the hotspot is off" "$out" ;;
esac

# The DHCP rule must not be scoped to the AP subnet: the DISCOVER that starts
# every lease arrives from 0.0.0.0, so a `from 10.42.0.0/24` rule never matches
# and the client sits on a 169.254.x.x self-assigned address forever. This bit
# the first real client on this machine.
if ! grep -q 'ufw allow in on "$iface" proto udp to any port 67' "$SCRIPT"; then
  fail "the DHCP rule allows the 0.0.0.0 DISCOVER that starts every lease"
fi
pass "the DHCP rule allows the 0.0.0.0 DISCOVER that starts every lease"
if grep -qE 'to any port 67 .*from|from 10\.42\.0\.0/24 to any port 67' "$SCRIPT"; then
  fail "the DHCP rule is not scoped to the AP subnet"
fi
pass "the DHCP rule is not scoped to the AP subnet"

# `forward` must refuse without root rather than silently doing nothing: it is
# the fix for a firewall state that otherwise looks like a broken hotspot.
if [[ $(id -u) -ne 0 ]]; then
  out=$(HOTSPOT_STATE_FILE=/tmp/hs-unused.state "$SCRIPT" forward 2>&1 || true)
  case "$out" in
    *sudo*) pass "forward refuses without root and names sudo" ;;
    *) fail "forward refuses without root and names sudo" "$out" ;;
  esac
fi

# ---- model -----------------------------------------------------------------
# The probe's key/value output is parsed by the same parseKeyValue the status
# command feeds, so the field names are the contract.
run_node_test <<'JS'
const fs = require('fs')
const network = requireFromRoot('shell/plugins/panels/network/Model.js')
const panelSource = fs.readFileSync(root + '/shell/plugins/panels/network/Panel.qml', 'utf8')

const active = network.parseHotspotStatus(
  'state\tyes\niface\twlp195s0\nap\tyes\nforward\tno\ndhcp\tyes\ndns\tyes\n' +
  'address\t10.42.0.1\nssid\tHost-hotspot\nclients\t2\n')
assertEqual(active.available, true, 'a probe naming the interface makes the hotspot available')
assertEqual(active.active, true, 'state=yes reads as active')
assertEqual(active.iface, 'wlp195s0', 'the AP interface parses')
assertEqual(active.address, '10.42.0.1', 'the shared address parses')
assertEqual(active.ssid, 'Host-hotspot', 'the hotspot SSID parses')
assertEqual(active.clients, 2, 'the client count parses as a number')
assertEqual(active.apCapable, true, 'ap=yes reads as AP capable')
assertEqual(active.forward, false, 'forward=no reads as blocked forwarding')
assertEqual(active.dhcp, true, 'dhcp=yes reads as the DHCP opening being present')
assertEqual(active.dns, true, 'dns=yes reads as the DNS opening being present')

// A client needs three separate ufw openings. Missing any one of them is the
// same symptom on the client -- "connected, no internet" -- so the blocked
// state has to name which, and in the order the client hits them.
const blocked = (fields) => network.hotspotBlocked(network.parseHotspotStatus(
  'state\tyes\niface\twlp195s0\nap\tyes\n' + fields))
assertEqual(blocked('forward\tyes\ndhcp\tyes\ndns\tyes\n'), '',
  'a client with every gate open is not blocked')
assertEqual(blocked('forward\tyes\ndhcp\tno\ndns\tyes\n'), 'DHCP',
  'a DHCP-only block is named on its own')
assertEqual(blocked('forward\tyes\ndhcp\tyes\ndns\tno\n'), 'DNS',
  'a DNS-only block is named on its own')
assertEqual(blocked('forward\tno\ndhcp\tno\ndns\tno\n'), 'DHCP, DNS, forwarding',
  'every missing gate is named in the order the client hits them')
assertEqual(network.hotspotBlocked(network.parseHotspotStatus('state\tno\niface\tw\nap\tyes\n')),
  '', 'an inactive hotspot is not a blocked client')

// An AP-incapable radio still reports itself, so the panel can hide the switch
// rather than offer one that can only fail.
const incapable = network.parseHotspotStatus('state\tno\niface\teth0\nap\tno\nforward\toff\n')
assertEqual(incapable.available, true, 'a radio without AP mode is still reported')
assertEqual(incapable.apCapable, false, 'ap=no reads as AP incapable')
assertEqual(incapable.active, false, 'an inactive hotspot is not active')

// No output at all (no nmcli, or no wifi device) means unavailable, not an
// inactive hotspot.
const none = network.parseHotspotStatus('')
assertEqual(none.available, false, 'an empty probe means the feature is unavailable')
assertEqual(none.clients, 0, 'an empty probe reports no clients')

// A garbage client count must not produce NaN in the UI.
const garbage = network.parseHotspotStatus('state\tyes\niface\twlp195s0\nap\tyes\nclients\tlots\n')
assertEqual(garbage.clients, 0, 'a non-numeric client count falls back to zero')

// The hero meta names the egress, and the technology label is what fits; the
// carrier name is the body row's job.
assertEqual(network.hotspotEgress({ available: true, state: 'connected', tech: 'lte', operator: 'CHINA MOBILE' }),
  '4G', 'the hero egress prefers the access technology')
assertEqual(network.hotspotEgress({ available: true, state: 'connected', operator: 'CHINA MOBILE' }),
  'CHINA MOBILE', 'the hero egress falls back to the carrier')
assertEqual(network.hotspotEgress({ available: true, state: 'registered' }), 'Cellular',
  'a registered-but-idle modem still reads as cellular egress')
assertEqual(network.hotspotEgress({ available: false }), '',
  'no modem means no egress to name')
assertEqual(network.hotspotCarrier({ available: true, operator: 'CHINA MOBILE' }), 'CHINA MOBILE',
  'the body row states the carrier')
assertEqual(network.hotspotCarrier({ available: true }), 'Cellular',
  'the body row falls back to a generic label')

// The bar pill and hero switch off `kind`, so the hotspot has to be a kind and
// has to have an icon of its own.
assertEqual(network.connectionIcon('hotspot', -1, 'full'), '󰀃',
  'the hotspot kind renders the access-point glyph rather than signal bars')

// The panel must never offer its own AP as a network to join: joining it would
// take the AP down to become a client of itself.
assert(/row\.ssid === hotspot\.ssid\) continue/.test(panelSource),
  'the wifi list drops this machine\'s own hotspot')
assert(/onHotspotChanged: syncWifiNetworks\(\)/.test(panelSource),
  'the list re-syncs once the hotspot probe answers, or the stale row survives')

// The mode is a body Toggle, not a hero pill: four switches plus two buttons
// left no room for the hero title, and this one takes the Wi-Fi link down.
assert(/component |^  Toggle \{|      Toggle \{/.test(panelSource) || /Toggle \{/.test(panelSource),
  'the panel has a hotspot toggle')
assert(!/id: hotspotSwitch/.test(panelSource),
  'the hotspot switch is not in the crowded hero row')
assert(/root\.canToggleHotspot/.test(panelSource),
  'the toggle is gated on AP capability')

// The switch is the only thing that turns the station off, so the script has
// to be told to put it back.
assert(/function toggleHotspot\(\)/.test(panelSource), 'the panel exposes a hotspot toggle over IPC')
assert(/function toggleHotspot\(\) \{ root\.toggleHotspot\(\) \}/.test(panelSource),
  'the hotspot toggle is reachable through the omarchy.network IPC target')

// Forwarding is dropped by ufw's default policy, so the panel has to offer the
// fix instead of just reporting a dead hotspot.
assert(/allowHotspotForwarding/.test(panelSource), 'the panel can install the forwarding rule')
assert(/pkexec/.test(panelSource), 'installing the forwarding rule asks through polkit')
JS

pass "hotspot model and panel wiring"
