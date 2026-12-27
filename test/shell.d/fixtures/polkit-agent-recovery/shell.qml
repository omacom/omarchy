import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Polkit

ShellRoot {
  id: root

  Component {
    id: holder
    PolkitAgent { path: "/org/omarchy/Holder" }
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT") }

  Component.onCompleted: {
    // A live plugin replacement can load before its predecessor releases the listener.
    var previous = holder.createObject(root)
    var component = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/polkit/PolkitAgent.qml", Component.PreferSynchronous)
    var agent = component.createObject(root, { registerRetryInterval: 150, recoveryWatchInterval: 300 })
    if (!agent || !previous) {
      result.setText(JSON.stringify({ ok: false, error: component.errorString() }))
      return
    }
    agent.polkitAgentChanged.connect(function() {
      if (!agent.polkitAgent || agent.registerAttempts !== 5) return
      previous.destroy()
      console.log("Releasing polkit holder")
      result.setText(JSON.stringify({ ok: true }))
    })
  }
}
