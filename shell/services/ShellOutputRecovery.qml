import QtQuick
import Quickshell
import Quickshell.Io
import "OutputRecovery.js" as OutputRecovery

Item {
  id: root

  required property string omarchyPath
  required property bool sessionLocked
  enabled: false
  property var screens: Quickshell.screens.map(function(screen) {
    return { name: screen.name, width: screen.width, height: screen.height }
  })
  property var recoveryState: OutputRecovery.initialState()
  property bool retryDeferred: false

  function observeOutputs() {
    recoveryState = OutputRecovery.update(recoveryState || OutputRecovery.initialState(), screens)
    if (!recoveryState.connected) retryDeferred = false
  }
  onScreensChanged: observeOutputs()
  onSessionLockedChanged: retryDeferred = false
  Component.onCompleted: observeOutputs()

  // After all outputs disappear, stale surfaces can stop mapping while IPC
  // and heartbeat timers still work. Let the returning output settle before
  // requesting recovery. Still check the compositor before restarting.
  Timer {
    interval: root.retryDeferred ? 60000 : 10000
    repeat: true
    running: root.enabled && root.recoveryState.pending && root.recoveryState.connected && !root.sessionLocked
    onTriggered: if (!recovery.running) recovery.running = true
  }

  Process {
    id: recovery
    command: [root.omarchyPath + "/bin/omarchy-shell-recover-outputs"]
    onExited: function(exitCode) {
      root.retryDeferred = exitCode !== 0 && root.recoveryState.connected && !root.sessionLocked
    }
  }
}
