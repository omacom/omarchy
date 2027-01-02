#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const weather = requireFromRoot('shell/plugins/panels/weather/Model.js')

// 1. geo.omarchy.org auto-detect keeps country code; missing/invalid values drop cleanly.
const detectedNL = weather.parseLocationFile(JSON.stringify({
  name: 'Heemserveen', latitude: 52.58167, longitude: 6.56667, country: 'NL', timezone: 'Europe/Amsterdam'
}))
assertDeepEqual(
  detectedNL,
  { name: 'Heemserveen', latitude: 52.58167, longitude: 6.56667, country: 'NL' },
  'weather keeps geo.omarchy.org country code'
)
assertEqual(weather.parseLocationFile('{"name":"Malibu","latitude":34.02577,"longitude":-118.7804,"country":"us"}').country, 'US', 'weather upper-cases stored ISO country codes')
assertEqual(weather.parseLocationFile('{"name":"Malibu","country":"United States"}').country, '', 'weather ignores non-ISO country strings in weather.json')
assertEqual(weather.parseLocationFile('{"name":"Amsterdam"}').country, '', 'weather reads missing country as empty')
assertEqual(weather.parseLocationFile('').country, '', 'weather reads missing location file as empty country')

// 2. Open-Meteo geocoding keeps country_code for pinned places.
assertDeepEqual(
  weather.parseGeocodingResults(JSON.stringify({
    results: [
      { name: 'Amsterdam', latitude: 52.37403, longitude: 4.88969, admin1: 'North Holland', country: 'Netherlands', country_code: 'nl' },
      { name: 'Malibu', latitude: 34.02577, longitude: -118.7804, admin1: 'California', country: 'United States', country_code: 'US' },
      { name: 'Bare', latitude: 2.0, longitude: 3.0 }
    ]
  })),
  [
    { name: 'Amsterdam', description: 'North Holland, Netherlands', latitude: 52.37403, longitude: 4.88969, country: 'NL' },
    { name: 'Malibu', description: 'California, United States', latitude: 34.02577, longitude: -118.7804, country: 'US' },
    { name: 'Bare', description: '', latitude: 2.0, longitude: 3.0, country: '' }
  ],
  'weather preserves ISO country_code from Open-Meteo geocoding results'
)
assertDeepEqual(
  weather.locationCommit('ams', [{ name: 'Amsterdam', latitude: 52.37403, longitude: 4.88969, country: 'NL' }], 0),
  { name: 'Amsterdam', latitude: 52.37403, longitude: 4.88969, country: 'NL' },
  'weather preserves country when committing a geocoding suggestion'
)
assertDeepEqual(
  weather.locationCommit('  Amsterdam  ', [], 0),
  { name: 'Amsterdam', latitude: null, longitude: null, country: '' },
  'weather commits bare typed location with empty country'
)

// 3. Broken-path unit matrix: wttr.in down/500 while geo.omarchy.org or Open-Meteo answers.
assertEqual(weather.shouldUseImperial('', 'en_US', detectedNL.country), false, 'auto-detected NL stays metric on en_US when wttr.in is down')
assertEqual(weather.shouldUseImperial('', 'en_US', 'AU'), false, 'pinned AU stays metric on en_US when wttr.in is down')
assertEqual(weather.shouldUseImperial('', 'nl_NL', 'US'), true, 'pinned US stays imperial on nl_NL when wttr.in is down')
assertEqual(weather.shouldUseImperial('', 'en_GB', 'LR'), true, 'Liberia ISO code LR reads imperial')
assertEqual(weather.shouldUseImperial('', 'en_GB', 'MM'), true, 'Myanmar ISO code MM reads imperial')

// 4. Country unknown (geo.omarchy.org and wttr.in both down, or legacy weather.json):
//    POSIX locale precedence (LC_ALL > LC_MEASUREMENT > fallback LANG).
assertEqual(weather.measurementLocale('', 'nl_NL.UTF-8', 'en_US'), 'nl_NL.UTF-8', 'weather prefers LC_MEASUREMENT over LANG')
assertEqual(weather.measurementLocale('en_US.UTF-8', 'nl_NL.UTF-8', 'en_GB'), 'en_US.UTF-8', 'weather lets LC_ALL override LC_MEASUREMENT')
assertEqual(weather.measurementLocale('', '', 'en_US'), 'en_US', 'weather falls back to system locale when LC_ALL and LC_MEASUREMENT are unset')
assertEqual(
  weather.shouldUseImperial('', weather.measurementLocale('', 'nl_NL.UTF-8', 'en_US'), ''),
  false,
  'legacy location without country stays metric under LC_MEASUREMENT=nl_NL.UTF-8 when wttr.in is down'
)
assertEqual(
  weather.shouldUseImperial('', weather.measurementLocale('en_US.UTF-8', 'nl_NL.UTF-8', 'nl_NL'), ''),
  true,
  'LC_ALL=en_US.UTF-8 overrides LC_MEASUREMENT when no country is known'
)

// 5. Fallback to wttr.in full country name when geo.omarchy.org failed, and explicit user overrides.
assertEqual(weather.shouldUseImperial('', 'en_US', 'Netherlands'), false, 'wttr.in full country name overrides en_US when geo.omarchy.org failed')
assertEqual(weather.shouldUseImperial('', 'nl_NL', 'United States of America'), true, 'wttr.in US country name overrides nl_NL')
assertEqual(weather.shouldUseImperial('metric', 'en_US', 'US'), false, 'explicit metric unit overrides country and locale')
assertEqual(weather.shouldUseImperial('imperial', 'nl_NL', 'NL'), true, 'explicit imperial unit overrides country and locale')
assertEqual(weather.shouldUseImperial('', 'es_US.UTF-8', ''), true, 'non-English US territory locale reads imperial when no country is known')

// 5b. Location editor save/retry state transitions lifted from Panel.qml.
const fs = require('node:fs')
const vm = require('node:vm')
const panelSrc = fs.readFileSync(path.join(root, 'shell/plugins/panels/weather/Panel.qml'), 'utf8')
function extractFn(name) {
  const m = new RegExp(`function ${name}\\([^)]*\\)\\s*\\{`).exec(panelSrc)
  assert(m, `Panel.qml defines ${name}`)
  let depth = 0
  for (let i = m.index + m[0].length - 1; i < panelSrc.length; i++) {
    if (panelSrc[i] === '{') depth++
    else if (panelSrc[i] === '}' && --depth === 0) return panelSrc.slice(m.index, i + 1)
  }
  fail(`unclosed ${name}`)
}
const saveOnExited = panelSrc.match(/id: locationSaveProc[\s\S]*?onExited:\s*function\(exitCode\)\s*(\{[\s\S]*?\n    \})\n  \}/)[1]
const queryChanged = panelSrc.match(/onLocationQueryChanged:\s*(\{[\s\S]*?\n  \})/)[1]
const wttrFinished = panelSrc.match(/id: forecastProc[\s\S]*?onStreamFinished:\s*(\{[\s\S]*?\n      \})/)[1]
const panelCode = [
  'cancelEditingLocation', 'unlockLocationEditor', 'commitLocation', 'pickSuggestion',
  'persistLocation', 'finishSavingLocation', 'failSavingLocation',
  'scheduleForecastRetry', 'scheduleDailyForecastRetry',
].map(extractFn).join('\n')
  + `\nfunction fireSaveExited(exitCode) { locationSaveProc.running = false; with (locationSaveProc) ${saveOnExited} }`
  + `\nfunction fireQueryChanged() ${queryChanged}`
  + `\nfunction fireWttrFinished(text) ${wttrFinished}`

function makePanelEnv() {
  let focused = null
  const later = []
  const field = { text: '', forceActiveFocus() { focused = 'field' }, selectAll() {} }
  const locationSaveProc = { running: false, command: null, activeState: null, queuedArgs: null, queuedState: null }
  const env = {
    Model: weather,
    editingLocation: true, savingLocation: false, savingLocationPersisted: false, savingLocationQueryStarted: false,
    locationSuggestions: [], suggestionIndex: 0,
    configuredLocationState: { name: 'Amsterdam', latitude: 52.37, longitude: 4.89, country: 'NL' },
    detectedLocationState: { name: '', latitude: null, longitude: null, country: '' },
    get hasConfiguredCoordinates() { return !isNaN(parseFloat(String(this.configuredLocationState.latitude))) && !isNaN(parseFloat(String(this.configuredLocationState.longitude))) },
    get hasCoordinates() { return !isNaN(parseFloat(String(this.locationState.latitude))) && !isNaN(parseFloat(String(this.locationState.longitude))) },
    get locationState() { return weather.effectiveLocation(this.configuredLocationState, this.detectedLocationState) },
    get locationQuery() { return weather.wttrLocationQuery(this.locationState.name, this.locationState.latitude, this.locationState.longitude) },
    report: { current_condition: [{ weatherCode: '200', localObsDateTime: '12:00 PM' }] },
    reportQuery: '52.37,4.89', forecastRequestQuery: '52.37,4.89',
    dailyForecastReport: { daily: true }, dailyForecastReportQuery: '52.37,4.89',
    label: 'storm-icon', forecastRetries: 0, dailyForecastRetries: 0,
    forecastProc: { running: false }, dailyForecastProc: { running: false }, locationSaveProc,
    forecastRetryTimer: { restart() {} }, dailyForecastRetryTimer: { restart() {} },
    geocodeDebounce: { stop() {} }, locationFile: { reload() {} },
    panel: { loadedContent: { forceActiveFocus() { focused = 'content' } } },
    Qt: { callLater(fn) { later.push(fn) } },
    locationInput() { return field }, refresh() {}, startForecast() {}, refreshDailyForecast() {},
    drain() { while (later.length) later.shift()() },
    get focused() { return focused }, field,
  }
  env.root = env
  vm.runInNewContext(panelCode, env)
  return env
}

// Save failure unlocks the editor without overwriting the active location.
{
  const e = makePanelEnv()
  e.field.text = '--bad'
  e.commitLocation()
  e.fireQueryChanged()
  e.finishSavingLocation()
  assertEqual(e.savingLocation, true, 'forecast before persistence cannot close location editor')
  e.fireSaveExited(1)
  e.drain()
  assertEqual(e.savingLocation, false, 'failed save stops spinner and unlocks editor')
  assertEqual(e.editingLocation, true, 'failed save keeps editor open')
  assertEqual(e.configuredLocationState.name, 'Amsterdam', 'failed save keeps previous location')
  assertEqual(e.focused, 'field', 'failed save restores focus to location field')
}

// Overlapping save B queues behind A and applies only after B writes.
{
  const e = makePanelEnv()
  e.pickSuggestion({ name: 'Tokyo', latitude: 35.68, longitude: 139.65, country: 'JP' })
  e.cancelEditingLocation()
  e.editingLocation = true
  e.pickSuggestion({ name: 'Paris', latitude: 48.85, longitude: 2.35, country: 'FR' })
  e.fireSaveExited(0)
  assertEqual(e.configuredLocationState.name, 'Amsterdam', 'save A exit does not apply queued save B early')
  assertEqual(e.locationSaveProc.running, true, 'save A exit restarts locationSaveProc for queued save B')
  assertDeepEqual(
    e.locationSaveProc.command,
    ['omarchy-weather-location', '--set', 'Paris', '48.85,2.35', '--country', 'FR'],
    'save A exit launches queued save B with Paris arguments',
  )
  assertEqual(e.locationSaveProc.activeState.name, 'Paris', 'save A exit starts queued save B')
  e.fireSaveExited(0)
  assertEqual(e.configuredLocationState.name, 'Paris', 'save B applies once its own write succeeds')
}

// Late wttr response fills the bar icon after Open-Meteo retries exhaust and clear stale data.
{
  const e = makePanelEnv()
  e.pickSuggestion({ name: 'Tokyo', latitude: 35.68, longitude: 139.65, country: 'JP' })
  e.fireSaveExited(0)
  e.fireQueryChanged()
  e.dailyForecastRetries = 3
  e.scheduleDailyForecastRetry()
  e.drain()
  assertEqual(e.savingLocation, false, 'retry exhaustion unlocks location editor')
  assertEqual(e.label, '', 'retry exhaustion clears stale previous-city icon')
  e.forecastRequestQuery = e.locationQuery
  const cond = { weatherCode: '113', localObsDateTime: '12:00 PM' }
  e.fireWttrFinished(JSON.stringify({ current_condition: [cond] }))
  assertEqual(e.label, weather.provisionalCurrentIcon(cond, ''), 'late wttr response restores bar icon after Open-Meteo failure')
}
JS

# 6. CLI contract for omarchy-weather-location (--country optional, validated, backward compatible).
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

weather_location() {
  HOME="$test_tmp" "$ROOT/bin/omarchy-weather-location" "$@"
}

weather_location --set "Sydney" "-33.8688,151.2093" --country au
actual=$(jq -c . "$test_tmp/.local/state/omarchy/settings/weather.json")
[[ $actual == '{"name":"Sydney","latitude":-33.8688,"longitude":151.2093,"country":"AU"}' ]] || fail "weather location stores upper-cased country code with coordinates" "$actual"
pass "weather location stores upper-cased country code with coordinates"

weather_location --set "Malibu" "34.02577,-118.7804"
actual=$(jq -c . "$test_tmp/.local/state/omarchy/settings/weather.json")
[[ $actual == '{"name":"Malibu","latitude":34.02577,"longitude":-118.7804}' ]] || fail "weather location keeps backward-compatible JSON without --country" "$actual"
pass "weather location keeps backward-compatible JSON without --country"

weather_location --set "Amsterdam" --country nl
actual=$(jq -c . "$test_tmp/.local/state/omarchy/settings/weather.json")
[[ $actual == '{"name":"Amsterdam","country":"NL"}' ]] || fail "weather location stores country code for bare name" "$actual"
pass "weather location stores country code for bare name"

if weather_location --set "Sydney" "-33.8688,151.2093" --country Australia 2>/dev/null; then
  fail "weather location rejects non-ISO country name"
fi
pass "weather location rejects non-ISO country name"

if weather_location --set "Sydney" "-33.8688,151.2093" --unknown foo 2>/dev/null; then
  fail "weather location rejects unknown flags"
fi
pass "weather location rejects unknown flags"

if weather_location --set "" "34.02577,-118.7804" 2>/dev/null; then
  fail "weather location rejects an empty name even when coordinates follow"
fi
pass "weather location rejects an empty name even when coordinates follow"

for help_arg in -h --help; do
  status=0
  weather_location "$help_arg" >"$test_tmp/out" 2>"$test_tmp/err" || status=$?
  (( status == 0 )) || fail "weather location $help_arg exits 0" "exit $status"
  [[ $(<"$test_tmp/out") == "Usage: omarchy-weather-location [--set <name> [lat,lon] [--country <code>]|--clear]" ]] ||
    fail "weather location $help_arg prints usage to stdout" "$(<"$test_tmp/out")"
  [[ ! -s $test_tmp/err ]] || fail "weather location $help_arg writes nothing to stderr" "$(<"$test_tmp/err")"
done
pass "weather location prints usage to stdout and exits 0 for -h and --help"
