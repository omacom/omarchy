#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const battery = requireFromRoot('shell/plugins/services/battery/BatteryModel.js')
const batteryAlert = requireFromRoot('shell/plugins/battery-alert/Model.js')
const discharging = 1
const charging = 2

assert(batteryAlert.isCritical({ isPresent: true, percentage: 0.049, state: discharging }, discharging, 5), 'battery alert activates below five percent')
assert(!batteryAlert.isCritical({ isPresent: true, percentage: 0.05, state: discharging }, discharging, 5), 'battery alert stays hidden at five percent')
assert(!batteryAlert.isCritical({ isPresent: true, percentage: 0.049, state: charging }, discharging, 5), 'battery alert stays hidden while charging')
assert(batteryAlert.startedCharging(false, { isPresent: true, state: charging }, charging), 'battery alert detects charging start')
assert(!batteryAlert.startedCharging(true, { isPresent: true, state: charging }, charging), 'battery alert does not repeat charging notification')
assertEqual(batteryAlert.batteryHealthPercent('percentage\t4%\nhealth\t79%\n'), 79, 'battery alert reads health from battery status')
assertEqual(batteryAlert.batteryHealthPercent('percentage\t4%\n'), -1, 'battery alert handles missing health data')
assertEqual(batteryAlert.batteryHealthPercent('health\t101%\n'), -1, 'battery alert rejects invalid health data')
assertEqual(batteryAlert.healthAdviceKey(79), 'degraded', 'battery alert recommends service below 80 percent health')
assertEqual(batteryAlert.healthAdviceKey(80), 'good', 'battery alert treats 80 percent health as good')
assertEqual(batteryAlert.healthAdviceKey(-1), 'unavailable', 'battery alert gives no health advice without a reading')
assert(batteryAlert.shouldShow(true, false, false), 'battery alert shows while critical')
assert(!batteryAlert.shouldShow(true, false, true), 'battery alert stays dismissed while critical')
assert(batteryAlert.shouldShow(false, true, false), 'battery alert can be previewed')
assert(batteryAlert.shouldShow(true, true, true), 'preview remains visible without clearing a real-alert dismissal')
assert(batteryAlert.shouldLatchDismissal(false, false), 'dismissing the real alert latches dismissal')
assert(!batteryAlert.shouldLatchDismissal(true, false), 'dismissing a preview does not suppress a future real alert')
assert(batteryAlert.shouldLatchDismissal(true, true), 'dismissing a preview during a critical battery latches dismissal')
assert(!batteryAlert.shouldShow(true, false, batteryAlert.shouldLatchDismissal(true, true)), 'dismissing preview hides a real alert that became critical')
assert(!batteryAlert.shouldShow(false, false, true), 'battery alert stays hidden after dismissal')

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
