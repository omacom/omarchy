#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/weather/Model.js')

// geo.omarchy.org's answer, which the panel keeps as the detected location.
const vienna = model.parseLocationFile(JSON.stringify({
  name: 'Vienna', latitude: 48.21, longitude: 16.37, country: 'AT', timezone: 'Europe/Vienna'
}))
assertEqual(vienna.country, 'AT', 'the detected location keeps its country code')
assertEqual(model.parseLocationFile('{"name":"Vienna"}').country, '', 'a location without a country reads as none')
assertEqual(model.parseLocationFile('').country, '', 'a missing location file reads as no country')

// English on an Austrian machine: the located country decides, not en_US.
assertEqual(model.shouldUseImperial('', 'en_US', vienna.country), false, 'en_US in Austria reads Celsius before wttr answers')
assertEqual(model.shouldUseImperial('', 'en_US', 'Austria'), false, 'en_US in Austria reads Celsius from wttr country name')
assertEqual(model.shouldUseImperial('', 'de_AT', 'US'), true, 'a German locale in the US reads Fahrenheit')
assertEqual(model.shouldUseImperial('', 'en_GB', 'LR'), true, 'Liberia by code reads Fahrenheit')
assertEqual(model.shouldUseImperial('', 'en_GB', 'MM'), true, 'Myanmar by code reads Fahrenheit')
assertEqual(model.shouldUseImperial('', 'en_US', ''), true, 'with no country the locale still decides')
assertEqual(model.shouldUseImperial('metric', 'en_US', 'US'), false, 'an explicit unit wins over the country')
JS
