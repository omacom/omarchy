import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Ui

// Exercises OverlayWindow through open, close, and reopen in a real
// compositor so any QML binding loop (such as scaleReady <-> focusConfirmed)
// is logged and caught by overlay-window-test.sh.
ShellRoot {
  id: root

  property var failures: []
  property int phase: 0
  property int ticks: 0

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
    overlay.shown = true
    poll.start()
  }

  Timer {
    id: poll
    interval: 25
    repeat: true
    onTriggered: {
      root.ticks += 1
      if (root.phase === 0) {
        if (overlay.contentRevealed) {
          root.check(overlay.geometryReady, "first open reaches geometryReady")
          root.check(overlay.scaleReady, "first open reaches scaleReady")
          root.check(overlay.strictReady, "first open reaches strictReady")
          root.check(overlay.focusConfirmed, "first open latches focusConfirmed")
          root.check(overlay.hasRevealed, "first open latches hasRevealed")
          overlay.shown = false
          root.phase = 1
          root.ticks = 0
        } else if (root.ticks >= 120) {
          root.check(false, "first open timed out before reveal")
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
        if (overlay.contentRevealed) {
          root.check(overlay.scaleReady && overlay.strictReady && overlay.focusConfirmed,
            "reopen reaches strict readiness and latches focusConfirmed")
          root.finish()
        } else if (root.ticks >= 120) {
          root.check(false, "reopen timed out before reveal")
          root.finish()
        }
      }
    }
  }
}
