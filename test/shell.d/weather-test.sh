#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const weather = requireFromRoot('shell/plugins/panels/weather/Model.js')

const paris = { name: 'Paris', description: 'Ile-de-France, France', latitude: 48.8566, longitude: 2.3522 }
const tokyo = { name: 'Tokyo', description: 'Tokyo, Japan', latitude: 35.6762, longitude: 139.6503 }
const tokushima = { name: 'Tokushima', description: 'Tokushima, Japan', latitude: 34.0703, longitude: 134.5548 }

assertDeepEqual(
  weather.locationCommit('Tok', [tokyo, tokushima], 1, 'Tok'),
  tokushima,
  'locationCommit uses selected suggestion when suggestionsQuery matches text'
)

assertDeepEqual(
  weather.locationCommit('  Tok  ', [tokyo, tokushima], 0, 'Tok'),
  tokyo,
  'locationCommit trims surrounding whitespace when matching suggestionsQuery'
)

assertDeepEqual(
  weather.locationCommit('Tokyo', [paris], 0, 'Paris'),
  { name: 'Tokyo', latitude: null, longitude: null },
  'locationCommit ignores stale suggestions when suggestionsQuery does not match typed city'
)

assertDeepEqual(
  weather.locationCommit('Tokyo', [paris], 0, ''),
  { name: 'Tokyo', latitude: null, longitude: null },
  'locationCommit ignores suggestions when suggestionsQuery is empty'
)

assertDeepEqual(
  weather.locationCommit('Tokyo', [paris], 0, null),
  { name: 'Tokyo', latitude: null, longitude: null },
  'locationCommit ignores suggestions when suggestionsQuery is null'
)

assertDeepEqual(
  weather.locationCommit('Paris', [paris], 0),
  paris,
  'locationCommit remains backward-compatible when called without suggestionsQuery'
)

assertDeepEqual(
  weather.locationCommit('   ', [paris], 0, 'Paris'),
  { name: '', latitude: null, longitude: null },
  'locationCommit returns empty location for blank input'
)
JS

if ! command -v quickshell >/dev/null 2>&1; then
  skip "quickshell unavailable; skipping weather panel QML geocode tests"
  exit 0
fi

scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT

stage="$scratch/weather-panel"
mkdir -p "$stage/weather" "$stage/Ui" "$stage/bin" "$stage/home" "$stage/runtime"
chmod 700 "$stage/runtime"
for entry in "$ROOT/shell/Ui/"*; do
  [[ $(basename -- "$entry") == "KeyboardPanel.qml" ]] && continue
  ln -s "$entry" "$stage/Ui/$(basename -- "$entry")"
done
# PanelWindow requires a Wayland layer-shell backend; host the panel's real
# lazy content Loader inside a plain Item so the test runs offscreen anywhere.
cat >"$stage/Ui/KeyboardPanel.qml" <<'QML'
import QtQuick

Item {
  id: root
  property Item anchorItem: null
  property QtObject bar: null
  property var owner: null
  property bool centerOnBar: false
  property bool open: false
  property Item focusTarget: null
  property real contentWidth: 480
  property real contentHeight: 300
  property Component content: null
  property bool contentRequested: false
  readonly property Item loadedContent: contentLoader.item
  readonly property real loadedContentHeight: contentLoader.item ? contentLoader.item.implicitHeight : 0

  function fittedContentWidth(w) { return w }
  function fittedContentHeight(h) { return h }
  function ensureContent() { if (content) contentRequested = true }

  width: contentWidth
  height: contentHeight

  Loader {
    id: contentLoader
    anchors.fill: parent
    active: root.contentRequested
    sourceComponent: root.content
  }
}
QML
ln -s "$ROOT/shell/Commons" "$stage/Commons"
cp "$SHELL_TEST_DIR/fixtures/weather-panel/geocode-commit.qml" "$stage/shell.qml"
cp "$ROOT/shell/plugins/panels/weather/Model.js" "$stage/weather/Model.js"

node - "$ROOT" "$stage" <<'JS'
const fs = require('fs')
const [root, stage] = process.argv.slice(2)
let source = fs.readFileSync(`${root}/shell/plugins/panels/weather/Panel.qml`, 'utf8')
// Expose private content builder and geocodeProc in the disposable copy only.
source = source.replace('  id: root', `  id: root
  function testEnsureContent() { return panel.ensureContent() }
  property alias testGeocodeProc: geocodeProc`)
fs.writeFileSync(`${stage}/weather/Panel.qml`, source)
JS

cat >"$stage/bin/curl" <<'SH'
#!/bin/bash
url=""
for arg in "$@"; do
  [[ $arg == http* ]] && url=$arg
done

case "$url" in
  *"geocoding-api.open-meteo.com/v1/search?name=SlowParis"*)
    sleep 0.5
    printf '{"results":[{"name":"SlowParis","admin1":"Ile-de-France","country":"France","latitude":48.8566,"longitude":2.3522}]}\n'
    ;;
  *"geocoding-api.open-meteo.com/v1/search?name=Paris"*)
    printf '{"results":[{"name":"Paris","admin1":"Ile-de-France","country":"France","latitude":48.8566,"longitude":2.3522}]}\n'
    ;;
  *"geocoding-api.open-meteo.com/v1/search?name=Tok"*)
    printf '{"results":[{"name":"Tokyo","admin1":"Tokyo","country":"Japan","latitude":35.6762,"longitude":139.6503},{"name":"Tokushima","admin1":"Tokushima","country":"Japan","latitude":34.0703,"longitude":134.5548}]}\n'
    ;;
  *"geocoding-api.open-meteo.com"*)
    printf '{"results":[]}\n'
    ;;
  *)
    printf '{}\n'
    ;;
esac
SH

cat >"$stage/bin/omarchy-weather-location" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$WEATHER_TEST_SAVE_LOG"
SH

chmod +x "$stage/bin/curl" "$stage/bin/omarchy-weather-location"

output=$(HOME="$stage/home" XDG_RUNTIME_DIR="$stage/runtime" \
  OMARCHY_PATH="$ROOT" PATH="$stage/bin:$PATH" \
  WEATHER_TEST_SAVE_LOG="$stage/save.log" \
  QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= \
  QT_STYLE_OVERRIDE= QT_QUICK_BACKEND=software \
  timeout 20 quickshell -p "$stage" --no-color 2>&1) || fail "weather panel QML geocode fixture exits cleanly" "$output"

[[ $output == *"RESULT pass"* ]] || fail "weather panel QML geocode assertions pass" "$output"
if rg -q 'RESULT fail|ReferenceError|TypeError|Error:|Unable to assign|Binding loop' <<<"$output"; then
  fail "weather panel QML geocode fixture has no errors" "$output"
fi

expected_saves=$(printf '%s\n' \
  "--set Tokyo" \
  "--set Tokushima 34.0703,134.5548" \
  "--set Tokyo 35.6762,139.6503" \
  "--set X")
actual_saves=$(<"$stage/save.log")
[[ $actual_saves == "$expected_saves" ]] ||
  fail "weather panel persists exact expected locations" "$(printf 'expected:\n%s\nactual:\n%s\n' "$expected_saves" "$actual_saves")"

pass "weather panel discards stale geocoding suggestions on edit and late response while preserving valid picks"
