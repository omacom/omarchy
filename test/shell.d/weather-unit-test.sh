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
// Sky scenes retain the provider's day/night, intensity, hail and wind data.
assertDeepEqual(
  weather.resolveSkyScene({ openMeteoWeatherCode: 96, isDay: 0, windspeedKmph: '35' }, ''),
  { scene: 'storm', night: true, level: 2, hail: true, windy: true },
  'weather resolves a windy nighttime hail storm'
)
assertDeepEqual(
  [51, 61, 63, 65, 80, 82].map(code => weather.resolveSkyScene({ openMeteoWeatherCode: code }, '')).map(r => r.scene + r.level),
  ['rain0', 'rain0', 'rain1', 'rain2', 'rain0', 'rain2'],
  'weather grades drizzle, rain and showers'
)
assertDeepEqual(
  [71, 73, 75, 77, 85, 86].map(code => weather.resolveSkyScene({ openMeteoWeatherCode: code }, '')).map(r => r.scene + r.level),
  ['snow0', 'snow1', 'snow2', 'snow0', 'snow0', 'snow2'],
  'weather grades snow and snow showers'
)
assertEqual(weather.resolveSkyScene(null, weather.iconForCode(113, true)).night, true, 'weather infers night from the fallback glyph')
assertEqual(weather.resolveSkyScene(null, '').scene, 'off', 'weather draws nothing without conditions')
assertEqual(weather.skyMode('sun', true), 'moon', 'weather draws the moon at night')

const fs = require('fs')
const vm = require('vm')
const panelSource = fs.readFileSync(root + '/shell/plugins/panels/weather/Panel.qml', 'utf8')
function panelBinding(name, context) {
  const expression = panelSource.match(new RegExp('readonly property \\w+ ' + name + ': (.+)'))[1]
  return vm.runInNewContext(expression, { Model: weather, ...context })
}
const wmoCurrent = weather.openMeteoCurrentCondition({ current: {
  temperature_2m: 12, weather_code: 96, is_day: 0, wind_speed_10m: 35
} })
const wttrCurrent = { weatherCode: 389, windspeedKmph: '8' }
for (const hasCoordinates of [false, true]) {
  const context = { hasCoordinates, openMeteoCurrent: wmoCurrent,
    report: { current_condition: [wttrCurrent] }, label: weather.iconForCode(389, false) }
  context.current = panelBinding('current', context)
  assertDeepEqual(panelBinding('fxResolved', context),
    { scene: 'storm', night: true, level: 2, hail: true, windy: true },
    'weather sky uses WMO data with known coordinates ' + hasCoordinates)
}
assertEqual(panelBinding('fxMode', { fxEnabled: false, fxResolved: { scene: 'rain' }, fxNight: false }), 'off', 'weather disables the sky when requested')

// Exercise actual painter geometry: cached runs must survive reopening, and
// every strip must wrap on both the noise period and the four-cell dither.
const sky = vm.createContext({
  cell: 2, layerCache: [], inkSoft: '#aabbcc',
  noiseTable: Array.from({ length: 4096 }, (_, n) => ((n * 7919) % 4096) / 4096),
  ditherThresholds: [0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5].map(b => (b + 0.5) / 16)
})
for (const name of ['hashT', 'vnoise', 'fbm', 'stripPeriod', 'layerRuns', 'buildLayerRuns', 'paintLayer']) {
  const rest = panelSource.slice(panelSource.indexOf('        function ' + name + '('))
  const firstLine = rest.split('\n')[0]
  vm.runInContext(firstLine.endsWith('}') ? firstLine : rest.slice(0, rest.indexOf('\n        }') + 10), sky)
}
let noiseCalls = 0
const fbm = sky.fbm
sky.fbm = (...args) => { noiseCalls++; return fbm(...args) }
function drawStrip(spec) {
  const output = []
  const ctx = { clearRect() {}, fillRect(...rect) { output.push([...rect, this.fillStyle, this.globalAlpha]) } }
  sky.paintLayer(ctx, spec, 180, 50, 2, 360, 100)
  return output
}
const cloud = { kind: 'cloud', nsx: 51, nsy: 30, topOnly: true, dens: 0.09,
  lit: '#eeeeee', body: '#bbbbbb', shade: '#777777', alpha: 0.5, speed: 4.2 }
const fog = { kind: 'fog', nsx: 66, nsy: 24, seed: 0 }
const fogOther = { kind: 'fog', nsx: 42, nsy: 16.5, seed: 3.7 }
const coldCloud = drawStrip(cloud)
assert(coldCloud.length > 0 && noiseCalls > 0, 'weather builds drawable cloud geometry')
noiseCalls = 0
assertDeepEqual(drawStrip(cloud), coldCloud, 'weather replays cloud geometry into a new context')
assertEqual(noiseCalls, 0, 'weather reopening reuses cached cloud noise')
const flashCloud = drawStrip({ ...cloud, lit: '#ffffff', alpha: 0.7, speed: 9 })
assertEqual(noiseCalls, 0, 'weather flash and wind reuse cloud geometry')
assert(JSON.stringify(flashCloud) !== JSON.stringify(coldCloud), 'weather cached geometry uses the new palette')
const coldFog = drawStrip(fog)
drawStrip(fogOther)
noiseCalls = 0
assertDeepEqual(drawStrip(fog), coldFog, 'weather replays fog geometry')
drawStrip(fogOther)
assertEqual(noiseCalls, 0, 'weather retains both fog strips across reopens')
assertEqual(sky.layerCache.length, 2, 'weather bounds geometry storage')
for (const spec of [cloud, fog, fogOther]) {
  const seams = []
  for (const cardCols of [120, 180, 240, 300, 360]) {
    const period = sky.stripPeriod(cardCols, spec.nsx), repeatCols = period * spec.nsx
    const cols = repeatCols + cardCols, rows = 50, cells = new Map()
    for (const [start, row, length, key] of sky.buildLayerRuns(spec, cols, rows, period))
      for (let i = start; i < start + length; i++) cells.set(row * cols + i, key)
    for (let row = 0; row < rows; row++)
      for (let i = 0; i < cardCols; i++)
        if (cells.get(row * cols + i) !== cells.get(row * cols + i + repeatCols)) { seams.push(cardCols); row = rows; break }
  }
  assertDeepEqual(seams, [], `weather ${spec.kind} strip ${spec.nsx} wraps seamlessly`)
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
