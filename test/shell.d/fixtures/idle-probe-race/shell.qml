import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string sampledPath: Quickshell.env("OMARCHY_QML_TEST_SAMPLED")
  readonly property string releasePath: Quickshell.env("OMARCHY_QML_TEST_RELEASE")
  property var service: null
  property var probe: null
  property var failures: []
  property bool finished: false
  property int stage: 0
  property bool finalChoiceApplied: false
  property bool staleChoiceObserved: false
  property string markerResult: ""

  function fail(message) { failures.push(String(message)) }

  function processWithCommand(fragment) {
    for (var i = 0; i < service.data.length; i++) {
      var child = service.data[i]
      if (child && child.command && child.command.join(" ").indexOf(fragment) !== -1) return child
    }
    return null
  }

  function findWriter() {
    for (var i = 0; i < service.data.length; i++) {
      var child = service.data[i]
      var command = child && child.command ? child.command.join(" ") : ""
      if (command.indexOf("touch ") !== -1 || command.indexOf("rm -f") !== -1) return child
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
    path: root.resultPath
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: sampledFile
    path: root.sampledPath
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
  }

  FileView {
    id: releaseFile
    path: root.releasePath
    printErrors: false
  }

  Connections {
    target: root.service
    function onStayAwakeChanged() {
      if (root.finalChoiceApplied && root.service.stayAwake) root.staleChoiceObserved = true
    }
  }

  Timer {
    interval: 10
    repeat: true
    running: true
    onTriggered: root.advance()
  }

  function advance() {
    if (stage === 0) {
      sampledFile.reload()
      if (!(sampledFile.text() || "").trim()) return
      if ((sampledFile.text() || "").trim() !== "yes") fail("delayed startup probe sampled the initial enabled marker")

      // Rapid IPC reversals must apply immediately; the old startup sample
      // must never restore the initial value while the serialized writes run.
      service.setIdleEnabled(false)
      if (!service.stayAwake) fail("first IPC choice applies immediately")
      service.setIdleEnabled(true)
      if (service.stayAwake) fail("reversed IPC choice applies immediately")
      service.setIdleEnabled(true)
      if (service.stayAwake) fail("latest IPC choice applies immediately")
      finalChoiceApplied = true

      releaseFile.setText("release\n")
      stage = 1
      return
    }

    if (stage === 1) {
      var currentWriter = findWriter()
      if (!currentWriter || currentWriter.running || probe.running || service.hasPendingStayAwakePersist || service.stayAwakeStateRefreshPending) return
      if (service.stayAwake || staleChoiceObserved) fail("stale stdout never restores Stay Awake after the final IPC choice")
      stage = 2
      markerProbe.command = ["/bin/bash", "-c", "[[ -f \"$HOME/.local/state/omarchy/indicators/stay-awake\" ]] && echo yes || echo no"]
      markerProbe.running = true
      return
    }

    if (stage === 2 && markerResult) {
      if (markerResult !== "no") fail("marker converges to the latest IPC choice")
      finish()
    }
  }

  Process {
    id: markerProbe
    stdout: SplitParser {
      onRead: function(line) { root.markerResult = String(line).trim() }
    }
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
