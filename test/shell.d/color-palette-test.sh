#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "Qt6 qmltestrunner not found; skipping Color.loadColors tests"
  exit 0
fi

fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
mkdir -p "$fixture/Quickshell/Io" "$fixture/qs/Commons" "$fixture/home"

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
EOF
cat >"$fixture/Quickshell/Io/FileView.qml" <<'EOF'
import QtQuick
QtObject {
  property string path: ""
  property bool watchChanges: false
  property bool printErrors: false
  signal loaded()
  signal loadFailed()
  signal fileChanged()
  function text() { return "" }
  function reload() {}
}
EOF

cat >"$fixture/qs/Commons/qmldir" <<'EOF'
module qs.Commons
singleton Color 1.0 Color.qml
singleton Style 1.0 Style.qml
singleton Util 1.0 Util.qml
EOF
cat >"$fixture/qs/Commons/Style.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  function applyShellValues(values) {}
}
EOF
cat >"$fixture/qs/Commons/Util.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  function clampAlpha(n) { return Math.max(0, Math.min(1, n)) }
  function alpha(c, a) { return Qt.rgba(c.r, c.g, c.b, a) }
}
EOF

cp "$ROOT/shell/Commons/Color.qml" "$ROOT/shell/Commons/BorderGeometry.js" "$fixture/qs/Commons/"

cat >"$fixture/tst_color_palette.qml" <<'EOF'
import QtQuick
import QtTest
import qs.Commons as Commons

TestCase {
  name: "ColorPalette"

  function test_partial_reload_resets_omitted_keys_to_defaults() {
    Commons.Color.loadColors(
      'foreground = "#112233"\n' +
      'background = "#445566"\n' +
      'accent = "#778899"\n' +
      'color1 = "#aa1122"\n' +
      'color3 = "#bbcc33"\n' +
      'muted = "#223344"\n'
    )
    compare(String(Commons.Color.foreground), "#112233")
    compare(String(Commons.Color.background), "#445566")
    compare(String(Commons.Color.accent), "#778899")
    compare(String(Commons.Color.splashForeground), "#112233")
    compare(String(Commons.Color.splashBackground), "#445566")
    compare(String(Commons.Color.splashAccent), "#778899")
    compare(String(Commons.Color.urgent), "#aa1122")
    compare(String(Commons.Color.warning), "#bbcc33")
    compare(String(Commons.Color.muted), "#223344")

    // Splash overrides take precedence without affecting the desktop palette.
    Commons.Color.loadColors(
      'foreground = "#a9b1d6"\n' +
      'background = "#1a1b26"\n' +
      'accent = "#7aa2f7"\n' +
      'splash_foreground = "#c0caf5"\n' +
      'splash_accent = "#a8cd76"\n'
    )
    compare(String(Commons.Color.foreground), "#a9b1d6")
    compare(String(Commons.Color.background), "#1a1b26")
    compare(String(Commons.Color.accent), "#7aa2f7")
    compare(String(Commons.Color.splashForeground), "#c0caf5")
    compare(String(Commons.Color.splashBackground), "#1a1b26")
    compare(String(Commons.Color.splashAccent), "#a8cd76")

    // Longer hex values are rejected so startup cover matches omarchy-theme-set-splash.
    Commons.Color.loadColors(
      'foreground = "#a9b1d6"\n' +
      'background = "#1a1b26"\n' +
      'accent = "#7aa2f7"\n' +
      'splash_accent = "#11223344"\n' +
      'splash_foreground = "#11223344"\n' +
      'splash_background = "#11223344"\n'
    )
    compare(String(Commons.Color.splashAccent), "#7aa2f7")
    compare(String(Commons.Color.splashForeground), "#a9b1d6")
    compare(String(Commons.Color.splashBackground), "#1a1b26")

    // Reloading an empty or partial theme must not keep colors from the previous one.
    Commons.Color.loadColors('mode = "light"\n')
    compare(String(Commons.Color.foreground), "#cacccc")
    compare(String(Commons.Color.background), "#101315")
    compare(String(Commons.Color.accent), "#cacccc")
    compare(String(Commons.Color.splashForeground), "#cacccc")
    compare(String(Commons.Color.splashBackground), "#101315")
    compare(String(Commons.Color.splashAccent), "#cacccc")
    compare(String(Commons.Color.urgent), "#a55555")
    compare(String(Commons.Color.warning), "#c4a35a")
    compare(String(Commons.Color.muted), "#cacccc")

    // Explicit keys still beat Base24 aliases regardless of key order.
    Commons.Color.loadColors(
      'accent = "#123456"\n' +
      'color4 = "#654321"\n' +
      'color0 = "#010203"\n' +
      'color7 = "#fefefd"\n' +
      'color8 = "#667788"\n'
    )
    compare(String(Commons.Color.accent), "#123456")
    compare(String(Commons.Color.background), "#010203")
    compare(String(Commons.Color.foreground), "#fefefd")
    compare(String(Commons.Color.muted), "#667788")
    compare(String(Commons.Color.urgent), "#a55555")
    compare(String(Commons.Color.warning), "#c4a35a")
  }
}
EOF

output=$(HOME="$fixture/home" QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_QUICK_BACKEND=software \
  "$qml_test_runner" -import "$fixture" -input "$fixture/tst_color_palette.qml" -o -,txt 2>&1) ||
  fail "partial colors.toml reload resets omitted palette roles to defaults" "$output"
printf '%s\n' "$output" | sed -n '/^Totals:/p'
pass "partial colors.toml reload resets omitted palette roles to defaults"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const source = fs.readFileSync(path.join(root, 'shell/Commons/Color.qml'), 'utf8')
const geometry = fs.readFileSync(path.join(root, 'shell/Commons/BorderGeometry.js'), 'utf8').replace(/^\.pragma library\n/, '')
const palette = { foreground: '#eeeeee', background: '#111111', accent: '#abcdef', urgent: '#ff0000', muted: '#777777' }
const context = vm.createContext({ ...palette, shellValues: {}, Geometry: {}, themeShellValues: {}, userShellValues: {}, Style: { applyShellValues() {} } })
context.root = context
vm.runInNewContext(geometry, context.Geometry)
for (const name of ['pick', 'pickAlpha', 'firstColorToken', 'flatColor', 'composed', 'fillSpec', 'parseShell', 'mergeShell', 'loadShell', 'loadUserShell']) {
  const fn = source.match(new RegExp(`  function ${name}\\([^]*?\\n  }`))
  if (!fn) fail(`Color.qml provides ${name}`)
  vm.runInContext(fn[0], context)
}

const rgba = (r, g, b, a) => ({ r, g, b, a })
const qtColor = value => {
  if (typeof value === 'object') return value
  if (value === 'transparent') return rgba(0, 0, 0, 0)
  if (!/^#[0-9a-f]{6}$/i.test(value)) throw new Error(`invalid test color: ${value}`)
  return rgba(...[1, 3, 5].map(i => parseInt(value.slice(i, i + 2), 16) / 255), 1)
}
context.Qt = context.Geometry.Qt = { rgba, color: qtColor }
context.Util = { clampAlpha: n => Math.max(0, Math.min(1, n)), alpha: (color, alpha) => { const c = qtColor(color); return rgba(c.r, c.g, c.b, alpha) } }
const spec = toml => {
  context.shellValues = context.parseShell(toml)
  return context.fillSpec('popups.background', 'popups.background-alpha', context.background, 1)
}
let fill = spec('[popups]\nbackground = "#11223380 #445566 90deg"\nbackground-alpha = 0.5')
assert(fill.gradient.enabled && fill.gradient.colors.length === 2 && fill.gradient.angle === 90, 'parses popup gradient stops and angle')
assert(Math.abs(fill.color.a - 128 / 255 * 0.5) < 0.001, 'multiplies intrinsic and companion alpha once')
assert(spec('[popups]\nbackground = "accent foreground -45deg"').gradient.angle === -45, 'supports role colors and negative angles')
assert(spec('[popups]\nbackground = "#112233 #445566 #778899"').gradient.colors.length === 3, 'preserves three stops')
assert(spec('[popups]\nbackground = "' + Array(12).fill('#112233').join(' ') + '"').gradient.colors.length === 10, 'bounds gradients to ten stops')
assert(!spec('[popups]\nbackground = "#112233"').gradient.enabled, 'solid values use native renderer')
assert(!spec('').gradient.enabled, 'removing a gradient restores defaults')
assert(spec('[popups]\nbackground = "#112233 #445566"\nbackground-alpha = 0').gradient.colors.every(c => c.a === 0), 'zero alpha affects every stop')
assert(spec('[popups]\nbackground = "fill.alias"\n[fill]\nalias = "#112233 #445566 120deg"').gradient.angle === 120, 'resolves whole-gradient references')
assert(!spec('[popups]\nbackground = "fill.alias"\n[fill]\nalias = "popups.background"').gradient.enabled, 'cyclic references fall back without recursion')
fill = spec('[popups]\nbackground = "fill.a #445566"\n[fill]\na = "fill.b"\nb = "fill.a"')
assertDeepEqual(fill.color, qtColor(context.background), 'per-stop reference cycle falls back without recursion')
assert(fill.gradient.enabled && fill.gradient.colors.length === 2, 'per-stop cycle retains the remaining valid stop')
assertDeepEqual(spec('[popups]\nbackground = "#11223380 #445566"\nbackground-alpha = 1').color, rgba(17 / 255, 34 / 255, 51 / 255, 128 / 255), 'rendered first stop retains intrinsic alpha')
context.shellValues = context.parseShell('[popups]\nbackground = "#11223380 #445566"\nbackground-alpha = 1')
assertDeepEqual(context.composed('popups.background', 'popups.background-alpha', context.background, 1), rgba(17 / 255, 34 / 255, 51 / 255, 1), 'color-only consumers replace intrinsic alpha')
assert(!spec('[popups]\nbackground = "missing.key"').gradient.enabled, 'missing references fall back')
assert(!spec('[popups]\nbackground = "90deg"').gradient.enabled, 'angle-only value falls back')
assertDeepEqual(spec('[popups]\nbackground = "invalid"').color, qtColor(context.background), 'unknown role falls back')
assertDeepEqual(spec('[popups]\nbackground = "#broken"').color, qtColor(context.background), 'invalid hex falls back')
context.loadShell('[popups]\nbackground = "#112233 #445566 90deg"')
context.loadUserShell('[popups]\nbackground-alpha = 0.4')
const merged = context.fillSpec('popups.background', 'popups.background-alpha', context.background, 1)
assert(merged.gradient.enabled && merged.color.a === 0.4, 'partial user overrides retain theme gradient')
context.loadUserShell('[popups]\nbackground = "#ffffff"')
assert(!context.fillSpec('popups.background', 'popups.background-alpha', context.background, 1).gradient.enabled, 'user solid overrides theme gradient')
context.loadUserShell('')
assert(context.fillSpec('popups.background', 'popups.background-alpha', context.background, 1).gradient.enabled, 'removing user override restores theme gradient')
context.loadShell('')
assert(!context.fillSpec('popups.background', 'popups.background-alpha', context.background, 1).gradient.enabled, 'theme switch clears stale gradients')
JS

if command -v quickshell >/dev/null 2>&1; then
  slider_tmp="$fixture/slider-bindings"
  mkdir -p "$slider_tmp/home" "$slider_tmp/cache"
  ln -s "$ROOT/shell/Ui" "$slider_tmp/Ui"
  ln -s "$ROOT/shell/Commons" "$slider_tmp/Commons"
  cp "$ROOT/test/shell.d/fixtures/popup-gradient-bindings/shell.qml" "$slider_tmp/shell.qml"
  if ! timeout 15 env HOME="$slider_tmp/home" XDG_CONFIG_HOME="$slider_tmp/home/.config" XDG_CACHE_HOME="$slider_tmp/cache" QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software quickshell -p "$slider_tmp" --no-color >"$slider_tmp/runtime.log" 2>&1; then
    fail "popup slider binding fixture exits cleanly" "$(<"$slider_tmp/runtime.log")"
  fi
  grep -q 'RESULT pass' "$slider_tmp/runtime.log" || fail "sliders follow their actual host fill" "$(<"$slider_tmp/runtime.log")"
  pass "sliders follow their host fill rather than unrelated popup settings"
else
  skip "popup slider binding checks require Quickshell"
fi
