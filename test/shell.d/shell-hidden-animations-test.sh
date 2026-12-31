#!/bin/bash
# omarchy:exclusive
# Needs quiet input on the nested compositor for IdleMonitor idle/resume assertions.

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

qml_matches() {
  local file=$1
  local pattern=$2

  grep -Eq "$pattern" < <(tr '\n\r\t' '   ' < "$file")
}

qml_matches "$ROOT/shell/services/PluginFirstPartyServiceApi.qml" 'property +bool +screenOn: *true' ||
  fail "PluginFirstPartyServiceApi exposes read-only battery screenOn state"
qml_matches "$ROOT/shell/shell.qml" 'var allowed = \[[^]]*"omarchy\.battery"' ||
  fail "pluginFirstPartyServiceFor allows omarchy.battery proxy"
qml_matches "$ROOT/shell/shell.qml" 'api\.screenOn *= *Qt\.binding\(' ||
  fail "pluginFirstPartyServiceFor binds screenOn on the battery proxy"
qml_matches "$ROOT/shell/shell.qml" 'if *\( *requestedId *=== *"omarchy\.battery" *\) *return *firstPartyServices\[requestedId\] *\|\| *null' ||
  fail "createScopedPluginShell exposes omarchy.battery screen state to non-bar plugins"
pass "scoped plugin shell facade exposes battery screenOn state"

require_quickshell "shell hidden animations and timers test"
require_command flock
require_command wtype

qml_fixture_scratch

calls_file="$QML_FIXTURE_TMP/battery-status-calls.log"
dpms_state_file="$QML_FIXTURE_TMP/dpms-state"
dpms_calls_file="$QML_FIXTURE_TMP/dpms-calls.log"
: >"$calls_file"
: >"$dpms_calls_file"
printf 'false\n' >"$dpms_state_file"

cat >"$QML_FIXTURE_TMP/bin/hyprctl" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ ${1:-} == "monitors" && ${2:-} == "-j" ]]; then
  dpms=$(cat "$OMARCHY_QML_TEST_DPMS_STATE" 2>/dev/null || echo "false")
  exec 9>>"$OMARCHY_QML_TEST_DPMS_CALLS"
  flock 9
  printf '%s\n' "$dpms" >&9
  flock -u 9
  printf '[{"name":"eDP-1","disabled":false,"dpmsStatus":%s}]\n' "$dpms"
  exit 0
fi
exit 0
STUB

cat >"$QML_FIXTURE_TMP/bin/busctl" <<'STUB'
#!/bin/bash
printf '{"type":"s","data":"balanced"}\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-battery-status" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_BATTERY_CALLS"
flock 9
printf '%s\n' "$*" >&9
flock -u 9
printf 'percentage\t60%%\nrate\t15.0W\nlimit_supported\t0\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-powerprofiles-list" <<'STUB'
#!/bin/bash
printf 'power-saver\t0\nbalanced\t1\nperformance\t0\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/tailscale" <<'STUB'
#!/bin/bash
case "${1:-}" in
  status)
    printf '{"BackendState":"Running","AuthURL":"","TailscaleIPs":["100.74.97.73"],"Self":{"HostName":"self-host","DNSName":"self-host.tail1234.ts.net.","TailscaleIPs":["100.74.97.73"],"UserID":1001},"Peer":{"exit-1":{"ID":"exit-1","HostName":"exit-box","DNSName":"exit-box.tail1234.ts.net.","TailscaleIPs":["100.1.1.2"],"Online":true,"OS":"linux","ExitNodeOption":true,"ExitNode":false,"UserID":1001}}}\n'
    ;;
  switch)
    printf '[{"id":"acc-1","tailnet":"work.ts.net","account":"me@example.com","selected":true}]\n'
    ;;
  exit-node)
    exit 0
    ;;
  *)
    exit 0
    ;;
esac
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-tailscale-bridge" <<'STUB'
#!/bin/bash
printf '[]\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-dock" <<'STUB'
#!/bin/bash
exit 0
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-voice" <<'STUB'
#!/bin/bash
exit 0
STUB

chmod +x \
  "$QML_FIXTURE_TMP/bin/hyprctl" \
  "$QML_FIXTURE_TMP/bin/busctl" \
  "$QML_FIXTURE_TMP/bin/omarchy-battery-status" \
  "$QML_FIXTURE_TMP/bin/omarchy-powerprofiles-list" \
  "$QML_FIXTURE_TMP/bin/tailscale" \
  "$QML_FIXTURE_TMP/bin/omarchy-tailscale-bridge" \
  "$QML_FIXTURE_TMP/bin/omarchy-dock" \
  "$QML_FIXTURE_TMP/bin/omarchy-voice"

OMARCHY_QML_TEST_BATTERY_CALLS="$calls_file" \
  OMARCHY_QML_TEST_DPMS_STATE="$dpms_state_file" \
  OMARCHY_QML_TEST_DPMS_CALLS="$dpms_calls_file" \
  run_qml_fixture shell-hidden-animations "hidden, tucked, locked, and screen-off shell animations stay paused" Ui Commons services
