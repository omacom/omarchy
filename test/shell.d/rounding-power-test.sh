#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# /usr/bin/qmltestrunner is the Qt 5 binary, which exits 0 having run nothing.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "Qt6 qmltestrunner not found; skipping rounding power QML tests"
  exit 0
fi

fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
mkdir -p "$fixture/qs/Commons" "$fixture/Quickshell/Hyprland" "$fixture/Quickshell/Io" "$fixture/home"

ln -s "$ROOT/shell/Commons/Style.qml" "$fixture/qs/Commons/Style.qml"
ln -s "$ROOT/shell/Commons/Util.qml" "$fixture/qs/Commons/Util.qml"
ln -s "$ROOT/shell/Commons/BorderGeometry.js" "$fixture/qs/Commons/BorderGeometry.js"

cat >"$fixture/qs/Commons/Color.qml" <<'QML'
pragma Singleton
import QtQuick

QtObject {
  property color foreground: "#eeeeee"
  property color background: "#222222"
  property color accent: "#88bbff"
  property color urgent: "#ff5555"
}
QML

cat >"$fixture/qs/Commons/qmldir" <<'QMLDIR'
module qs.Commons
singleton Color 1.0 Color.qml
singleton Style 1.0 Style.qml
singleton Util 1.0 Util.qml
QMLDIR

cat >"$fixture/Quickshell/qmldir" <<'QMLDIR'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
QMLDIR

cat >"$fixture/Quickshell/Quickshell.qml" <<'QML'
pragma Singleton
import QtQuick

QtObject {
  function env(name) { return "" }
  function execDetached(cmd) {}
}
QML

cat >"$fixture/Quickshell/Hyprland/qmldir" <<'QMLDIR'
module Quickshell.Hyprland
singleton Hyprland 1.0 Hyprland.qml
QMLDIR

cat >"$fixture/Quickshell/Hyprland/Hyprland.qml" <<'QML'
pragma Singleton
import QtQuick

QtObject {
  signal rawEvent(var event)
}
QML

cat >"$fixture/Quickshell/Io/qmldir" <<'QMLDIR'
module Quickshell.Io
Process 1.0 Process.qml
StdioCollector 1.0 StdioCollector.qml
FileView 1.0 FileView.qml
QMLDIR

cat >"$fixture/Quickshell/Io/Process.qml" <<'QML'
import QtQuick

QtObject {
  property var command: []
  property var stdout: null
  property bool running: false
  signal exited(int exitCode, int exitStatus)
}
QML

cat >"$fixture/Quickshell/Io/StdioCollector.qml" <<'QML'
import QtQuick

QtObject {
  property bool waitForEnd: false
  property string text: ""
  signal streamFinished()
}
QML

cat >"$fixture/Quickshell/Io/FileView.qml" <<'QML'
import QtQuick

QtObject {
  property string path: ""
  property bool watchChanges: false
  property bool preload: false
  property bool printErrors: false
  signal fileChanged()
  function reload() {}
}
QML

cp "$SHELL_TEST_DIR/rounding-power/tst_rounding_power.qml" "$fixture/"

output=$(HOME="$fixture/home" XDG_CONFIG_HOME="$fixture/home/.config" XDG_STATE_HOME="$fixture/home/.local/state" \
  QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME="" QT_QUICK_BACKEND=software QT_QUICK_CONTROLS_STYLE=Basic \
  "$qml_test_runner" -import "$fixture" -input "$fixture" -o -,txt 2>&1) ||
  fail "Style rounding power and BorderGeometry pass under Qt6 qmltestrunner" "$output"
! grep -qE "ReferenceError|TypeError|Binding loop" <<<"$output" ||
  fail "rounding power QML tests run without QML runtime errors" "$output"
printf '%s\n' "$output" | sed -n '/^Totals:/p'
pass "Style rounding power and BorderGeometry pass under Qt6 qmltestrunner"
