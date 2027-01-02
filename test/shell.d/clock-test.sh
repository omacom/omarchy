#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const { execFileSync } = require('child_process')
const clock = requireFromRoot('shell/plugins/panels/clock/Model.js')

// ---- the setting
assertDeepEqual(clock.extraTimezones(undefined), [], 'a clock without extra timezones has none')
assertDeepEqual(clock.extraTimezones('America/Chicago'), [], 'a setting that is not a list is ignored')
assertDeepEqual(
  clock.extraTimezones([
    { name: ' C\nT ', zone: 'America/Chicago' },
    { zone: 'America/New_York' },
    null,
    { name: 'No zone' },
    { zone: '--help' },
    { zone: '$(id)' }
  ]),
  [{ name: 'C T', zone: 'America/Chicago' }, { name: 'New York', zone: 'America/New_York' }],
  'extra timezones are named after their city, and entries that are not a zone are dropped'
)

// ---- offsets, from the system's timezone data
const zones = ['America/New_York', 'Nope/Bad', 'Asia/Tokyo', 'Asia/Kolkata', 'America/St_Johns', 'Australia/Lord_Howe', 'Europe/Dublin', 'UTC']
const command = clock.timezoneCommand(zones)
const table = clock.parseTimezones(execFileSync(command[0], command.slice(1), { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] }))
const at = (zone, when) => {
  const time = clock.timezoneTime(table[zone], when)
  return time && `${String(time.getHours()).padStart(2, '0')}:${String(time.getMinutes()).padStart(2, '0')}`
}

assertEqual(at('Nope/Bad', Date.now()), null, 'an unknown timezone has no time')
for (const zone of zones.filter(zone => zone !== 'Nope/Bad')) {
  const format = new Intl.DateTimeFormat('en-GB', { timeZone: zone, hour: '2-digit', minute: '2-digit', hourCycle: 'h23' })
  const days = Array.from({ length: 365 }, (_, day) => Date.UTC(2026, 0, 1 + day, day % 24, 7))
  assertDeepEqual(days.map(when => at(zone, when)), days.map(when => format.format(when)), `${zone} has the right time all year, after an unknown timezone too`)
}

const springForward = Date.UTC(2026, 2, 8, 7)
assertEqual(at('America/New_York', springForward - 1), '01:59', 'a timezone keeps its time until its clocks change')
assertEqual(at('America/New_York', springForward), '03:00', 'a timezone changes its clocks on the minute')

// ---- 12 or 24 hours, like the label
assertEqual(clock.timezoneFormat('dddd HH:mm:ss'), 'HH:mm', 'a 24-hour label gives 24-hour timezones')
assertEqual(clock.timezoneFormat('dddd h:mm AP'), 'h:mm AP', 'an AM/PM label gives AM/PM timezones')
assertEqual(clock.timezoneFormat("h:mm ap 'Ah'"), 'h:mm ap', 'the case of AM/PM is kept')
assertEqual(clock.timezoneFormat("d MMMM 'Wh'ww yyyy"), '', 'a label without a time gives none')
JS
