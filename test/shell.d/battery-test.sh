#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const battery = requireFromRoot('shell/plugins/services/battery/BatteryModel.js')
const serviceQml = require('fs').readFileSync(path.join(root, 'shell/plugins/services/battery/Service.qml'), 'utf8')
const powerSourceBody = serviceQml.match(/readonly property string powerSource: \{([\s\S]*?)\n  \}/)[1]
function source(state, onBattery, present = true) {
  return require('vm').runInNewContext(`(function() {${powerSourceBody}})()`, {
    UPower: { displayDevice: { isPresent: present, state }, onBattery },
    UPowerDeviceState: { Unknown: 0, Charging: 1, Discharging: 2 }
  })
}
assertEqual(source(2, false), 'battery', 'automatic profiles follow discharging with a weak charger or stale on-battery flag')
assertEqual(source(1, true), 'ac', 'automatic profiles follow charging over a stale on-battery flag')
assertEqual(source(0, true), 'battery', 'unknown battery state falls back to on-battery')

const discharging = 1
const charging = 2

assertEqual(battery.batteryPercentage({ isPresent: true, percentage: 0.126 }), 13, 'battery rounds display percentage')
assertEqual(battery.batteryPercentage({ isPresent: false, percentage: 0.5 }), -1, 'battery reports missing battery')
assert(battery.isDischarging({ isPresent: true, state: discharging }, discharging), 'battery detects discharging state, plugged in or not')
assert(!battery.isDischarging({ isPresent: true, state: charging }, discharging), 'battery ignores non-discharging state')
assert(!battery.isDischarging({ isPresent: false, state: discharging }, discharging), 'battery requires a present battery')

assertDeepEqual(
  battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.08, state: discharging }, discharging, 10, false),
  { level: 8, notify: true, notifiedLowBattery: true },
  'battery warns once under threshold, plugged in or not'
)
assertDeepEqual(
  battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.08, state: charging }, discharging, 10, false),
  { level: 8, notify: false, notifiedLowBattery: false },
  'battery does not warn while charging'
)
assertDeepEqual(
  battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.08, state: discharging }, discharging, 10, true),
  { level: 8, notify: false, notifiedLowBattery: true },
  'battery keeps low-battery notified state'
)
assertDeepEqual(
  battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.4, state: discharging }, discharging, 10, true),
  { level: 40, notify: false, notifiedLowBattery: false },
  'battery clears notified state after recovery'
)

let warned = false
let warnings = 0
for (const state of [discharging, charging, discharging, charging, discharging]) {
  const result = battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.08, state }, discharging, 10, warned)
  warned = result.notifiedLowBattery
  warnings += Number(result.notify)
}
assertEqual(warnings, 1, 'battery warns only once across AC flaps while low')
assertEqual(
  battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.1, state: charging }, discharging, 10, true).notifiedLowBattery,
  true,
  'charging at the warning threshold does not re-arm the latch'
)
assertEqual(
  battery.shouldWarnLowBattery(null, discharging, 10, true).notifiedLowBattery,
  true,
  'a missing reading does not re-arm the low-battery warning'
)
const recovered = battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.11, state: charging }, discharging, 10, true)
assertEqual(recovered.notifiedLowBattery, false, 'battery re-arms after recovering above the threshold')

const reply = profile => JSON.stringify({ type: 's', data: profile })
assertEqual(battery.parseActiveProfile(reply('power-saver')), 'power-saver', 'battery parses the busctl profile reply')
assertEqual(battery.parseActiveProfile(''), '', 'battery reads a missing daemon as no profile')

assertEqual(battery.profileAfterRead('', reply('balanced'), 0, 0), 'balanced', 'battery takes its startup read')

// A read that sampled balanced before a power-saver signal must not undo it.
const signalsAtStart = 3
assertEqual(
  battery.profileAfterRead('power-saver', reply('balanced'), signalsAtStart, signalsAtStart + 1),
  'power-saver',
  'battery drops a read made stale by a change signal'
)
assertEqual(
  battery.profileAfterRead('balanced', reply('power-saver'), signalsAtStart, signalsAtStart),
  'power-saver',
  'battery takes a read no signal overtook'
)

const fullyCharged = 4
assert(
  battery.shouldRearmChargeLimit(true, { isPresent: true, percentage: 1.0, state: fullyCharged }, false, false, fullyCharged),
  'battery re-arms charge limit once a one-time top-up reaches fully charged'
)
assert(
  battery.shouldRearmChargeLimit(true, { isPresent: true, percentage: 0.996, state: charging }, false, false, fullyCharged),
  'battery re-arms charge limit once a one-time top-up rounds to 100%'
)
assert(
  !battery.shouldRearmChargeLimit(true, { isPresent: true, percentage: 0.88, state: charging }, false, false, fullyCharged),
  'battery keeps one-time top-up active while still charging below 100%'
)
assert(
  battery.shouldRearmChargeLimit(true, { isPresent: true, percentage: 0.88, state: discharging }, true, false, fullyCharged),
  'battery re-arms charge limit when unplugged after a one-time top-up'
)
assert(
  !battery.shouldRearmChargeLimit(false, { isPresent: true, percentage: 1.0, state: fullyCharged }, false, false, fullyCharged),
  'battery does not re-arm charge limit when one-time top-up is not active'
)
// Usage history: hourly tallies of screen-on and plugged-in seconds.
const H = 3600
const at = (hour, seconds) => 1000 * H + hour * H + seconds
let usage = battery.recordUsage({}, null, { at: at(0, 3000), plugged: false, screenOn: true, level: 80 }, 90)
assertDeepEqual(usage, { [at(0, 0)]: { screen: 0, plugged: 0, used: 0, level: 80 } }, 'usage starts with the level and no time')
usage = battery.recordUsage(usage, { at: at(0, 3570), plugged: false, screenOn: true, level: 80 }, { at: at(1, 30), plugged: false, screenOn: true, level: 79 }, 90)
assertEqual(usage[at(0, 0)].screen, 30, 'usage credits screen time up to the hour boundary')
assertDeepEqual(usage[at(1, 0)], { screen: 30, plugged: 0, used: 1, level: 79 }, 'usage credits the rest to the new hour')
const dipped = battery.recordUsage(usage, { at: at(1, 30), plugged: true, screenOn: true, level: 60 }, { at: at(1, 60), plugged: true, screenOn: true, level: 79 }, 90)
assertEqual(dipped[at(1, 0)].used, 1, 'usage keeps a drop that was charged back within the hour')

const slept = battery.recordUsage(usage, { at: at(1, 30), plugged: true, screenOn: true }, { at: at(4, 0), plugged: true, screenOn: true, level: 100 }, 90)
assertEqual(slept[at(2, 0)].screen, 0, 'usage counts no screen time across a suspend')
assertEqual(slept[at(2, 0)].plugged, H, 'usage counts a suspend plugged in at both ends as on power')
assertEqual(slept[at(2, 0)].level, undefined, 'usage has no level for an hour spent asleep')
const unplugged = battery.recordUsage(usage, { at: at(1, 30), plugged: true, screenOn: true }, { at: at(4, 0), plugged: false, screenOn: true, level: 70 }, 90)
assertEqual(unplugged[at(2, 0)], undefined, 'usage does not count a suspend that ended unplugged as on power')

const aged = battery.recordUsage(usage, { at: at(30, 0), plugged: false, screenOn: false }, { at: at(30, 30), plugged: false, screenOn: false, level: 50 }, 90)
assertDeepEqual(Object.keys(aged), [String(at(30, 0))], 'usage drops hours older than a day')
assertEqual(battery.recordUsage(usage, { at: at(1, 30), plugged: false, screenOn: false, level: 79 }, { at: at(60, 0), plugged: false, screenOn: false, level: 20 }, 90)[at(60, 0)].used, 0, 'usage leaves out a drop that spans more than the day it keeps')
assertDeepEqual(battery.parseUsage('not json'), {}, 'usage reads a broken file as empty')

assert(
  battery.shouldAnnounceChargerConnected(true, false, true, battery.chargerAnnounceMinMs),
  'battery announces a charger connected after time on battery'
)
assert(
  !battery.shouldAnnounceChargerConnected(true, false, true, battery.chargerAnnounceMinMs - 1),
  'battery ignores a power-source flap shorter than the announce window'
)
assert(
  !battery.shouldAnnounceChargerConnected(true, false, false, 5000),
  'battery does not announce a charger when no battery is present'
)
assert(
  !battery.shouldAnnounceChargerConnected(false, false, true, 5000),
  'battery does not announce when already on external power'
)
assert(
  !battery.shouldAnnounceChargerConnected(true, true, true, 5000),
  'battery does not announce while still on battery'
)
assert(
  !battery.shouldAnnounceChargerConnected(false, true, true, 5000),
  'battery does not announce when the charger is removed'
)

const minMs = battery.chargerAnnounceMinMs
let plugged = battery.stepChargerAnnounce({ onBattery: true, sinceMs: 0, pending: false }, false, true, minMs)
assert(plugged.announce && plugged.pending, 'a long battery stretch qualifies the charger toast')
let blip = battery.stepChargerAnnounce(plugged, true, true, minMs + 200)
assert(!blip.announce && blip.pending, 'a power blip keeps the charger confirmation pending')
let back = battery.stepChargerAnnounce(blip, false, true, minMs + 400)
assert(back.announce, 'reconnecting inside the window still announces the charger')
let stayed = battery.stepChargerAnnounce(blip, true, true, minMs + 200 + minMs)
assert(!stayed.pending && !stayed.announce, 'staying on battery through the window drops the confirmation')
let flap = battery.stepChargerAnnounce({ onBattery: false, sinceMs: -1, pending: false }, true, true, 0)
flap = battery.stepChargerAnnounce(flap, false, true, minMs - 1)
assert(!flap.announce, 'a flap that never qualified does not announce a charger')
JS

if command -v quickshell >/dev/null && command -v dbus-run-session >/dev/null; then
  if ! output=$(timeout 15 dbus-run-session -- /usr/bin/python3 \
    "$SHELL_TEST_DIR/fixtures/battery-charge-limit.py" "$ROOT" 2>&1); then
    fail "charge-limit failure waits for a new battery event before retrying" "$output"
  fi
  pass "charge-limit failure waits for a new battery event before retrying"
else
  skip "Quickshell and dbus-run-session are needed for the charge-limit retry fixture"
fi
