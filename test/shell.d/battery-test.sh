#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const battery = requireFromRoot('shell/plugins/services/battery/BatteryModel.js')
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
let usage = battery.recordUsage({}, null, { at: at(0, 3000), plugged: false, screenOn: true, level: 80 }, 90).history
assertDeepEqual(usage, { [at(0, 0)]: { screen: 0, plugged: 0, used: 0, level: 80 } }, 'usage starts with the level and no time')
usage = battery.recordUsage(usage, { at: at(0, 3570), plugged: false, screenOn: true, level: 80 }, { at: at(1, 30), plugged: false, screenOn: true, level: 79 }, 90).history
assertEqual(usage[at(0, 0)].screen, 30, 'usage credits screen time up to the hour boundary')
assertDeepEqual(usage[at(1, 0)], { screen: 30, plugged: 0, used: 1, level: 79 }, 'usage credits the rest to the new hour')
const dipped = battery.recordUsage(usage, { at: at(1, 30), plugged: true, screenOn: true, level: 60 }, { at: at(1, 60), plugged: true, screenOn: true, level: 79 }, 90).history
assertEqual(dipped[at(1, 0)].used, 1, 'usage keeps a drop that was charged back within the hour')

const slept = battery.recordUsage(usage, { at: at(1, 30), plugged: true, screenOn: true }, { at: at(4, 0), plugged: true, screenOn: true, level: 100 }, 90).history
assertEqual(slept[at(2, 0)].screen, 0, 'usage counts no screen time across a suspend')
assertEqual(slept[at(2, 0)].plugged, H, 'usage counts a suspend plugged in at both ends as on power')
assertEqual(slept[at(2, 0)].level, undefined, 'usage has no level for an hour spent asleep')
const unplugged = battery.recordUsage(usage, { at: at(1, 30), plugged: true, screenOn: true }, { at: at(4, 0), plugged: false, screenOn: true, level: 70 }, 90).history
assertEqual(unplugged[at(2, 0)], undefined, 'usage does not count a suspend that ended unplugged as on power')

const aged = battery.recordUsage(usage, { at: at(30, 0), plugged: false, screenOn: false }, { at: at(30, 30), plugged: false, screenOn: false, level: 50 }, 90).history
assertDeepEqual(Object.keys(aged), [String(at(30, 0))], 'usage drops hours older than a day')
assertEqual(battery.recordUsage(usage, { at: at(1, 30), plugged: false, screenOn: false, level: 79 }, { at: at(60, 0), plugged: false, screenOn: false, level: 20 }, 90).history[at(60, 0)].used, 0, 'usage leaves out a drop that spans more than the day it keeps')
assertDeepEqual(battery.parseUsage('not json'), {}, 'usage reads a broken file as empty')

// Usage persistence: flush on whole-percent level change, hour rollover, or 5-minute interval.
assert(battery.shouldSaveUsage(null, { at: at(1, 30), level: 30 }, false), 'usage saves its first record')
assert(!battery.shouldSaveUsage({ at: at(1, 30), level: 30 }, { at: at(1, 60), level: 30.2 }, false), 'usage skips unchanged 30-second ticks')
assert(!battery.shouldSaveUsage({ at: at(1, 30), level: 30.4 }, { at: at(1, 60), level: 30.6 }, false), 'usage skips sub-percent jitter across a .5 rounding boundary')
assert(battery.shouldSaveUsage({ at: at(1, 30), level: 30 }, { at: at(1, 60), level: 31 }, false), 'usage saves when a whole percentage point changes')
assert(battery.shouldSaveUsage({ at: at(1, 30), level: 30 }, { at: at(1, 330), level: 30 }, false), 'usage saves after 5 minutes even at the same level')
assert(battery.shouldSaveUsage({ at: at(1, 3590), level: 30 }, { at: at(2, 10), level: 30 }, false), 'usage saves on hour rollover')
assert(battery.shouldSaveUsage({ at: at(1, 30), level: 30 }, { at: at(1, 40), level: 30 }, true), 'usage saves when forced by power or screen change')
assert(battery.shouldSaveUsage({ at: at(1, 60), level: 30 }, { at: at(1, 30), level: 30 }, false), 'usage saves when the clock steps backward')

// Clock jump vs real suspend using CLOCK_BOOTTIME (/proc/uptime).
assertEqual(battery.parseUptime('475.37 3360.17\n'), 475, 'usage parses CLOCK_BOOTTIME seconds from /proc/uptime')
assertEqual(battery.parseUptime(''), -1, 'usage reads missing uptime as unavailable')

const beforeNtp = { [at(0, 0)]: { screen: 30, plugged: 30, used: 0, level: 33 } }
const afterJump = battery.recordUsage(
  beforeNtp,
  { at: at(0, 2700), boot: 30, plugged: true, screenOn: true, level: 33 },
  { at: at(23, 1300), boot: 60, plugged: true, screenOn: true, level: 39 },
  90
)
assertDeepEqual(
  afterJump.history,
  { [at(23, 0)]: { screen: 30, plugged: 30, used: 0, level: 39 } },
  'usage drops pre-jump buckets and credits only elapsed boot time across a forward clock jump'
)

assertDeepEqual(
  battery.recordUsage(
    { [at(10, 0)]: { screen: 60, plugged: 0, used: 0, level: 70 } },
    { at: at(10, 600), boot: 200, plugged: false, screenOn: true, level: 70 },
    { at: at(8, 630), boot: 230, plugged: false, screenOn: true, level: 70 },
    90
  ).history,
  { [at(8, 0)]: { screen: 30, plugged: 0, used: 0, level: 70 } },
  'usage drops pre-jump buckets and credits elapsed boot time across a backward clock jump'
)

const sameHourHeld = { at: at(1, 630), boot: 100, plugged: true, screenOn: true, level: 55 }
const sameHourNow = { ...sameHourHeld, at: at(1, 780), boot: 130 }
const sameHour = battery.recordUsage(beforeNtp, sameHourHeld, sameHourNow, 90, { at: at(1, 600), level: 55 })
assert(sameHour.persist, 'usage saves cleared history after a same-hour clock correction')

const beforeSleep = { [at(1, 0)]: { screen: 30, plugged: 30, used: 0, level: 80 } }
const afterSleep = battery.recordUsage(
  beforeSleep,
  { at: at(1, 30), boot: 100, plugged: true, screenOn: true, level: 80 },
  { at: at(4, 0), boot: 100 + 3 * H - 30, plugged: true, screenOn: true, level: 100 },
  90
)
assertEqual(afterSleep.history[at(1, 0)].level, 80, 'usage keeps prior history across a real suspend')
assertEqual(afterSleep.history[at(2, 0)].screen, 0, 'usage keeps screen-off accounting during a real suspend with boot time')
assertEqual(afterSleep.history[at(2, 0)].plugged, H, 'usage keeps plugged-in accounting during a real suspend with boot time')

JS

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const qml = fs.readFileSync(path.join(root, 'shell/plugins/services/battery/Service.qml'), 'utf8')
const state = { lowBatteryClearPending: false }
const persisted = { notifiedLowBattery: false }
const dismissal = { running: false, command: [] }
let next = { notifiedLowBattery: false, notify: false }
let warnings = 0
const context = vm.createContext({ root: state, persisted, clearWarningProcess: dismissal, UPower: {}, UPowerDeviceState: {}, batteryThreshold: 10, BatteryModel: { shouldWarnLowBattery: () => next, isDischarging: () => !next.charging }, sendLowBatteryWarning: () => warnings++ })
for (const name of ['checkBattery', 'clearLowBatteryWarning']) {
  const match = qml.match(new RegExp('function ' + name + '\\(([^)]*)\\) \\{([\\s\\S]*?)\\n  \\}'))
  assert(match, name + ' exists')
  state[name] = vm.runInContext('(function(' + match[1] + ') {' + match[2] + '})', context)
  context[name] = state[name]
}
state.checkBattery()
assertEqual(dismissal.running, false, 'AC startup without a warning does not dismiss anything')
next = { notifiedLowBattery: true, notify: true, level: 5 }
state.checkBattery()
assertEqual(warnings, 1, 'low battery sends warning')
next = { notifiedLowBattery: false, notify: false }
state.checkBattery()
assertDeepEqual(dismissal.command, ['omarchy-battery-low', '--dismiss'], 'leaving low battery invokes dismissal from checkBattery')
assertEqual(state.lowBatteryClearPending, true, 'notification insertion race retains dismissal intent')
dismissal.command = []
state.checkBattery()
assertDeepEqual(dismissal.command, [], 'busy dismissal process is not overwritten')
dismissal.running = false
state.checkBattery()
assertEqual(dismissal.running, true, 'next poll retries dismissal after busy or silently timed-out process')
next = { notifiedLowBattery: true, notify: true, level: 5 }
state.checkBattery()
assertEqual(state.lowBatteryClearPending, false, 'new low-battery episode cancels old dismissal intent')
assertEqual(warnings, 1, 'new warning waits for the in-flight dismissal')
assertEqual(persisted.notifiedLowBattery, false, 'deferred warning remains eligible for the exit-handler recheck')
dismissal.running = false
state.checkBattery()
assertEqual(warnings, 2, 'new warning is sent after dismissal finishes')
dismissal.running = false
next = { notifiedLowBattery: true, notify: false, level: 5, charging: true }
dismissal.command = []
state.checkBattery()
assertDeepEqual(dismissal.command, ['omarchy-battery-low', '--dismiss'], 'plugging in below the threshold dismisses the warning')
for (let i = 0; i < 5; i++) {
  dismissal.running = false
  state.checkBattery()
}
assertEqual(state.lowBatteryClearPending, false, 'dismissal stops after a few attempts')
assertEqual(dismissal.running, false, 'no further dismissal runs while charging')
JS

dismiss_tmp=$(mktemp -d)
trap 'rm -rf "$dismiss_tmp"' EXIT
cat >"$dismiss_tmp/omarchy-notification-dismiss" <<'SH'
#!/bin/bash
printf '%s\n' "$@"
SH
chmod +x "$dismiss_tmp/omarchy-notification-dismiss"
printf '%s\n' da >"$dismiss_tmp/language"
title=$(jq -r '."battery.lowTitle"' "$ROOT/default/i18n/da/cli.json")
dismissed=$(PATH="$dismiss_tmp:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_LANGUAGE_FILE="$dismiss_tmp/language" bash "$ROOT/bin/omarchy-battery-low" --dismiss)
[[ $dismissed == "$title" ]] ||
  fail "battery warning dismisses the translated CLI title" "expected [$title], got [$dismissed]"
pass "battery warning dismisses the translated CLI title"
