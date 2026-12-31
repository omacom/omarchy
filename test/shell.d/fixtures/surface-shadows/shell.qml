import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Loads theme values one after another and checks the shadow they produce.
ShellRoot {
  id: root

  readonly property var spec: Shadow.surfaceSpec("popups")
  property int step: 0

  readonly property var steps: [
    { toml: '', check: function() { return !spec.enabled && !card.shadowSpec.enabled && spec.left + spec.right + spec.top + spec.bottom === 0 } },
    { toml: '[popups]\nshadow-color = "red"\nshadow-blur = 40', check: function() { return !spec.enabled } },
    { toml: '[popups]\nshadow-alpha = 0.5', check: function() { return spec.enabled && card.shadowSpec.enabled && insets("25 25 19 31") && color(0, 0.5) } },
    { toml: '[popups]\nshadow-alpha = 1\nshadow-blur = 10\nshadow-spread = 2\nshadow-offset-x = -4\nshadow-offset-y = 6', check: function() { return insets("17 9 7 19") } },
    { toml: '[popups]\nshadow-alpha = 9\nshadow-blur = 9999\nshadow-spread = 9999\nshadow-offset-x = -9999\nshadow-offset-y = \"junk\"', check: function() { return spec.alpha === 1 && spec.blur === 128 && spec.spread === 64 && spec.offsetX === -128 && spec.offsetY === 6 } },
    { toml: '[popups]\nshadow-alpha = 0.5\nshadow-color = "rgba(ff000080)"', check: function() { return color(1, 0.25) } },
    { toml: '[popups]\nshadow-alpha = 0.5\nshadow-color = "menu.text"\n[menu]\ntext = "accent"', check: function() { return near(spec.color.b, Commons.Color.accent.b) } },
    { toml: '[popups]\nshadow-alpha = 0.5\nshadow-color = "not-a-color"', check: function() { return color(0, 0.5) } },
    { toml: '[popups]\nshadow-alpha = 0.5\nshadow-color = "transparent"', check: function() { return !spec.enabled } },
    { toml: '[bar]\nshadow-alpha = 1', check: function() { return !Shadow.surfaceSpec("bar").enabled } }
  ]

  function near(a, b) { return Math.abs(a - b) < 0.01 }
  function color(red, alpha) { return near(spec.color.r, red) && near(spec.color.a, alpha) }
  function insets(expected) { return [spec.left, spec.right, spec.top, spec.bottom].join(" ") === expected }

  function finish(outcome) {
    timer.stop()
    result.setText(JSON.stringify(outcome))
    Qt.callLater(Qt.quit)
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); blockWrites: true }

  BorderSurface {
    id: card
    width: 160
    height: 100
    shadowSection: "popups"
  }

  Timer {
    id: timer
    interval: 50
    running: true
    repeat: true
    onTriggered: {
      if (root.step > 0) {
        var last = root.steps[root.step - 1]
        if (!last.check()) return root.finish({ ok: false, theme: last.toml, spec: root.spec })
      }
      if (root.step === root.steps.length) return root.finish({ ok: true })
      Commons.Color.loadUserShell(root.steps[root.step].toml)
      root.step++
    }
  }
}
