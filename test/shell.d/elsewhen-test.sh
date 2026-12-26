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

const model = load('Model')
const results = [[40.36, -74.43], [40.73, -74.27], [40.36, -74.43]].map(([latitude, longitude]) => ({
  name: 'Springfield', admin1: 'New Jersey', country_code: 'US', timezone: 'America/New_York', latitude, longitude
}))
const towns = model.placeOptions(JSON.stringify({ results }))
assertDeepEqual(towns.map(p => p.lat), [40.36, 40.73], 'distinct Springfields survive duplicate geocoder results')
assert(towns[0].label !== towns[1].label, 'same-region towns have distinct picker labels')

const cities = require(path.join(dir, 'cities.json'))
const texas = ['Paris', 'America/Chicago', 33.66, -95.55, 0]
const paris = model.mergeCities([], cities, [texas], [texas]).filter(c => c[0] === 'Paris')
assertDeepEqual(paris.map(c => c[1]), ['Europe/Paris', 'America/Chicago'], 'the globe retains both Parises once')
const pins = towns.map(p => ['Springfield', p.value, p.lat, p.lon, 0])
const globe = model.mergeCities([], [pins[0]], [pins[1]], [])
assertEqual(model.cityIndex(globe, 'Springfield', towns[1].value, towns[1]), 1, 'globe focus distinguishes towns even within one zone')

const greet = load('Greetings')
const montreal = model.searchZones(model.zoneOptions('', []), 'Montreal')[0]
assertEqual(montreal.value, 'America/Toronto', 'Montreal keeps its canonical clock zone')
assertEqual(greet.greeting(montreal.value, 9, montreal.label).text, greet.greeting('America/Montreal', 9).text,
  'the Montreal picker entry uses its own greeting')
assertEqual(greet.greeting(montreal.value, 9, 'Toronto').key, 'en', 'Toronto keeps its English greeting')
JS
