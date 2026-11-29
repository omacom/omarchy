import QtQuick
import Quickshell
import Quickshell.Io

// Tracks live coding agent sessions reported through `omarchy-agent-state` and
// holds a logind sleep inhibitor while any agent is working. The bar indicator
// and Agents panel read `sessions`, `workingCount`, `blockedCount`, `active`,
// and `inhibitingSleep`.
Item {
  id: root

  // Injected by omarchy-shell (the first-party service loader).
  property var shell: null

  property var sessions: []
  property int workingCount: 0
  property int blockedCount: 0
  property int doneCount: 0
  property int activeCount: 0
  property bool inhibitingSleep: false
  readonly property bool active: workingCount > 0 || blockedCount > 0 || doneCount > 0

  function applySnapshot(line) {
    var parsed
    try {
      parsed = JSON.parse(line)
    } catch (error) {
      return
    }
    if (!parsed || typeof parsed !== "object") return
    root.sessions = Array.isArray(parsed.sessions) ? parsed.sessions : []
    root.workingCount = Math.max(0, Number(parsed.workingCount) || 0)
    root.blockedCount = Math.max(0, Number(parsed.blockedCount) || 0)
    root.doneCount = Math.max(0, Number(parsed.doneCount) || 0)
    root.activeCount = Math.max(0, Number(parsed.activeCount) || (root.workingCount + root.blockedCount))
    root.inhibitingSleep = parsed.inhibitingSleep === true
  }

  function clearState() {
    root.sessions = []
    root.workingCount = 0
    root.blockedCount = 0
    root.doneCount = 0
    root.activeCount = 0
    root.inhibitingSleep = false
  }

  function focusSession(sessionId) {
    var id = String(sessionId || "")
    if (!id) return
    Quickshell.execDetached(["omarchy-agent-state", "focus", id])
  }

  Process {
    id: watcherProcess
    command: ["/usr/bin/python3", Quickshell.env("OMARCHY_PATH") + "/shell/plugins/services/agent-activity/watcher.py"]
    // The helper exits when this pipe closes, releasing any sleep inhibitor
    // if the shell goes away.
    stdinEnabled: true
    running: true

    stdout: SplitParser {
      onRead: function(line) { root.applySnapshot(line) }
    }

    onExited: function() {
      root.clearState()
      restartTimer.restart()
    }
  }

  Timer {
    id: restartTimer
    interval: 5000
    repeat: false
    onTriggered: watcherProcess.running = true
  }
}
