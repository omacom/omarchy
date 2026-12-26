import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Loads theme values one after another and checks what the surfaces draw.
ShellRoot {
  id: root

  readonly property var menu: Commons.Color.menu
  property int step: 0

  readonly property var steps: [
    {
      toml: '[menu]\nbackground = "#11223380 #445566 25deg"\nbackground-alpha = 0.5\nselected-background = "accent foreground"',
      check: function() {
        var fill = menu.backgroundGradient
        return fill.colors.length === 2 && fill.angle === 25
          && near(Qt.color(fill.colors[0]).a, 0.25) && near(Qt.color(fill.colors[1]).a, 0.5)
          && menu.selectedBackgroundGradient.colors.length === 2
          && card.drawsShape && near(menu.background.r, 0x11 / 255) && near(menu.background.a, 0.25)
      }
    },
    { toml: '[menu]\nbackground = "#112233"', check: function() { return !menu.backgroundGradient && !card.drawsShape } },
    { toml: '[menu]\nbackground = "red blue"', check: function() { return near(menu.background.r, 1) && near(Qt.color(menu.backgroundGradient.colors[1]).b, 1) } },
    { toml: '[menu]\nbackground = "fill.shared"\n[fill]\nshared = "#112233 #445566 -45deg"', check: function() { return menu.backgroundGradient.angle === -45 } },
    { toml: '[menu]\nbackground = "' + Array(12).fill("#112233").join(" ") + '"', check: function() { return menu.backgroundGradient.colors.length === 10 } },
    { toml: '[menu]\nbackground = "#broken #445566"', check: function() { return Qt.colorEqual(menu.backgroundGradient.colors[0], Commons.Color.background) } },
    { toml: '[menu]\nbackground = "fill.loop"\n[fill]\nloop = "menu.background"', check: function() { return !menu.backgroundGradient && Qt.colorEqual(menu.background, Commons.Color.background) } },
    {
      toml: '[popups]\nbackground = "#11223380 #445566 90deg"',
      check: function() { return Commons.Color.popups.backgroundGradient.angle === 90 && near(Commons.Color.popups.background.a, 0.5) && !menu.backgroundGradient }
    },
    { toml: '', check: function() { return !menu.backgroundGradient && !Commons.Color.popups.backgroundGradient } }
  ]

  function near(a, b) { return Math.abs(a - b) < 0.01 }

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
    radius: 12
    // Round corners, whatever the compositor the test runs in is set to.
    roundingPower: 2
    color: root.menu.background
    fillGradient: root.menu.backgroundGradient
    borderSpec: Border.flat("white", 1)
  }

  Timer {
    id: timer
    interval: 50
    running: true
    repeat: true
    onTriggered: {
      if (root.step > 0) {
        var last = root.steps[root.step - 1]
        var held = false
        try { held = !!last.check() } catch (error) { held = false }
        if (!held) return root.finish({ ok: false, theme: last.toml })
      }
      if (root.step === root.steps.length) return root.finish({ ok: true })
      Commons.Color.loadUserShell(root.steps[root.step].toml)
      root.step++
    }
  }
}
