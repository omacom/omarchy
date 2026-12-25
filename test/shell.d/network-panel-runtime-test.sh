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
source = source.replace('      id: keyCatcher\n', `      id: keyCatcher
      property alias testButton: portalAction
      property alias testTitle: heroSsid
      property alias testBandRow: bandRow
      property alias testNetworkList: networkList
`)
source = source.replace('  id: root', `  id: root
  function testEnsureContent() { return panel.ensureContent() }
  readonly property Item testContent: panel.loadedContent
  readonly property Item testButton: panel.loadedContent ? panel.loadedContent.testButton : null
  readonly property Item testBandRow: panel.loadedContent ? panel.loadedContent.testBandRow : null
  readonly property Item testNetworkList: panel.loadedContent ? panel.loadedContent.testNetworkList : null
  readonly property Item testKeys: panel.loadedContent
  readonly property Item testMeta: panel.loadedContent ? panel.loadedContent.heroMeta : null
  readonly property Item testTitle: panel.loadedContent ? panel.loadedContent.testTitle : null
  property alias testPoll: connectivityPoll
  property alias testLimitedSettle: limitedSettle
  property alias testApPoll: activeApSignalPoll
  property alias testBarButton: button
  property alias testOpenProbeTimer: openPanelProbe
  property alias testIpc: networkIpc
  property alias testMmMonitor: mmMonitor
  property alias testNmMonitor: nmMonitor
  property alias testWwanProbe: wwanProc`)
fs.writeFileSync(`${stage}/network/Panel.qml`, source)
JS
  printf '#!/bin/bash\nexit 0\n' >"$stage/bin/noop"
  chmod +x "$stage/bin/noop"
  stub_login_shell "$stage/bin"
  # The cellular probe shells out to mmcli/nmcli; a host modem would leak
  # GSM profiles into the fixture and flip the panel's kind to wwan. Plain
  # files, not symlinks to noop, so fixtures that overwrite nmcli stay safe.
  printf '#!/bin/bash\nexit 0\n' >"$stage/bin/mmcli"
  printf '#!/bin/bash\ncase "$*" in *monitor*) exec sleep 30 ;; esac\nexit 0\n' >"$stage/bin/nmcli"
  chmod +x "$stage/bin/mmcli" "$stage/bin/nmcli"
  # The hotspot script ships beside the panel, which the stage does not copy.
  mkdir -p "$stage/network/bin"
  printf '#!/bin/bash\nexit 0\n' >"$stage/network/bin/omarchy-network-hotspot"
  chmod +x "$stage/network/bin/omarchy-network-hotspot"
  for command in omarchy-dns omarchy-network-band; do
    ln -s noop "$stage/bin/$command"
  done
  # Preview uses only synthetic details, never the host's SSID or addresses.
  # Normal assertions keep the details empty to exercise missing-route handling.
  printf '#!/bin/bash\nif [[ -n ${NETWORK_TEST_PORTAL_IFACE:-} ]]; then\n  printf "portal_iface\\t%%s\\n" "$NETWORK_TEST_PORTAL_IFACE"\nfi\nif [[ -n ${NETWORK_TEST_PREVIEW:-} ]]; then\n  printf "type\\twifi\\niface\\ttest-wifi\\nssid\\tGuest Wi-Fi\\nip\\t192.0.2.10\\ngateway\\t192.0.2.1\\n"\nfi\n' >"$stage/bin/omarchy-network-status"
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
    NETWORK_TEST_PKEXEC_LOG="$stage/pkexec.log" NETWORK_TEST_HS_LOG="$stage/hotspot.log" \
    NETWORK_TEST_HS_STATE="$stage/hotspot-status.txt" NETWORK_TEST_NO_MODEM="$stage/no-modem" \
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
case "$*" in
  *"IN-USE,SIGNAL"*) ;;
  *) exit 0 ;;
esac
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

stage_panel wwan-hotspot
# Keep event-stream monitors asleep unless emitting, and log action argv.
# Probe queries serve the two-modem fixture until the fixture touches
# NETWORK_TEST_NO_MODEM, so refresh() probes never race fixture state.
cat >"$stage/bin/nmcli" <<'SH'
#!/bin/bash
case "$*" in
  *monitor*) exec sleep 30 ;;
esac
case "$*" in
  "radio "*|"device disconnect "*|"connection up "*) printf '%s\n' "$*" >> "$NETWORK_TEST_NMCLI_LOG" ;;
esac
if [[ -f ${NETWORK_TEST_NO_MODEM:-} ]]; then exit 0; fi
case "$*" in
  "-t -f wwan radio") printf 'enabled\n' ;;
  "-t -f DEVICE,TYPE device") printf 'cdc-wdm0:gsm\ncdc-wdm1:gsm\n' ;;
  "-g GENERAL.IP-IFACE device show cdc-wdm0") printf 'wwan0\n' ;;
  "-g GENERAL.IP-IFACE device show cdc-wdm1") printf 'wwan1\n' ;;
  "-t -f UUID,ACTIVE,TYPE,DEVICE,NAME connection show")
    printf 'uuid-b:yes:gsm:cdc-wdm1:Second SIM\nuuid-a:no:gsm:cdc-wdm0:First SIM\n' ;;
esac
exit 0
SH
chmod +x "$stage/bin/nmcli"
cat >"$stage/bin/mmcli" <<'SH'
#!/bin/bash
if [[ -f ${NETWORK_TEST_NO_MODEM:-} ]]; then exit 0; fi
if [[ "${1:-}" == "-L" ]]; then
  printf '    /org/freedesktop/ModemManager1/Modem/0 [Q] A\n'
  printf '    /org/freedesktop/ModemManager1/Modem/1 [Q] B\n'
  exit 0
fi
if [[ "${1:-}" == "-J" && "${2:-}" == "-m" ]]; then
  case "$3" in
    0) printf '{"modem":{"generic":{"primary-port":"cdc-wdm0","ports":["cdc-wdm0 (qmi)","wwan0 (net)"],"state":"connected","signal-quality":{"value":61},"access-technologies":["lte"]},"3gpp":{"operator-name":"OpA"}}}\n' ;;
    1) printf '{"modem":{"generic":{"primary-port":"cdc-wdm1","ports":["cdc-wdm1 (qmi)","wwan1 (net)"],"state":"connected","signal-quality":{"value":88},"access-technologies":["nr5g"]},"3gpp":{"operator-name":"OpB"}}}\n' ;;
  esac
fi
exit 0
SH
chmod +x "$stage/bin/mmcli"
cat >"$stage/bin/gdbus" <<'SH'
#!/bin/bash
exec sleep 30
SH
chmod +x "$stage/bin/gdbus"
cat >"$stage/bin/pkexec" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$NETWORK_TEST_PKEXEC_LOG"
exit 0
SH
chmod +x "$stage/bin/pkexec"
cat >"$stage/network/bin/omarchy-network-hotspot" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$NETWORK_TEST_HS_LOG"
if [[ "${1:-}" == status ]]; then
  if [[ -f ${NETWORK_TEST_HS_STATE:-} ]]; then cat "$NETWORK_TEST_HS_STATE"; fi
  exit 0
fi
exit 0
SH
chmod +x "$stage/network/bin/omarchy-network-hotspot"
printf 'state\tno\niface\twlan0\nap\tyes\nforward\tyes\ndhcp\tyes\ndns\tyes\nuplink\twwan1\nssid\tHost-AP\n' >"$stage/hotspot-status.txt"
run_panel "network cellular and hotspot"
grep -qx "device disconnect cdc-wdm1" "$stage/nmcli.log" ||
  fail "disconnecting an active profile targets its own modem's device, not the first modem" "$(cat "$stage/nmcli.log")"
grep -q "^device disconnect cdc-wdm0$" "$stage/nmcli.log" &&
  fail "disconnecting profile on second modem never disconnects first modem" "$(cat "$stage/nmcli.log")"
grep -qx "radio wwan off" "$stage/nmcli.log" ||
  fail "the toggleWwan IPC handler toggles the WWAN radio through nmcli" "$(cat "$stage/nmcli.log")"
grep -qx "start" "$stage/hotspot.log" ||
  fail "Enter on the hotspot switch while off runs hotspot start, not QR" "$(cat "$stage/hotspot.log")"
grep -q "omarchy-network-hotspot forward" "$stage/pkexec.log" ||
  fail "forward keyboard slot runs pkexec on the hotspot forward helper" "$(cat "$stage/pkexec.log" 2>/dev/null || true)"
pass "cellular and hotspot runtime behavior (no idle probe timers, modem-matched actions, keyboard slots and navigation) works in QML"
