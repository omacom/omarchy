#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command magick
require_quickshell "app icon test"

qml_fixture_scratch
export GRAB="$QML_FIXTURE_TMP/grab.png"
run_qml_fixture app-icon-image "an app icon loads and draws" Ui Commons

size=$(jq .pixels "$QML_FIXTURE_TMP/result.json")
top=$(( size / 2 ))
black=$(( 3 * (top * ((size + 1) / 2) + (size - top + 1) / 2 * size) ))
drawn=$(magick "$GRAB" -alpha off -depth 8 -format %c histogram:info:-)
if (( $(wc -l <<<"$drawn") != 2 )) || ! grep -Eq "^ *$black: .*#000000" <<<"$drawn"; then
  fail "an app icon starting partway into a pixel keeps its pixels unblended" "$drawn"
fi
pass "an app icon starting partway into a pixel keeps its pixels unblended"
