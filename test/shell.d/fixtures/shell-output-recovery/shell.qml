import QtQuick
import Quickshell
import Quickshell.Io
import "services"

ShellRoot {
  id: root
  property int phase: 0
  property real connectedAt: 0
  property bool finished: false
  readonly property var realOutput: ({ name: "DP-3", width: 1920, height: 1080 })
  readonly property var fallbackOutput: ({ name: "FALLBACK", width: 1920, height: 1080 })

  ShellOutputRecovery {
    id: recovery
    omarchyPath: Quickshell.env("OMARCHY_PATH")
    enabled: true
    sessionLocked: false
    screens: []
  }

  FileView {
    id: queue
    path: Quickshell.env("OMARCHY_TEST_RECOVERY_QUEUE")
    watchChanges: true
    onFileChanged: reload()
    onLoaded: if (queue.text().length > 0 && !root.finished) {
      root.finished = true
      var elapsed = Date.now() - root.connectedAt
      result.setText(JSON.stringify({ok: root.phase === 2 && elapsed >= 9700, elapsed: elapsed}))
    }
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT") }

  Component.onCompleted: {
    recovery.screens = [root.realOutput]
    recovery.screens = [root.fallbackOutput]
  }

  Timer {
    interval: 500
    running: true
    repeat: true
    onTriggered: {
      if (root.phase === 0) {
        if (!recovery.recoveryState.pending || recovery.recoveryState.connected) {
          result.setText(JSON.stringify({ok: false, error: "output loss did not arm recovery"}))
          stop()
        } else {
          root.phase = 1
        }
      } else if (root.phase === 1) {
        root.phase = 2
        root.connectedAt = Date.now()
        recovery.screens = [root.realOutput]
        stop()
      }
    }
  }
}
