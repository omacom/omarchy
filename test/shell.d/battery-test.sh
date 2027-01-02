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
// While discharging below the recovery threshold the latch stays set so a
// warning still on screen is not duplicated by readings near the threshold.
assertEqual(
  battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.11, state: discharging }, discharging, 10, true, 20).notifiedLowBattery,
  true,
  'battery keeps the latch while discharging below the recovery threshold'
)
assertEqual(
  battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.11, state: discharging }, discharging, 10, true, 20).notify,
  false,
  'battery does not re-send a warning that is still visible below recovery'
)
assertEqual(
  battery.shouldWarnLowBattery({ isPresent: true, percentage: 0.21, state: discharging }, discharging, 10, true, 20).notifiedLowBattery,
  false,
  'battery clears the latch once the level passes the recovery threshold'
)
// A discharge hovering around the warning threshold sends only one warning.
let hoverWarned = false
let hoverWarnings = 0
for (const level of [0.1, 0.11, 0.1, 0.12, 0.1]) {
  const result = battery.shouldWarnLowBattery({ isPresent: true, percentage: level, state: discharging }, discharging, 10, hoverWarned, 20)
  hoverWarned = result.notifiedLowBattery
  hoverWarnings += Number(result.notify)
}
assertEqual(hoverWarnings, 1, 'battery sends one warning while the level hovers near the threshold')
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
# Stub the translations with test-controlled strings so the test stays green
# when the English catalog is reworded.
cat >"$tmpdir/bin/omarchy-i18n" <<'SH'
#!/bin/bash
case ${1:-} in
  battery.lowTitle) printf '%s\n' 'Test low battery title' ;;
  battery.lowBody) printf '%s\n' 'Test low battery body' ;;
  *) printf '%s\n' "${1:-}" ;;
esac
SH
chmod +x "$tmpdir/bin/omarchy-notification-send" "$tmpdir/bin/omarchy-hook" "$tmpdir/bin/omarchy-i18n"
HOME="$tmpdir/home" XDG_STATE_HOME="$tmpdir/state" \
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
[[ ${notification_args[*]} == *"Test low battery title"* ]] || fail "low-battery warning uses the translated title" "${notification_args[*]}"
[[ ${hook_args[*]} == "battery-low 7" ]] || fail "low-battery warning still calls hooks with the percentage" "${hook_args[*]}"
pass "low-battery command sends a critical transient warning and runs its hook"

cat >"$tmpdir/bin/omarchy-notification-dismiss" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_DISMISS_ARGS"
SH
# A different translation than the one sent with: dismissal must reuse the
# title saved by the warning, not translate the key again.
cat >"$tmpdir/bin/omarchy-i18n" <<'SH'
#!/bin/bash
printf '%s\n' 'Localized low battery'
SH
chmod +x "$tmpdir/bin/omarchy-notification-dismiss" "$tmpdir/bin/omarchy-i18n"
HOME="$tmpdir/home" XDG_STATE_HOME="$tmpdir/state" \
OMARCHY_TEST_DISMISS_ARGS="$tmpdir/dismiss-args" \
PATH="$tmpdir/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-battery-low-dismiss"
declare -a dismiss_args
mapfile -d '' -t dismiss_args <"$tmpdir/dismiss-args"
[[ ${dismiss_args[*]} == "Test low battery title" ]] || fail "battery dismissal uses the original notification summary" "${dismiss_args[*]}"
pass "low-battery dismissal uses the original notification summary"
