#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const network = requireFromRoot('shell/plugins/panels/network/Model.js')
const panelSource = fs.readFileSync(root + '/shell/plugins/panels/network/Panel.qml', 'utf8')

// scannerEnabled lives on a shared WifiDevice with no reference counting, so
// the panel has to own what it enabled. Run the helper's own JavaScript against
// stand-in devices: the two invariants it carries are that a closed panel never
// takes a device, and that adopting a new one releases the previous.
const scannerHelper = panelSource.match(/function setScannerEnabled\(enabled\) \{[\s\S]*?\n {2}\}/)
assert(scannerHelper, 'network has a scanner ownership helper')

var opened = false
var wifiDevice = { scannerEnabled: false }
var scannerDevice = null
eval(scannerHelper[0])

setScannerEnabled(true)
assert(
  scannerDevice === null && wifiDevice.scannerEnabled === false,
  'network does not let a closed panel claim or enable a scanner device'
)

var previousScannerDevice = { scannerEnabled: true }
var replacementScannerDevice = { scannerEnabled: false }
opened = true
scannerDevice = previousScannerDevice
wifiDevice = replacementScannerDevice
setScannerEnabled(true)
assert(
  previousScannerDevice.scannerEnabled === false &&
    scannerDevice === replacementScannerDevice &&
    replacementScannerDevice.scannerEnabled === true,
  'network releases the previous scanner device before enabling its replacement'
)

// Redundant writes to scannerEnabled must be skipped so opening when already
// false (or reopening while still true) does not hit NetworkManager's D-Bus.
var scannerWrites = 0
var trackedState = false
var trackedDevice = {
  get scannerEnabled() { return trackedState },
  set scannerEnabled(v) { scannerWrites++; trackedState = v }
}
opened = true
scannerDevice = null
wifiDevice = trackedDevice
setScannerEnabled(false)
assertEqual(scannerWrites, 0, 'network skips redundant scannerEnabled=false write')
setScannerEnabled(true)
setScannerEnabled(true)
assertEqual(scannerWrites, 1, 'network skips redundant scannerEnabled=true write')

// A deferred release on a closed panel must not disable the shared scanner
// while another monitor's network panel is open; when no peer is open, it
// releases the scanner.
const peerHelper = panelSource.match(/function otherPanelOpen\(\) \{[\s\S]*?\n {2}\}/)
const releaseHelper = panelSource.match(/function releaseScanner\(\) \{[\s\S]*?\n {2}\}/)
assert(peerHelper && releaseHelper, 'network has peer-aware scanner release helpers')
const peerTest = new Function(
  'trackedDevice',
  'scannerHelper',
  'peerHelper',
  'releaseHelper',
  `
  var moduleName = 'omarchy.network'
  var opened = false
  var wifiDevice = trackedDevice
  var scannerDevice = trackedDevice
  var root = {}
  var peerPanel = { opened: true }
  var bar = { moduleWidgets: () => [root, peerPanel] }
  eval(scannerHelper + '\\n' + peerHelper + '\\n' + releaseHelper)
  releaseScanner()
  const peerKept = trackedDevice.scannerEnabled === true && scannerDevice === null
  peerPanel.opened = false
  scannerDevice = trackedDevice
  releaseScanner()
  const soloReleased = trackedDevice.scannerEnabled === false && scannerDevice === null
  return { peerKept, soloReleased }
  `
)(trackedDevice, scannerHelper[0], peerHelper[0], releaseHelper[0])
assert(peerTest.peerKept, 'deferred release on a closed panel does not stop a peer panel scan')
assert(peerTest.soloReleased, 'deferred release stops the scanner when no peer panel is open')

assertDeepEqual(
  network.parseNetworkStatus('wifi\tCafe WiFi\t78\t5200\n'),
  { kind: 'wifi', label: 'Cafe WiFi', signalStrength: 78, frequency: '5200' },
  'network parses bar status'
)
assertEqual(network.connectionIcon('wifi', 80), network.wifiIconFor(80), 'network maps wifi icon from signal')

assertEqual(
  network.parseDefaultRouteKind(
    'default via 192.0.2.1 dev enp0s4 metric 100\ndefault via 192.0.2.1 dev wlan0 metric 600\n',
    ['enp0s4'], ['wlan0']
  ),
  'ethernet',
  'network picks lowest-metric ethernet default route over wifi'
)
assertEqual(
  network.parseDefaultRouteKind(
    'default via 192.0.2.1 dev wlan0 metric 600\ndefault via 192.0.2.1 dev enp0s4 metric 20100\n',
    ['enp0s4'], ['wlan0']
  ),
  'wifi',
  'network picks wifi when ethernet carries NetworkManager connectivity penalty'
)
assertEqual(
  network.parseDefaultRouteKind(
    'default dev tailscale0 scope link metric 50\ndefault via 192.0.2.1 dev enp1s0 metric 100\ndefault via 192.0.2.1 dev wlan0 metric 600\n',
    ['enp0s4', 'enp1s0'], ['wlan0']
  ),
  'ethernet',
  'network ignores VPN tunnel routes and matches second wired adapter'
)
assertEqual(network.parseDefaultRouteKind('', ['enp0s4'], ['wlan0']), '', 'network tolerates empty ip route output')
assertEqual(network.isDefaultRouteEvent('default via 192.0.2.1 dev enp0s4 metric 100'), true, 'route monitor matches main default add')
assertEqual(network.isDefaultRouteEvent('Deleted default via 192.0.2.1 dev enp0s4 metric 20100'), true, 'route monitor matches main default delete')
assertEqual(network.isDefaultRouteEvent('default dev tailscale0 table 52'), false, 'route monitor ignores non-main tables')
assertEqual(network.isDefaultRouteEvent('10.0.0.0/24 dev docker0 proto kernel'), false, 'route monitor ignores non-default subnets')
assertEqual(network.connectionKind(true, true, ''), 'ethernet', 'dual-connected defaults to ethernet before a route is read')
assertEqual(network.connectionKind(true, true, 'wifi'), 'wifi', 'dual-connected follows wifi when wifi owns the route')

// NetworkManager's two dBm-to-strength formulas (scan results, and the
// connected access point's station refresh) must not change the bars for the
// same link, and a strong -50 dBm link shows full bars either way.
const scanStrength = dbm => Math.round(100 - (Math.abs(Math.min(Math.max(dbm, -100), -40) + 40) * 100) / 60)
const stationStrength = dbm => Math.min(Math.max(dbm, -90), -20) + 120
for (const dbm of [-44, -50, -56, -66, -70, -74, -82, -88]) {
  assertEqual(network.wifiIconFor(stationStrength(dbm)), network.wifiIconFor(scanStrength(dbm)), `network shows the same bars for ${dbm} dBm from either NetworkManager formula`)
}
assertEqual(network.wifiIconFor(stationStrength(-50)), network.wifiIconFor(100), 'network shows full bars for a -50 dBm link')

// OWE transition mode: between scans NetworkManager files the in-use access
// point under the hidden "_owetm_" SSID and drops the active profile from the
// device's AvailableConnections, so Quickshell lists no connected network. The
// bar trusts the device's own state and reads the in-use AP's strength instead
// of flickering to disconnected.
assertEqual(network.connectedSignalStrength(0.8, 40), 80, 'network prefers the connected network strength')
assertEqual(network.connectedSignalStrength(0, 67), 67, 'network falls back to the in-use access point strength')
assertEqual(network.connectedSignalStrength(0, -1), 0, 'network reports no strength when the in-use access point is unknown')
assertEqual(network.parseActiveApSignal(' :82\n*:67\n :50\n'), 67, 'network parses the in-use access point strength from nmcli')
assertEqual(network.parseActiveApSignal(' :82\n'), -1, 'network reports no in-use access point when none is marked')
assertEqual(network.parseActiveApSignal(''), -1, 'network tolerates empty nmcli output')
assertEqual(network.formatHeaderSpeed('1000'), '1gbit', 'network formats gigabit speed')
assertEqual(network.formatHeaderSpeed('2500'), '2.5gbit', 'network formats fractional gigabit speed')
assertEqual(network.formatHeaderFreq('2462'), '2.4ghz', 'network formats 2.4GHz wifi band')
assertEqual(network.formatHeaderFreq('5200'), '5ghz', 'network formats 5GHz wifi band')
assertEqual(network.formatHeaderFreq('6455.0'), '6ghz', 'network formats 6GHz wifi band')
assertEqual(network.formatHeaderFreq('18300'), '18.3ghz', 'network falls back to exact GHz for unknown bands')
assertEqual(network.headerDetail({ type: 'ethernet', speed: '100' }), '100mbit', 'network header uses ethernet speed')

assertDeepEqual(
  network.parseKeyValue('iface\twlan0\nrx_bytes\t100\ntx_bytes\t50\n'),
  { iface: 'wlan0', rx_bytes: '100', tx_bytes: '50' },
  'network parses detail key values'
)
assertEqual(network.decodeIwSsid('Cafe\\xe2\\x80\\x99'), 'Cafe’', 'network decodes UTF-8 SSID bytes')
assertEqual(network.decodeIwSsid('Smile \\xf0\\x9f\\x98\\x80'), 'Smile 😀', 'network decodes emoji SSID bytes')
assertEqual(network.decodeIwSsid('\\x20Cafe\\x20'), ' Cafe ', 'network preserves edge spaces in SSIDs')
assertEqual(network.decodeIwSsid('slash\\x5cname'), 'slash\\name', 'network decodes SSID backslashes once')
assertEqual(network.decodeIwSsid('invalid\\xff'), 'invalid\\xff', 'network preserves invalid UTF-8 escapes')
assertEqual(network.decodeIwSsid('already 😀'), 'already 😀', 'network safely preserves unexpected non-BMP input')
assertDeepEqual(
  network.parseKeyValue('ssid\tline\\x0abreak\\x09tab\\x00nul\nsignal_dbm\t-40\n'),
  { ssid: 'line\\x0abreak\\x09tab\\x00nul', signal_dbm: '-40' },
  'network leaves control-byte escapes safe for single-line display'
)
assertDeepEqual(
  network.throughputState({ prevIface: '', prevSampleTime: 0 }, { iface: 'wlan0', rx_bytes: '100', tx_bytes: '50' }, 10),
  { prevIface: 'wlan0', prevRxBytes: 100, prevTxBytes: 50, prevSampleTime: 10, downloadRate: 0, uploadRate: 0 },
  'network seeds throughput state on first sample'
)
assertDeepEqual(
  network.throughputState({ prevIface: 'wlan0', prevRxBytes: 100, prevTxBytes: 50, prevSampleTime: 10 }, { iface: 'wlan0', rx_bytes: '300', tx_bytes: '90' }, 12),
  { prevIface: 'wlan0', prevRxBytes: 300, prevTxBytes: 90, prevSampleTime: 12, downloadRate: 100, uploadRate: 20 },
  'network computes throughput deltas'
)

let ping = network.pingLatencyState(
  { pingIface: '', routerPingSamples: [], internetPingSamples: [] },
  { iface: 'wlan0', router_ping_ms: '2.0', internet_ping_ms: '20.0' },
  4
)
assertDeepEqual(
  ping,
  { pingIface: 'wlan0', routerPingSamples: [2], internetPingSamples: [20], routerPingLatency: 2, internetPingLatency: 20, internetPingPacketLoss: 0 },
  'network seeds ping latency samples'
)

ping = network.pingLatencyState(ping, { iface: 'wlan0', router_ping_ms: '4.0', internet_ping_ms: '' }, 4)
assertDeepEqual(
  ping,
  { pingIface: 'wlan0', routerPingSamples: [2, 4], internetPingSamples: [20, null], routerPingLatency: 3, internetPingLatency: 20, internetPingPacketLoss: 50 },
  'network averages recent successful ping samples'
)

assertDeepEqual(
  network.pingLatencyState(ping, { iface: 'eth0', router_ping_ms: '1.5', internet_ping_ms: '10.0' }, 4),
  { pingIface: 'eth0', routerPingSamples: [1.5], internetPingSamples: [10], routerPingLatency: 1.5, internetPingLatency: 10, internetPingPacketLoss: 0 },
  'network resets ping samples when interface changes'
)

assertDeepEqual(
  network.pingLatencyState(ping, { iface: 'wlan0', internet_ping_ms: '22.0' }, 4),
  { pingIface: 'wlan0', routerPingSamples: [], internetPingSamples: [20, null, 22], routerPingLatency: -1, internetPingLatency: 21, internetPingPacketLoss: 33 },
  'network clears ping samples when a target is unavailable'
)

assertEqual(network.formatBytes(1536), '1.5 KB', 'network formats bytes')
assertEqual(network.formatRate(1536), '1.5 KB/s', 'network formats rates')
assertEqual(network.formatPingLatency('2.54'), '2.5 ms', 'network formats low ping with precision')
assertEqual(network.formatPingLatency('25.4'), '25 ms', 'network formats ping')
assertEqual(network.formatPingLatency(''), 'Timeout', 'network formats missing ping as timeout')
assertEqual(network.formatPingLatency(-1, false), '--', 'network holds the ping row before the first sample')
assertEqual(network.formatPingLatency('25.4', true), '25 ms', 'network formats ping once samples exist')
assertEqual(network.formatPingLatency('', true), 'Timeout', 'network still reports a timeout among real samples')
assertEqual(network.formatPacketLoss(2), '2%', 'network formats packet loss')
assertEqual(network.formatPacketLoss(0), '0%', 'network formats zero packet loss')
assertEqual(network.formatPacketLoss(0, false), '--', 'network holds the packet loss row before the first sample')
assertEqual(network.formatPacketLoss(0, true), '0%', 'network reports zero loss once samples exist')
assertEqual(network.internetPingReadable([], 'full'), false, 'network hides ping before the first sample')
assertEqual(network.internetPingReadable([null, null], 'full'), true, 'network still reports lost probes on a working connection')
assertEqual(network.internetPingReadable([null, 12], 'full'), true, 'network shows ping once a probe comes back')
assertEqual(network.internetPingReadable([12], 'portal'), false, 'network hides ping behind a captive portal')
assertEqual(network.internetPingReadable([12], 'limited'), false, 'network hides ping on a limited connection')
assertEqual(network.internetPingReadable([12], 'none'), false, 'network hides ping when offline')
assertEqual(network.internetPingReadable([12], 'unknown'), true, 'network shows ping when connectivity checks are off')

const rows = network.sortWifiRows([
  { ssid: 'Open', connected: false, known: false, signal: 95 },
  { ssid: 'Known', connected: false, known: true, signal: 10 },
  { ssid: 'Connected', connected: true, known: true, signal: 20 }
])
assertDeepEqual(rows.map(row => row.ssid), ['Connected', 'Known', 'Open'], 'network sorts wifi rows by connection and known state')
assertDeepEqual(
  network.sortWifiRows([
    { ssid: 'Fresh', connected: false, known: false, signal: 99 },
    { ssid: 'Weak', connected: false, known: false, signal: 90 },
    { ssid: 'Strong', connected: false, known: false, signal: 10 },
    { ssid: 'Known', connected: false, known: true, signal: 5 }
  ], [
    { ssid: 'Known', connected: false, known: true, signal: 5 },
    { ssid: 'Strong', connected: false, known: false, signal: 80 },
    { ssid: 'Gone', connected: false, known: false, signal: 70 },
    { ssid: 'Weak', connected: false, known: false, signal: 30 }
  ]).map(row => row.ssid + ':' + row.signal),
  ['Known:5', 'Strong:80', 'Weak:30', 'Fresh:99'],
  'network holds the wifi rows on screen in place, with their signal, while a passphrase prompt is open'
)
assertDeepEqual(
  network.sortWifiRows([
    { ssid: 'hasOwnProperty', connected: false, known: false, signal: 10 },
    { ssid: 'Other', connected: false, known: false, signal: 90 }
  ], [
    { ssid: 'hasOwnProperty', connected: false, known: false, signal: 50 }
  ]).map(row => row.ssid),
  ['hasOwnProperty', 'Other'],
  'network holds wifi rows whatever their SSID, even one named like an Object method'
)
assertEqual(network.wifiSectionTitle(rows, 0), 'KNOWN NETWORKS', 'network labels known wifi section')
assertEqual(network.wifiSectionTitle(rows, 2), 'OTHER NETWORKS', 'network labels other wifi section')

const wifiRow = network.wifiRow({ connected: true, known: true, name: 'Home', signalStrength: 0.8, security: 1 })
assertDeepEqual(
  wifiRow,
  { connected: true, known: true, ssid: 'Home', signal: 80, security: 1 },
  'network projects wifi rows with primitives so delegates never hold the live WifiNetwork object'
)
assertDeepEqual(
  Object.keys(wifiRow).sort(),
  ['connected', 'known', 'security', 'signal', 'ssid'],
  'network wifi rows project exactly the primitive fields, so each delegate stores no live QObject'
)

const security = {
  Wpa3SuiteB192: 0,
  Sae: 1,
  Wpa2Eap: 2,
  Wpa2Psk: 3,
  WpaEap: 4,
  WpaPsk: 5,
  StaticWep: 6,
  DynamicWep: 7,
  Leap: 8,
  Owe: 9,
  Open: 10,
  Unknown: 11
}
for (const name of ['Wpa3SuiteB192', 'Sae', 'Wpa2Eap', 'Wpa2Psk', 'WpaEap', 'WpaPsk', 'StaticWep', 'DynamicWep', 'Leap', 'Unknown']) {
  assertEqual(network.requiresCredentials(security[name], security.Open, security.Owe), true, 'network asks for ' + name + ' credentials')
}
assertEqual(network.requiresCredentials(security.Owe, security.Open, security.Owe), false, 'network does not ask for OWE credentials')
assertEqual(network.requiresCredentials(security.Open, security.Open, security.Owe), false, 'network does not ask for open-network credentials')

const reasons = { NoSecrets: 1, WifiAuthTimeout: 2, WifiNetworkLost: 3, WifiClientDisconnected: 4, WifiClientFailed: 5 }
assertEqual(network.networkFailureReason(reasons.NoSecrets, true, reasons), 'Passphrase required', 'network maps missing credential failures')
assertEqual(network.networkFailureReason(reasons.WifiAuthTimeout, true, reasons), 'Wrong password', 'network maps credentialed auth timeouts')
assertEqual(network.networkFailureReason(reasons.NoSecrets, false, reasons), 'Failed to connect', 'network gives passwordless missing-secret failures generic copy')
assertEqual(network.networkFailureReason(reasons.WifiAuthTimeout, false, reasons), 'Failed to connect', 'network gives passwordless auth timeouts generic copy')
assertEqual(network.networkFailureReason(99, true, reasons), 'Failed to connect', 'network maps unknown failures')

assertEqual(network.canForgetNetwork({ known: true, connected: false, security: security.Owe }), true, 'network can forget known disconnected OWE networks')
assertEqual(network.canForgetNetwork({ known: true, connected: false, security: security.Open }), true, 'network can forget known disconnected open networks')
assertEqual(network.canForgetNetwork({ known: false, connected: false, security: security.Owe }), false, 'network cannot forget unknown networks')
assertEqual(network.canForgetNetwork({ known: true, connected: true, security: security.Owe }), false, 'network cannot forget the connected network')

assertEqual(network.shouldRepromptPassphrase(reasons.NoSecrets, true, reasons), true, 'network reprompts when required credentials are missing')
assertEqual(network.shouldRepromptPassphrase(reasons.NoSecrets, false, reasons), false, 'network does not ask a passwordless network for missing secrets')
assertEqual(network.shouldRepromptPassphrase(reasons.WifiAuthTimeout, true, reasons), true, 'network reprompts a credentialed network after a wrong password')
assertEqual(network.shouldRepromptPassphrase(reasons.WifiAuthTimeout, false, reasons), false, 'network does not reprompt an open network on auth timeout')
assertEqual(network.shouldRepromptPassphrase(reasons.WifiClientFailed, true, reasons), false, 'network does not reprompt on generic connection failures')

assertEqual(network.bandLabel('2.4'), '2.4ghz', 'network labels the 2.4GHz band')
assertEqual(network.bandLabel('6'), '6ghz', 'network labels the 6GHz band')
assertEqual(network.bandLabel('auto'), 'Auto', 'network labels the automatic band choice')

assertEqual(network.bandSectionTitle('auto', '2.4'), 'WI-FI BAND: 2.4GHZ', 'network names the live band in the header under automatic')
assertEqual(network.bandSectionTitle('auto', ''), 'WI-FI BAND', 'network omits an unknown band from the header')
assertEqual(network.bandSectionTitle('5', '5'), 'WI-FI BAND', 'network drops the header band once the pills are showing')
assertEqual(network.bandSectionTitle('5', '2.4'), 'WI-FI BAND', 'network keeps a plain header while a pin is settling')

assertDeepEqual(
  network.parseBandStatus('band\t5\navailable\t2.4 5 6\nselected\tauto\n'),
  { band: '5', selected: 'auto', available: ['2.4', '5', '6'] },
  'network parses band status'
)
assertDeepEqual(
  network.parseBandStatus(''),
  { band: '', selected: 'auto', available: [] },
  'network parses empty band status without a wifi connection'
)

assertEqual(network.headerDetail({ type: 'wifi', freq: '5745' }), '', 'network keeps wifi band state out of the hero')
assertEqual(network.headerDetail({ type: 'ethernet', speed: '100' }), '100mbit', 'network keeps ethernet speed in the hero')

assertDeepEqual(
  network.parsePublicIpInfo('ip\t198.51.100.7\ncountry_code\tus\ncountry\tUnited States\n'),
  { ip: '198.51.100.7', countryCode: 'US', country: 'United States' },
  'network parses valid IPv4 public IP and country info'
)
assertDeepEqual(
  network.parsePublicIpInfo('ip\t2001:db8::1\ncountry_code\tde\ncountry\tGermany\n'),
  { ip: '2001:db8::1', countryCode: 'DE', country: 'Germany' },
  'network parses valid IPv6 public IP and country info'
)
const hostilePublic = network.parsePublicIpInfo(
  'ip\t<img src="https://example.invalid/t">\ncountry_code\t<b>US</b>\ncountry\t<img src="x">Germany & <b>DE</b>\x07\n'
)
assertEqual(hostilePublic.ip, '', 'network rejects markup-shaped public IP values')
assertEqual(hostilePublic.countryCode, '', 'network rejects markup-shaped country codes')
assert(
  !hostilePublic.country.includes('<') && !hostilePublic.country.includes('>') && !hostilePublic.country.includes('&'),
  'network neutralizes markup characters in country names'
)
assertEqual(network.countryFlag('US'), '🇺🇸', 'network converts ISO country code to flag')
assertEqual(network.countryFlag('invalid'), '', 'network ignores invalid country codes for flags')
assertEqual(network.formatCountryDisplay('Germany', 'DE'), '🇩🇪 Germany (DE)', 'network formats country with flag and code')
assertEqual(network.formatCountryDisplay('', 'NL'), '🇳🇱 NL', 'network falls back to flag and code when country name is missing')
assertEqual(network.formatCountryDisplay('Germany', ''), 'Germany', 'network keeps country name when code is missing')
assertEqual(network.formatCountryDisplay('', ''), '', 'network returns empty string when country is absent')
JS

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
mkdir -p "$tmpdir/bin"
printf '#!/bin/bash\nexit 0\n' >"$tmpdir/bin/nmcli"
cat >"$tmpdir/bin/rfkill" <<'SH'
#!/bin/bash
if [[ $* == *"--output HARD"* ]]; then
  [[ $LC_ALL == "C" ]] || exit 2
  printf '%s\n' "$HARD_BLOCKS"
fi
SH
chmod +x "$tmpdir/bin/"*
PATH="$tmpdir/bin:$PATH" HARD_BLOCKS=unblocked "$ROOT/bin/omarchy-restart-wifi" >"$tmpdir/output" 2>&1 ||
  fail "Wi-Fi restart accepts radios without a hard block" "$(cat "$tmpdir/output")"
status=0
PATH="$tmpdir/bin:$PATH" HARD_BLOCKS=$'unblocked\nblocked' "$ROOT/bin/omarchy-restart-wifi" >"$tmpdir/output" 2>&1 || status=$?
(( status == 1 )) && grep -q "still hardware-blocked" "$tmpdir/output" ||
  fail "Wi-Fi restart reports a remaining hardware block" "status=$status: $(cat "$tmpdir/output")"
pass "Wi-Fi restart distinguishes unblocked and hardware-blocked radios"

# CLI tests for `omarchy-network-wifi` and `omarchy-network-ethernet`.
cli_tmp=$(mktemp -d)
trap 'rm -rf "$tmpdir" "$cli_tmp"' EXIT

mkdir -p "$cli_tmp/bin" "$cli_tmp/sys/eth0" "$cli_tmp/sys/eth1"
printf '1\n' >"$cli_tmp/sys/eth0/carrier"
printf '2500\n' >"$cli_tmp/sys/eth0/speed"
printf 'full\n' >"$cli_tmp/sys/eth0/duplex"
printf '0\n' >"$cli_tmp/sys/eth1/carrier"
printf '%s\n' '-1' >"$cli_tmp/sys/eth1/speed"
printf 'unknown\n' >"$cli_tmp/sys/eth1/duplex"

NET_STATE_DIR="$cli_tmp/state"
mkdir -p "$NET_STATE_DIR"
printf 'enabled\n' >"$NET_STATE_DIR/radio"
printf 'connected\n' >"$NET_STATE_DIR/wifi_state"
printf 'Quattro\n' >"$NET_STATE_DIR/wifi_conn"
printf 'auto\n' >"$NET_STATE_DIR/eth0_method"
printf '10.0.0.10/24\n' >"$NET_STATE_DIR/eth0_ip"
printf '10.0.0.1\n' >"$NET_STATE_DIR/eth0_gw"
printf '1.1.1.1\n' >"$NET_STATE_DIR/eth0_dns"
printf 'connected\n' >"$NET_STATE_DIR/eth0_state"
: >"$NET_STATE_DIR/nmcli.log"
: >"$NET_STATE_DIR/nmcli_stdin.log"

cat >"$cli_tmp/bin/nmcli" <<'PY'
#!/usr/bin/python3
import os
import sys

state = os.environ["TEST_STATE_DIR"]
args = sys.argv[1:]

with open(os.path.join(state, "nmcli.log"), "a", encoding="utf-8") as log:
    log.write(" ".join(args) + "\n")

if os.environ.get("TEST_NM_DOWN") == "1":
    sys.stderr.write("Error: NetworkManager is not running.\n")
    raise SystemExit(8)

def read_s(name, default=""):
    try:
        return open(os.path.join(state, name), encoding="utf-8").read().strip()
    except OSError:
        return default

def write_s(name, value):
    with open(os.path.join(state, name), "w", encoding="utf-8") as fh:
        fh.write(value + "\n")

def load_added():
    path = os.path.join(state, "added_wifi.tsv")
    rows = []
    try:
        lines = open(path, encoding="utf-8").read().splitlines()
    except OSError:
        return rows
    for line in lines:
        ssid, uid, km = (line.split("\t") + ["", "", ""])[:3]
        if uid:
            rows.append((ssid, uid, km))
    return rows

def save_added(rows):
    path = os.path.join(state, "added_wifi.tsv")
    with open(path, "w", encoding="utf-8") as fh:
        for ssid, uid, km in rows:
            fh.write(f"{ssid}\t{uid}\t{km}\n")

def added_by_uuid(uid):
    for ssid, row_uid, km in load_added():
        if row_uid == uid:
            return ssid, km
    return None

escape_off = False
stripped = []
i = 0
while i < len(args):
    a = args[i]
    if a in ("-t", "--terse", "--show-secrets"):
        i += 1
    elif a in ("-e", "--escape"):
        if i + 1 < len(args) and args[i + 1] == "no":
            escape_off = True
        i += 2
    elif a in ("-f", "-g", "--get-values", "--wait"):
        i += 2
    else:
        stripped.append(a)
        i += 1

if stripped[:2] == ["radio", "wifi"]:
    if len(stripped) == 2:
        print(read_s("radio", "enabled"))
        raise SystemExit(0)
    if stripped[2] in ("on", "off"):
        write_s("radio", "enabled" if stripped[2] == "on" else "disabled")
        if stripped[2] == "off":
            write_s("wifi_state", "unavailable")
            write_s("wifi_conn", "--")
        else:
            write_s("wifi_state", "disconnected")
        raise SystemExit(0)

if stripped[:2] == ["device", "status"]:
    wifi_state = read_s("wifi_state", "connected")
    wifi_conn = read_s("wifi_conn", "Quattro")
    eth0_state = read_s("eth0_state", "connected")
    eth0_conn = "Wired Office" if eth0_state == "connected" else "--"
    if os.environ.get("TEST_NO_WIFI") != "1":
        if "-g" in args:
            print(f"wlan0:wifi:{wifi_state}")
            if os.environ.get("TEST_DUAL_WIFI") == "1":
                print("wlan1:wifi:connected:LabNet")
        else:
            print(f"wlan0:wifi:{wifi_state}:{wifi_conn}")
            if os.environ.get("TEST_DUAL_WIFI") == "1":
                print("wlan1:wifi:connected:LabNet")
    if os.environ.get("TEST_NO_ETH") != "1":
        if "-g" not in args:
            print(f"eth0:ethernet:{eth0_state}:{eth0_conn}")
            print("eth1:ethernet:disconnected:--")
            print("veth1234:ethernet:unmanaged:--")
    raise SystemExit(0)

if stripped[:2] == ["device", "show"] and len(stripped) >= 3:
    dev = stripped[2]
    if "--get-values" in args or "-g" in args:
        idx = args.index("--get-values") if "--get-values" in args else args.index("-g")
        field = args[idx + 1]
        if field == "GENERAL.CON-UUID":
            print("11111111-1111-1111-1111-111111111111" if dev == "wlan0" else "22222222-2222-2222-2222-222222222222")
            raise SystemExit(0)
        if field == "GENERAL.CONNECTION":
            print(read_s("wifi_conn", "Quattro"))
            raise SystemExit(0)
    def fmt_mac(m):
        return m if escape_off else m.replace(":", r"\:")
    if dev == "wlan0":
        print(f"GENERAL.HWADDR:{fmt_mac('AA:BB:CC:DD:EE:FF')}")
        print("GENERAL.CON-UUID:11111111-1111-1111-1111-111111111111")
        print("IP4.ADDRESS[1]:192.168.1.45/24")
        print("IP4.GATEWAY:192.168.1.1")
        print("IP4.DNS[1]:192.168.1.1")
    elif dev == "wlan1":
        print(f"GENERAL.HWADDR:{fmt_mac('AA:BB:CC:DD:EE:01')}")
        print("GENERAL.CON-UUID:55555555-5555-5555-5555-555555555555")
        print("IP4.ADDRESS[1]:192.168.2.20/24")
        print("IP4.GATEWAY:192.168.2.1")
        print("IP4.DNS[1]:192.168.2.1")
    elif dev == "eth0":
        print(f"GENERAL.HWADDR:{fmt_mac('10:20:30:40:50:60')}")
        print("GENERAL.CON-UUID:22222222-2222-2222-2222-222222222222")
        print(f"IP4.ADDRESS[1]:{read_s('eth0_ip', '10.0.0.10/24')}")
        print(f"IP4.GATEWAY:{read_s('eth0_gw', '10.0.0.1')}")
        for n, dns in enumerate(read_s("eth0_dns", "1.1.1.1").split(), 1):
            print(f"IP4.DNS[{n}]:{dns}")
        print("WIRED-PROPERTIES.CARRIER:on")
    elif dev == "eth1":
        print(f"GENERAL.HWADDR:{fmt_mac('10:20:30:40:50:61')}")
        print("GENERAL.CON-UUID:--")
        print("WIRED-PROPERTIES.CARRIER:off")
    raise SystemExit(0)

if stripped[:3] in (["device", "wifi", "list"], ["dev", "wifi", "list"]):
    if "-f" in args:
        fields = args[args.index("-f") + 1]
    elif "-g" in args:
        fields = args[args.index("-g") + 1]
    else:
        fields = ""
    ifname = args[args.index("ifname") + 1] if "ifname" in args else "wlan0"
    if fields == "IN-USE,SIGNAL":
        print("*:74" if ifname == "wlan0" else "*:61")
        print(" :90")
    elif fields == "FREQ,SSID":
        if ifname == "wlan1":
            print("2437 MHz:LabNet")
        else:
            print("5200 MHz:Quattro")
            print("6135 MHz:Quattro")
    elif fields == "SSID,SECURITY,FREQ":
        print("Quattro:WPA2 WPA3:6135 MHz")
        print("Quattro:WPA2 WPA3:5200 MHz")
        print(r"Cafe\:2\\4:WPA2:2437 MHz")
        print("OpenNet:--:2412 MHz")
        print("SixOnly:WPA3:6455 MHz")
        print("MixedPin:WPA3:6135 MHz")
        print("MixedPin:WPA2:5200 MHz")
        print("-dash-net:WPA2:5180 MHz")
    else:
        print("*:Quattro:74:WPA2 WPA3:6135 MHz")
        print(" :Quattro:95:WPA2 WPA3:5200 MHz")
        print(r" :Cafe\:2\\4:65:WPA2:2437 MHz")
        print(" :OpenNet:80:--:2412 MHz")
        print(" :SixOnly:55:WPA3:6455 MHz")
        print(" :-dash-net:40:WPA2:5180 MHz")
    raise SystemExit(0)

if stripped[:2] == ["device", "disconnect"] and len(stripped) >= 3:
    if stripped[2] == "wlan0":
        write_s("wifi_state", "disconnected")
        write_s("wifi_conn", "--")
    elif stripped[2] == "eth0":
        write_s("eth0_state", "disconnected")
    raise SystemExit(0)

if stripped[:2] == ["device", "connect"] and len(stripped) >= 3:
    if stripped[2] == "eth0":
        write_s("eth0_state", "connected")
    raise SystemExit(0)

if stripped[:3] == ["device", "wifi", "connect"]:
    write_s("wifi_state", "connected")
    write_s("wifi_conn", stripped[3])
    raise SystemExit(0)

if stripped[:2] == ["connection", "show"]:
    if "--get-values" in args or "-g" in args:
        idx = args.index("--get-values") if "--get-values" in args else args.index("-g")
        field = args[idx + 1]
        uid = stripped[-1]
        if field == "802-11-wireless.ssid,connection.interface-name":
            mapping = {
                "11111111-1111-1111-1111-111111111111": ("Quattro", "wlan0"),
                "33333333-3333-3333-3333-333333333333": ("Cafe:2\\4", ""),
                "66666666-6666-6666-6666-666666666666": ("SixOnly", ""),
                "77777777-7777-7777-7777-777777777777": ("MixedPin", ""),
                "88888888-8888-8888-8888-888888888888": ("Quattro", "wlan1"),
                "99999999-9999-9999-9999-999999999999": ("Office-5G", ""),
                "aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa": ("SixOnly", "wlan1"),
                "bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb": ("SixOnly", "wlan1"),
            }
            added = added_by_uuid(uid)
            if added is not None:
                print(added[0])
                print("")
                raise SystemExit(0)
            ssid_val, iface_val = mapping.get(uid, ("", ""))
            print(ssid_val)
            print(iface_val)
            raise SystemExit(0)
        if field == "802-11-wireless-security.key-mgmt,802-11-wireless.band":
            print("wpa-psk")
            print("a" if uid == "77777777-7777-7777-7777-777777777777" else "")
            raise SystemExit(0)
        if field == "802-11-wireless.ssid,802-11-wireless-security.key-mgmt,connection.interface-name":
            if os.environ.get("TEST_FAIL_IWD_LOOKUP") == "1":
                sys.stderr.write("Error: profile lookup failed\n")
                raise SystemExit(1)
            added = added_by_uuid(uid)
            if added is not None:
                print(added[0])
                print(added[1])
                print("")
                raise SystemExit(0)
            detail = {
                "11111111-1111-1111-1111-111111111111": ("Quattro", "wpa-psk", "wlan0"),
                "33333333-3333-3333-3333-333333333333": ("Cafe:2\\4", "wpa-psk", ""),
                "66666666-6666-6666-6666-666666666666": ("SixOnly", "wpa-psk", ""),
                "77777777-7777-7777-7777-777777777777": ("MixedPin", "wpa-psk", ""),
                "88888888-8888-8888-8888-888888888888": ("Quattro", "wpa-psk", "wlan1"),
                "99999999-9999-9999-9999-999999999999": ("Office-5G", "wpa-psk", ""),
                "aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa": ("SixOnly", "wpa-psk", "wlan1"),
                "bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb": ("SixOnly", "wpa-eap", "wlan1"),
            }
            if uid not in detail:
                sys.stderr.write("Error: unknown profile\n")
                raise SystemExit(1)
            for value in detail[uid]:
                print(value)
            raise SystemExit(0)
        if field == "802-11-wireless-security.key-mgmt":
            if uid == "bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb":
                print("wpa-eap")
                raise SystemExit(0)
            added = added_by_uuid(uid)
            if added is not None:
                print(added[1])
                raise SystemExit(0)
            print("wpa-psk")
            raise SystemExit(0)
        if field == "802-11-wireless.band":
            if uid == "55555555-5555-5555-5555-555555555555":
                print("bg")
            else:
                print(read_s("band_pin", ""))
            raise SystemExit(0)
        if field == "ipv4.method,connection.interface-name":
            if uid == "22222222-2222-2222-2222-222222222222":
                print(read_s("eth0_method", "auto"))
                print("eth0")
            else:
                print("auto")
                print("")
            raise SystemExit(0)
        if "802-11-wireless-security.psk" in field:
            print("wpa-psk")
            print("super-secret-pass")
            print("")
            raise SystemExit(0)
    if os.environ.get("TEST_SOLE_WIFI") != "1":
        print("Quattro:11111111-1111-1111-1111-111111111111:802-11-wireless:wlan0:yes")
        print(r"Cafe\:2\\4:33333333-3333-3333-3333-333333333333:802-11-wireless:--:yes")
    if os.environ.get("TEST_SAVED_SIXONLY") == "1":
        print("SixOnly:66666666-6666-6666-6666-666666666666:802-11-wireless:--:yes")
    if os.environ.get("TEST_SAVED_MIXEDPIN") == "1":
        print("MixedPin:77777777-7777-7777-7777-777777777777:802-11-wireless:--:yes")
    if os.environ.get("TEST_DUAL_WIFI") == "1":
        print("Quattro-wlan1:88888888-8888-8888-8888-888888888888:802-11-wireless:--:yes")
    if os.environ.get("TEST_OFFICE_CONFLICT") == "1":
        print("Office:99999999-9999-9999-9999-999999999999:802-11-wireless:--:yes")
    if os.environ.get("TEST_SHARED_IWD_PSK") == "1":
        print("SixOnly:aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:802-11-wireless:wlan1:yes")
    if os.environ.get("TEST_SHARED_IWD_EAP") == "1":
        print("SixOnly:bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb:802-11-wireless:wlan1:no")
    for added_ssid, added_uid, _added_km in load_added():
        print(f"{added_ssid}:{added_uid}:802-11-wireless:--:no")
    print("Wired Office:22222222-2222-2222-2222-222222222222:802-3-ethernet:eth0:yes")
    print("Quattro:44444444-4444-4444-4444-444444444444:802-3-ethernet:--:no")
    raise SystemExit(0)

if stripped[:2] == ["connection", "edit"]:
    if os.environ.get("TEST_FAIL_SECRET") == "1":
        sys.stderr.write("Error: secret setup failed\n")
        raise SystemExit(1)
    data = sys.stdin.read()
    with open(os.path.join(state, "nmcli_stdin.log"), "a", encoding="utf-8") as fh:
        fh.write(data)
    # Real nmcli asks for interactive confirmation ("Do you still want to save?
    # (yes/no) [yes]") when saving after `set connection.autoconnect yes`, so a
    # non-interactive script ending in `save\nquit` fails with exit 1.
    lines = [ln.strip() for ln in data.splitlines() if ln.strip()]
    if "set connection.autoconnect yes" in lines and "save" in lines:
        save_idx = lines.index("save")
        answer = lines[save_idx + 1] if save_idx + 1 < len(lines) else ""
        if answer.lower() not in ("yes", "y"):
            sys.stderr.write("Saving the connection with 'autoconnect=yes' requires confirmation\n")
            raise SystemExit(1)
    raise SystemExit(0)

if stripped[:2] == ["connection", "add"]:
    if os.environ.get("TEST_FAIL_ADD") == "1":
        sys.stderr.write("Error: connection add failed\n")
        raise SystemExit(1)

    def flag(name):
        if name in args:
            idx = args.index(name)
            if idx + 1 < len(args):
                return args[idx + 1]
        return ""

    added_uuid = flag("connection.uuid")
    if added_uuid:
        save_added(load_added() + [(flag("ssid"), added_uuid, flag("wifi-sec.key-mgmt"))])
    raise SystemExit(0)

if stripped[:2] == ["connection", "modify"]:
    if "ipv4.method" in args:
        write_s("eth0_method", args[args.index("ipv4.method") + 1])
    if "ipv4.addresses" in args:
        addr = args[args.index("ipv4.addresses") + 1]
        if addr:
            write_s("eth0_ip", addr)
    if "ipv4.gateway" in args:
        gw = args[args.index("ipv4.gateway") + 1]
        if gw:
            write_s("eth0_gw", gw)
    if "ipv4.dns" in args:
        write_s("eth0_dns", args[args.index("ipv4.dns") + 1])
    if "802-11-wireless.band" in args:
        write_s("band_pin", args[args.index("802-11-wireless.band") + 1])
    raise SystemExit(0)

if stripped[:2] == ["connection", "up"]:
    if os.environ.get("TEST_SLEEP_UP"):
        import time
        time.sleep(float(os.environ["TEST_SLEEP_UP"]))
    ifname = args[args.index("ifname") + 1] if "ifname" in args else ""
    # A failed attempt leaves iwd in autoconnect_quick. iwd 3.12 reports that
    # as Station State "disconnected", and the next activation gets no
    # authentication result until Station.Disconnect clears it.
    # Stick only when this activation is on iwd and the known-network file will
    # not be kept by another saved profile. wpa_supplicant does not get stuck,
    # and a shared iwd network is not removed.
    backend_iwd = (
        os.environ.get("TEST_WIFI_BACKEND", "iwd") == "iwd"
        and os.environ.get("TEST_IWD_OWNED", "1") != "0"
    )
    if (
        os.environ.get("TEST_IWD_STICKY") == "1"
        and os.environ.get("TEST_FAIL_UP") == "1"
        and backend_iwd
        and os.environ.get("TEST_SHARED_IWD_PSK") != "1"
    ):
        write_s("iwd_stuck", "1")
        write_s("iwd_stuck_iface", ifname)
    if os.environ.get("TEST_FAIL_UP") == "1":
        sys.stderr.write("Error: Connection activation failed: Secrets were required\n")
        raise SystemExit(4)
    if (
        os.environ.get("TEST_IWD_STICKY") == "1"
        and read_s("iwd_stuck") == "1"
        and read_s("iwd_released") != "1"
        and ifname == read_s("iwd_stuck_iface")
    ):
        sys.stderr.write("Error: Connection activation failed: iwd stuck in autoconnect_quick\n")
        raise SystemExit(4)
    raise SystemExit(0)

if stripped[:2] == ["connection", "down"]:
    raise SystemExit(0)

if stripped[:2] == ["connection", "delete"]:
    if len(stripped) >= 4 and stripped[2] == "uuid":
        deleted = stripped[3]
        save_added([row for row in load_added() if row[1] != deleted])
    raise SystemExit(0)

raise SystemExit(0)
PY

cat >"$cli_tmp/bin/iw" <<'SH'
#!/bin/bash
if [[ $1 == "dev" && $3 == "link" ]]; then
  if [[ $2 == "wlan1" ]]; then
    cat <<'EOF'
Connected to aa:bb:cc:dd:ee:01 (on wlan1)
	SSID: LabNet
	freq: 2437
	signal: -62 dBm
	tx bitrate: 144.4 MBit/s
EOF
  else
    cat <<'EOF'
Connected to aa:bb:cc:dd:ee:ff (on wlan0)
	SSID: Caf\xc3\xa9
	freq: 6135
	signal: -46 dBm
	tx bitrate: 1441.3 MBit/s
EOF
  fi
fi
SH

cat >"$cli_tmp/bin/ip" <<'SH'
#!/bin/bash
if [[ $1 == "-j" && $2 == "route" && $3 == "get" ]]; then
  printf '[{"dst":"1.1.1.1","gateway":"10.0.0.1","dev":"eth0"}]\n'
fi
SH

# Records iwd calls. Paths are not interface names: /3/9 is wlan0 (the
# attempt), /0/2 is wlan1 (another adapter, mid-join), /0/3 is already
# connected. iwd 3.12 reports autoconnect_quick on wlan0 as "disconnected"
# unless TEST_IWD_WLAN0_STATE overrides it. Disconnect on wlan0 clears the
# sticky flag the nmcli stub uses for the next passphrase. Lines are also
# copied into nmcli.log so a test can check they happen around the delete.
cat >"$cli_tmp/bin/busctl" <<'PY'
#!/usr/bin/python3
import os
import sys

state = os.environ["TEST_STATE_DIR"]
args = sys.argv[1:]
line = " ".join(args)
with open(os.path.join(state, "busctl.log"), "a", encoding="utf-8") as log:
    log.write(line + "\n")
with open(os.path.join(state, "nmcli.log"), "a", encoding="utf-8") as log:
    log.write("busctl " + line + "\n")

# path -> (interface, D-Bus State). wlan0's disconnected is autoconnect_quick.
STATIONS = {
    "/net/connman/iwd/3/9": ("wlan0", "disconnected"),
    "/net/connman/iwd/0/2": ("wlan1", "connecting"),
    "/net/connman/iwd/0/3": ("wlan2", "connected"),
}
WLAN0 = "/net/connman/iwd/3/9"

def write_s(name, value):
    with open(os.path.join(state, name), "w", encoding="utf-8") as fh:
        fh.write(value + "\n")

def iwd_name_owned():
    return os.environ.get("TEST_IWD_OWNED", "1") != "0"

def message_to_iwd():
    if args[:1] == ["tree"] and "net.connman.iwd" in args:
        return True
    if args[:1] in (["call"], ["get-property"]) and len(args) > 1 and args[1] == "net.connman.iwd":
        return True
    return False

# A message addressed to net.connman.iwd starts iwd.service when the name is
# not owned (SystemdService= in net.connman.iwd.service). Record that and fail.
if message_to_iwd() and not iwd_name_owned():
    write_s("iwd_activated", "1")
    sys.stderr.write("iwd service activated by D-Bus\n")
    raise SystemExit(1)

if args[:1] == ["call"] and len(args) >= 5 and args[4] == "NameHasOwner":
    name = args[6] if len(args) > 6 else ""
    if name == "net.connman.iwd":
        owned = iwd_name_owned()
    elif name == "fi.w1.wpa_supplicant1":
        owned = os.environ.get("TEST_WIFI_BACKEND") == "wpa_supplicant"
    else:
        owned = False
    print("b true" if owned else "b false")
    raise SystemExit(0)

if args[:1] == ["call"] and len(args) >= 5 and args[4] == "GetInterface":
    iface = args[6] if len(args) > 6 else ""
    if os.environ.get("TEST_WIFI_BACKEND") == "wpa_supplicant" and iface == "wlan0":
        print('o "/fi/w1/wpa_supplicant1/Interfaces/0"')
        raise SystemExit(0)
    raise SystemExit(1)

if args[:1] == ["call"] and len(args) >= 5 and args[4] == "Forget":
    write_s("iwd_released", "1")
    raise SystemExit(0)

if args[:1] == ["tree"]:
    print("/net/connman/iwd")
    print("/net/connman/iwd/0")
    print("/net/connman/iwd/0/2")
    print("/net/connman/iwd/0/3")
    print("/net/connman/iwd/3")
    print("/net/connman/iwd/3/9")
    print("/net/connman/iwd/0/2/5369784f6e6c79_psk")
    print("/net/connman/iwd/5369784f6e6c79_psk")
    raise SystemExit(0)

if args[:1] == ["get-property"] and len(args) >= 5:
    path, interface, prop = args[2], args[3], args[4]
    station = STATIONS.get(path)
    if prop == "Name" and interface == "net.connman.iwd.Device" and station:
        print(f's "{station[0]}"')
        raise SystemExit(0)
    if prop == "State" and interface == "net.connman.iwd.Station" and station:
        reported = station[1]
        if path == WLAN0 and os.environ.get("TEST_IWD_WLAN0_STATE"):
            reported = os.environ["TEST_IWD_WLAN0_STATE"]
        print(f's "{reported}"')
        raise SystemExit(0)
    raise SystemExit(1)

if args[:1] == ["call"] and len(args) >= 5 and args[4] == "Disconnect" and args[2] == WLAN0:
    write_s("iwd_released", "1")
    write_s("iwd_autoconnect_off", "1")

raise SystemExit(0)
PY

chmod +x "$cli_tmp/bin/nmcli" "$cli_tmp/bin/iw" "$cli_tmp/bin/ip" "$cli_tmp/bin/busctl"

wifi_cli() {
  PATH="$cli_tmp/bin:$PATH" TEST_STATE_DIR="$NET_STATE_DIR" "$ROOT/bin/omarchy-network-wifi" "$@"
}

eth_cli() {
  PATH="$cli_tmp/bin:$PATH" TEST_STATE_DIR="$NET_STATE_DIR" OMARCHY_NET_CLASS_PATH="$cli_tmp/sys" \
    "$ROOT/bin/omarchy-network-ethernet" "$@"
}

# 1. Wi-Fi status (unescaped MAC, decoded UTF-8 SSID, UUID, band, IPv4)
out=$(wifi_cli status --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["radio"] == "on" and d["connected"] is True and d["device"] == "wlan0", d
assert d["ssid"] == "Café" and d["uuid"] == "11111111-1111-1111-1111-111111111111", d
assert d["mac"] == "AA:BB:CC:DD:EE:FF", d
assert d["signal"] == 74 and d["signal_dbm"] == -46 and d["band"] == "6", d
assert d["ip"] == "192.168.1.45" and d["prefix"] == 24 and d["gateway"] == "192.168.1.1", d
PY
pass "wifi CLI status --json reports unescaped MAC, decoded UTF-8 SSID, UUID, band, and IPv4"

# 2. Multi-adapter Wi-Fi status reads band details from the requested interface
out=$(TEST_DUAL_WIFI=1 wifi_cli status wlan1 --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["device"] == "wlan1" and d["ssid"] == "LabNet", d
assert d["band"] == "2.4" and d["band_selected"] == "2.4" and d["band_available"] == ["2.4"], d
assert d["mac"] == "AA:BB:CC:DD:EE:01", d
PY
pass "wifi CLI status <interface> reads band info from the requested adapter"

# 3. NetworkManager read failure exits non-zero instead of returning empty state
status=0
TEST_NM_DOWN=1 wifi_cli status --json >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "wifi status should fail when NetworkManager is down" "got $status"
status=0
TEST_NM_DOWN=1 eth_cli status --json >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "ethernet status should fail when NetworkManager is down" "got $status"
pass "wifi and ethernet CLIs surface NetworkManager read failures"

# 4. Wi-Fi list deduplication, colon/backslash unescaping, sorting, scan, --known
out=$(wifi_cli list --json)
python3 - "$out" <<'PY'
import json, sys
rows = json.loads(sys.argv[1])
assert [r["ssid"] for r in rows[:3]] == ["Quattro", "Cafe:2\\4", "OpenNet"], rows
assert rows[0]["connected"] is True and rows[0]["signal"] == 95 and rows[0]["bands"] == ["5", "6"], rows[0]
assert rows[1]["known"] is True and rows[2]["security"] == "open", rows
PY
wifi_cli scan --json >/dev/null
grep -q -- "--rescan yes" "$NET_STATE_DIR/nmcli.log" || fail "wifi scan triggers a rescan"
out=$(wifi_cli list --known --json)
python3 - "$out" <<'PY'
import json, sys
assert {p["ssid"] for p in json.loads(sys.argv[1])} == {"Quattro", "Cafe:2\\4"}
PY
pass "wifi CLI list/scan deduplicates bands, unescapes SSIDs, and lists known profiles"

# 5. Wi-Fi PSK connect: secret stays off argv, WPA3 selects sae, upgrades saved wpa-psk -> sae
: >"$NET_STATE_DIR/nmcli.log"
: >"$NET_STATE_DIR/nmcli_stdin.log"
printf 'top-secret-psk\n' | wifi_cli connect SixOnly --password-stdin --json >/dev/null
grep -q "top-secret-psk" "$NET_STATE_DIR/nmcli.log" && fail "wifi PSK secret leaked into nmcli argv"
grep -q "connection.autoconnect no" "$NET_STATE_DIR/nmcli.log" || fail "new PSK profile must disable autoconnect until secret is saved"
grep -q "wifi-sec.key-mgmt sae" "$NET_STATE_DIR/nmcli.log" || fail "WPA3-only SSID should use sae"
grep -q "set wifi-sec.psk top-secret-psk" "$NET_STATE_DIR/nmcli_stdin.log" || fail "PSK written via stdin"
grep -q "set connection.autoconnect yes" "$NET_STATE_DIR/nmcli_stdin.log" && fail "autoconnect must not be set inside nmcli connection edit (triggers interactive save prompt)"
grep -q "connection modify uuid .* connection.autoconnect yes" "$NET_STATE_DIR/nmcli.log" || fail "autoconnect must be enabled via connection modify after connection up"

: >"$NET_STATE_DIR/nmcli.log"
status=0
printf 'short\n' | wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "PSK shorter than 8 chars should fail with exit 2" "got $status"
grep -q "connection add" "$NET_STATE_DIR/nmcli.log" && fail "invalid PSK must fail before adding a profile"

: >"$NET_STATE_DIR/nmcli.log"
TEST_DUAL_WIFI=1 wifi_cli connect Quattro --interface wlan1 --json >/dev/null
grep -q "connection up uuid 88888888-8888-8888-8888-888888888888 ifname wlan1" "$NET_STATE_DIR/nmcli.log" ||
  fail "connect --interface wlan1 must select wlan1's compatible profile, not wlan0's" "$(cat "$NET_STATE_DIR/nmcli.log")"

: >"$NET_STATE_DIR/nmcli.log"
printf 'upgraded-psk\n' | TEST_SAVED_SIXONLY=1 wifi_cli connect SixOnly --password-stdin --json >/dev/null
grep -q "connection modify uuid 66666666-6666-6666-6666-666666666666 wifi-sec.key-mgmt sae" "$NET_STATE_DIR/nmcli.log" ||
  fail "saved WPA2 profile should upgrade key-mgmt to sae for WPA3-only AP" "$(cat "$NET_STATE_DIR/nmcli.log")"

: >"$NET_STATE_DIR/nmcli.log"
printf 'pinned-psk\n' | TEST_SAVED_MIXEDPIN=1 wifi_cli connect MixedPin --password-stdin --json >/dev/null
grep -q "wifi-sec.key-mgmt sae" "$NET_STATE_DIR/nmcli.log" &&
  fail "5 GHz-pinned WPA2 profile must not switch to sae due to 6 GHz WPA3 AP" "$(cat "$NET_STATE_DIR/nmcli.log")"

: >"$NET_STATE_DIR/nmcli.log"
status=0
printf 'wrong-psk-value\n' | TEST_SAVED_SIXONLY=1 TEST_FAIL_UP=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed saved-profile PSK update should exit 1" "got $status"
grep -q "connection modify uuid 66666666-6666-6666-6666-666666666666 wifi-sec.key-mgmt wpa-psk" "$NET_STATE_DIR/nmcli.log" ||
  fail "failed saved-profile security change should roll back key-mgmt" "$(cat "$NET_STATE_DIR/nmcli.log")"
pass "wifi CLI connect keeps PSK off argv, respects pinned band security, and rolls back failed upgrades"

# A wrong passphrase deletes the new profile while iwd is in autoconnect_quick.
# iwd 3.12 reports that State as "disconnected". Forget drops that network so
# the correct passphrase can connect. Disconnect is station-wide and disables
# autoconnect, so it is used only when this adapter has nothing else to join.
# wlan1 stays connecting and wlan2 stays connected. The profile just created
# is still saved until the delete, so it must not count as another user.
reset_iwd_case() {
  : >"$NET_STATE_DIR/nmcli.log"
  : >"$NET_STATE_DIR/busctl.log"
  rm -f "$NET_STATE_DIR/added_wifi.tsv" "$NET_STATE_DIR/iwd_stuck" \
    "$NET_STATE_DIR/iwd_stuck_iface" "$NET_STATE_DIR/iwd_released" \
    "$NET_STATE_DIR/iwd_activated" "$NET_STATE_DIR/iwd_autoconnect_off"
}

# $1 is forget (Forget, no Disconnect), release (Forget and Disconnect this
# adapter only), or keep (neither).
assert_iwd_cleanup() {
  python3 - "$NET_STATE_DIR/nmcli.log" "$1" <<'PY' || fail "iwd cleanup did not match the adapter and network checks"
import sys
lines = open(sys.argv[1], encoding="utf-8").read().splitlines()
mode = sys.argv[2]
wlan0 = "busctl call net.connman.iwd /net/connman/iwd/3/9 net.connman.iwd.Station Disconnect"
wlan1 = "busctl call net.connman.iwd /net/connman/iwd/0/2 net.connman.iwd.Station Disconnect"
wlan2 = "busctl call net.connman.iwd /net/connman/iwd/0/3 net.connman.iwd.Station Disconnect"
forget_line = "busctl call net.connman.iwd /net/connman/iwd/5369784f6e6c79_psk net.connman.iwd.KnownNetwork Forget"

def first(pred):
    for i, line in enumerate(lines):
        if pred(line):
            return i
    return None

forget = first(lambda line: line == forget_line)
delete = first(lambda line: line.startswith("connection delete uuid "))
disconnect = first(lambda line: line == wlan0)
other = first(lambda line: line in (wlan1, wlan2))
ups = [i for i, line in enumerate(lines) if line.startswith("connection up uuid ")]
assert delete is not None, lines
assert other is None, lines
if mode == "keep":
    assert forget is None, lines
    assert disconnect is None, lines
elif mode == "forget":
    assert forget is not None, lines
    assert disconnect is None, lines
    assert forget < delete, (forget, delete, lines)
elif mode == "release":
    assert forget is not None and disconnect is not None, lines
    assert forget < delete < disconnect, (forget, delete, disconnect, lines)
else:
    raise SystemExit(f"bad mode {mode}")
if len(ups) >= 2:
    assert delete < ups[1], (delete, ups, lines)
PY
}

assert_no_iwd_bus() {
  python3 - "$NET_STATE_DIR/busctl.log" <<'PY' || fail "cleanup sent a message to iwd"
import sys
for line in open(sys.argv[1], encoding="utf-8"):
    parts = line.split()
    if not parts:
        continue
    if parts[0] in ("call", "get-property") and len(parts) > 1 and parts[1] == "net.connman.iwd":
        raise SystemExit(1)
    if parts[0] == "tree" and "net.connman.iwd" in parts:
        raise SystemExit(1)
PY
  if [[ -f $NET_STATE_DIR/iwd_activated ]]; then
    fail "a D-Bus call started iwd"
  fi
}

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_FAIL_UP=1 TEST_IWD_STICKY=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed new PSK connect should exit 1" "got $status"
status=0
printf 'right-psk-value\n' | TEST_IWD_STICKY=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 0 )) || fail "correct passphrase should connect after Forget drops the stuck iwd network" "got $status"
assert_iwd_cleanup forget
pass "wrong passphrase then the correct one connects after Forget, without disabling autoconnect"

reset_iwd_case
printf 'disconnected\n' >"$NET_STATE_DIR/wifi_state"
printf '%s\n' '--' >"$NET_STATE_DIR/wifi_conn"
status=0
printf 'wrong-psk-value\n' | TEST_SOLE_WIFI=1 TEST_FAIL_UP=1 TEST_IWD_STICKY=1 TEST_IWD_WLAN0_STATE=connecting \
  wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed connect while the station is still connecting should exit 1" "got $status"
status=0
printf 'right-psk-value\n' | TEST_SOLE_WIFI=1 TEST_IWD_STICKY=1 TEST_IWD_WLAN0_STATE=connecting \
  wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 0 )) || fail "correct passphrase should connect after the sole adapter is released" "got $status"
assert_iwd_cleanup release
printf 'connected\n' >"$NET_STATE_DIR/wifi_state"
printf 'Quattro\n' >"$NET_STATE_DIR/wifi_conn"
pass "a station still connecting on the failed adapter is released and other adapters are not"

reset_iwd_case
printf 'connecting\n' >"$NET_STATE_DIR/wifi_state"
printf 'Quattro\n' >"$NET_STATE_DIR/wifi_conn"
status=0
printf 'wrong-psk-value\n' | TEST_SOLE_WIFI=1 TEST_FAIL_UP=1 TEST_IWD_STICKY=1 \
  wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed connect during a fallback should exit 1" "got $status"
status=0
printf 'right-psk-value\n' | TEST_SOLE_WIFI=1 TEST_IWD_STICKY=1 \
  wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 0 )) || fail "correct passphrase should connect while a fallback is left to autoconnect" "got $status"
assert_iwd_cleanup forget
[[ -f $NET_STATE_DIR/iwd_autoconnect_off ]] && fail "Disconnect disabled autoconnect during a fallback"
printf 'connected\n' >"$NET_STATE_DIR/wifi_state"
printf 'Quattro\n' >"$NET_STATE_DIR/wifi_conn"
pass "Station.Disconnect is skipped while NetworkManager falls back to another network"

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_FAIL_UP=1 TEST_IWD_STICKY=1 TEST_SHARED_IWD_PSK=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed connect beside a shared iwd network should exit 1" "got $status"
grep -q "connection up uuid aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa" "$NET_STATE_DIR/nmcli.log" &&
  fail "the other adapter's saved profile must not be reused for this attempt"
grep -q "connection add" "$NET_STATE_DIR/nmcli.log" || fail "a new profile is still created when the saved one is bound to another adapter"
status=0
printf 'right-psk-value\n' | TEST_IWD_STICKY=1 TEST_SHARED_IWD_PSK=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 0 )) || fail "correct passphrase should connect without forgetting an iwd network another profile uses" "got $status"
assert_iwd_cleanup keep
pass "a failed attempt does not forget an iwd network another saved profile still uses"

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_FAIL_UP=1 TEST_SHARED_IWD_EAP=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed PSK connect beside an enterprise profile should exit 1" "got $status"
assert_iwd_cleanup forget
pass "a same-SSID enterprise profile does not keep the psk iwd network"

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_FAIL_UP=1 TEST_FAIL_IWD_LOOKUP=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed connect should still exit 1 when the profile lookup fails" "got $status"
assert_iwd_cleanup keep
pass "a failed profile lookup skips Forget and Disconnect"

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_FAIL_UP=1 TEST_IWD_STICKY=1 TEST_WIFI_BACKEND=wpa_supplicant TEST_IWD_OWNED=1 \
  wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed connect on wpa_supplicant should exit 1" "got $status"
status=0
printf 'right-psk-value\n' | TEST_IWD_STICKY=1 TEST_WIFI_BACKEND=wpa_supplicant TEST_IWD_OWNED=1 \
  wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 0 )) || fail "correct passphrase on wpa_supplicant should connect without iwd" "got $status"
grep -q "connection delete uuid" "$NET_STATE_DIR/nmcli.log" || fail "wpa_supplicant failure should still delete the new profile"
assert_no_iwd_bus
pass "wpa_supplicant cleanup does not talk to a running iwd"

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_FAIL_UP=1 TEST_IWD_OWNED=0 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed connect with iwd stopped should exit 1" "got $status"
grep -q "connection delete uuid" "$NET_STATE_DIR/nmcli.log" || fail "a stopped iwd should still delete the new profile"
assert_no_iwd_bus
pass "cleanup does not activate iwd over D-Bus when nothing owns the name"

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_FAIL_ADD=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "profile creation failure should exit 1" "got $status"
grep -q "connection delete uuid" "$NET_STATE_DIR/nmcli.log" && fail "a failed connection add must not reach cleanup"
assert_no_iwd_bus
pass "PSK profile creation failure does not reach iwd cleanup"

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_FAIL_SECRET=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "secret setup failure should exit 1" "got $status"
grep -q "connection delete uuid" "$NET_STATE_DIR/nmcli.log" || fail "a profile with no secret should be deleted"
grep -q "connection up uuid" "$NET_STATE_DIR/nmcli.log" && fail "secret setup failure must not start activation"
assert_no_iwd_bus
pass "PSK secret setup failure deletes the profile and does not reach iwd cleanup"

reset_iwd_case
status=0
printf 'wrong-psk-value\n' | TEST_SAVED_SIXONLY=1 TEST_FAIL_SECRET=1 wifi_cli connect SixOnly --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "saved-profile secret setup failure should exit 1" "got $status"
grep -q "connection modify uuid 66666666-6666-6666-6666-666666666666 wifi-sec.key-mgmt wpa-psk" "$NET_STATE_DIR/nmcli.log" ||
  fail "secret setup failure should restore key-mgmt without cleanup" "$(cat "$NET_STATE_DIR/nmcli.log")"
grep -q "connection delete uuid" "$NET_STATE_DIR/nmcli.log" && fail "secret setup failure must not delete a reused profile"
assert_no_iwd_bus
pass "PSK secret setup failure on a reused profile restores key-mgmt without iwd cleanup"

: >"$NET_STATE_DIR/nmcli.log"
printf 'dash-secret\n' | wifi_cli connect --password-stdin -- -dash-net >/dev/null
grep -q "ssid -dash-net" "$NET_STATE_DIR/nmcli.log" || fail "wifi connect handles leading-dash SSID after --"
pass "wifi CLI connect supports SSIDs starting with a dash after --"

# 6. Wi-Fi enterprise connect: succeeds without interactive edit save prompt, rolls back on failure
: >"$NET_STATE_DIR/nmcli.log"
: >"$NET_STATE_DIR/nmcli_stdin.log"
printf 'corp-secret\n' | wifi_cli connect CorpWiFi --identity alice --password-stdin --json >/dev/null
grep -q "corp-secret" "$NET_STATE_DIR/nmcli.log" && fail "enterprise secret leaked into nmcli argv"
grep -q "set 802-1x.password corp-secret" "$NET_STATE_DIR/nmcli_stdin.log" || fail "enterprise secret written via stdin"
grep -q "set connection.autoconnect yes" "$NET_STATE_DIR/nmcli_stdin.log" && fail "enterprise autoconnect must not be set inside nmcli connection edit"
grep -q "connection modify uuid .* connection.autoconnect yes" "$NET_STATE_DIR/nmcli.log" || fail "enterprise autoconnect must be enabled via connection modify after connection up"

: >"$NET_STATE_DIR/nmcli.log"
: >"$NET_STATE_DIR/nmcli_stdin.log"
status=0
printf 'corp-secret\n' | TEST_FAIL_UP=1 wifi_cli connect CorpWiFi --identity alice --password-stdin >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "enterprise connect failure should exit 1" "got $status"
grep -q "corp-secret" "$NET_STATE_DIR/nmcli.log" && fail "enterprise secret leaked into nmcli argv"
grep -q "set 802-1x.password corp-secret" "$NET_STATE_DIR/nmcli_stdin.log" || fail "enterprise secret written via stdin"
grep -q "connection modify uuid .* connection.autoconnect yes" "$NET_STATE_DIR/nmcli.log" && fail "failed enterprise profile must not enable autoconnect"
grep -q "connection delete uuid" "$NET_STATE_DIR/nmcli.log" || fail "failed enterprise profile should be rolled back"

: >"$NET_STATE_DIR/nmcli.log"
PATH="$cli_tmp/bin:$PATH" TEST_STATE_DIR="$NET_STATE_DIR" TEST_SLEEP_UP=10 \
  "$ROOT/bin/omarchy-network-wifi" connect SixOnly --password-stdin <<<"top-secret-psk" >/dev/null 2>&1 &
wifi_pid=$!
for _ in $(seq 1 40); do
  grep -q "connection up uuid" "$NET_STATE_DIR/nmcli.log" && break
  sleep 0.05
done
kill -TERM "$wifi_pid" 2>/dev/null || true
wait "$wifi_pid" 2>/dev/null || true
grep -q "connection down uuid" "$NET_STATE_DIR/nmcli.log" || fail "SIGTERM must cancel in-progress NM activation" "$(cat "$NET_STATE_DIR/nmcli.log")"
grep -q "connection delete uuid" "$NET_STATE_DIR/nmcli.log" || fail "SIGTERM must delete newly created profile" "$(cat "$NET_STATE_DIR/nmcli.log")"
pass "wifi CLI enterprise connect and SIGTERM cancellation cancel activation and roll back profiles"

# 7. Disconnect stops in-progress connecting attempts on both Wi-Fi and Ethernet
printf 'connecting (need authentication)\n' >"$NET_STATE_DIR/wifi_state"
: >"$NET_STATE_DIR/nmcli.log"
wifi_cli disconnect wlan0 --json >/dev/null
grep -q "device disconnect wlan0" "$NET_STATE_DIR/nmcli.log" || fail "wifi disconnect should stop in-progress connection attempts"
printf 'connected\n' >"$NET_STATE_DIR/wifi_state"

printf 'connecting (getting IP configuration)\n' >"$NET_STATE_DIR/eth0_state"
: >"$NET_STATE_DIR/nmcli.log"
eth_cli disconnect eth0 --json >/dev/null
grep -q "device disconnect eth0" "$NET_STATE_DIR/nmcli.log" || fail "ethernet disconnect should stop in-progress connection attempts"
printf 'connected\n' >"$NET_STATE_DIR/eth0_state"
pass "wifi and ethernet disconnect stop in-progress connection attempts"

# 8. Wi-Fi forget, password, band, radio toggle
: >"$NET_STATE_DIR/nmcli.log"
status=0
TEST_OFFICE_CONFLICT=1 wifi_cli forget --ssid Office >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "forget --ssid Office must not match a profile named Office with SSID Office-5G" "got $status"
grep -q "connection delete" "$NET_STATE_DIR/nmcli.log" && fail "forget --ssid must not delete unrelated profile"

status=0
wifi_cli band invalid >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "invalid wifi band should fail with exit 2" "got $status"

: >"$NET_STATE_DIR/nmcli.log"
out=$(wifi_cli forget Quattro --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert len(d["forgotten"]) == 1 and d["forgotten"][0]["uuid"] == "11111111-1111-1111-1111-111111111111", d
PY
grep -q "44444444-4444-4444-4444-444444444444" "$NET_STATE_DIR/nmcli.log" && fail "wifi forget touched an Ethernet profile"

out=$(wifi_cli password --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["password"] == "super-secret-pass"
PY
out=$(wifi_cli band --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["current"] == "6"
PY
out=$(wifi_cli toggle --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["radio"] == "off"
PY
out=$(wifi_cli on --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["radio"] == "on"
PY
pass "wifi CLI forget, password, band, and radio toggle work cleanly"

# 9. Ethernet status, static/dhcp, validation, profile isolation across adapters, forget
out=$(eth_cli status --json)
python3 - "$out" <<'PY'
import json, sys
e0, e1 = json.loads(sys.argv[1])["interfaces"]
assert e0["device"] == "eth0" and e0["mac"] == "10:20:30:40:50:60" and e0["speed_mbps"] == 2500 and e0["default_route"] is True, e0
assert e1["device"] == "eth1" and e1["carrier"] is False, e1
PY
pass "ethernet CLI status --json reports unescaped MAC, carrier, link speed, and default route"

: >"$NET_STATE_DIR/nmcli.log"
status=0
eth_cli static 192.168.50.10/24 --gateway 192.168.50.1 eth1 >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "ethernet static on eth1 without its own profile should fail" "got $status"
grep -q "connection modify" "$NET_STATE_DIR/nmcli.log" &&
  fail "ethernet static on eth1 must not modify eth0's saved profile" "$(cat "$NET_STATE_DIR/nmcli.log")"
pass "ethernet CLI refuses to overwrite another adapter's profile"

: >"$NET_STATE_DIR/nmcli.log"
out=$(eth_cli static 192.168.50.10/24 --gateway 192.168.50.1 --dns 1.1.1.1,9.9.9.9 eth0 --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["method"] == "manual" and d["address"] == "192.168.50.10/24" and d["dns"] == ["1.1.1.1", "9.9.9.9"], d
PY
for bad in \
  "192.168.50.10 --gateway 192.168.50.1" \
  "192.168.50.0/24 --gateway 192.168.50.1" \
  "192.168.50.255/24 --gateway 192.168.50.1" \
  "999.1.1.1/24 --gateway 192.168.50.1" \
  "192.168.50.10/24 --gateway not-an-ip" \
  "192.168.50.10/24 --gateway 192.168.50.1 --dns bad-dns"; do
  status=0
  # shellcheck disable=SC2086
  eth_cli static $bad >/dev/null 2>&1 || status=$?
  (( status == 2 )) || fail "ethernet static should reject invalid input ($bad) with exit 2" "got $status"
done
: >"$NET_STATE_DIR/nmcli.log"
out=$(eth_cli dhcp eth0 --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["method"] == "auto"
PY
grep -q "ipv4.dns" "$NET_STATE_DIR/nmcli.log" && fail "ethernet dhcp must preserve DNS provider settings"
: >"$NET_STATE_DIR/nmcli.log"
out=$(eth_cli forget Quattro --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert len(d["forgotten"]) == 1 and d["forgotten"][0]["uuid"] == "44444444-4444-4444-4444-444444444444", d
PY
grep -q "11111111-1111-1111-1111-111111111111" "$NET_STATE_DIR/nmcli.log" && fail "ethernet forget touched a Wi-Fi profile"
pass "ethernet CLI static, validation, dhcp, and forget work cleanly"

# CLI tests for `omarchy-network-public-ip`.
pubip_tmp=$(mktemp -d)
trap 'rm -rf "$tmpdir" "$cli_tmp" "$pubip_tmp"' EXIT
mkdir -p "$pubip_tmp/bin"

cat >"$pubip_tmp/bin/systemctl" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$pubip_tmp/bin/gsettings" <<'SH'
#!/bin/bash
if [[ ${TEST_GNOME_PROXY_MODE:-none} == "manual" ]]; then
  case "$2 $3" in
    "org.gnome.system.proxy mode") echo "'manual'" ;;
    "org.gnome.system.proxy.https host") echo "'127.0.0.1'" ;;
    "org.gnome.system.proxy.https port") echo "10809" ;;
    *) echo "''" ;;
  esac
else
  case "$2 $3" in
    "org.gnome.system.proxy mode") echo "'none'" ;;
    *) echo "''" ;;
  esac
fi
SH
cat >"$pubip_tmp/bin/curl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$TEST_CURL_LOG"
url="${@: -1}"
if [[ ${TEST_CURL_MODE:-ok} == "fail" ]]; then
  exit 28
fi
if [[ ${TEST_CURL_MODE:-ok} == "fallback" && $url == "https://ifconfig.co/json" ]]; then
  printf '{"ip":"<img src=x>","country_iso":"XX"}\n'
  exit 0
fi
case "$url" in
  "https://ifconfig.co/json")
    printf '{"ip":"198.51.100.10","country_iso":"DE","country":"Germany"}\n'
    ;;
  "https://api.ip.sb/geoip")
    printf '{"ip":"203.0.113.5","country_code":"NL","country":"Netherlands"}\n'
    ;;
  *)
    exit 22
    ;;
esac
SH
chmod +x "$pubip_tmp/bin/"*

: >"$pubip_tmp/curl.log"
out=$(env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u http_proxy -u https_proxy -u all_proxy \
  PATH="$pubip_tmp/bin:$PATH" TEST_CURL_LOG="$pubip_tmp/curl.log" \
  "$ROOT/bin/omarchy-network-public-ip" --lang en)
grep -qx $'ip\t198.51.100.10' <<<"$out" && grep -qx $'country_code\tDE' <<<"$out" && grep -qx $'country\tGermany' <<<"$out" ||
  fail "public-ip CLI parses primary endpoint response" "$out"

: >"$pubip_tmp/curl.log"
out=$(env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u http_proxy -u https_proxy -u all_proxy \
  PATH="$pubip_tmp/bin:$PATH" TEST_CURL_LOG="$pubip_tmp/curl.log" TEST_CURL_MODE=fallback \
  "$ROOT/bin/omarchy-network-public-ip" --lang en)
grep -qx $'ip\t203.0.113.5' <<<"$out" && grep -qx $'country_code\tNL' <<<"$out" && grep -qx $'country\tNetherlands' <<<"$out" ||
  fail "public-ip CLI falls back when primary returns invalid IP" "$out"

: >"$pubip_tmp/curl.log"
out=$(env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u http_proxy -u https_proxy -u all_proxy \
  PATH="$pubip_tmp/bin:$PATH" TEST_CURL_LOG="$pubip_tmp/curl.log" TEST_GNOME_PROXY_MODE=manual \
  "$ROOT/bin/omarchy-network-public-ip" --lang en)
grep -q -- "--proxy http://127.0.0.1:10809" "$pubip_tmp/curl.log" ||
  fail "public-ip CLI respects GNOME manual system proxy" "$(cat "$pubip_tmp/curl.log")"

: >"$pubip_tmp/curl.log"
out=$(env -u HTTP_PROXY -u ALL_PROXY -u http_proxy -u https_proxy -u all_proxy \
  HTTPS_PROXY="socks5h://127.0.0.1:10808" \
  PATH="$pubip_tmp/bin:$PATH" TEST_CURL_LOG="$pubip_tmp/curl.log" \
  "$ROOT/bin/omarchy-network-public-ip" --lang en)
grep -q -- "--proxy socks5h://127.0.0.1:10808" "$pubip_tmp/curl.log" ||
  fail "public-ip CLI respects HTTPS_PROXY environment variable" "$(cat "$pubip_tmp/curl.log")"

status=0
env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u http_proxy -u https_proxy -u all_proxy \
  PATH="$pubip_tmp/bin:$PATH" TEST_CURL_LOG="$pubip_tmp/curl.log" TEST_CURL_MODE=fail \
  "$ROOT/bin/omarchy-network-public-ip" --lang en >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "public-ip CLI exits 1 when all endpoints fail" "got $status"
pass "public-ip CLI parses responses, falls back on invalid data, and respects proxy settings"

# A timed-out saved-profile lookup must not bypass NetworkManager rollback.
python3 - "$ROOT" <<'PYTEST'
import runpy, sys
ns = runpy.run_path(sys.argv[1] + "/bin/omarchy-network-wifi")
fn = ns["cleanup_cancelled_connection"]
g = fn.__globals__
calls = []
def timed_out(*args):
  raise RuntimeError("saved-profile check timed out")
g.update(run_cmd=lambda argv, **kwargs: calls.append(argv), adapter_uses_iwd=lambda iface: True,
         iwd_cleanup_blocks=timed_out)
fn("failed-profile", delete_profile=True, ssid="Cafe", key_mgmt="wpa-psk", target_iface="wlan0", release_iwd=True)
assert ["nmcli", "connection", "delete", "uuid", "failed-profile"] in calls
print("ok - a timed-out iwd profile check still removes the failed NetworkManager profile")
PYTEST
