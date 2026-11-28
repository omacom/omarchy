import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
  id: root

  property var preview: null
  property var first: null
  property var second: null
  property var failures: []
  property int stage: 0

  function check(condition, message) {
    if (!condition) failures.push(message)
  }

  function create(file, properties) {
    var component = Qt.createComponent(Quickshell.env("OMARCHY_PATH") + "/shell/plugins/panels/camera/" + file)
    var item = component.createObject(root, properties || {})
    if (!item) failures.push(component.errorString())
    return item
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  }

  QtObject {
    id: hostShell
    function serviceFor(id) { return id === "omarchy.camera" ? root.preview : null }
  }

  QtObject {
    id: bar
    property var shell: hostShell
    property bool vertical: false
    property int barSize: 26
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color background: "black"
    property var activePopout: null
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function releasePopout(owner) {}
  }

  Timer {
    interval: 150
    repeat: true
    running: true
    onTriggered: {
      if (root.stage === 0) {
        root.preview = root.create("Service.qml")
        root.first = root.create("Panel.qml", { bar: bar })
        root.second = root.create("Panel.qml", { bar: bar })
        if (!root.preview || !root.first || !root.second) {
          result.setText(JSON.stringify({ ok: false, failures: root.failures }))
          stop()
          return
        }
        root.check(!root.first.opened && !root.second.opened, "both buttons start idle")
        root.preview.open("/dev/video42")
        root.preview.open("/dev/video42")
      } else if (root.stage === 1) {
        root.check(root.first.opened && root.second.opened, "both buttons see the same running preview")
        root.second.toggle()
      } else if (root.stage === 2) {
        root.check(!root.preview.running && !root.first.opened && !root.second.opened, "the other button closes the shared preview")
        root.preview.open("/dev/video42")
      } else if (root.stage === 3) {
        root.first.destroy()
      } else if (root.stage === 4) {
        root.check(root.preview.running && root.second.opened, "removing one monitor leaves the shared preview controllable")
        root.second.close()
      } else {
        root.check(!root.preview.running && !root.second.opened, "the remaining button releases the preview")
        result.setText(JSON.stringify({ ok: root.failures.length === 0, failures: root.failures }))
        stop()
      }
      root.stage++
    }
  }
}
