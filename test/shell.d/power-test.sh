#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const power = requireFromRoot('shell/plugins/panels/power/Model.js')
const panelSource = fs.readFileSync(root + '/shell/plugins/panels/power/Panel.qml', 'utf8')
const states = { Charging: 1, Discharging: 2, FullyCharged: 3, PendingCharge: 4, PendingDischarge: 5 }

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
assertEqual(power.modeLabel({ isPresent: true, percentage: 0.5, state: states.Discharging }, false, states), 'Charging', 'power treats external power as newer than stale discharging state')
assert(power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging }, false, states).length > 0, 'power maps battery icons')
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Discharging }, false, states),
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging, changeRate: 1.0, timeToFull: 120 }, false, states),
  'power shows charging icon when external power is present before battery state refreshes'
)
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Charging }, true, states),
  power.batteryIcon({ isPresent: true, percentage: 0.4, state: states.Discharging }, true, states),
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

// Charge-limit band, PendingDischarge, Unknown, sanitized rate metrics, and bar icons
assertDeepEqual(power.chargeHoldBand('75-80%'), { floor: 0.75, end: 0.8 }, 'power parses start/end charge hold band')
assertDeepEqual(power.chargeHoldBand('80%'), { floor: 0.8, end: 0.8 }, 'power parses single-value charge hold band')
assertEqual(power.chargeHoldBand('100%'), null, 'power treats 100% threshold as no charge limit')
assertEqual(power.chargeHoldBand('-'), null, 'power treats missing threshold marker as no charge limit')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.PendingDischarge }, false, states, true, 'on', '80%'), 'power detects threshold by PendingDischarge on AC')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.5, state: states.PendingDischarge }, false, states, true, 'on', '75-80%'), 'power does not flag PendingDischarge below configured floor')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.76, state: states.PendingDischarge }, false, states, true, 'on', '75-80%'), 'power detects PendingDischarge within configured band')
assert(power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: 0 }, false, states, true, 'on', '80%'), 'power detects non-charging Unknown state on AC when limit is configured')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: 0 }, false, states, true, '', '-'), 'power does not flag Unknown state without a configured limit')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0, state: states.PendingDischarge }, false, states, true, 'on', '80%'), 'power does not flag empty battery in PendingDischarge as threshold')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, timeToFull: 120 }, false, states, true, 'on', '80%'), 'power does not treat missing changeRate as stalled charge threshold')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: null, timeToFull: 120 }, false, states, true, 'on', '80%'), 'power does not treat null changeRate as stalled charge threshold')
assert(!power.chargeThresholdActive({ isPresent: true, percentage: 0.5, state: states.Charging, changeRate: 0.1 }, false, states, true, 'on', '80%'), 'power does not flag slow charging below the configured limit as threshold')
assertEqual(power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.PendingCharge }, false, states, true, 'on', 'balanced', '80%'), '󰂂󱇬', 'power shows stepped battery with plus modifier at threshold')
assertEqual(power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.PendingDischarge }, false, states, true, 'on', 'balanced', '80%'), '󰂂󱇬', 'power shows stepped battery with plus modifier at PendingDischarge threshold')
assertEqual(power.batteryIcon({ isPresent: true, percentage: 1, state: states.FullyCharged }, false, states), '󱟢', 'power shows battery-check glyph when fully charged')
assertEqual(power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states, true, 'on', 'power-saver', '80%'), '󰂂󰌪', 'power shows leaf modifier in power-saver profile on battery')
assertEqual(power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states, true, 'on', 'performance', '80%'), '󰂂󰓅', 'power shows speedometer modifier in performance profile on battery')
assertEqual(power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states, true, 'on', 'Power-saver', '80%'), '󰂂󰌪', 'power matches power-saver profile case-insensitively')
assertEqual(power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states, true, 'on', 'Performance', '80%'), '󰂂󰓅', 'power matches performance profile case-insensitively')
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states, true, 'on', 'balanced', '80%'),
  power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states),
  'power falls back to default battery icon in balanced profile'
)
assertEqual(
  power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 1.0 }, false, states, true, 'off', 'power-saver', ''),
  power.batteryIcon({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 1.0 }, false, states, true, 'off'),
  'power prioritizes charging icon on AC over battery profile'
)
assertDeepEqual(
  power.batteryIconParts({ isPresent: true, percentage: 0.8, state: states.PendingCharge }, false, states, true, 'on', 'balanced', '80%'),
  { base: '󰂂', modifier: '󱇬' },
  'power splits charge threshold icon into base battery and plus modifier'
)
assertDeepEqual(
  power.batteryIconParts({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states, true, 'on', 'power-saver', '80%'),
  { base: '󰂂', modifier: '󰌪' },
  'power splits power-saver icon into base battery and leaf modifier'
)
assertDeepEqual(
  power.batteryIconParts({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states, true, 'on', 'performance', '80%'),
  { base: '󰂂', modifier: '󰓅' },
  'power splits performance icon into base battery and speedometer modifier'
)
assertDeepEqual(
  power.batteryIconParts({ isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 1.0 }, false, states, true, 'off', 'balanced', ''),
  { base: '󰂂', modifier: '󱐋' },
  'power splits charging icon into base battery and lightning-bolt modifier'
)
assertDeepEqual(
  power.batteryIconParts({ isPresent: true, percentage: 0.8, state: states.Discharging }, true, states, true, 'on', 'balanced', '80%'),
  { base: '󰂂', modifier: '' },
  'power leaves modifier empty in balanced profile'
)
assert(/PendingDischarge:\s*UPowerDeviceState\.PendingDischarge/.test(panelSource), 'power maps PendingDischarge UPower state')
assert(/openPanelIndicatorWidth:.*button\.showModifier/.test(panelSource), 'power drives openPanelIndicatorWidth from button.showModifier')
assert(/Model\.batteryIconParts\(device,\s*root\.discharging,\s*upowerStates\(\),\s*root\.chargeRateFresh,\s*root\.activeChargeLimit,\s*root\.activeProfile,\s*root\.batteryInfo\.threshold\)/.test(panelSource), 'power passes profile and threshold to batteryIconParts')
assert(/id:\s*baseGlyph/.test(panelSource) && /id:\s*modifierGlyph/.test(panelSource), 'power renders base battery and modifier as separate OpticalGlyph items')
assertEqual((panelSource.match(/\{/g) || []).length, (panelSource.match(/\}/g) || []).length, 'power Panel.qml braces are balanced')

JS
