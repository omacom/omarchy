#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const dir = path.join(root, 'shell/plugins/panels/elsewhen')
const model = require(path.join(dir, 'Model.js'))
const greet = require(path.join(dir, 'Greetings.js'))
const results = [[40.36, -74.43], [40.73, -74.27], [40.36, -74.43]].map(([latitude, longitude]) => ({
  name: 'Springfield', admin1: 'New Jersey', country_code: 'US', timezone: 'America/New_York', latitude, longitude
}))
const towns = model.placeOptions(JSON.stringify({ results }))
assertDeepEqual(towns.map(p => p.lat), [40.36, 40.73], 'distinct Springfields survive duplicate geocoder results')
assert(towns[0].label !== towns[1].label, 'same-region towns have distinct picker labels')

const cities = require(path.join(dir, 'cities.json'))
const cold = model.globeRows(model.parseZones('Paris|Europe/Paris, Paris|America/Chicago'), {}, 0)
const dots = model.mergeCities([], cities, cold, [])
assertDeepEqual(cold.map(([name, zone, lat, lon]) => model.cityIndex(dots, name, zone, {lat, lon})),
  [cities.findIndex(c => c[0] === 'Paris'), -1], 'only the tracked Paris in France matches a built-in before geocoding')

const texas = ['Paris', 'America/Chicago', 33.66, -95.55, 0]
const paris = model.mergeCities([], cities, [texas], [texas]).filter(c => c[0] === 'Paris')
assertDeepEqual(paris.map(c => c[1]), ['Europe/Paris', 'America/Chicago'], 'the globe retains both Parises once')
const pins = towns.map(p => ['Springfield', p.value, p.lat, p.lon, 0])
const globe = model.mergeCities([], [pins[0]], [pins[1]], [])
assertEqual(model.cityIndex(globe, 'Springfield', towns[1].value, towns[1]), 1, 'globe focus distinguishes towns even within one zone')

const montreal = model.searchZones(model.zoneOptions('', []), 'Montreal')[0]
assertEqual(montreal.value, 'America/Toronto', 'Montreal keeps its canonical clock zone')
assertEqual(greet.greeting(montreal.value, 9, montreal.label).text, greet.greeting('America/Montreal', 9).text,
  'the Montreal picker entry uses its own greeting')
assertEqual(greet.greeting(montreal.value, 9, 'Toronto').key, 'en', 'Toronto keeps its English greeting')
JS
