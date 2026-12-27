import QtQuick
import Quickshell

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var agent: null
  property bool loaded: false
  property bool autoRetried: false
  property bool cappedRetried: false
  property string error: ""

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    var payload = JSON.stringify({
      loaded: loaded,
      autoRetried: autoRetried,
      cappedRetried: cappedRetried,
      error: error
    })
    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  Item { id: host; width: 800; height: 600 }

  Timer {
    interval: 1
    running: true
    repeat: false
    onTriggered: {
      var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/polkit/PolkitAgent.qml", Component.PreferSynchronous)
      if (component.status !== Component.Ready) {
        root.error = "PolkitAgent failed to load: " + component.errorString()
        root.writeResult()
        return
      }
      root.agent = component.createObject(host)
      root.loaded = root.agent !== null
      automatic.start()
    }
  }

  // Hands off: the agent's own startup poll (2s) and reregister timer (1.5s)
  // must retry registration on their own, with nothing calling recreateAgent.
  Timer {
    id: automatic
    interval: 4500
    repeat: false
    onTriggered: {
      root.autoRetried = root.agent.registerAttempts >= 1
      // A competing listener that outlives the fast retries: past the cap the
      // slow watch must keep looking instead of giving up permanently.
      root.agent.recoveryWatchInterval = 300
      root.agent.registerAttempts = root.agent.maxRegisterAttempts
      root.agent.scheduleAgentRecovery()
      capped.start()
    }
  }

  Timer {
    id: capped
    interval: 1000
    repeat: false
    onTriggered: {
      root.cappedRetried = root.agent.registerAttempts > root.agent.maxRegisterAttempts
      root.agent.destroy()
      root.writeResult()
    }
  }
}
