import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.Ui

// Exercises OverlayWindow through open, close, and reopen in Quickshell.
ShellRoot {
  id: root

  property var failures: []
  property int phase: -1
  property int ticks: 0
  readonly property bool strictlyRevealed: overlay.contentRevealed && overlay.strictReady && overlay.focusConfirmed

  function check(condition, message) {
    if (!condition) failures.push(String(message))
  }

  function finish() {
    poll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  Region { id: emptyRegion }

  OverlayWindow {
    id: overlay
    shown: false
    shownKeyboardFocus: WlrKeyboardFocus.None
    mask: emptyRegion
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  Component.onCompleted: {
    Hyprland.refreshMonitors()
    poll.start()
  }

  Timer {
    id: poll
    interval: 25
    repeat: true
    onTriggered: {
      root.ticks += 1
      if (root.phase === -1) {
        if (Hyprland.focusedMonitor && Hyprland.focusedMonitor.scale > 0) {
          overlay.shown = true
          root.phase = 0
          root.ticks = 0
        } else if (root.ticks >= 120) {
          root.check(false, "timed out waiting for Hyprland monitor data")
          root.finish()
        } else if (root.ticks % 10 === 0) {
          // The initial monitor request can race Hyprland IPC startup.
          Hyprland.refreshMonitors()
        }
      } else if (root.phase === 0) {
        if (root.strictlyRevealed) {
          root.check(overlay.hasRevealed, "first open latches hasRevealed")
          overlay.shown = false
          root.phase = 1
          root.ticks = 0
        } else if (root.ticks >= 120) {
          root.check(false, "first open timed out before strict reveal")
          root.finish()
        }
      } else if (root.phase === 1) {
        if (!overlay.visible && !overlay.contentRevealed) {
          root.check(!overlay.focusConfirmed, "closing clears focusConfirmed")
          root.check(!overlay.hasRevealed, "closing clears hasRevealed")
          overlay.shown = true
          root.phase = 2
          root.ticks = 0
        } else if (root.ticks >= 80) {
          root.check(false, "closing timed out")
          root.finish()
        }
      } else if (root.phase === 2) {
        if (root.strictlyRevealed) {
          root.check(overlay.hasRevealed, "reopen latches hasRevealed")
          root.finish()
        } else if (root.ticks >= 120) {
          root.check(false, "reopen timed out before strict reveal")
          root.finish()
        }
      }
    }
  }
}
