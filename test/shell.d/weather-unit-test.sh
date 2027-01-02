#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const weather = requireFromRoot('shell/plugins/panels/weather/Model.js')

assertEqual(weather.parseLocationFile('{"latitude":"34S","longitude":18}').latitude, null, 'a malformed coordinate cannot pin the opposite hemisphere')
const places = [
  { name: 'Invalid', latitude: null, longitude: 3 },
  { name: 'Outside', latitude: 91, longitude: 3 },
  { name: 'Valid', latitude: 0, longitude: 0 }
]
assertDeepEqual(weather.parseGeocodingResults(JSON.stringify({ results: places })).map(place => place.name), ['Valid'], 'only usable geocoding results can be selected')
const partial = { current: { temperature_2m: ' ', weather_code: 0, is_day: 0 } }
assertEqual(weather.openMeteoCurrentCondition(partial), null, 'an empty temperature leaves the current conditions fallback available')
assertEqual(weather.currentIcon(partial.current, ''), weather.iconForCode(113, true), 'a missing temperature keeps the clear-night icon')
const backup = { weather: [{ date: '2026-03-02', maxtempC: '12' }] }
const unavailable = { daily: { time: ['2026-03-02'], temperature_2m_max: [null], temperature_2m_min: [null] } }
assertDeepEqual(weather.buildForecastDays(backup, unavailable, '2026-03-01'), backup.weather, 'days without readings do not suppress the backup forecast')
assertEqual(weather.openMeteoForecastDays({ daily: { time: ['2026-03-02'], weather_code: [0] } }, '2026-03-01')[0].openMeteoWeatherCode, 0, 'a clear sky is a real reading')
assertEqual(weather.localeUsesImperial('my_TH.UTF-8'), false, 'an explicit measurement territory takes precedence over the Burmese language default')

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
assertDeepEqual(
  weather.parseLocationFile('{"name":"Malibu","latitude":34.02,"longitude":"118.78W","country":"US"}'),
  { name: 'Malibu', latitude: null, longitude: null, country: 'US' },
  'weather falls back to the place name instead of reading a west longitude as east'
)
assertEqual(weather.parseLocationFile('{"latitude":"0","longitude":"-118.78"}').longitude, -118.78, 'weather accepts numeric strings')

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
