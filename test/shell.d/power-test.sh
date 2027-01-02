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

assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.PendingCharge }, false, states), 'power detects threshold by pending charge state')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0.1, timeToFull: 120 }, false, states), 'power detects threshold by stalled charging')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, false, states), 'power does not flag active charging as threshold')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0, timeToFull: 0 }, false, states, false), 'power does not read a rate from before the charger arrived as a threshold')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 0, timeToFull: 0 }, false, states, true), 'power detects threshold by stalled charging once the rate is fresh')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.PendingCharge }, false, states, false), 'power detects threshold by pending charge state before the rate is fresh')
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 0, timeToFull: 0 }, false, states, false),
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, false, states),
  'power shows charging icon while the charge rate is not fresh yet'
)
assertEqual(power.modeLabel({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 0 }, false, states, undefined, false), 'Charging', 'power labels charging while the charge rate is not fresh yet')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.5, state: states.Discharging }, false, states), 'power does not flag discharging as threshold')
assertEqual(power.modeLabel({ isPresent: true, percentage: 1, state: states.FullyCharged }, false, states), 'Fully charged', 'power labels full battery')
assertEqual(power.localizeReading('13.1W'), '13.1W', 'power keeps battery readings in English digits by default')
assertEqual(power.localizeReading('75-80%', function(v, d) { return '<' + v + '>' }), '<75>-<80>%', 'power localizes every number in a battery reading')
assertEqual(power.localizeReading('13.10W', function(v, d) { return v.toFixed(d).replace('.', ',') }), '13,10W', 'power keeps a reading\'s decimals when localizing')
assertEqual(power.localizeReading(undefined), '', 'power reads a missing battery field as empty')
assertEqual(power.modeLabel({ isPresent: true, percentage: 0.5, state: states.Discharging }, true, states), 'On battery', 'power labels battery mode')
assertEqual(power.modeLabel({ isPresent: true, percentage: 0.5, state: states.Discharging }, false, states), 'On battery', 'power trusts discharging state over a stale onBattery flag')
assert(power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging }, false, states).length > 0, 'power maps battery icons')
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Discharging }, false, states),
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Discharging }, true, states),
  'power shows the discharging icon while the battery is discharging on AC'
)
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, true, states),
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, false, states),
  'power shows the charging icon while the battery state is charging'
)
assert(
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, true, states) !==
    power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Discharging }, true, states),
  'power charging icon differs from the discharging icon at the same level'
)
assertEqual(
  power.modeLabel({ isPresent: true, percentage: 0.4, state: states.Charging }, true, states),
  'Charging',
  'power labels charging from device state when onBattery is still true'
)
assertEqual(
  power.modeLabel({ isPresent: true, percentage: 1, state: states.Charging }, false, states),
  'Fully charged',
  'power keeps a full battery labeled fully charged while it reports charging'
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

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const source = fs.readFileSync(root + '/shell/plugins/panels/power/Panel.qml', 'utf8')
const Model = requireFromRoot('shell/plugins/panels/power/Model.js')
const Numbers = requireFromRoot('shell/Commons/Numbers.js')
const strings = JSON.parse(fs.readFileSync(root + '/default/i18n/en/shell.json', 'utf8'))
const states = { Unknown: 0, Charging: 1, Discharging: 2, FullyCharged: 3, PendingCharge: 4, PendingDischarge: 5 }

// Evaluate the real bindings with synthetic UPower inputs; this checks
// presentation wiring, not Qt rendering or signal delivery.
function binding(name) {
  const match = source.match(new RegExp('^  readonly property \\w+ ' + name + ': (\\{[\\s\\S]*?^  \\}|\\[[\\s\\S]*?^  \\]|[^\\n]+)', 'm'))
  if (!match) fail('power panel declares the ' + name + ' binding')
  return match[1].startsWith('{') ? '(function() ' + match[1] + ')()' : match[1]
}

const panel = {
  Model,
  Commons: { I18n: {
    t: (key, fallback) => key === 'power.holdingAt'
      ? { arg: reading => strings[key].replace('%1', reading) }
      : strings[key] || fallback || key,
    formatNumber: (value, decimals) => Numbers.format(value, decimals, ".", "0")
  } },
  Style: { reduceMotion: false },
  chargeRateFresh: true,
  activeChargeLimit: 'on',
  UPowerDeviceState: states,
  UPower: { displayDevice: null, onBattery: false },
  batteryInfo: { time: '2:00', rate: '8 W', threshold: '80%' },
  phraseIndex: 0,
  opened: true
}
panel.root = panel
const context = vm.createContext(panel)
const evaluate = expression => vm.runInContext(expression, context)
for (const name of ['upowerStates', 'batteryIcon', 'modeLabel', 'reading']) {
  const match = source.match(new RegExp('^  function ' + name + '\\(([^)]*)\\) (\\{[\\s\\S]*?^  \\})', 'm'))
  if (!match) fail('power panel declares ' + name)
  panel[name] = evaluate('(function(' + match[1] + ') ' + match[2] + ')')
}
for (const name of ['batteryPresent', 'fullyCharged', 'discharging', 'chargeThresholdActive', 'batteryFull', 'batteryFlowIdle', 'batteryFraction', 'charging', 'chargingPhrases', 'onBatteryPhrases', 'activePhrases', 'rotatingPhrases', 'heroStatusText']) {
  const expression = binding(name)
  Object.defineProperty(panel, name, { get: () => evaluate(expression) })
}
const stats = [...source.matchAll(/InfoPair \{\s+label: ([^\n]+)\n\s+value: ([^\n]+)\n\s+\}/g)]
const timeRow = stats.find(row => row[1].includes('power.timeLeft'))
const rateRow = stats.find(row => row[1].includes('power.discharging'))
if (!timeRow || !rateRow) fail('power panel exposes the time and rate rows')
const hero = source.match(/id: heroStatus\s+textFormat:[^\n]+\s+text: ([^\n]+)/)
const pulse = source.match(/SequentialAnimation on opacity \{\s+running: ([^\n]+)/)
if (!hero || !pulse) fail('power panel exposes the hero text and charging pulse bindings')

function display(state, onBattery, extra = {}) {
  panel.UPower.onBattery = onBattery
  panel.UPower.displayDevice = { isPresent: true, percentage: 0.5, changeRate: 1, timeToFull: 120, state, ...extra }
  return {
    charging: panel.charging,
    discharging: panel.discharging,
    hero: evaluate(hero[1]),
    timeLabel: evaluate(timeRow[1]),
    timeValue: evaluate(timeRow[2]),
    rateLabel: evaluate(rateRow[1]),
    rateValue: evaluate(rateRow[2]),
    pulse: evaluate(pulse[1])
  }
}

const draining = {
  charging: false, discharging: true, hero: panel.onBatteryPhrases[0].toUpperCase(),
  timeLabel: strings['power.timeLeft'], timeValue: '2:00', rateLabel: strings['power.discharging'], rateValue: '8 W', pulse: false
}
assertDeepEqual(display(states.Discharging, false), draining, 'discharging on AC drives the on-battery hero, time and rate labels, and no pulse')
const drainingIcon = panel.batteryIcon()
assertEqual(panel.modeLabel(), strings['power.onBattery'], 'discharging on AC keeps the mode label on battery')
assertDeepEqual(display(states.Discharging, true), draining, 'ordinary discharging has the same panel presentation')
assertEqual(panel.batteryIcon(), drainingIcon, 'discharging on AC has the ordinary discharging icon')

const charging = {
  charging: true, discharging: false, hero: panel.chargingPhrases[0].toUpperCase(),
  timeLabel: strings['power.timeToFull'], timeValue: '2:00', rateLabel: strings['power.charging'], rateValue: '8 W', pulse: true
}
assertDeepEqual(display(states.Charging, true), charging, 'charging with a stale onBattery flag drives the charging hero, labels, and pulse')
const chargingIcon = panel.batteryIcon()
assertEqual(panel.modeLabel(), strings['power.charging'], 'charging with a stale daemon flag keeps the charging mode label')
assert(chargingIcon !== drainingIcon, 'charging and discharging use different icons at the same percentage')
assertDeepEqual(display(states.Charging, false), charging, 'ordinary charging has the same panel presentation')
assertEqual(panel.batteryIcon(), chargingIcon, 'charging with a stale daemon flag has the ordinary charging icon')

for (const state of [states.Unknown, states.PendingCharge, states.PendingDischarge]) {
  assertDeepEqual(display(state, true), draining, 'state ' + state + ' falls back to onBattery throughout the panel')
}
for (const state of [states.Unknown, states.PendingDischarge]) {
  assertDeepEqual(display(state, false), charging, 'state ' + state + ' keeps the charging presentation on external power')
}
assertDeepEqual(display(states.FullyCharged, false, { percentage: 1 }), {
  charging: false, discharging: false, hero: strings['power.fullyCharged'].toUpperCase(),
  timeLabel: strings['power.timeToFull'], timeValue: '-', rateLabel: strings['power.charging'], rateValue: '-', pulse: false
}, 'fully charged presentation stays idle without a pulse')
assertDeepEqual(display(states.PendingCharge, false), {
  charging: false, discharging: false, hero: strings['power.holdingAt'].replace('%1', '80%').toUpperCase(),
  timeLabel: strings['power.chargeLimit'], timeValue: '80%', rateLabel: strings['power.batteryState'], rateValue: strings['power.holding'], pulse: false
}, 'charge-threshold presentation keeps its holding labels and no pulse')
panel.chargeRateFresh = false
assertDeepEqual(display(states.Charging, false, { changeRate: 0, timeToFull: 0 }), charging, 'a stale zero rate keeps the charging presentation while the rate settles')
assertEqual(panel.batteryIcon(), chargingIcon, 'the charging icon receives the rate freshness guard')
assertEqual(panel.modeLabel(), strings['power.charging'], 'the mode label receives the rate freshness guard')
panel.chargeRateFresh = true
assertEqual(display(states.Charging, false, { changeRate: 0, timeToFull: 0 }).hero, strings['power.holdingAt'].replace('%1', '80%').toUpperCase(), 'a settled zero rate still identifies a held charge')
panel.activeChargeLimit = 'once'
assertDeepEqual(display(states.Charging, false, { changeRate: 0, timeToFull: 0 }), charging, 'one-time top-up never shows a stalled charging rate as a hold')
assertEqual(panel.batteryIcon(), chargingIcon, 'the charging icon respects the top-up mode')
assertEqual(panel.modeLabel(), strings['power.charging'], 'the mode label respects the top-up mode')
display(states.Discharging, true, { isPresent: false })
assert(!panel.batteryPresent && !panel.charging && !panel.discharging, 'an absent battery activates neither flow state')
assertEqual(panel.heroStatusText, '', 'an absent battery has no flow hero text')
JS
