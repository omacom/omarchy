pragma Singleton
import QtQuick
import Quickshell

// Whether this shell has seen a real output. Hyprland shows FALLBACK while a
// monitor is unplugged or reconfigured, and overlays wait that out for a real
// one. A machine run with no monitor at all (used remotely) has only FALLBACK
// for the whole session, so overlays open there instead. shell.qml touches
// this at startup so the record starts before any overlay first asks.
Singleton {
  id: root

  property bool sawRealScreen: false

  function isUsableScreen(candidate, allowFallback) {
    return !!candidate && !!candidate.name && (candidate.name !== "FALLBACK" || allowFallback)
      && candidate.width > 0 && candidate.height > 0
  }

  function update() {
    if (sawRealScreen) return
    var screens = Quickshell.screens
    for (var i = 0; i < screens.length; i++) {
      if (isUsableScreen(screens[i], false)) {
        sawRealScreen = true
        return
      }
    }
  }

  Component.onCompleted: update()

  Connections {
    target: Quickshell
    function onScreensChanged() { root.update() }
  }
}
