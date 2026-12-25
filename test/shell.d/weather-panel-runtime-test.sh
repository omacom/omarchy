#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_compositor "weather panel runtime test"
require_command quickshell

scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
fixtures="$SHELL_TEST_DIR/fixtures/weather-panel"

stage="$scratch/hero-layout"
mkdir -p "$stage/weather" "$stage/bin" "$stage/home"
ln -s "$ROOT/shell/Ui" "$stage/Ui"
ln -s "$ROOT/shell/Commons" "$stage/Commons"
cp "$fixtures/hero-layout.qml" "$stage/shell.qml"
cp "$ROOT/shell/plugins/panels/weather/Model.js" "$stage/weather/Model.js"

node - "$ROOT" "$stage" <<'JS'
const fs = require('fs')
const [root, stage] = process.argv.slice(2)
let source = fs.readFileSync(`${root}/shell/plugins/panels/weather/Panel.qml`, 'utf8')
source = source.replace('      id: keyCatcher\n', `      id: keyCatcher
      property alias testWeatherColumn: weatherColumn
      property alias testHeroLeft: heroLeft
      property alias testHeroRight: heroRight
      property alias testHeroIcon: heroIcon
      property alias testTempBig: tempBig
      property alias testForecastRow: forecastRow
`)
source = source.replace('  id: root', `  id: root
  function testEnsureContent() { return panel.ensureContent() }
  readonly property Item testWeatherColumn: panel.loadedContent ? panel.loadedContent.testWeatherColumn : null
  readonly property Item testHeroLeft: panel.loadedContent ? panel.loadedContent.testHeroLeft : null
  readonly property Item testHeroRight: panel.loadedContent ? panel.loadedContent.testHeroRight : null
  readonly property Item testHeroIcon: panel.loadedContent ? panel.loadedContent.testHeroIcon : null
  readonly property Item testTempBig: panel.loadedContent ? panel.loadedContent.testTempBig : null
  readonly property Item testForecastRow: panel.loadedContent ? panel.loadedContent.testForecastRow : null`)
fs.writeFileSync(`${stage}/weather/Panel.qml`, source)
JS

# Stub curl and location helper so the test never makes network requests.
printf '#!/bin/bash\nexit 0\n' >"$stage/bin/curl"
chmod +x "$stage/bin/curl"
ln -s curl "$stage/bin/omarchy-weather-location"

output=$(HOME="$stage/home" OMARCHY_PATH="$ROOT" PATH="$stage/bin:$PATH" \
  timeout 30 quickshell -p "$stage" --no-color 2>&1) || fail "weather hero layout fixture exits cleanly" "$output"
[[ $output == *"RESULT pass"* ]] || fail "weather hero layout assertions pass" "$output"
if rg -q 'RESULT fail|ReferenceError|TypeError|Error:|Unable to assign|Binding loop' <<<"$output"; then
  fail "weather hero layout fixture has no QML errors" "$output"
fi
pass "weather panel scales hero typography and keeps hero/forecast layout free of collisions"
