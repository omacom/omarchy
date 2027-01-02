#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const weather = requireFromRoot('shell/plugins/panels/weather/Model.js')

// At 15:00 UTC on October 26 it is already October 27 in Sydney.
const honolulu = { utc_offset_seconds: -36000, daily: { time: ['2026-10-26', '2026-10-27', '2026-10-28', '2026-10-29'] } }
const sydney = { utc_offset_seconds: 39600, daily: { time: ['2026-10-27', '2026-10-28', '2026-10-29', '2026-10-30'] } }
const afternoonUtc = Date.UTC(2026, 9, 26, 15, 0)
assertDeepEqual(weather.openMeteoForecastDays(honolulu, '2026-10-27', afternoonUtc).map(day => day.date), ['2026-10-27', '2026-10-28', '2026-10-29'], 'weather counts forecast days from a location behind this machine')
assertDeepEqual(weather.openMeteoForecastDays(sydney, '2026-10-26', afternoonUtc).map(day => day.date), ['2026-10-28', '2026-10-29', '2026-10-30'], 'weather leaves out the current day of a location ahead of this machine')
assertDeepEqual(weather.openMeteoForecastDays({ daily: { time: ['2026-10-26', '2026-10-27', '2026-10-28'] } }, '2026-10-26', afternoonUtc).map(day => day.date), ['2026-10-27', '2026-10-28'], 'weather falls back to the machine date when both location clocks are missing')
const tokyo = { current: { time: '2026-12-28T23:45' }, daily: { time: ['2026-12-28', '2026-12-29', '2026-12-30', '2026-12-31'] } }
assertDeepEqual(weather.buildForecastDays(null, tokyo, '2026-12-27').map(day => day.date), ['2026-12-29', '2026-12-30', '2026-12-31'], 'weather uses the reported local time without an offset')
assertDeepEqual(weather.buildForecastDays(null, { ...tokyo, utc_offset_seconds: 32400 }, '2026-12-28', Date.UTC(2026, 11, 28, 15, 30)).map(day => day.date), ['2026-12-30', '2026-12-31'], 'weather skips today when a cached forecast crosses midnight')
JS
