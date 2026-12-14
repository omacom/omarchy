#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Every shell animation runs for Style.duration(ms), which is 0 once
# `omarchy toggle animations` has turned Hyprland's animations off, so a bare
# number keeps moving on the machines that asked for stillness
# (agents/skills/motion.md). A `duration:` opening a line or following `{` or
# `;` is an animation's; the OSD's `property int duration` and JS objects such
# as `{ icon: …, duration: 0 }` are not.
bare=$(grep -rnE --include='*.qml' '(^|[{;])\s*duration:\s*[0-9]' "$ROOT/shell" || true)
[[ -z $bare ]] ||
  fail "every shell animation duration goes through Style.duration()" "$bare"
pass "every shell animation duration goes through Style.duration()"

# Style.reduceMotion defaults to true under QT_QUICK_BACKEND=software, stays on
# when Hyprland reports animations:enabled=true, and honors [motion] reduce-motion.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "Qt6 qmltestrunner not found; skipping Style.reduceMotion tests"
  exit 0
fi

fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
mkdir -p "$fixture/Quickshell/Hyprland" "$fixture/Quickshell/Io" "$fixture/qs/Commons" "$fixture/home"

cat >"$fixture/Quickshell/qmldir" <<'EOF'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
EOF
cat >"$fixture/Quickshell/Quickshell.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  property var vars: ({})
  function env(name) { return vars[name] !== undefined ? String(vars[name]) : "" }
}
EOF

cat >"$fixture/Quickshell/Hyprland/qmldir" <<'EOF'
module Quickshell.Hyprland
singleton Hyprland 1.0 Hyprland.qml
EOF
cat >"$fixture/Quickshell/Hyprland/Hyprland.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  signal rawEvent(var event)
}
EOF

cat >"$fixture/Quickshell/Io/qmldir" <<'EOF'
module Quickshell.Io
FileView 1.0 FileView.qml
Process 1.0 Process.qml
StdioCollector 1.0 StdioCollector.qml
EOF
cat >"$fixture/Quickshell/Io/FileView.qml" <<'EOF'
import QtQuick
QtObject {
  property string path: ""
  property bool watchChanges: false
  property bool preload: true
  property bool printErrors: false
  signal loaded()
  signal loadFailed()
  signal fileChanged()
  function text() { return "" }
  function reload() {}
}
EOF
cat >"$fixture/Quickshell/Io/StdioCollector.qml" <<'EOF'
import QtQuick
QtObject {
  property bool waitForEnd: true
  property string text: ""
  signal streamFinished()
}
EOF
cat >"$fixture/Quickshell/Io/Process.qml" <<'EOF'
import QtQuick
QtObject {
  property var command: []
  property bool running: false
  property QtObject stdout: null
  signal exited(int exitCode, int exitStatus)
}
EOF

cat >"$fixture/qs/Commons/qmldir" <<'EOF'
module qs.Commons
singleton Color 1.0 Color.qml
singleton Style 1.0 Style.qml
singleton Util 1.0 Util.qml
EOF
cp "$ROOT/shell/Commons/Color.qml" "$ROOT/shell/Commons/Style.qml" "$ROOT/shell/Commons/BorderGeometry.js" "$fixture/qs/Commons/"
cat >"$fixture/qs/Commons/Util.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  function clampAlpha(n) { return Math.max(0, Math.min(1, n)) }
  function alpha(c, a) { return Qt.rgba(c.r, c.g, c.b, a) }
}
EOF

cat >"$fixture/tst_style_reduce_motion.qml" <<'EOF'
import QtQuick
import QtTest
import Quickshell
import qs.Commons as Commons

TestCase {
  name: "StyleReduceMotion"

  function init() {
    Quickshell.vars = ({})
    Commons.Style.hyprAnimationsDisabled = false
    Commons.Color.loadShell("")
    Commons.Color.loadUserShell("")
  }

  function test_software_renderer_default_and_override() {
    // GPU / default renderer keeps animations enabled when Hyprland allows them.
    compare(Commons.Style.softwareRenderer, false)
    compare(Commons.Style.reduceMotion, false)
    compare(Commons.Style.duration(150), 150)

    // Software renderer enables reduceMotion by default (case-insensitive, trimmed).
    Quickshell.vars = ({ QT_QUICK_BACKEND: " Software " })
    compare(Commons.Style.softwareRenderer, true)
    compare(Commons.Style.reduceMotion, true)
    compare(Commons.Style.duration(150), 0)

    // Hyprland reporting animations:enabled=true must not clobber the software default.
    Commons.Style.applyBatchOptionsJson('{"option":"animations:enabled","bool":true}')
    compare(Commons.Style.hyprAnimationsDisabled, false)
    compare(Commons.Style.reduceMotion, true)
    compare(Commons.Style.duration(150), 0)

    // Explicit [motion] reduce-motion = false overrides the software default.
    Commons.Color.loadUserShell("[motion]\nreduce-motion = false\n")
    compare(Commons.Style.reduceMotion, false)
    compare(Commons.Style.duration(150), 150)

    // Invalid token is ignored and falls back to the software default.
    Commons.Color.loadUserShell("[motion]\nreduce-motion = maybe\n")
    compare(Commons.Style.reduceMotion, true)
    compare(Commons.Style.duration(150), 0)

    // Clearing the user override restores the software default.
    Commons.Color.loadUserShell("")
    compare(Commons.Style.reduceMotion, true)
    compare(Commons.Style.duration(150), 0)

    // Explicit [motion] reduce-motion = true forces reduced motion on GPU too.
    Quickshell.vars = ({ QT_QUICK_BACKEND: "rhi" })
    compare(Commons.Style.softwareRenderer, false)
    compare(Commons.Style.reduceMotion, false)
    Commons.Color.loadUserShell("[motion]\nreduce-motion = true\n")
    compare(Commons.Style.reduceMotion, true)
    compare(Commons.Style.duration(150), 0)

    // Without an override on GPU, Hyprland animations:enabled controls reduceMotion.
    Commons.Color.loadUserShell("")
    Commons.Style.applyBatchOptionsJson('{"option":"animations:enabled","bool":false}')
    compare(Commons.Style.reduceMotion, true)
    compare(Commons.Style.duration(150), 0)
    Commons.Style.applyBatchOptionsJson('{"option":"animations:enabled","bool":true}')
    compare(Commons.Style.reduceMotion, false)
    compare(Commons.Style.duration(150), 150)
  }

  function test_override_precedence_over_hyprland_and_software() {
    // Explicit [motion] reduce-motion = false wins even when both Hyprland
    // animations are disabled and Qt Quick is using the software backend.
    Quickshell.vars = ({ QT_QUICK_BACKEND: "software" })
    Commons.Style.applyBatchOptionsJson('{"option":"animations:enabled","bool":false}')
    compare(Commons.Style.hyprAnimationsDisabled, true)
    compare(Commons.Style.softwareRenderer, true)
    compare(Commons.Style.reduceMotion, true)

    Commons.Color.loadUserShell("[motion]\nreduce-motion = false\n")
    compare(Commons.Style.reduceMotion, false)
    compare(Commons.Style.duration(150), 150)

    // Explicit false also wins over Hyprland animations:enabled=false on GPU.
    Quickshell.vars = ({ QT_QUICK_BACKEND: "rhi" })
    compare(Commons.Style.softwareRenderer, false)
    compare(Commons.Style.reduceMotion, false)
    compare(Commons.Style.duration(150), 150)

    // Clearing the explicit override restores Hyprland's animations:enabled=false.
    Commons.Color.loadUserShell("")
    compare(Commons.Style.reduceMotion, true)
    compare(Commons.Style.duration(150), 0)
  }
}
EOF

output=$(HOME="$fixture/home" QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_QUICK_BACKEND=software \
  "$qml_test_runner" -import "$fixture" -input "$fixture/tst_style_reduce_motion.qml" -o -,txt 2>&1) ||
  fail "Style.reduceMotion honors software backend, Hyprland animations, and [motion] override" "$output"
printf '%s\n' "$output" | sed -n '/^Totals:/p'
pass "Style.reduceMotion honors software backend, Hyprland animations, and [motion] override"
