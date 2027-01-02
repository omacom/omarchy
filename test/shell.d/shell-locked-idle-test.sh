#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "shell locked-idle and hidden-spinner test"
require_command flock

qml_fixture_scratch

# Drive the real online binding without depending on the worker's network.
stage="$QML_FIXTURE_TMP/shell-locked-idle"
weather="$ROOT/shell/plugins/panels/weather"
mkdir -p "$stage/weather"
cp -r "$SHELL_TEST_DIR/fixtures/network-panel/mocks" "$stage/mocks"
cp "$weather/Model.js" "$stage/weather/"
sed -e '/^import Quickshell.Networking$/a import "../mocks"' -e 's/Networking\.connectivity/NetworkMock.connectivity/g' "$weather/Panel.qml" >"$stage/weather/Panel.qml"

calls_file="$QML_FIXTURE_TMP/curl-calls.log"
: >"$calls_file"

cat >"$QML_FIXTURE_TMP/bin/omarchy-version" <<'STUB'
#!/bin/bash
echo "1.0.0-test"
STUB

cat >"$QML_FIXTURE_TMP/bin/curl" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_CALLS"
flock 9
printf '%s\n' "$*" >&9
flock -u 9
url="${!#}"
if [[ $url == *"geo.omarchy.org"* ]]; then
  printf '{"name":"TestCity","latitude":13.75,"longitude":100.5,"country":"TH"}\n'
elif [[ $url == *"open-meteo.com"* ]]; then
  printf '{"current":{"temperature_2m":28,"apparent_temperature":30,"relative_humidity_2m":60,"wind_speed_10m":10,"weather_code":0,"is_day":1},"daily":{"time":["2026-12-30"],"weather_code":[0],"temperature_2m_max":[31],"temperature_2m_min":[24]}}\n'
else
  printf '{"current_condition":[{"temp_C":"28","temp_F":"82","FeelsLikeC":"30","FeelsLikeF":"86","humidity":"60","windspeedKmph":"10","windspeedMiles":"6","weatherCode":"113","weatherDesc":[{"value":"Sunny"}]}],"nearest_area":[{"areaName":[{"value":"TestCity"}],"latitude":"13.75","longitude":"100.5"}]}\n'
fi
STUB
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-version" "$QML_FIXTURE_TMP/bin/curl"

OMARCHY_QML_TEST_CALLS="$calls_file" \
  run_qml_fixture shell-locked-idle "locked screen-title/weather timers and hidden spinners stay paused" Ui Commons
