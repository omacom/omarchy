import QtQuick
import Quickshell
import qs.Commons
import qs.Ui

// Loads the real Tray widget in a real window, opens its menu on a stub item,
// closes it, lets the popup fade out, and reports whether the tray item has
// been released once the popup has fully closed. A closed menu must not stay
// loaded. (A bare ShellRoot has no window, so PopupWindow never shows.)
ShellRoot {
  id: root

  property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var stubItem: ({ id: "stub", title: "stub", menu: null, hasMenu: true })

  PanelWindow {
    id: win
    width: 400
    height: 300
    color: "black"

    Tray {
      id: tray
      bar: null
      anchors.fill: parent
    }
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult(ok, message) {
    var payload = JSON.stringify({ ok: ok, message: String(message || "") })
    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  Timer {
    interval: 100
    running: true
    repeat: true
    property int phase: 0
    onTriggered: {
      phase++
      // Open the menu on the stub item, then close it; the popup's own
      // onVisibleChanged runs resetTrayMenu() once it has fully faded out.
      if (phase === 3) {
        tray.activeTrayItem = root.stubItem
        tray.trayMenuOpen = true
      } else if (phase === 6) {
        tray.close()
      } else if (phase === 12) {
        var released = tray.activeTrayItem === null
        var closed = tray.trayMenuOpen === false
        root.writeResult(released && closed,
          "activeTrayItem=" + (tray.activeTrayItem ? "set" : "null") + " trayMenuOpen=" + tray.trayMenuOpen)
        // Keep the fixture alive until the test has read the result; it stops
        // this process. Only stop repeating, do not quit before bash finishes
        // writing the result file.
        stop()
      }
    }
  }
}
