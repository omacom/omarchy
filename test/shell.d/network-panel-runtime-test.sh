#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_compositor "network panel runtime test"
require_command quickshell

scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
fixtures="$SHELL_TEST_DIR/fixtures/network-panel"

# stage_panel <fixture>: a disposable shell that loads the real network Panel.qml
# and Model.js against the NetworkMock singleton, driven by fixtures/network-panel/<fixture>.qml.
# All networking and external actions are mocked; the real connection and
# browser are never touched, and the fixture writes only to its scratch HOME.
stage_panel() {
  stage="$scratch/$1"
  mkdir -p "$stage/network" "$stage/bin" "$stage/home"
  ln -s "$ROOT/shell/Ui" "$stage/Ui"
  ln -s "$ROOT/shell/Commons" "$stage/Commons"
  cp -r "$fixtures/mocks" "$stage/mocks"
  cp "$fixtures/$1.qml" "$stage/shell.qml"
  cp "$ROOT/shell/plugins/panels/network/Model.js" "$stage/network/Model.js"
  node - "$ROOT" "$stage" <<'JS'
const fs = require('fs')
const [root, stage] = process.argv.slice(2)
let source = fs.readFileSync(`${root}/shell/plugins/panels/network/Panel.qml`, 'utf8')
// Keep installed enum values and actual UI bindings. Only replace the singleton
// and expose private IDs in the disposable copy, never in production code.
source = source.replace('import Quickshell.Networking', 'import Quickshell.Networking\nimport "../mocks"')
source = source.replace(/\bNetworking\./g, 'NetworkMock.')
// The panel's content is built lazily, so its private IDs are exposed from
// the content root and mirrored on the panel once the test builds it.
source = source.replace('        GridLayout {\n', '        GridLayout {\n          id: detailsGrid\n')
source = source.replace('      id: keyCatcher\n', `      id: keyCatcher
      property alias testButton: portalAction
      property alias testTitle: heroSsid
      property alias testBandRow: bandRow
      property alias testNetworkList: networkList
      property alias testDetailsGrid: detailsGrid
`)
source = source.replace('  id: root', `  id: root
  function testEnsureContent() { return panel.ensureContent() }
  readonly property Item testContent: panel.loadedContent
  readonly property Item testButton: panel.loadedContent ? panel.loadedContent.testButton : null
  readonly property Item testBandRow: panel.loadedContent ? panel.loadedContent.testBandRow : null
  readonly property Item testNetworkList: panel.loadedContent ? panel.loadedContent.testNetworkList : null
  readonly property Item testDetailsGrid: panel.loadedContent ? panel.loadedContent.testDetailsGrid : null
  readonly property Item testKeys: panel.loadedContent
  readonly property Item testMeta: panel.loadedContent ? panel.loadedContent.heroMeta : null
  readonly property Item testTitle: panel.loadedContent ? panel.loadedContent.testTitle : null
  property alias testPoll: connectivityPoll
  property alias testLimitedSettle: limitedSettle
  property alias testApPoll: activeApSignalPoll
  property alias testBarButton: button`)
fs.writeFileSync(`${stage}/network/Panel.qml`, source)
JS
  printf '#!/bin/bash\nexit 0\n' >"$stage/bin/noop"
  chmod +x "$stage/bin/noop"
  for command in omarchy-dns omarchy-network-band omarchy-network-public-ip; do
    ln -s noop "$stage/bin/$command"
  done
  # Preview uses only synthetic details, never the host's SSID or addresses.
  # Normal assertions keep the details empty to exercise missing-route handling.
  printf '#!/bin/bash\nif [[ -n ${NETWORK_TEST_PREVIEW:-} ]]; then\n  printf "type\\twifi\\niface\\ttest-wifi\\nssid\\tGuest Wi-Fi\\nip\\t192.0.2.10\\ngateway\\t192.0.2.1\\n"\nfi\n' >"$stage/bin/omarchy-network-status"
  chmod +x "$stage/bin/omarchy-network-status"
  printf '#!/bin/bash\nprintf "%%s\\n" "$*" >> "$NETWORK_TEST_WIFI_LOG"\n' >"$stage/bin/omarchy-network-wifi"
  chmod +x "$stage/bin/omarchy-network-wifi"
  printf '#!/bin/bash\nprintf "%%s\\n" "$@" >> "$NETWORK_TEST_BROWSER_LOG"\n' >"$stage/bin/omarchy-network-captive-portal"
  chmod +x "$stage/bin/omarchy-network-captive-portal"
}

# run_panel <description>: run the staged fixture to completion.
run_panel() {
  local output
  output=$(HOME="$stage/home" OMARCHY_PATH="$ROOT" PATH="$stage/bin:$PATH" \
    NETWORK_TEST_BROWSER_LOG="$stage/browser.log" NETWORK_TEST_NMCLI_LOG="$stage/nmcli.log" \
    NETWORK_TEST_WIFI_LOG="$stage/wifi.log" \
    NETWORK_TEST_ROUTE_FILE="${NETWORK_TEST_ROUTE_FILE:-}" \
    NETWORK_TEST_ROUTE_EVENTS="${NETWORK_TEST_ROUTE_EVENTS:-}" \
    timeout 30 quickshell -p "$stage" --no-color 2>&1) || fail "$1 fixture exits cleanly" "$output"
  [[ $output == *"RESULT pass"* ]] || fail "$1 runtime assertions pass" "$output"
  if rg -q 'RESULT fail|ReferenceError|TypeError|Error:|Unable to assign|Binding loop' <<<"$output"; then
    fail "$1 fixture has no QML errors" "$output"
  fi
}

stage_panel captive-portal
run_panel "network portal"
[[ -f $stage/browser.log ]] || fail "portal action launches the browser"
[[ $(<"$stage/browser.log") == "http://ping.omacom.io/nm-check.txt" ]] || fail "portal opens exactly one fixed HTTP URL"
pass "network portal, recovery, disabled checks, outage, disconnect, keyboard navigation, and browser argv work in QML"

stage_panel owe-transition
# Answers in call order: 57, then a slow stale 11, then 33. Never touches the
# host's NetworkManager.
cat >"$stage/bin/nmcli" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$NETWORK_TEST_NMCLI_LOG"
count=$(wc -l < "$NETWORK_TEST_NMCLI_LOG")
case $count in
  1) printf ' :82\n*:57\n' ;;
  2) sleep 0.5; printf '*:11\n' ;;
  *) printf ' :40\n*:33\n' ;;
esac
SH
chmod +x "$stage/bin/nmcli"
run_panel "network OWE"
while IFS= read -r args; do
  [[ $args == "-t -f IN-USE,SIGNAL device wifi list ifname test-wifi --rescan no" ]] || fail "in-use access point read never rescans" "$args"
done <"$stage/nmcli.log"
pass "network keeps Wi-Fi through OWE transition scan churn, reads the in-use access point, and discards stale reads"

stage_panel live-rows
run_panel "network live rows"
grep -qx "connect --interface test-wifi -- Guest" "$stage/wifi.log" ||
  fail "network panel routes direct connect through omarchy-network-wifi" "$(cat "$stage/wifi.log")"
grep -qx "disconnect -- test-wifi" "$stage/wifi.log" ||
  fail "network panel routes disconnect through omarchy-network-wifi" "$(cat "$stage/wifi.log")"
grep -qx "connect --interface test-wifi -- Cafe" "$stage/wifi.log" ||
  fail "network panel routes second connect through omarchy-network-wifi" "$(cat "$stage/wifi.log")"
grep -q "Home" "$stage/wifi.log" &&
  fail "network panel does not spawn omarchy-network-wifi for an already-connected SSID" "$(cat "$stage/wifi.log")"
pass "network rows follow connects, drops, saves and forgets made outside the panel, with the cursor on its network"

stage_panel details-layout
run_panel "network details layout"
pass "network details grid keeps labels and values separated and renders IP/Gateway in full"

stage_panel dual-interface
printf 'ethernet\n' >"$stage/route.state"
: >"$stage/route.events"
cat >"$stage/bin/omarchy-network-status" <<'SH'
#!/bin/bash
mode=$(cat "$NETWORK_TEST_ROUTE_FILE" 2>/dev/null || echo ethernet)
if [[ $mode == "wifi" ]]; then
  printf 'type\twifi\niface\ttest-wifi\nssid\tOfficeWiFi\nip\t192.0.2.20\ngateway\t192.0.2.1\n'
else
  printf 'type\tethernet\niface\ttest-eth\nip\t192.0.2.10\ngateway\t192.0.2.1\nspeed\t1000\n'
fi
SH
chmod +x "$stage/bin/omarchy-network-status"
cat >"$stage/bin/ip" <<'SH'
#!/bin/bash
if [[ $1 == "-4" && $2 == "monitor" && $3 == "route" ]]; then
  exec tail -n +1 -s 0.05 -F "$NETWORK_TEST_ROUTE_EVENTS" 2>/dev/null
fi
if [[ $1 == "-4" && $2 == "route" && $3 == "show" && $4 == "default" ]]; then
  mode=$(cat "$NETWORK_TEST_ROUTE_FILE" 2>/dev/null || echo ethernet)
  if [[ $mode == "wifi" ]]; then
    printf 'default via 192.0.2.1 dev test-wifi metric 600\ndefault via 192.0.2.1 dev test-eth metric 20100\n'
  elif [[ $mode == "vpn-eth" ]]; then
    printf 'default dev tailscale0 scope link metric 50\ndefault via 192.0.2.1 dev test-eth metric 100\ndefault via 192.0.2.1 dev test-wifi metric 600\n'
  else
    printf 'default via 192.0.2.1 dev test-eth metric 100\ndefault via 192.0.2.1 dev test-wifi metric 600\n'
  fi
  exit 0
fi
exec /usr/bin/ip "$@"
SH
chmod +x "$stage/bin/ip"
cat >"$stage/bin/test-set-route" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >"$NETWORK_TEST_ROUTE_FILE"
if [[ ${2:-} == "notify" ]]; then
  printf 'default via 192.0.2.1 dev %s\n' "$1" >>"$NETWORK_TEST_ROUTE_EVENTS"
elif [[ ${2:-} == "noise" ]]; then
  printf '10.0.0.0/24 dev docker0 proto kernel\ndefault dev tailscale0 table 52\n' >>"$NETWORK_TEST_ROUTE_EVENTS"
fi
SH
chmod +x "$stage/bin/test-set-route"
NETWORK_TEST_ROUTE_FILE="$stage/route.state" NETWORK_TEST_ROUTE_EVENTS="$stage/route.events" run_panel "network dual interface"
pass "network keeps Ethernet hero during Wi-Fi connect and follows active route when both links are up"

stage_panel public-ip
rm -f "$stage/bin/omarchy-network-status" "$stage/bin/omarchy-network-public-ip"
printf 'connected1\n' >"$stage/route-mode"
: >"$stage/pubip.log"
cat >"$stage/bin/omarchy-network-status" <<'SH'
#!/bin/bash
mode=$(cat "$NETWORK_TEST_ROUTE_MODE" 2>/dev/null || true)
case "$mode" in
  connected1)
    printf 'type\twifi\niface\ttest-wifi\nssid\tHome\nip\t192.0.2.10\ngateway\t192.0.2.1\n'
    ;;
  connected2)
    printf 'type\tethernet\niface\tvpn0\nip\t10.10.0.2\ngateway\t\n'
    ;;
  offline)
    ;;
esac
SH
cat >"$stage/bin/omarchy-network-public-ip" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$NETWORK_TEST_PUBIP_LOG"
count=$(wc -l < "$NETWORK_TEST_PUBIP_LOG")
case $count in
  1)
    printf 'ip\t198.51.100.1\ncountry_code\tUS\ncountry\tUnited States\n'
    ;;
  2)
    printf 'ip\t203.0.113.77\ncountry_code\tNL\ncountry\tNetherlands\n'
    ;;
  3)
    sleep 0.4
    printf 'ip\t198.51.100.99\ncountry_code\tXX\ncountry\tStaleLand\n'
    ;;
  4)
    printf 'ip\t203.0.113.42\ncountry_code\tDE\ncountry\tGermany\n'
    ;;
  5)
    exit 1
    ;;
  6)
    printf 'ip\t198.51.100.88\ncountry_code\tJP\ncountry\tJapan\n'
    ;;
  *)
    exit 1
    ;;
esac
SH
chmod +x "$stage/bin/omarchy-network-status" "$stage/bin/omarchy-network-public-ip"
NETWORK_TEST_ROUTE_MODE="$stage/route-mode" NETWORK_TEST_PUBIP_LOG="$stage/pubip.log" \
  run_panel "network public IP"
(( $(wc -l < "$stage/pubip.log") == 6 )) ||
  fail "network public IP ran exactly 6 probes without duplicate polling" "$(cat "$stage/pubip.log")"
pass "network panel fetches public IP and country on demand, refreshes after TTL expiry, retries transient failures, discards stale probes, and clears offline state"
