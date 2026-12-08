import QtQuick
import Quickshell
import Quickshell.Io
import "plugins/panels/circle" as Circle

ShellRoot {
  id: root
  property bool checkedActive: false
  property bool triedFailedStart: false

  Circle.Service {
    id: circle
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  }

  Timer {
    interval: 25
    running: true
    repeat: true
    onTriggered: {
      if (circle.busy) return
      if (!root.checkedActive && circle.anyServiceError) {
        root.checkedActive = true
        circle.pollServicePlugins()
        circle.plugins = []
        circle.serviceStates = ({})
        circle.pollServicePlugins()
        return
      }
      if (root.checkedActive && !circle.anyServiceError && !root.triedFailedStart) {
        root.triedFailedStart = true
        circle.plugins = [{ id: "failing", service: { enableCommand: ["false"], statusCommand: ["false"] } }]
        circle.togglePluginService(circle.plugins[0])
        return
      }
      if (root.triedFailedStart && !circle.lastError) return
      stop()
      var failed = circle.serviceState("failing")
      result.setText(JSON.stringify({
        ok: root.checkedActive && !circle.anyServiceError && root.triedFailedStart && !failed.enabled && !failed.busy,
        checkedActive: root.checkedActive,
        errorAfterRemoval: circle.anyServiceError,
        enabledAfterFailedStart: failed.enabled,
        busyAfterFailedStart: failed.busy
      }))
    }
  }

  Component.onCompleted: {
    circle.plugins = [{ id: "demo", service: { statusCommand: ["printf", "%s", '{"error":true}'] } }]
    circle.pollServicePlugins()
  }
}
