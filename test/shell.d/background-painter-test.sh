#!/bin/bash

set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/base-test.sh"

require_quickshell "background painter test"

qml_fixture_scratch
trap qml_fixture_cleanup EXIT

# The fixture answers in place of the painter, which needs a compositor.
module="$QML_FIXTURE_TMP/modules/LightWallpaper"
mkdir -p "$module"
printf 'module LightWallpaper\nPainter 1.0 Painter.qml\n' >"$module/qmldir"
cat >"$module/Painter.qml" <<'QML'
import QtQml

QtObject {
  property bool running: false
  property var lines: []
  signal said(string line)
  function write(text) { lines.push(...text.split("\n").filter(line => line !== "")) }
}
QML

pictures="$QML_FIXTURE_TMP/pictures"
current="$QML_FIXTURE_TMP/home/.local/state/omarchy/current"
mkdir -p "$pictures" "$current"
touch "$pictures"/{one,two,bad}.png
ln -s "$pictures/one.png" "$current/background"

OMARCHY_QML_TEST_PICTURES="$pictures" \
QML_IMPORT_PATH="$QML_FIXTURE_TMP/modules" \
  run_qml_fixture background-painter "the background service keeps a wallpaper up through its painter" plugins Commons Ui

if grep -Eq 'ReferenceError|TypeError|Unable to assign|Binding loop' "$QML_FIXTURE_LOG"; then
  fail "background painter fixture has no QML errors" "$(<"$QML_FIXTURE_LOG")"
fi
