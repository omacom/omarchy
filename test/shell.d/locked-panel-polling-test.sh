#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Verify audio panel's inputPeakMonitor and airpodsLink bindings directly with
# non-null PipeWire input and AirPods state, so headless runners without a real
# microphone or Bluetooth headset still catch regressions to bare root.opened.
run_node_test <<'JS'
const fs = require('fs')
const strict = require('assert/strict')

const panel = fs.readFileSync(path.join(root, 'shell/plugins/panels/audio/Panel.qml'), 'utf8')
const extractBinding = (pattern, label) => {
  const m = panel.match(pattern)
  if (!m) throw new Error(`missing binding: ${label}`)
  return m[1].trim()
}

const sessionLockedExpr = extractBinding(/readonly property bool sessionLocked:\s*(.*)/, 'sessionLocked')
const activeExpr = extractBinding(/readonly property bool panelVisibleActive:\s*(.*)/, 'panelVisibleActive')
const peakExpr = extractBinding(/id:\s*inputPeakMonitor[\s\S]*?enabled:\s*(.*)/, 'inputPeakMonitor.enabled')
const airpodsExpr = extractBinding(/id:\s*airpodsLink[\s\S]*?model:\s*(.*)/, 'airpodsLink.model')

const evalAudioState = (state) => {
  const bar = { sessionLocked: state.sessionLocked }
  const panelObj = { visible: state.panelVisible }
  const rootObj = {
    opened: state.opened,
    bar,
    inputPeakNode: state.inputPeakNode,
    airpodsAddress: state.airpodsAddress,
  }
  rootObj.sessionLocked = new Function('bar', `return ${sessionLockedExpr}`)(bar)
  rootObj.panelVisibleActive = new Function('root', 'panel', `return ${activeExpr}`)(rootObj, panelObj)
  const peakEnabled = new Function('root', `return ${peakExpr}`)(rootObj)
  const airpodsModel = new Function('root', `return ${airpodsExpr}`)(rootObj)
  return { peakEnabled, airpodsModel }
}

const mic = { id: 42 }
const addr = 'AA:BB:CC:DD:EE:FF'

let res = evalAudioState({ opened: true, panelVisible: true, sessionLocked: false, inputPeakNode: mic, airpodsAddress: addr })
strict.equal(res.peakEnabled, true, 'inputPeakMonitor enables when open, visible, and unlocked with a microphone')
strict.deepEqual(res.airpodsModel, [addr], 'airpodsLink runs when open, visible, and unlocked with AirPods')

res = evalAudioState({ opened: true, panelVisible: true, sessionLocked: true, inputPeakNode: mic, airpodsAddress: addr })
strict.equal(res.peakEnabled, false, 'inputPeakMonitor disables when session locks even with a live microphone')
strict.deepEqual(res.airpodsModel, [], 'airpodsLink stops when session locks')

res = evalAudioState({ opened: true, panelVisible: false, sessionLocked: false, inputPeakNode: mic, airpodsAddress: addr })
strict.equal(res.peakEnabled, false, 'inputPeakMonitor disables while panel is hidden')
strict.deepEqual(res.airpodsModel, [], 'airpodsLink stops while panel is hidden')

res = evalAudioState({ opened: false, panelVisible: false, sessionLocked: false, inputPeakNode: mic, airpodsAddress: addr })
strict.equal(res.peakEnabled, false, 'inputPeakMonitor stays disabled when closed')
strict.deepEqual(res.airpodsModel, [], 'airpodsLink stays stopped when closed')

pass('audio inputPeakMonitor and airpodsLink pause while locked or hidden')
JS

require_quickshell "locked panel polling and discovery pause test"
require_command flock

qml_fixture_scratch

monitor_calls="$QML_FIXTURE_TMP/monitor-state-calls.log"
audio_calls="$QML_FIXTURE_TMP/audio-avail-calls.log"
airpods_starts="$QML_FIXTURE_TMP/airpods-starts.log"
: >"$monitor_calls"
: >"$audio_calls"
: >"$airpods_starts"

cat >"$QML_FIXTURE_TMP/bin/omarchy-monitor-state" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_MONITOR_CALLS"
flock 9
printf 'call\n' >&9
flock -u 9
printf '50\neDP-1\n\neDP-1\n1\n1\n[{"name":"eDP-1","enabled":true,"focused":true,"width":1920,"height":1080,"scale":1,"refreshRate":60,"availableModes":["1920x1080@60.00Hz"]}]\n{"eDP-1":50}\noff\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-audio-sink-availability" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_AUDIO_CALLS"
flock 9
printf '%s\n' "${1:-sinks}" >&9
flock -u 9
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-audio-airpods" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_AIRPODS_STARTS"
flock 9
printf '%s\n' "${1:-}" >&9
flock -u 9
printf '{"mode":"anc","battery":{"left":80,"right":80}}\n'
exec sleep 30
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-audio-output-sink" <<'STUB'
#!/bin/bash
printf '%s\n' "${1:-}"
STUB

cat >"$QML_FIXTURE_TMP/bin/pactl" <<'STUB'
#!/bin/bash
exit 0
STUB

cat >"$QML_FIXTURE_TMP/bin/curl" <<'STUB'
#!/bin/bash
exit 1
STUB

cat >"$QML_FIXTURE_TMP/bin/timedatectl" <<'STUB'
#!/bin/bash
printf 'UTC\nAmerica/New_York\n'
STUB

chmod +x \
  "$QML_FIXTURE_TMP/bin/omarchy-monitor-state" \
  "$QML_FIXTURE_TMP/bin/omarchy-audio-sink-availability" \
  "$QML_FIXTURE_TMP/bin/omarchy-audio-airpods" \
  "$QML_FIXTURE_TMP/bin/omarchy-audio-output-sink" \
  "$QML_FIXTURE_TMP/bin/pactl" \
  "$QML_FIXTURE_TMP/bin/curl" \
  "$QML_FIXTURE_TMP/bin/timedatectl"

OMARCHY_QML_TEST_MONITOR_CALLS="$monitor_calls" \
  OMARCHY_QML_TEST_AUDIO_CALLS="$audio_calls" \
  OMARCHY_QML_TEST_AIRPODS_STARTS="$airpods_starts" \
  run_qml_fixture locked-panel-polling \
  "bluetooth, monitor, audio, and elsewhen panels pause discovery and polling while locked" \
  Ui Commons
