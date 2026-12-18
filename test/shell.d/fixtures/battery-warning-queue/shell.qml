import QtQuick
import Quickshell

// Sends the 20% warning, then the 10% one while the first is still running,
// and leaves the service up so the test can see whether the queued one is sent.
ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var service: null

  Item { id: host }

  Timer {
    interval: 1
    running: true
    onTriggered: {
      var failures = []
      try {
        var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/services/battery/Service.qml", Component.PreferSynchronous)
        if (component.status !== Component.Ready) throw new Error(component.errorString())
        root.service = component.createObject(host)
        if (!root.service) throw new Error(component.errorString())
        root.service.sendLowBatteryWarning(20)
        root.service.sendLowBatteryWarning(10)
        if (root.service.pendingWarningLevel !== 10) failures.push("the 10% warning waits while the 20% one runs")
      } catch (error) {
        failures.push(String(error))
      }
      var payload = JSON.stringify({ ok: failures.length === 0, failures: failures })
      var quoted = "'" + payload.replace(/'/g, "'\\''") + "'"
      Quickshell.execDetached(["bash", "-c", "printf '%s' " + quoted + " > \"$1\"", "_", root.resultPath])
    }
  }
}
