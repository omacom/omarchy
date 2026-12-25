import QtQuick
import Quickshell
import Quickshell.Io
import "monitor" as Monitor

ShellRoot {
  id: root

  property string stage: "start"
  property var widget: null
  property var failures: []

  Item { id: host }
  QtObject {
    id: bar
    property color barForeground: "white"
    property color foreground: "white"
    property string fontFamily: "Sans"
    property bool vertical: false
    property int barSize: 24
    property bool foregroundAnimationEnabled: false
    property string position: "top"
  }

  function check(condition, message) {
    if (!condition) failures.push(message)
  }

  function makeWidget() {
    const component = Qt.createComponent(Qt.resolvedUrl("monitor/Panel.qml"), Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    const panel = component.createObject(host, { bar: bar })
    if (!panel) throw new Error("Could not load the display panel")
    return panel
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    printErrors: false
  }

  Component.onCompleted: Qt.callLater(function () {
    try { root.widget = root.makeWidget() }
    catch (error) {
      root.failures.push(String(error))
      result.setText(JSON.stringify({ ok: false, failures: root.failures }))
    }
  })

  Timer {
    running: root.widget !== null && root.stage === "start"
    interval: 25
    repeat: true
    onTriggered: {
      if (!root.widget.current || root.widget.current.mode !== "3840x2160@60") return
      root.stage = "revert"
      root.widget.setResolution("DP-1", "2560x1440@60")
    }
  }

  Connections {
    target: Monitor.ModeTrial
    function onAskingChanged() {
      if (!Monitor.ModeTrial.asking) return
      Qt.callLater(function () {
        if (root.stage === "revert") {
          Monitor.ModeTrial.revert()
          root.check(Monitor.ModeTrial.busy, "Restoration released the mode lock early")
          root.widget.setResolution("DP-1", "2560x1440@60")
        } else if (root.stage === "disconnect") {
          root.widget.destroy()
          root.widget = null
          Monitor.ModeTrial.countdown = 1
        } else if (root.stage === "keep") {
          Monitor.ModeTrial.keep()
        }
      })
    }

    function onBusyChanged() {
      if (Monitor.ModeTrial.busy) return
      Qt.callLater(function () {
        if (root.stage === "revert") {
          root.check(root.widget.current && root.widget.current.mode === "3840x2160@60",
            "Mode picks unlocked before the refreshed widget showed the original mode")
          root.stage = "disconnect"
          root.widget.setResolution("DP-1", "1920x1080@60")
        } else if (root.stage === "disconnect") {
          root.check(root.widget === null, "The disconnected bar still owned a widget")
          root.stage = "keep"
          Monitor.ModeTrial.start({ name: "DP-1", mode: "3840x2160@60", scale: 1.5 }, "2560x1440@60")
        } else if (root.stage === "keep") {
          root.stage = "done"
          result.setText(JSON.stringify({ ok: root.failures.length === 0, failures: root.failures }))
        }
      })
    }
  }
}
