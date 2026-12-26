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

function sample(ms) {
  const [cmd, ...args] = model.scrubCommand([id], ms)
  return model.parseProbe(execFileSync(cmd, args, { encoding: 'utf8' }))
}
for (const start of ['2026-03-08T00:30:00-05:00', '2026-11-01T00:30:00-04:00']) {
  const now = Date.parse(start)
  const target = now + model.scrubDeltaMinutes(3.5 / 24, 30) * 60000
  const corrected = target + model.dragCorrection(id, sample(now), sample(target)) * 60000
  const row = model.rows(cities, sample(corrected), corrected, -new Date(corrected).getTimezoneOffset(), true)[0]
  assertEqual(row.time, '03:30', 'dragging to 03:30 keeps the marker under the pointer from ' + start)
}
JS
