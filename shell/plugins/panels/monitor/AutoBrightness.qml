import QtQuick
import Quickshell
import Quickshell.Io

Scope {
  id: root

  property bool panelOpen: false
  property bool supported: false
  property bool enabled: false
  property bool active: false
  property bool busy: false
  readonly property bool shown: supported || enabled

  onPanelOpenChanged: refresh()

  function refresh() {
    if (!panelOpen || busy) return
    statusProc.queued = statusProc.running
    if (!statusProc.running) statusProc.running = true
  }

  function toggle() {
    if (!shown || busy) return
    busy = true
    enabled = !enabled
    toggleProc.command = ["omarchy-brightness-auto", enabled ? "on" : "off"]
    toggleProc.running = true
  }

  Connections {
    target: Quickshell
    function onScreensChanged() { root.refresh() }
  }

  Process {
    id: statusProc
    property bool queued: false
    command: ["omarchy-brightness-auto", "status"]
    onRunningChanged: if (!running && queued) Qt.callLater(root.refresh)
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        if (root.busy || statusProc.queued) return
        var status = {}
        try { status = JSON.parse(text) } catch (e) {}
        root.supported = status.supported === true
        root.enabled = status.enabled === true
        root.active = status.active === true
      }
    }
  }

  Process {
    id: toggleProc
    onRunningChanged: {
      if (running) return
      root.busy = false
      root.refresh()
    }
  }
}
