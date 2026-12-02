import QtQuick
import Quickshell.Hyprland
import Quickshell.Io

Item {
  id: root

  property var floatingScreens: []
  property bool pending: false

  function isFloating(screenName) {
    return floatingScreens.indexOf(screenName) >= 0
  }

  function refresh() {
    pending = true
    coalesce.restart()
  }

  Component.onCompleted: refresh()

  // Hyprland can report both versions of an event and several events for a
  // monitor move. One snapshot covers every output and its special workspace.
  Timer {
    id: coalesce
    interval: 16
    onTriggered: {
      if (probe.running) return
      root.pending = false
      probe.running = true
    }
  }

  Process {
    id: probe
    command: ["hyprctl", "repl", "'floating:' .. table.concat(require('default.hypr.workspace-modes').floating_monitors(), '\\n')"]
    stdout: StdioCollector {
      onStreamFinished: {
        if (root.pending) return
        var reply = String(text).trim()
        root.floatingScreens = reply.indexOf("floating:") === 0 && reply.length > 9 ? reply.slice(9).split("\n") : []
      }
    }
    onExited: if (root.pending) coalesce.restart()
  }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      switch (event.name) {
      case "custom":
        if (event.data === "omarchy-workspace-mode") root.refresh()
        break
      case "workspacev2":
      case "activespecialv2":
      case "activespecial":
      case "focusedmonv2":
      case "monitoraddedv2":
      case "monitorremoved":
      case "moveworkspacev2":
      case "configreloaded":
        root.refresh()
        break
      }
    }
  }
}
