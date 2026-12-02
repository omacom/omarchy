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

const thresholds = [20, 10]
const at = (percentage, state) => ({ isPresent: true, percentage, state })

assertDeepEqual(
  battery.shouldWarnLowBattery(at(0.08, discharging), discharging, thresholds, 0),
  { level: 8, notify: true, warnedAt: 10 },
  'battery warns once under threshold, plugged in or not'
)
assertDeepEqual(
  battery.shouldWarnLowBattery(at(0.08, charging), discharging, thresholds, 0),
  { level: 8, notify: false, warnedAt: 0 },
  'battery does not warn while charging'
)
assertDeepEqual(
  battery.shouldWarnLowBattery(at(0.08, discharging), discharging, thresholds, 10),
  { level: 8, notify: false, warnedAt: 10 },
  'battery keeps low-battery notified state'
)
assertDeepEqual(
  battery.shouldWarnLowBattery(at(0.4, discharging), discharging, thresholds, 10),
  { level: 40, notify: false, warnedAt: 0 },
  'battery clears notified state after recovery'
)
assertDeepEqual(
  battery.shouldWarnLowBattery(at(0.12, discharging), discharging, thresholds, 0),
  { level: 12, notify: true, warnedAt: 20 },
  'battery warns at 20% for a pack that cuts out above 10%'
)

let warnedAt = 0
let levels = []
for (let percent = 30; percent >= 2; percent--) {
  const result = battery.shouldWarnLowBattery(at(percent / 100, discharging), discharging, thresholds, warnedAt)
  warnedAt = result.warnedAt
  if (result.notify) levels.push(result.level)
}
assertDeepEqual(levels, [20, 10], 'battery warns once at each threshold through one discharge')

let warned = 0
let warnings = 0
for (const state of [discharging, charging, discharging, charging, discharging]) {
  const result = battery.shouldWarnLowBattery(at(0.08, state), discharging, thresholds, warned)
  warned = result.warnedAt
  warnings += Number(result.notify)
}
assertEqual(warnings, 1, 'battery warns only once across AC flaps while low')
assertEqual(
  battery.shouldWarnLowBattery(at(0.1, charging), discharging, thresholds, 10).warnedAt,
  10,
  'charging at the warning threshold does not re-arm the latch'
)
assertEqual(
  battery.shouldWarnLowBattery(null, discharging, thresholds, 10).warnedAt,
  10,
  'a missing reading does not re-arm the low-battery warning'
)
const recovered = battery.shouldWarnLowBattery(at(0.11, charging), discharging, thresholds, 10)
assertEqual(recovered.warnedAt, 20, 'battery re-arms the 10% warning after recovering above it')
assertDeepEqual(
  battery.shouldWarnLowBattery(at(0.1, discharging), discharging, thresholds, recovered.warnedAt),
  { level: 10, notify: true, warnedAt: 10 },
  'battery warns at 10% again after recovering above it, without repeating 20%'
)
assertEqual(
  battery.shouldDismissLowBatteryWarning({ isPresent: true, percentage: 0.08, state: charging }, discharging, true, 20),
  true,
  'battery dismisses its visible warning after charging starts'
)
assertEqual(
  battery.shouldDismissLowBatteryWarning({ isPresent: true, percentage: 0.21, state: discharging }, discharging, true, 20),
  true,
  'battery dismisses its visible warning after recovering above the threshold'
)
assertEqual(
  battery.shouldDismissLowBatteryWarning({ isPresent: true, percentage: 0.08, state: discharging }, discharging, true, 20),
  false,
  'battery keeps its warning while it is still low and discharging'
)
assertEqual(
  battery.shouldDismissLowBatteryWarning(null, discharging, true, false),
  false,
  'a missing battery reading does not dismiss the warning'
)
assertEqual(
  battery.shouldRearmLowBatteryWarning({ isPresent: true, state: charging }, discharging),
  true,
  'charging after automatic dismissal re-arms the low-battery warning'
)
assertEqual(
  battery.shouldRearmLowBatteryWarning({ isPresent: true, state: discharging }, discharging),
  false,
  'continued discharging does not re-arm a dismissed warning'
)
assertEqual(
  battery.shouldRearmLowBatteryWarning(null, discharging),
  false,
  'a missing battery reading does not re-arm the warning'
)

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
const hourAt = (hour, seconds) => 1000 * H + hour * H + seconds
let usage = battery.recordUsage({}, null, { at: hourAt(0, 3000), plugged: false, screenOn: true, level: 80 }, 90)
assertDeepEqual(usage, { [hourAt(0, 0)]: { screen: 0, plugged: 0, used: 0, level: 80 } }, 'usage starts with the level and no time')
usage = battery.recordUsage(usage, { at: hourAt(0, 3570), plugged: false, screenOn: true, level: 80 }, { at: hourAt(1, 30), plugged: false, screenOn: true, level: 79 }, 90)
assertEqual(usage[hourAt(0, 0)].screen, 30, 'usage credits screen time up to the hour boundary')
assertDeepEqual(usage[hourAt(1, 0)], { screen: 30, plugged: 0, used: 1, level: 79 }, 'usage credits the rest to the new hour')
const dipped = battery.recordUsage(usage, { at: hourAt(1, 30), plugged: true, screenOn: true, level: 60 }, { at: hourAt(1, 60), plugged: true, screenOn: true, level: 79 }, 90)
assertEqual(dipped[hourAt(1, 0)].used, 1, 'usage keeps a drop that was charged back within the hour')

const slept = battery.recordUsage(usage, { at: hourAt(1, 30), plugged: true, screenOn: true }, { at: hourAt(4, 0), plugged: true, screenOn: true, level: 100 }, 90)
assertEqual(slept[hourAt(2, 0)].screen, 0, 'usage counts no screen time across a suspend')
assertEqual(slept[hourAt(2, 0)].plugged, H, 'usage counts a suspend plugged in at both ends as on power')
assertEqual(slept[hourAt(2, 0)].level, undefined, 'usage has no level for an hour spent asleep')
const unplugged = battery.recordUsage(usage, { at: hourAt(1, 30), plugged: true, screenOn: true }, { at: hourAt(4, 0), plugged: false, screenOn: true, level: 70 }, 90)
assertEqual(unplugged[hourAt(2, 0)], undefined, 'usage does not count a suspend that ended unplugged as on power')

const aged = battery.recordUsage(usage, { at: hourAt(30, 0), plugged: false, screenOn: false }, { at: hourAt(30, 30), plugged: false, screenOn: false, level: 50 }, 90)
assertDeepEqual(Object.keys(aged), [String(hourAt(30, 0))], 'usage drops hours older than a day')
assertEqual(battery.recordUsage(usage, { at: hourAt(1, 30), plugged: false, screenOn: false, level: 79 }, { at: hourAt(60, 0), plugged: false, screenOn: false, level: 20 }, 90)[hourAt(60, 0)].used, 0, 'usage leaves out a drop that spans more than the day it keeps')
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

# The low-battery command must stay critical in-session, avoid restoring stale
# warnings after shell restarts and still pass the level to hooks.
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
mkdir -p "$tmpdir/bin"
cat >"$tmpdir/bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_NOTIFICATION_ARGS"
SH
cat >"$tmpdir/bin/omarchy-hook" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_HOOK_ARGS"
SH
chmod +x "$tmpdir/bin/omarchy-notification-send" "$tmpdir/bin/omarchy-hook"
OMARCHY_TEST_NOTIFICATION_ARGS="$tmpdir/notification-args" \
OMARCHY_TEST_HOOK_ARGS="$tmpdir/hook-args" \
PATH="$tmpdir/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-battery-low" 7

declare -a notification_args hook_args
mapfile -d '' -t notification_args <"$tmpdir/notification-args"
mapfile -d '' -t hook_args <"$tmpdir/hook-args"
urgency_index=-1
for ((i = 0; i < ${#notification_args[@]}; i++)); do
  if [[ ${notification_args[i]} == "-u" ]]; then urgency_index=$((i + 1)); break; fi
done
(( urgency_index >= 0 )) || fail "low-battery warning sets an urgency"
[[ ${notification_args[urgency_index]} == "critical" ]] || fail "low-battery warning is critical" "${notification_args[*]}"
[[ ${notification_args[*]} == *"--transient"* ]] || fail "low-battery warning is not restored after a shell restart" "${notification_args[*]}"
[[ ${notification_args[*]} != *"-t 30000"* ]] || fail "low-battery warning does not set a misleading transient timeout"
[[ ${hook_args[*]} == "battery-low 7" ]] || fail "low-battery warning still calls hooks with the percentage" "${hook_args[*]}"
pass "low-battery command sends a critical transient warning and runs its hook"

cat >"$tmpdir/bin/omarchy-notification-dismiss" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_DISMISS_ARGS"
SH
cat >"$tmpdir/bin/omarchy-i18n" <<'SH'
#!/bin/bash
printf '%s\n' 'Localized low battery'
SH
chmod +x "$tmpdir/bin/omarchy-notification-dismiss" "$tmpdir/bin/omarchy-i18n"
OMARCHY_TEST_DISMISS_ARGS="$tmpdir/dismiss-args" \
PATH="$tmpdir/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-battery-low-dismiss"
declare -a dismiss_args
mapfile -d '' -t dismiss_args <"$tmpdir/dismiss-args"
[[ ${dismiss_args[*]} == "Localized low battery" ]] || fail "battery dismissal uses the localized notification summary" "${dismiss_args[*]}"
pass "low-battery dismissal uses the localized notification summary"

if command -v quickshell >/dev/null && command -v dbus-run-session >/dev/null; then
  if ! output=$(timeout 15 dbus-run-session -- /usr/bin/python3 \
    "$SHELL_TEST_DIR/fixtures/battery-charge-limit.py" "$ROOT" 2>&1); then
    fail "charge-limit failure waits for a new battery event before retrying" "$output"
  fi
  pass "charge-limit failure waits for a new battery event before retrying"
else
  skip "Quickshell and dbus-run-session are needed for the charge-limit retry fixture"
fi

run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/plugins/services/battery/Service.qml', 'utf8')
const names = ['checkBattery', 'sendLowBatteryWarning', 'finishLowBatteryWarning']
const functions = names.map(name => source.match(new RegExp('function ' + name + '\\([^]*?\\n  \\}'))[0]).join('\n')
const device = { isPresent: true, state: 1, percentage: 0.09 }
const warningProcess = { running: true }
const warningDismissProcess = { running: false }
const persisted = { lowBatteryWarningVisible: true }
const state = { lowBatteryWarnedAt: 10, batteryThresholds: [20, 10], lowBatteryWarningRecoveryThreshold: 20, pendingWarningLevel: 9, warningDismissRearmRequested: false }
const api = new Function('state', 'warningProcess', 'warningDismissProcess', 'persisted', 'UPower', 'UPowerDeviceState', 'BatteryModel', 'with(state) { ' + functions + '; return {checkBattery, finishLowBatteryWarning} }')(state, warningProcess, warningDismissProcess, persisted, {displayDevice: device}, {Discharging: 1}, requireFromRoot('shell/plugins/services/battery/BatteryModel.js'))
warningProcess.running = false
api.finishLowBatteryWarning()
assertEqual(warningProcess.running, true, 'a queued threshold starts after the previous sender stops')
device.state = 2
api.checkBattery()
assertEqual(warningDismissProcess.running, false, 'charging waits for the active warning sender before dismissing')
warningProcess.running = false
api.finishLowBatteryWarning()
assertEqual(warningDismissProcess.running, true, 'sender completion rechecks charging and dismisses the posted warning')
JS
