#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# 1. Pure JS tests for ShadowGeometry.js + Color.qml parseShell length cap.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const shadowGeom = require(path.join(root, 'shell/Commons/ShadowGeometry.js'))

// Legacy single-shadow compatibility.
const empty = shadowGeom.spec({}, 'popups')
assertEqual(empty.enabled, false, 'empty spec is disabled')
assertEqual(empty.left + empty.right + empty.top + empty.bottom, 0, 'disabled spec has zero envelope')
assertEqual(empty.layers.length, 0, 'disabled spec has no layers')

const legacy = shadowGeom.spec({
  'popups.shadow-alpha': '1',
  'popups.shadow-blur': '10',
  'popups.shadow-spread': '2',
  'popups.shadow-offset-x': '-4',
  'popups.shadow-offset-y': '6',
}, 'popups')
assertEqual(legacy.enabled, true, 'legacy single-shadow enables spec')
assertEqual(legacy.outerLayers.length, 1, 'legacy single-shadow populates outerLayers')
assertEqual(legacy.insetLayers.length, 0, 'legacy single-shadow has no insetLayers')
assertEqual([legacy.left, legacy.right, legacy.top, legacy.bottom].join(' '), '17 9 7 19', 'legacy single-shadow envelope preserved')

// [bar] and [dock] can now opt into shadows.
const barLegacy = shadowGeom.spec({ 'bar.shadow-alpha': '0.5' }, 'bar')
assertEqual(barLegacy.enabled, true, '[bar] can opt into legacy shadows')
const barMulti = shadowGeom.spec({ 'bar.shadows': '-4 -4 12 0 #ffffffcc, 4 6 14 0 #aeb9c980' }, 'bar')
assertEqual(barMulti.enabled, true, '[bar] can opt into multi-layer shadows')
assertEqual(barMulti.outerLayers.length, 2, '[bar] parses both outer layers')

// Multi-layer outer envelope = max across all outer layers.
const dual = shadowGeom.spec({
  'popups.shadows': '-6 -6 18 0 #ffffffe6, 7 9 22 0 #aeb9c98c',
}, 'popups')
assertEqual(dual.enabled, true, 'dual outer shadows enabled')
assertEqual(dual.layers.length, 2, 'dual outer shadows keeps 2 layers')
// Layer 0: extent 19 -> L 25, R 13, T 25, B 13
// Layer 1: extent 23 -> L 16, R 30, T 14, B 32
assertEqual([dual.left, dual.right, dual.top, dual.bottom].join(' '), '25 30 25 32', 'multi-layer outer envelope takes max per side')

// Inset-only shadows reserve zero outer margin.
const insetOnly = shadowGeom.tokenSpec({
  'controls.field-shadows': 'inset 3 3 8 0 #aeb9c999, inset -3 -3 8 0 #ffffffd9',
}, 'controls', 'field-shadows')
assertEqual(insetOnly.enabled, true, 'inset-only tokenSpec is enabled')
assertEqual(insetOnly.outerLayers.length, 0, 'inset-only has zero outer layers')
assertEqual(insetOnly.insetLayers.length, 2, 'inset-only parses 2 inset layers')
assertEqual([insetOnly.left, insetOnly.right, insetOnly.top, insetOnly.bottom].join(' '), '0 0 0 0', 'inset-only reserves zero outer margin')

// Mixed outer + inset + optional spread + rgb/rgba with commas/spaces + palette roles.
const mixed = shadowGeom.tokenSpec({
  'controls.normal-shadows': '0 2 6 rgba(0, 0, 0, 0.25), inset 0 1 0 rgb(255, 255, 255), 4 4 0 0 accent',
}, 'controls', 'normal-shadows')
assertEqual(mixed.layers.length, 3, 'mixed shadow parses 3 layers including rgba() with spaces')
assertEqual(mixed.outerLayers.length, 2, 'mixed shadow separates 2 outer layers')
assertEqual(mixed.insetLayers.length, 1, 'mixed shadow separates 1 inset layer')
assertEqual(mixed.outerLayers[0].spread, 0, 'omitted spread defaults to 0')
assertEqual(mixed.outerLayers[0].rawColor, 'rgba(0, 0, 0, 0.25)', 'rgba() with spaces stays intact')
assertEqual(mixed.insetLayers[0].rawColor, 'rgb(255, 255, 255)', 'rgb() with spaces stays intact')
assertEqual(mixed.outerLayers[1].rawColor, 'accent', 'palette role preserved')

// Max 4 layers + clamping + "none" overrides legacy shadow-alpha.
const capped = shadowGeom.parseLayers('1 1 2 #111, 2 2 4 #222, 3 3 6 #333, 4 4 8 #444, 5 5 10 #555')
assertEqual(capped.length, 4, 'multi-layer parser caps at 4 layers')

const clamped = shadowGeom.parseLayer('999 -999 500 200 #000')
assertEqual(clamped.offsetX, 128, 'offsetX clamps to 128')
assertEqual(clamped.offsetY, -128, 'offsetY clamps to -128')
assertEqual(clamped.blur, 128, 'blur clamps to 128')
assertEqual(clamped.spread, 64, 'spread clamps to 64')

const suppressed = shadowGeom.spec({
  'popups.shadow-alpha': '0.5',
  'popups.shadows': 'none',
}, 'popups')
assertEqual(suppressed.enabled, false, 'shadows = "none" suppresses inherited legacy shadow-alpha')

// Color.qml parseShell accepts 4-layer shadow strings up to 600 chars and drops > 600.
const colorQml = fs.readFileSync(path.join(root, 'shell/Commons/Color.qml'), 'utf8')
const parseMatch = colorQml.match(/  function parseShell\([^]*?\n  \}/)
if (!parseMatch) fail('Color.qml provides parseShell')
const ctx = {}
vm.createContext(ctx)
vm.runInContext(parseMatch[0], ctx)
const longShadow = '0 2 8 0 rgba(174, 185, 201, 0.45), '.repeat(9) + '0 4 12 0 rgba(0, 0, 0, 0.2)'
assert(longShadow.length > 300 && longShadow.length < 600, 'test shadow string is between 300 and 600 chars')
const parsedLong = ctx.parseShell(`[popups]\nshadows = "${longShadow}"\n`)
assertEqual(parsedLong['popups.shadows'], longShadow, 'parseShell accepts shadow strings up to 600 chars')
const tooLong = 'x'.repeat(601)
const parsedTooLong = ctx.parseShell(`[popups]\nshadows = "${tooLong}"\n`)
assertEqual(parsedTooLong['popups.shadows'], undefined, 'parseShell rejects values longer than 600 chars')
JS

# 2. Qt6 QML tests for Shadow, BorderSurface, controls, PanelSlider, ToggleSwitch, Menu/Toast tokens.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "Qt6 qmltestrunner not found; skipping QML supertheme surface tests"
  exit 0
fi

fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
mkdir -p "$fixture/Quickshell/Io" "$fixture/Quickshell/Hyprland" "$fixture/qs/Commons" "$fixture/qs/Ui" "$fixture/home"

cat >"$fixture/Quickshell/qmldir" <<'EOF'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
EOF
cat >"$fixture/Quickshell/Quickshell.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  function env(name) { return "" }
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
cat >"$fixture/Quickshell/Io/Process.qml" <<'EOF'
import QtQuick
QtObject {
  property var command: []
  property bool running: false
  property string workingDirectory: ""
  property var stdout: null
  signal exited(int exitCode, int exitStatus)
}
EOF
cat >"$fixture/Quickshell/Io/StdioCollector.qml" <<'EOF'
import QtQuick
QtObject {
  property bool waitForEnd: false
  property string text: ""
  signal streamFinished()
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

cat >"$fixture/qs/Commons/qmldir" <<'EOF'
module qs.Commons
singleton Color 1.0 Color.qml
singleton Style 1.0 Style.qml
singleton Border 1.0 Border.qml
singleton Shadow 1.0 Shadow.qml
singleton Util 1.0 Util.qml
singleton I18n 1.0 I18n.qml
EOF

cp "$ROOT/shell/Commons/Color.qml" \
   "$ROOT/shell/Commons/Style.qml" \
   "$ROOT/shell/Commons/Border.qml" \
   "$ROOT/shell/Commons/BorderGeometry.js" \
   "$ROOT/shell/Commons/Shadow.qml" \
   "$ROOT/shell/Commons/ShadowGeometry.js" \
   "$ROOT/shell/Commons/Util.qml" \
   "$fixture/qs/Commons/"

cat >"$fixture/qs/Commons/I18n.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  property bool rightToLeft: false
  function t(key) { return key }
  function tn(key, n) { return key }
  function formatNumber(n) { return String(n) }
}
EOF

cp "$ROOT/shell/Ui/qmldir" \
   "$ROOT/shell/Ui/BorderSurface.qml" \
   "$ROOT/shell/Ui/BorderOverlay.qml" \
   "$ROOT/shell/Ui/CornerRectangle.qml" \
   "$ROOT/shell/Ui/SurfaceShadow.qml" \
   "$ROOT/shell/Ui/Button.qml" \
   "$ROOT/shell/Ui/TextField.qml" \
   "$ROOT/shell/Ui/NumberField.qml" \
   "$ROOT/shell/Ui/Dropdown.qml" \
   "$ROOT/shell/Ui/SearchableDropdown.qml" \
   "$ROOT/shell/Ui/MultiSelect.qml" \
   "$ROOT/shell/Ui/Toggle.qml" \
   "$ROOT/shell/Ui/PanelSlider.qml" \
   "$ROOT/shell/Ui/ToggleSwitch.qml" \
   "$ROOT/shell/Ui/PointerMoveGate.qml" \
   "$ROOT/shell/Ui/WheelScroll.qml" \
   "$fixture/qs/Ui/"

cat >"$fixture/tst_supertheme_surfaces.qml" <<'EOF'
import QtQuick
import QtTest
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Item {
  id: harness
  width: 600
  height: 600

  BorderSurface {
    id: surfaceBySection
    width: 160
    height: 80
    radius: 14
    roundingPower: 3
    color: "#dde2e8"
    shadowSection: "popups"
  }

  BorderSurface {
    id: surfaceBySpec
    y: 100
    width: 160
    height: 44
    radius: 12
    color: "#d4dce6"
    shadowSpec: Shadow.tokenSpec("controls", "field-shadows")
  }

  Button {
    id: plainButton
    y: 160
    text: "Plain"
  }

  Button {
    id: borderedButton
    x: 120
    y: 160
    text: "Raised"
    bordered: true
  }

  Button {
    id: selectedButton
    x: 240
    y: 160
    text: "Selected"
    selected: true
  }

  TextField {
    id: textField
    y: 210
    width: 180
    text: "hello"
  }

  NumberField {
    id: numberField
    x: 200
    y: 210
    value: 42
  }

  Dropdown {
    id: dropdown
    y: 260
    options: ["One", "Two"]
    value: "One"
  }

  Toggle {
    id: toggleRow
    y: 320
    label: "Tactile"
    checked: true
  }

  PanelSlider {
    id: slider
    y: 400
    width: 200
    value: 0.5
  }

  ToggleSwitch {
    id: swOff
    y: 450
    checked: false
  }

  ToggleSwitch {
    id: swOn
    x: 100
    y: 450
    checked: true
  }

  TestCase {
    name: "SuperthemeSurfaces"
    when: windowShown

    function near(a, b) { return Math.abs(a - b) < 0.02 }

    function init() {
      Style.cornerRadius = 6
      Commons.Color.loadColors(
        'foreground = "#223344"\n' +
        'background = "#dde2e8"\n' +
        'accent = "#ff5500"\n' +
        'red = "#cc2233"\n' +
        'muted = "#778899"\n'
      )
      Commons.Color.loadShell("")
      Commons.Color.loadUserShell("")
    }

    function test_defaults_backwards_compatible() {
      verify(!Shadow.surfaceSpec("popups").enabled)
      verify(!Shadow.surfaceSpec("bar").enabled)
      verify(!Shadow.tokenSpec("controls", "field-shadows").enabled)
      verify(!surfaceBySection._hasOuterShadow)
      verify(!surfaceBySection._hasInsetShadow)
      verify(!surfaceBySpec._hasOuterShadow)
      verify(!surfaceBySpec._hasInsetShadow)
      compare(plainButton.radius, 6)
      verify(!plainButton.shadowSpec.enabled)
      compare(borderedButton.radius, 6)
      verify(!borderedButton.shadowSpec.enabled)
      compare(textField.background.radius, 6)
      verify(!textField.background.shadowSpec.enabled)
      verify(!Style.well.enabled)
      verify(!Commons.Color.well.defined)
      compare(swOff.trackHeight, Math.max(22, Math.round(Style.spacing.controlHeight * 0.55)))
      compare(slider.trackHeight, Math.max(4, Math.round(Style.spacing.controlHeight * 0.11)))
    }

    function test_multilayer_outer_and_inset_shadows_and_palette_roles() {
      Commons.Color.loadShell(
        '[popups]\n' +
        'shadows = "-6 -6 18 0 #ffffffe6, 7 9 22 0 #aeb9c98c, inset 0 1 0 0 rgba(255, 255, 255, 0.5)"\n' +
        '[controls]\n' +
        'field-shadows = "inset 3 3 8 0 muted, inset -3 -3 8 0 #ffffffd9"\n' +
        '[bar]\n' +
        'shadows = "0 4 12 0 accent"\n' +
        'item-shadows = "0 2 4 0 foreground"\n'
      )

      var pop = Shadow.surfaceSpec("popups")
      verify(pop.enabled)
      compare(pop.layers.length, 3)
      compare(pop.outerLayers.length, 2)
      compare(pop.insetLayers.length, 1)
      compare([pop.left, pop.right, pop.top, pop.bottom].join(" "), "25 30 25 32")
      verify(near(pop.outerLayers[0].color.r, 1.0))
      verify(near(pop.outerLayers[0].color.a, 0xe6 / 255))
      verify(near(pop.insetLayers[0].color.a, 0.5))
      verify(surfaceBySection._hasOuterShadow)
      verify(surfaceBySection._hasInsetShadow)

      var field = Shadow.tokenSpec("controls", "field-shadows")
      verify(field.enabled)
      compare(field.outerLayers.length, 0)
      compare(field.insetLayers.length, 2)
      compare([field.left, field.right, field.top, field.bottom].join(" "), "0 0 0 0")
      verify(near(field.insetLayers[0].color.r, Commons.Color.muted.r))
      verify(!surfaceBySpec._hasOuterShadow)
      verify(surfaceBySpec._hasInsetShadow)

      var barSpec = Shadow.surfaceSpec("bar")
      verify(barSpec.enabled)
      verify(near(barSpec.color.r, Commons.Color.accent.r))
      verify(near(barSpec.color.g, Commons.Color.accent.g))

      var itemSpec = Shadow.tokenSpec("bar", "item-shadows")
      verify(itemSpec.enabled)
      verify(near(itemSpec.color.b, Commons.Color.foreground.b))
    }

    function test_controls_and_well_tokens() {
      Commons.Color.loadShell(
        '[controls]\n' +
        'radius = 12\n' +
        'field-radius = 16\n' +
        'normal-shadows = "-4 -4 10 0 #ffffffe0, 4 5 12 0 #aeb9c980"\n' +
        'selected-shadows = "inset 2 2 6 0 #aeb9c999"\n' +
        'pressed-shadows = "inset 3 3 8 0 #00000044"\n' +
        'field-shadows = "inset 3 3 8 0 #aeb9c999, inset -3 -3 8 0 #ffffffd9"\n' +
        'field-focus-shadows = "inset 2 2 6 0 accent"\n' +
        'well-background = "#cfd7e2"\n' +
        'well-border = "#ffffffaa"\n' +
        'well-border-width = 1\n' +
        'well-radius = 18\n' +
        'well-shadows = "inset 2 2 6 0 #aeb9c988"\n'
      )

      compare(Style.controlRadius, 12)
      compare(Style.fieldRadius, 16)
      compare(plainButton.radius, 12)
      verify(!plainButton.shadowSpec.enabled) // borderless idle stays flat
      compare(borderedButton.radius, 12)
      verify(borderedButton.shadowSpec.enabled)
      compare(borderedButton.shadowSpec.outerLayers.length, 2)
      verify(selectedButton.shadowSpec.enabled)
      compare(selectedButton.shadowSpec.insetLayers.length, 1)

      compare(textField.background.radius, 16)
      verify(textField.background.shadowSpec.enabled)
      compare(textField.background.shadowSpec.insetLayers.length, 2)
      compare(numberField.field.background.radius, 16)
      verify(numberField.field.background.shadowSpec.enabled)

      compare(toggleRow.radius, 12)
      verify(toggleRow.shadowSpec.enabled)

      verify(Style.well.enabled)
      compare(Style.well.radius, 18)
      verify(near(Style.well.background.a, 1.0))
      verify(near(Style.well.background.r, 0xcf / 255))
      verify(near(Commons.Color.well.border.a, 0xaa / 255))
      compare(Border.top(Style.well.borderSpec), 1)
      verify(Style.well.shadowSpec.enabled)
      compare(Style.well.shadowSpec.insetLayers.length, 1)

      // "none" well-shadows alone does not activate well.defined.
      Commons.Color.loadShell('[controls]\nwell-shadows = "none"\n')
      verify(!Commons.Color.well.defined)
      verify(!Style.well.enabled)
      verify(near(Style.well.background.a, 0.0))

      // Restore field-focus-shadows check.
      Commons.Color.loadShell('[controls]\nfield-focus-shadows = "inset 2 2 6 0 accent"\n')
      var focusField = Shadow.fieldShadow(true)
      compare(focusField.insetLayers.length, 1)
      verify(near(focusField.insetLayers[0].color.r, Commons.Color.accent.r))
    }

    function test_slider_and_switch_tokens() {
      Commons.Color.loadShell(
        '[slider]\n' +
        'track-height = 10\n' +
        'track-radius = 5\n' +
        'track-background = "#cbd3df"\n' +
        'track-border = "#ffffff88"\n' +
        'track-border-width = 1\n' +
        'track-shadows = "inset 2 2 4 0 #9aa7b899"\n' +
        'fill-color = "accent"\n' +
        'knob-size = 20\n' +
        'knob-color = "#f6f8fb"\n' +
        'knob-border = "#ffffff"\n' +
        'knob-border-width = 0\n' +
        'knob-shadows = "-2 -2 6 0 #ffffffdd, 3 4 8 0 #9aa7b899"\n' +
        '[switch]\n' +
        'track-height = 26\n' +
        'track-width = 52\n' +
        'track-radius = 13\n' +
        'track-background = "#cfd7e2"\n' +
        'on-track-background = "accent"\n' +
        'track-border = "#ffffff99"\n' +
        'track-border-width = 1\n' +
        'track-shadows = "inset 2 2 5 0 #9aa7b888"\n' +
        'knob-color = "#f7f9fc"\n' +
        'on-knob-color = "#ffffff"\n' +
        'knob-border = "#dde2e8"\n' +
        'knob-border-width = 1\n' +
        'knob-shadows = "0 2 5 0 #00000033"\n'
      )

      compare(slider.trackHeight, 10)
      compare(slider.knobSize, 20)
      verify(near(slider.fillColor.r, Commons.Color.accent.r))
      verify(near(slider.fillColor.g, Commons.Color.accent.g))
      compare(Border.top(slider._trackBorderSpec), 1)
      compare(Border.top(slider._knobBorderSpec), 0)
      verify(Shadow.tokenSpec("slider", "track-shadows").insetLayers.length === 1)
      verify(Shadow.tokenSpec("slider", "knob-shadows").outerLayers.length === 2)

      compare(swOff.trackHeight, 26)
      compare(swOff.trackWidth, 52)
      compare(swOff._trackRadius, 13)
      compare(Border.top(swOff._trackBorderSpec), 1)
      compare(Border.top(swOff._knobBorderSpec), 1)
      verify(Shadow.tokenSpec("switch", "track-shadows").insetLayers.length === 1)
      verify(Shadow.tokenSpec("switch", "knob-shadows").outerLayers.length === 1)
    }

    function test_menu_and_notifications_tokens_and_launcher_fallback() {
      Commons.Color.loadShell(
        '[launcher]\n' +
        'item-radius = 10\n' +
        'selected-shadows = "inset 2 2 5 0 #00000033"\n' +
        'search-shadows = "inset 2 2 6 0 #00000022"\n' +
        '[notifications]\n' +
        'icon-well-background = "#d4dce6"\n' +
        'icon-well-radius = 12\n' +
        'icon-well-shadows = "inset 2 2 5 0 #aeb9c988"\n'
      )

      verify(Shadow.tokenSpec("launcher", "selected-shadows").enabled)
      verify(Shadow.tokenSpec("launcher", "search-shadows").enabled)
      verify(Shadow.tokenSpec("notifications", "icon-well-shadows").enabled)
      compare(Style.tokenNumber("notifications", "icon-well-radius", 0), 12)
      verify(near(Commons.Color.tokenColor("notifications", "icon-well-background", "transparent").r, 0xd4 / 255))
    }

    function test_renders_outer_and_inset_shadows_cleanly() {
      Commons.Color.loadShell(
        '[popups]\n' +
        'shadows = "-6 -6 14 0 #ffffffcc, 6 6 14 0 #00000055, inset 3 3 8 0 #00000044, inset -3 -3 8 0 #ffffffcc"\n' +
        '[controls]\n' +
        'field-shadows = "inset 3 3 8 0 #00000055, inset -3 -3 8 0 #ffffffcc"\n'
      )
      waitForRendering(surfaceBySection)
      waitForRendering(surfaceBySpec)
      verify(surfaceBySection._hasOuterShadow)
      verify(surfaceBySection._hasInsetShadow)
      verify(surfaceBySpec._hasInsetShadow)
    }
  }
}
EOF

output=$(HOME="$fixture/home" XDG_CONFIG_HOME="$fixture/home/.config" XDG_STATE_HOME="$fixture/home/.state" \
  QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_QUICK_BACKEND=software QT_QUICK_CONTROLS_STYLE=Basic \
  "$qml_test_runner" -import "$fixture" -input "$fixture/tst_supertheme_surfaces.qml" -o -,txt 2>&1) ||
  fail "supertheme surfaces QML tests pass under software backend" "$output"
! grep -qE "ReferenceError|TypeError|Binding loop" <<<"$output" || fail "supertheme surfaces QML tests emit no runtime errors" "$output"
printf '%s\n' "$output" | sed -n '/^Totals:/p'
pass "supertheme surfaces QML tests pass cleanly"
