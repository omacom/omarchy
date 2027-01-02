#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const power = requireFromRoot('shell/plugins/panels/power/Model.js')
const states = { Charging: 1, Discharging: 2, FullyCharged: 3, PendingCharge: 4 }

assertEqual(power.selectProfileIndex(0, 1, ['balanced', 'performance']), 1, 'power advances profile selection')
assertEqual(power.selectProfileIndex(1, 1, ['balanced', 'performance']), 1, 'power clamps profile selection')

assertDeepEqual(power.parseKeyValue('time\t2:00\nenergy\t42\n'), { time: '2:00', energy: '42' }, 'power parses key-value output')
assertDeepEqual(
  power.parseProfiles('power-saver\t0\nbalanced\t1\nperformance\t0\n', 5),
  { profiles: ['power-saver', 'balanced', 'performance'], activeProfile: 'balanced', profileIndex: 2 },
  'power parses profile output and clamps selection'
)

assert(power.profileIcon('performance').length > 0, 'power maps profile icons')
assertEqual(power.batteryFraction({ isPresent: true, percentage: 1.5 }), 1, 'power clamps battery fraction')

// Without the shared battery service, one widget per screen must not mean one
// omarchy-battery-status per screen: every instance elects the same first
// peer as the read's owner, and a bar without moduleWidgets elects itself.
const widgetA = { name: 'a' }
const widgetB = { name: 'b' }
const widgetC = { name: 'c' }
assertEqual(power.batteryReadOwner([widgetA, widgetB, widgetC], widgetA), widgetA, 'power elects the first widget as the battery read owner')
assertEqual(power.batteryReadOwner([widgetA, widgetB, widgetC], widgetB), widgetA, 'power routes a second screen\'s battery read through the first widget')
assertEqual(power.batteryReadOwner([widgetA, widgetB, widgetC], widgetC), widgetA, 'power routes a third screen\'s battery read through the first widget')
assertEqual(power.batteryReadOwner([], widgetB), widgetB, 'power elects itself when no peer list exists')
assertEqual(power.batteryReadOwner(undefined, widgetB), widgetB, 'power elects itself when the bar reports no peers')

assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.PendingCharge }, false, states, undefined, undefined, '75-80%'), 'power detects threshold by pending charge state')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0, state: states.PendingCharge }, false, states, undefined, undefined, '75-80%'), 'power does not flag a pack below the hold band as threshold')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.5, state: states.PendingCharge }, false, states, undefined, undefined, ''), 'power does not flag pending charge as threshold without a limit')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.5, state: states.PendingCharge }, false, states, undefined, 'on', '', 'firmware'), 'power treats an enabled firmware cap as a hold')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.5, state: states.PendingCharge }, false, states, undefined, undefined, '0-100%'), 'power reads a 100% end threshold as no limit')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.PendingCharge }, false, states, undefined, undefined, '80%'), 'power holds at a single-value threshold')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.7, state: states.PendingCharge }, false, states, undefined, undefined, '80%'), 'power does not hold below a single-value threshold')
assertEqual(power.chargeHoldFloor('0-80%'), 0.8, 'power reads a zero start threshold as no start band')
assertEqual(
  power.modeLabel({ isPresent: true, percentage: 0, state: states.PendingCharge }, false, states, undefined, undefined, undefined, '75-80%'),
  'Not charging',
  'power labels a stopped pack below the band as not charging'
)
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0.1, timeToFull: 120 }, false, states, undefined, undefined, '75-80%'), 'power detects threshold by stalled charging')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, false, states, undefined, undefined, '75-80%'), 'power does not flag active charging as threshold')

// A stalled charge is only a hold when a limit is there to hold it, and only
// once the pack has reached that limit. omarchy-battery-status gates its own
// charging branch the same way; these two layers describe the same battery.
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0.1, timeToFull: 120 }, false, states, undefined, undefined, ''), 'power does not flag a stalled charge as threshold without a limit')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 0.1, timeToFull: 120 }, false, states, undefined, undefined, '75-80%'), 'power does not flag a stalled charge below the limit as threshold')
assertEqual(
  power.modeLabel({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 0.1, timeToFull: 120 }, false, states, undefined, undefined, undefined, '75-80%'),
  'Charging',
  'power labels a slow charge below the limit as charging'
)

// FullyCharged short of full is the same claim: with no limit configured it is
// a worn pack reporting its own ceiling, not a hold.
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.FullyCharged }, false, states, undefined, undefined, '75-80%'), 'power detects a limit holding below full')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.FullyCharged }, false, states, undefined, undefined, ''), 'power does not flag a worn pack reporting full early as threshold')
assertEqual(
  power.modeLabel({ isPresent: true, percentage: 0.8, state: states.FullyCharged }, false, states, undefined, undefined, undefined, ''),
  'Fully charged',
  'power labels a worn pack reporting full early as fully charged'
)

assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0 }, false, states, false, undefined, '75-80%'), 'power ignores stale charge rate after plugging in at the threshold')
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0 }, false, states, false, undefined, '75-80%'),
  power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 1 }, false, states, true, undefined, '75-80%'),
  'power shows charging icon while the charge rate is not fresh yet'
)
assertEqual(power.modeLabel({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0 }, false, states, undefined, false, undefined, '75-80%'), 'Charging', 'power labels charging while the charge rate is not fresh yet')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.5, state: states.Discharging }, false, states, undefined, undefined, ''), 'power does not flag discharging as threshold')
assertEqual(power.modeLabel({ isPresent: true, percentage: 1, state: states.FullyCharged }, false, states, undefined, undefined, undefined, ''), 'Fully charged', 'power labels full battery')
assertEqual(power.localizeReading('13.1W'), '13.1W', 'power keeps battery readings in English digits by default')
assertEqual(power.localizeReading('75-80%', function(v, d) { return '<' + v + '>' }), '<75>-<80>%', 'power localizes every number in a battery reading')
assertEqual(power.localizeReading('13.10W', function(v, d) { return v.toFixed(d).replace('.', ',') }), '13,10W', 'power keeps a reading\'s decimals when localizing')
assertEqual(power.localizeReading(undefined), '', 'power reads a missing battery field as empty')
assertEqual(power.modeLabel({ isPresent: true, percentage: 0.5, state: states.PendingCharge }, false, states, undefined, undefined, undefined, ''), 'Not charging', 'pending charge without a limit is not charging')
assertEqual(power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.PendingCharge }, false, states, undefined, undefined, ''), power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Discharging }, true, states, undefined, undefined, ''), 'stopped battery uses a level icon without charging bolt')
assertEqual(power.modeLabel({ isPresent: true, percentage: 0.5, state: states.Discharging }, true, states, undefined, undefined, undefined, ''), 'On battery', 'power labels battery mode')
assertEqual(power.modeLabel({ isPresent: true, percentage: 0.5, state: states.Discharging }, false, states, undefined, undefined, undefined, ''), 'Charging', 'power treats external power as newer than stale discharging state')
assert(power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging }, false, states, undefined, undefined, '').length > 0, 'power maps battery icons')
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Discharging }, false, states, undefined, undefined, ''),
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, false, states, undefined, undefined, ''),
  'power shows charging icon when external power is present before battery state refreshes'
)
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging }, true, states, undefined, undefined, ''),
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Discharging }, true, states, undefined, undefined, ''),
  'power shows battery icon when unplugged before battery state refreshes'
)

assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0, timeToFull: 0 }, false, states, true, 'off'), 'power does not flag stalled charging as threshold when limit is off')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0, timeToFull: 0 }, false, states, true, 'once'), 'power does not flag stalled charging as threshold during a one-time top-up')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0, timeToFull: 0 }, false, states, true, 'on'), 'power flags stalled charging as threshold when limit is on')
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0, timeToFull: 0 }, false, states, true, 'off'),
  power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, false, states, true, 'off'),
  'power keeps charging icon when limit is off and charge rate is low'
)
assertEqual(
  power.modeLabel({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0, timeToFull: 0 }, false, states, undefined, true, 'once'),
  'Charging',
  'power keeps charging label during a one-time top-up when charge rate is low'
)

assertEqual(power.chargeLimitFraction({ limit_mode: 'threshold', limit_end: '80' }), 0.8, 'power computes numeric charge limit fraction for the bar tick')
assertEqual(power.chargeLimitFraction({ limit_mode: 'firmware', limit_end: '80' }), 0, 'power omits bar tick for firmware-only conservation mode')
assertEqual(power.chargeLimitLabel({ limit_mode: 'threshold', limit_end: '80' }), 'Charge to only 80%', 'power formats charge limit label with cap percentage')
assertEqual(power.chargeLimitLabel({ limit_mode: 'firmware' }), 'Charge limit', 'power omits percentage on firmware-only charge limit label')

assertEqual(
  power.formatSleepShort({ sleep_duration: '8h 12m', sleep_drain_pct_hr: '0.4%/h', sleep_drain_w: '0.3W', sleep_mode: 's2idle', sleep_s0ix: '97%' }),
  '0.3W',
  'power shows deep sleep wattage in battery history'
)
assertEqual(
  power.formatSleepShort({ sleep_duration: '3h', sleep_drain_pct_hr: '0.2%/h', sleep_mode: 'deep' }),
  '0.2%/h',
  'power falls back to %/h when sleep wattage is unavailable'
)
assertEqual(
  power.formatSleepTooltip({ sleep_duration: '8h 12m', sleep_drain_pct: '3.3%', sleep_drain_pct_hr: '0.4%/h', sleep_drain_w: '0.3W', sleep_mode: 's2idle', sleep_s0ix: '97%' }),
  '8h 12m · −3.3% · 0.4%/h · 0.3W · S0ix 97%',
  'power puts full sleep drain breakdown and S0ix in tooltip'
)
assertEqual(
  power.formatSleepTooltip({ sleep_duration: '3h', sleep_drain_pct_hr: '0.2%/h', sleep_mode: 'deep' }),
  '3h · 0.2%/h',
  'power omits S0ix for non-s2idle sleeps'
)
for (const mode of ['deep', 's2idle']) {
  const cxsd = { sleep_duration: '10m', sleep_mode: mode, sleep_cxsd: '65%' }
  assertEqual(power.formatSleepTooltip(cxsd), '10m · CXSD 65%', 'power identifies CXSD in ' + mode)
  assert(!power.isLowS0ix(cxsd), 'CXSD does not trigger an S0ix warning')
}
assertEqual(power.formatSleepShort({}), '', 'power hides sleep reading when empty')
assertEqual(power.formatStandbyRemaining({ sleep_standby_hours: '148.3' }), '6d 4h', 'power formats remaining standby in days and hours')
assertEqual(power.formatStandbyRemaining({ sleep_standby_hours: '48.0' }), '2d', 'power drops zero hours on exact standby days')
assertEqual(power.formatStandbyRemaining({ sleep_standby_hours: '14.2' }), '14h', 'power formats under-a-day standby in hours')
assertEqual(power.formatStandbyRemaining({ sleep_standby_hours: '0.4' }), '24m', 'power formats under-an-hour standby in minutes')
assertEqual(power.formatStandbyRemaining({}), '', 'power returns empty standby when unmeasured')
assert(power.isLowS0ix({ sleep_mode: 's2idle', sleep_s0ix: '64%' }), 'power flags low S0ix residency under 80%')
assert(!power.isLowS0ix({ sleep_mode: 's2idle', sleep_s0ix: '97%' }), 'power does not flag healthy S0ix residency')
assert(!power.isLowS0ix({ sleep_mode: 'deep', sleep_s0ix: '0%' }), 'power ignores S0ix outside s2idle')

assertDeepEqual(
  power.moveFocus('profile', 1, 0, -1, true, false, 3),
  { focusRow: 'limit', profileIndex: 1 },
  'power moves keyboard focus up from profile row to charge limit toggle'
)
assertDeepEqual(
  power.moveFocus('profile', 1, 0, -1, true, true, 3),
  { focusRow: 'topup', profileIndex: 1 },
  'power moves keyboard focus up from profile row to top-up button when visible'
)
assertDeepEqual(
  power.moveFocus('topup', 1, 0, -1, true, true, 3),
  { focusRow: 'limit', profileIndex: 1 },
  'power moves keyboard focus up from top-up button to charge limit toggle'
)
assertDeepEqual(
  power.moveFocus('limit', 1, 0, 1, true, true, 3),
  { focusRow: 'topup', profileIndex: 1 },
  'power moves keyboard focus down from charge limit toggle to top-up button'
)
assertDeepEqual(
  power.moveFocus('limit', 1, 1, 0, true, false, 3),
  { focusRow: 'limit', profileIndex: 1 },
  'power leaves profile index untouched on sideways key while on charge limit toggle'
)
assertDeepEqual(
  power.moveFocus('profile', 0, 0, 1, false, false, 3),
  { focusRow: 'profile', profileIndex: 1 },
  'power keeps profile-row vertical movement when charge limit is unsupported'
)
const hour = 3600
const now = 500 * hour + 120
const chart = power.usageChart({
  [497 * hour]: { screen: 1800, plugged: 0, level: 60 },
  [500 * hour]: { screen: 120, plugged: 3600, level: 90 },
  [470 * hour]: { screen: 3600, plugged: 0, level: 10 }
}, now)
assertEqual(chart.columns.length, 24, 'power charts the last 24 hours')
assertEqual(chart.columns[23].start, 500 * hour, 'power ends the chart at the current hour')
assertEqual(chart.columns[19].level, -1, 'power leaves hours before the first reading empty')
assertDeepEqual(chart.columns.slice(21).map(c => [c.level, c.measured]), [[70, false], [80, false], [90, true]], 'power draws unmeasured hours on the line between readings')
assertEqual(chart.screen, 1920, 'power totals screen-on time within the window')
assertEqual(chart.columns[23].change, 10, 'power reports the change against the hour before')
assertEqual(power.usageChart({ [499 * hour]: { level: 60, used: 5 }, [500 * hour]: { level: 60, used: 15 }, [470 * hour]: { used: 9 } }, now).used, 20, 'power totals the battery used within the window')

JS
