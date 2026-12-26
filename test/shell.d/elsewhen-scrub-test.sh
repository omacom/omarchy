#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/elsewhen/Model.js')
const id = 'America/New_York'
const cities = [{ label: 'Miami', id, people: ['Ana'] }, { label: 'Boston', id, people: ['Bo'] }]
const { execFileSync } = require('child_process')
process.env.TZ = id
for (const [start, time, abbr] of [
  ['2026-03-08T01:30:00-05:00', '03:30', 'EDT'],
  ['2026-11-01T01:30:00-04:00', '01:30', 'EST']
]) {
  const ms = Date.parse(start) + 3600000
  const [cmd, ...args] = model.scrubCommand([id, 'UTC'], ms)
  const probe = model.parseProbe(execFileSync(cmd, args, { encoding: 'utf8' }))
  const row = model.rows(cities, probe, ms, -new Date(ms).getTimezoneOffset(), true)[0]
  assertDeepEqual([row.time, row.abbr, row.relative], [time, abbr, ''], 'scrubbing an hour from ' + start + ' follows local DST')
}

function drag(start, target, zone = id) {
  const now = Date.parse(start)
  const run = (ms, offset) => {
    const [cmd, ...args] = model.scrubCommand([zone], ms, zone, offset)
    return execFileSync(cmd, args, { encoding: 'utf8' })
  }
  const present = model.parseProbe(run(now))[zone].offsetMinutes
  const parts = model.zoneParts(now, present)
  const ms = now + model.scrubDeltaMinutes(target / 1440, parts.hour * 60 + parts.minute) * 60000
  const output = run(ms, present)
  const corrected = ms + Number(output.split('\n')[0]) * 60000
  const probe = model.parseProbe(output)
  assertDeepEqual(probe, model.parseProbe(run(corrected)), 'offsets match the resolved instant')
  const result = model.zoneParts(corrected, probe[zone].offsetMinutes)
  return result.hour * 60 + result.minute
}
for (const start of ['2026-03-08T01:30:00-05:00', '2026-03-08T03:30:00-04:00']) {
  assertDeepEqual([119, 120, 121, 150, 179, 180, 181].map(m => drag(start, m)),
    [119, 180, 180, 180, 180, 180, 181], 'spring gap snaps to 03:00 from ' + start)
}
assertEqual(drag('2026-11-01T00:30:00-04:00', 210), 210, 'fall drag keeps 03:30')
assertEqual(drag('2026-10-04T01:30:00+10:30', 135, 'Australia/Lord_Howe'), 150, 'half-hour gap snaps to 02:30')
JS
