#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_compositor "weather panel runtime test"
require_command quickshell
require_command node
require_command rg

stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT

mkdir -p "$stage/weather" "$stage/bin" "$stage/home"
printf 'ru\n' > "$stage/language"
ln -s "$ROOT/shell/Ui" "$stage/Ui"
ln -s "$ROOT/shell/Commons" "$stage/Commons"
cp "$SHELL_TEST_DIR/fixtures/weather-panel/hero-layout.qml" "$stage/shell.qml"
cp "$ROOT/shell/plugins/panels/weather/Model.js" "$stage/weather/Model.js"

node - "$ROOT" "$stage" <<'JS'
const fs = require('node:fs')
const [root, stage] = process.argv.slice(2)
let source = fs.readFileSync(`${root}/shell/plugins/panels/weather/Panel.qml`, 'utf8')
// Expose the real panel items to measure their rendered bounds in the fixture.
source = source.replace('  id: root\n', `  id: root
  function testOpen() {
    root.controller.show()
    return panel.ensureContent()
  }
  function testCardWidth() { return panel.contentWidth }
  function testCardAtScreenCap() {
    return panel.availableCardWidth > 0 && panel.contentWidth === Math.round(panel.availableCardWidth)
  }
  function testLimitWidth(width) { panel.contentWidth = panel.fittedContentWidth(panel.contentWidth, width) }
`)
source = source.replace('      id: keyCatcher\n', `      id: keyCatcher
      property alias testColumn: weatherColumn
      property alias testLeft: heroLeft
      property alias testRight: heroRight
      property alias testIcon: heroIcon
      property alias testTemperature: tempBig
      property alias testForecast: forecastRow
`)
fs.writeFileSync(`${stage}/weather/Panel.qml`, source)
JS

printf '#!/bin/bash\nexit 0\n' >"$stage/bin/curl"
chmod +x "$stage/bin/curl"
ln -s curl "$stage/bin/omarchy-weather-location"

output=$(HOME="$stage/home" OMARCHY_LANGUAGE_FILE="$stage/language" OMARCHY_PATH="$ROOT" PATH="$stage/bin:$PATH" \
  timeout 30 quickshell -p "$stage" --no-color 2>&1) || fail "weather layout fixture exits cleanly" "$output"
[[ $output == *"RESULT pass"* ]] || fail "weather layout assertions pass" "$output"
if rg -q 'RESULT fail|ReferenceError|TypeError|Error:|Unable to assign|Binding loop' <<<"$output"; then
  fail "weather layout fixture has no QML errors" "$output"
fi
pass "weather typography tracks the text size and both weather rows fit a capped popup"
