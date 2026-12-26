#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/elsewhen/Model.js')
const id = 'America/New_York'
const cities = [{ label: 'Miami', id, people: ['Ana'] }, { label: 'Boston', id, people: ['Bo'] }]
assertEqual(model.removeZone(cities, id), cities, 'removing a shared zone cannot erase the last cities and their people')

const point = { lat: 42.1, lon: -72.59, region: 'Massachusetts, US' }
const pick = { label: 'Springfield', id }
const city = { ...pick, ...point, people: ['Ana'] }
const next = model.hereAfterPick([city], city, pick, id)
assertDeepEqual(next.here, { name: pick.label, zone: id, ...point }, 'repeating here keeps the chosen place')
assertDeepEqual(model.serializeCities(next.zones), [{ ...next.here, people: ['Ana'] }], 'repeating here preserves the saved city and people')

const pin = { ...city, label: 'New York' }
const reset = model.hereAfterPick([pin], pin, { label: pin.label, id }, id)
assertEqual(reset.here, null, 'the bare zone city clears an explicit pin')
assertDeepEqual(reset.zones, [{ label: pin.label, id, people: ['Ana'] }], 'reset keeps people but drops coordinates')

const key = model.factsKey(city)
const moved = { lat: 38.79, lon: -77.19 }
const prior = model.parseForecast('{"current":{"temperature_2m":-8,"weather_code":71}}', [key], 0, [city])
const weather = { ...prior, ...model.parseForecast('', [key], 100, [moved]) }
assertDeepEqual(model.mergeFacts([key], { [key]: moved }, weather)[key], moved, 'a failed refresh cannot move snow to another city')
assertEqual(model.mergeFacts([key], { [key]: point }, weather)[key].c, -8, 'a failed refresh keeps readings for the same place')
JS
