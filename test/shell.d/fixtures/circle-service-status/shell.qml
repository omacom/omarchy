import QtQuick
import Quickshell
import Quickshell.Io
import "plugins/panels/circle" as Circle

ShellRoot {
  id: root
  property bool checkedActive: false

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
      stop()
      result.setText(JSON.stringify({
        ok: root.checkedActive && !circle.anyServiceError,
        checkedActive: root.checkedActive,
        errorAfterRemoval: circle.anyServiceError
      }))
    }
  }

  Component.onCompleted: {
    circle.plugins = [{ id: "demo", service: { statusCommand: ["printf", "%s", '{"error":true}'] } }]
    circle.pollServicePlugins()
  }
}
