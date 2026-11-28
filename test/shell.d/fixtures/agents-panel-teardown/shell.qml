import QtQuick
import Quickshell

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    })

    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  // Case 1: closed panel tears down right after load (onPickingChanged -> resetKeys).
  Loader {
    id: closedLoader
    active: false
    source: "file://" + root.rootPath + "/shell/plugins/agents/Panel.qml"
    onLoaded: {
      closedLoader.active = false
      openLoader.active = true
    }
    onStatusChanged: if (status === Loader.Error) {
      root.failures.push("closedLoader failed to load Panel.qml")
      root.writeResult()
    }
  }

  // Case 2: open panel calls resetKeys() and tears down before the next tick.
  Loader {
    id: openLoader
    active: false
    source: "file://" + root.rootPath + "/shell/plugins/agents/Panel.qml"
    onLoaded: {
      item.open()
      item.addStage = "pick"
      openLoader.active = false
      settleTimer.start()
    }
    onStatusChanged: if (status === Loader.Error) {
      root.failures.push("openLoader failed to load Panel.qml")
      root.writeResult()
    }
  }

  Timer {
    id: settleTimer
    interval: 50
    repeat: false
    onTriggered: root.writeResult()
  }

  Timer {
    interval: 1
    running: true
    repeat: false
    onTriggered: closedLoader.active = true
  }
}
