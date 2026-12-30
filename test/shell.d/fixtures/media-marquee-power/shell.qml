import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")

  property var failures: []
  property bool finished: false
  property var widget: null

  function fail(message) {
    failures.push(String(message))
  }

  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " (expected " + expected + ", got " + actual + ")")
  }

  function finish() {
    if (finished) return
    finished = true
    window.visible = false
    Style.reduceMotionOverride = false
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    })
    if (resultPath) resultFile.setText(payload)
  }

  FileView {
    id: resultFile
    path: root.resultPath
    atomicWrites: true
    printErrors: false
  }

  QtObject {
    id: mockPlayer
    property bool isPlaying: true
    property bool canGoPrevious: true
    property bool canTogglePlaying: true
    property bool canGoNext: true
    property string trackTitle: "A Long Playing Track Title That Exceeds The Media Bar Clip Width"
    property string trackArtist: "The Marquee Artists"
    property string trackArtUrl: ""
  }

  QtObject {
    id: mockMediaService
    property var activePlayer: mockPlayer
    property var sourcePlayers: [mockPlayer]
    function playerKey(player) { return "mock" }
    function runAction(action, feedback, key) {}
    function selectPlayer(key) {}
  }

  QtObject {
    id: mockBatteryService
    property bool screenOn: true
    property bool lastOnBattery: false
    property string activePowerProfile: "balanced"
    property bool dischargingFlag: false
    function isDischarging() { return dischargingFlag }
  }

  QtObject {
    id: mockShell
    function firstPartyServiceFor(id) {
      if (id === "omarchy.media") return mockMediaService
      if (id === "omarchy.battery") return mockBatteryService
      return null
    }
  }

  QtObject {
    id: mockBar
    property bool vertical: false
    property string position: "top"
    property bool barHidden: false
    property bool sessionLocked: false
    property int barSize: 28
    property string omarchyPath: root.rootPath
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color barForeground: "white"
    property color background: "black"
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    property var shell: mockShell
    function run(command) {}
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function requestPopout(owner) {}
    function releasePopout(owner) {}
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
  }

  PanelWindow {
    id: window
    visible: true
    implicitWidth: 400
    implicitHeight: 40
    color: "black"

    Item {
      id: host
      anchors.fill: parent
    }
  }

  Timer {
    interval: 50
    running: true
    repeat: false
    onTriggered: {
      assertEqual(widget !== null, true, "omarchy.media BarWidget compiles and mounts")
      if (!widget) { finish(); return }

      assertEqual(widget.scrolling, true, "omarchy.media scrolls on AC in balanced with screen on")

      mockBatteryService.lastOnBattery = true
      assertEqual(widget.scrolling, false, "omarchy.media pauses scrolling on battery")
      mockBatteryService.lastOnBattery = false
      assertEqual(widget.scrolling, true, "omarchy.media resumes scrolling back on AC")

      mockBatteryService.dischargingFlag = true
      assertEqual(widget.scrolling, false, "omarchy.media pauses scrolling while battery is discharging on weak charger")
      mockBatteryService.dischargingFlag = false
      assertEqual(widget.scrolling, true, "omarchy.media resumes scrolling when discharge stops")

      mockBatteryService.activePowerProfile = "power-saver"
      assertEqual(widget.scrolling, false, "omarchy.media pauses scrolling in power-saver even on AC")
      mockBatteryService.activePowerProfile = "performance"
      assertEqual(widget.scrolling, true, "omarchy.media scrolls in performance on AC")
      mockBatteryService.activePowerProfile = "balanced"

      mockBatteryService.screenOn = false
      assertEqual(widget.scrolling, false, "omarchy.media pauses scrolling when screen is off")
      mockBatteryService.screenOn = true
      assertEqual(widget.scrolling, true, "omarchy.media resumes scrolling when screen turns back on")

      finish()
    }
  }

  Component.onCompleted: {
    Style.reduceMotionOverride = false
    var comp = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/media/BarWidget.qml", Component.PreferSynchronous)
    assertEqual(comp.status, Component.Ready, "media/BarWidget.qml compiles")
    if (comp.status === Component.Ready) {
      widget = comp.createObject(host, { bar: mockBar })
    }
  }
}
