#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const dir = path.join(root, 'shell/plugins/panels/elsewhen')
function load(name, scope = {}) {
  const code = fs.readFileSync(path.join(dir, name + '.js'), 'utf8')
  vm.runInNewContext(code.replace(/^\.(pragma|import).*$/mg, ''), scope)
  return scope
}

const Solar = load('GlobeModel')
const sun = load('Sun', { Solar })
const midnight = Date.parse('2026-07-29T22:00Z')
const day = sun.sunTimes(70.66, 23.68, midnight, 120)
for (const minute of [30, 45, 70, 720, 1439]) {
  const lit = Solar.isDaylight(70.66, 23.68, Solar.subsolarPoint(midnight + minute * 60000))
  assertEqual(sun.litAt(day, minute), lit, 'Hammerfest strip agrees with the globe at minute ' + minute)
}
assertEqual(sun.sunTimes(70.66, 23.68, Date.UTC(2026, 5, 21), 120).kind, 'midnightSun', 'polar day stays lit')
assertEqual(sun.sunTimes(70.66, 23.68, Date.UTC(2026, 11, 21), 60).kind, 'polarNight', 'polar night stays dark')
const reykjavik = sun.sunTimes(64.1466, -21.9426, Date.UTC(2026, 1, 28), 0)
assertEqual(sun.litAt(reykjavik, 18 * 60 + 43), false, 'the marker goes dark at a sunset exactly on the minute')
const longyearbyen = sun.sunTimes(78.22, 15.65, Date.UTC(2026, 7, 25, 12), 120)
const sunsets = longyearbyen.events.filter(event => !event.rising)
assertEqual(sunsets.length, 2, 'both Longyearbyen sunsets have a time label')
assert(sunsets[0].minutes < 60 && sunsets[1].minutes > 1380, 'sunset labels span the first and last hours')
JS
