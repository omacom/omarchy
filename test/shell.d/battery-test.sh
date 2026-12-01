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
JS

# Last: require_quickshell skips the rest without a compositor, and the checks above need none.
require_quickshell "battery warning queue test"

qml_fixture_scratch
sent="$QML_FIXTURE_TMP/sent"
# Records each warning and stays running long enough for the next one to queue.
cat >"$QML_FIXTURE_TMP/bin/omarchy-battery-low" <<SH
#!/bin/bash
echo "\$1" >>"$sent"
sleep 0.3
SH
printf '#!/bin/bash\nexit 1\n' >"$QML_FIXTURE_TMP/bin/busctl"
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-battery-low" "$QML_FIXTURE_TMP/bin/busctl"

# No system bus, so the real battery cannot send a warning of its own.
DBUS_SYSTEM_BUS_ADDRESS=unix:path=/nonexistent run_qml_fixture battery-warning-queue "a warning that comes due while the last one runs is queued" Commons

for _ in {1..50}; do
  [[ $(cat "$sent" 2>/dev/null) == $'20\n10' ]] && break
  sleep 0.1
done
[[ $(cat "$sent" 2>/dev/null) == $'20\n10' ]] || fail "the queued 10% warning is sent after the 20% one" "sent: $(tr '\n' ' ' <"$sent" 2>/dev/null)"

pass "the queued 10% warning is sent after the 20% one"
