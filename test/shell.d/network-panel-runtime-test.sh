#!/bin/bash
# omarchy:exclusive
# Its passphrase-prompt assertions require compositor keyboard focus, which a
# window opened by another test steals.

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
source = source.replace('      id: keyCatcher\n', `      id: keyCatcher
      property alias testButton: portalAction
      property alias testTitle: heroSsid
      property alias testBandRow: bandRow
      property alias testNetworkList: networkList
      property alias testNoAdapterHint: heroNoAdapterHint
`)
source = source.replace('  id: root', `  id: root
  function testEnsureContent() { return panel.ensureContent() }
  property alias testPopup: panel
  readonly property Item testContent: panel.loadedContent
  readonly property Item testButton: panel.loadedContent ? panel.loadedContent.testButton : null
  readonly property Item testBandRow: panel.loadedContent ? panel.loadedContent.testBandRow : null
  readonly property Item testNetworkList: panel.loadedContent ? panel.loadedContent.testNetworkList : null
  readonly property Item testKeys: panel.loadedContent
  readonly property Item testMeta: panel.loadedContent ? panel.loadedContent.heroMeta : null
  property alias testWifiHardware: wifiHardwareProc
  readonly property Item testNoAdapterHint: panel.loadedContent ? panel.loadedContent.testNoAdapterHint : null
  readonly property Item testTitle: panel.loadedContent ? panel.loadedContent.testTitle : null
  property alias testPoll: connectivityPoll
  property alias testLimitedSettle: limitedSettle
  property alias testApPoll: activeApSignalPoll
  property alias testRowsUpdate: wifiRowsUpdate
  property alias testOrderSettle: wifiOrderSettle
  property alias testScanRestart: scanRestart
  property alias testBarButton: button`)
fs.writeFileSync(`${stage}/network/Panel.qml`, source)
JS
  printf '#!/bin/bash\nexit 0\n' >"$stage/bin/noop"
  chmod +x "$stage/bin/noop"
  stub_login_shell "$stage/bin"
  for command in omarchy-dns omarchy-network-band; do
    ln -s noop "$stage/bin/$command"
  done
  cat >"$stage/bin/omarchy-rollcall" <<'SH'
#!/bin/bash
result=${NETWORK_TEST_WIFI_ROLLCALL:-skip}
reason=${NETWORK_TEST_WIFI_REASON:-}
printf '{"version":1,"checks":[{"id":"wifi","result":"%s","reason":"%s"}]}\n' "$result" "$reason"
[[ $result != "fail" ]]
SH
  chmod +x "$stage/bin/omarchy-rollcall"
  # Preview uses only synthetic details, never the host's SSID or addresses.
  # Normal assertions keep the details empty to exercise missing-route handling.
  printf '#!/bin/bash\nif [[ -n ${NETWORK_TEST_PORTAL_IFACE:-} ]]; then\n  printf "portal_iface\\t%%s\\n" "$NETWORK_TEST_PORTAL_IFACE"\nfi\nif [[ -n ${NETWORK_TEST_ETHERNET_IFACE:-} ]]; then\n  printf "iface\\t%%s\\nip\\t10.0.2.15\\nprefix\\t24\\ngateway\\t10.0.2.2\\ntype\\tethernet\\n" "$NETWORK_TEST_ETHERNET_IFACE"\nelif [[ -n ${NETWORK_TEST_PREVIEW:-} ]]; then\n  printf "type\\twifi\\niface\\ttest-wifi\\nssid\\tGuest Wi-Fi\\nip\\t192.0.2.10\\ngateway\\t192.0.2.1\\n"\nfi\n' >"$stage/bin/omarchy-network-status"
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

stage_panel multi-nic-portal
NETWORK_TEST_PORTAL_IFACE=eth1 run_panel "network multi-NIC portal"
[[ -f $stage/browser.log && $(<"$stage/browser.log") == "http://ping.omacom.io/nm-check.txt" ]] ||
  fail "multi-NIC portal action launches the captive portal URL" "$(cat "$stage/browser.log" 2>/dev/null || true)"
pass "network panel surfaces sign-in when a second link reports portal under global Limited state"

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

(
  short_output="NETWORK-$$"
  mkdir -p "$stage/home/.config/omarchy"
  hyprctl output create headless "$short_output" >/dev/null
  trap 'hyprctl output remove "$short_output" >/dev/null' EXIT
  for screen in "1280x800 1.6 12" "1280x800 1.6 20" "1920x1080 1.25 20"; do
    read -r mode scale size <<<"$screen"
    hyprctl eval "hl.monitor({ output = \"$short_output\", mode = \"$mode@60\", position = \"auto\", scale = $scale })" >/dev/null
    for attempt in {1..50}; do
      if hyprctl -j monitors | jq -e --arg name "$short_output" --argjson scale "$scale" --arg mode "$mode" \
        'any(.[]; .name == $name and "\(.width)x\(.height)" == $mode and ((.scale - $scale) | fabs) < 0.01)' >/dev/null; then
        break
      fi
      (( attempt < 50 )) || fail "output reaches $mode at scale $scale"
      sleep 0.1
    done
    printf '[font]\nbase-size = %s\n' "$size" >"$stage/home/.config/omarchy/shell.toml"
    NETWORK_TEST_OUTPUT="$short_output" NETWORK_TEST_SIZE="$size" run_panel "network on $mode at ${scale}x with ${size}px text"
  done
)
pass "network panel keeps the cursor visible and reopens at the top on scaled displays"

stage_panel no-adapter
# The mock hands the panel no Wi-Fi device (NETWORK_TEST_NO_ADAPTER=1) while
# rollcall reports a driverless card: missing-adapter hero and hint appear.
printf '#!/bin/bash\nexit 0\n' >"$stage/bin/nmcli"
chmod +x "$stage/bin/nmcli"
NETWORK_TEST_NO_ADAPTER=1 NETWORK_TEST_WIFI_ROLLCALL=fail \
  NETWORK_TEST_WIFI_REASON=no-interface \
  run_panel "network no adapter"
# Wired desktop with no Wi-Fi hardware and unplugged cable: rollcall skips,
# so the panel keeps NOT CONNECTED without the Wi-Fi diagnostic hint.
NETWORK_TEST_NO_ADAPTER=1 NETWORK_TEST_WIRED_DISCONNECTED=1 NETWORK_TEST_WIFI_ROLLCALL=skip \
  NETWORK_TEST_EXPECT_NOT_CONNECTED=1 run_panel "network wired desktop unplugged"
# Laptop with an unplugged Ethernet port and a failed Wi-Fi card: rollcall
# fails, so the panel still reports NO WI-FI ADAPTER DETECTED.
NETWORK_TEST_NO_ADAPTER=1 NETWORK_TEST_WIRED_DISCONNECTED=1 NETWORK_TEST_WIFI_ROLLCALL=fail \
  NETWORK_TEST_WIFI_REASON=no-interface \
  run_panel "network laptop wired unplugged and missing wifi"
pass "network popover distinguishes a missing Wi-Fi adapter from an unplugged wired desktop and points at omarchy rollcall wifi"

stage_panel scan-churn
cat >>"$stage/bin/omarchy-network-wifi" <<'SH'
if [[ ${!#} == "Net30" ]]; then
  [[ $* == "connect --password-stdin --interface test-wifi -- Net30" ]] || exit 1
  IFS= read -r -t 5 passphrase || exit 1
  [[ $passphrase == "test-only" ]] || exit 1
  echo "Secrets were required" >&2
  exit 1
fi
SH
run_panel "network scan churn"
pass "network rows and an open passphrase prompt survive scans that change, add and drop networks"

stage_panel networkd-ethernet
NETWORK_TEST_BACKEND_NONE=1 NETWORK_TEST_NO_ADAPTER=1 NETWORK_TEST_ETHERNET_IFACE=enp0s7 \
  run_panel "network systemd-networkd ethernet"
pass "network panel shows connected Ethernet when systemd-networkd manages the route without NetworkManager"
