import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string testDir: Quickshell.env("OMARCHY_QML_TEST_DIR")
  property var service: null
  property var probe: null
  property var failures: []
  property bool finished: false
  property int stage: 0

  function fail(message) { failures.push(String(message)) }

  function processWithCommand(fragment) {
    for (var i = 0; i < service.data.length; i++) {
      var child = service.data[i]
      if (child && child.command && child.command.join(" ").indexOf(fragment) !== -1) return child
    }
    return null
  }

  function finish() {
    if (finished) return
    finished = true
    var payload = JSON.stringify({ ok: failures.length === 0, failures: failures })
    resultFile.setText(payload)
  }

  FileView {
    id: resultFile
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: sampledFile
    path: root.testDir + "/sampled"
    printErrors: false
  }

  FileView {
    id: releaseFile
    path: root.testDir + "/release"
    printErrors: false
  }

  Connections {
    target: root.service
    function onStayAwakeChanged() {
      if (root.stage > 0 && root.service.stayAwake) root.fail("stale stdout restored Stay Awake after the final IPC choice")
    }
  }

  Timer {
    interval: 10
    repeat: true
    running: !root.finished
    onTriggered: root.advance()
  }

  function advance() {
    if (stage === 0) {
      sampledFile.reload()
      if (!(sampledFile.text() || "").trim()) return
      if ((sampledFile.text() || "").trim() !== "yes") fail("delayed startup probe sampled the initial enabled marker")

      // Rapid IPC reversals must apply immediately; the old startup sample
      // must never restore the initial value once the serialized writes finish.
      service.setIdleEnabled(false)
      if (!service.stayAwake) fail("first IPC choice applies immediately")
      service.setIdleEnabled(true)
      if (service.stayAwake) fail("reversed IPC choice applies immediately")
      service.setIdleEnabled(true)
      if (service.stayAwake) fail("latest IPC choice applies immediately")
      stage = 1
      return
    }

    if (stage === 1) {
      // A running writer would mask a missing check for a superseded read.
      var writer = processWithCommand("rm -f")
      if (!writer || writer.running || service.hasPendingStayAwakePersist) return
      releaseFile.setText("release")
      stage = 2
      return
    }

    if (!probe.running) finish()
  }

  Component.onCompleted: {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/idle/Service.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) {
      fail("Service.qml loads: " + component.errorString())
      finish()
      return
    }
    service = component.createObject(root)
    if (!service) {
      fail("Service.qml instantiates")
      finish()
      return
    }
    probe = processWithCommand("if [[ -f $HOME/.local/state/omarchy/indicators/stay-awake ]]")
    if (!probe) {
      fail("Stay Awake probe Process is available")
      finish()
    }
  }
}
