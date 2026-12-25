import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string callsPath: Quickshell.env("OMARCHY_QML_TEST_CALLS")

  property var failures: []
  property var service: null
  property int stage: 0
  property int ticks: 0
  property bool finished: false
  property string callsText: ""

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function finish() {
    if (finished) return
    finished = true
    pollTimer.stop()
    if (resultPath) resultFile.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  FileView {
    id: resultFile
    path: root.resultPath
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: callsFile
    path: root.callsPath
    blockLoading: true
    printErrors: false
    onLoaded: root.callsText = text()
  }

  Item { id: host }

  QtObject {
    id: mockShell
    property var shellConfig: ({ version: 1, nightlight: { temperature: 4500 } })
  }

  QtObject {
    id: mockCloneShell
    property var nightlightConfig: ({ temperature: 5500 })
  }

  Timer {
    id: pollTimer
    interval: 25
    repeat: true
    running: false
    onTriggered: root.advance()
  }

  function advance() {
    ticks++
    if (ticks > 200) {
      fail("timed out in stage " + stage + " calls=" + callsText)
      finish()
      return
    }

    if (stage === 1) {
      callsFile.reload()
      if (callsText.indexOf("4500") === -1) return
      assertTrue(service.enabled === true, "configured temperature reads back as enabled")
      service.setNightlight(false)
      stage = 2
      return
    }

    if (stage === 2) {
      callsFile.reload()
      if (callsText.indexOf("6500") === -1 || callsText.indexOf("identity") === -1) return
      finish()
    }
  }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/nightlight/Service.qml", Component.PreferSynchronous)
    assertTrue(comp.status === Component.Ready, "Service.qml loads: " + comp.errorString())
    if (comp.status !== Component.Ready) {
      finish()
      return
    }
    service = comp.createObject(host)
    assertTrue(service !== null, "Service.qml instantiates")
    assertTrue(service.nightTemperature === 4000, "night temperature defaults to 4000K without a shell")

    service.shell = mockShell
    assertTrue(service.nightTemperature === 4500, "night temperature follows shell.json")
    mockShell.shellConfig = ({ version: 1, nightlight: { temperature: 5999 } })
    assertTrue(service.nightTemperature === 5999, "night temperature follows a shell.json change")
    mockShell.shellConfig = ({ version: 1 })
    assertTrue(service.nightTemperature === 4000, "missing nightlight setting falls back to 4000K")
    mockShell.shellConfig = ({ version: 1, nightlight: { temperature: 6000 } })
    assertTrue(service.nightTemperature === 4000, "identity temperature falls back to 4000K")

    service.shell = mockCloneShell
    assertTrue(service.nightTemperature === 5500, "cloned service reads its scoped nightlight config")
    mockCloneShell.nightlightConfig = ({ temperature: 4500 })
    assertTrue(service.nightTemperature === 4500, "cloned service follows config changes")

    service.shell = mockShell
    mockShell.shellConfig = ({ version: 1, nightlight: { temperature: 4500 } })
    service.setNightlight(true)
    stage = 1
    pollTimer.start()
  }
}
