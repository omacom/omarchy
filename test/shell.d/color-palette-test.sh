#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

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
singleton Border 1.0 Border.qml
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
cp "$ROOT/shell/Commons/"{Color.qml,Border.qml,BorderGeometry.js,Util.qml} "$fixture/qs/Commons/"
cp "$ROOT/shell/Ui/PanelSectionHeader.qml" "$fixture/"

cat >"$fixture/tst_color_palette.qml" <<'EOF'
import QtQuick
import QtTest
import qs.Commons as Commons

TestCase {
  name: "ColorPalette"

  Component {
    id: sectionHeader
    PanelSectionHeader { fontFamily: "monospace"; fontSize: 12 }
  }

  function test_popup_section_heading_is_muted_data() {
    return [
      { tag: "rose-pine", foreground: "#575279", background: "#faf4ed" },
      { tag: "catppuccin-latte", foreground: "#4c4f69", background: "#eff1f5" },
      { tag: "white", foreground: "#000000", background: "#ffffff" },
      { tag: "nord", foreground: "#d8dee9", background: "#2e3440" },
      { tag: "tokyo-night", foreground: "#a9b1d6", background: "#1a1b26" }
    ]
  }

  function test_popup_section_heading_is_muted(data) {
    Commons.Color.loadColors('foreground = "' + data.foreground + '"\nbackground = "' + data.background + '"\n')
    var label = createTemporaryObject(sectionHeader, null)
    verify(label)
    var background = Commons.Color.popups.background
    var paintedLabel = Commons.Util.mix(background, label.color, label.color.a)
    var bg = Commons.Util.luminance(background)
    var title = Commons.Util.luminance(label.foreground)
    var heading = Commons.Util.luminance(paintedLabel)
    if (bg > title) {
      verify(heading > title)
      verify((bg + 0.05) / (heading + 0.05) >= 4.5)

      // Elsewhen tints the selected city toward the foreground even at night.
      var row = Commons.Util.mix(background, label.foreground, 0.15)
      var offset = Commons.Color.dimPopupText(label.foreground, 2.1)
      var paintedOffset = Commons.Util.mix(row, offset, offset.a)
      verify((Commons.Util.luminance(row) + 0.05) / (Commons.Util.luminance(paintedOffset) + 0.05) >= 4.5)
    } else {
      verify(heading < title && heading > bg)
    }
  }

  function test_partial_reload_resets_omitted_keys_to_defaults() {
    Commons.Color.loadColors(
      'foreground = "#112233"\n' +
      'background = "#445566"\n' +
      'accent = "#778899"\n' +
      'color1 = "#aa1122"\n' +
      'color3 = "#bbcc33"\n' +
      'muted = "#223344"\n' +
      'cyan = "#334455"\n' +
      'color5 = "#556677"\n'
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
    compare(String(Commons.Color.cyan), "#334455")
    compare(String(Commons.Color.magenta), "#556677")
    compare(Commons.Color.hues.join(" "), "#aa1122 #bbcc33 #556677 #334455")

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
    compare(String(Commons.Color.cyan), "#cacccc")
    compare(String(Commons.Color.magenta), "#cacccc")
    compare(Commons.Color.hues.length, 0)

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
