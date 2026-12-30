import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import "Commons" as Commons
import "plugins/panels/audio/Model.js" as Model

ShellRoot {
  id: root

  property bool opened: true
  property string phase: "wait-mic"
  property bool sawIdleWithoutMeter: false
  property bool sawActiveCapture: false
  property bool sawInactiveWithOwnMeter: false
  property bool finished: false

  readonly property var nodes: Pipewire.nodes ? Pipewire.nodes.values : []
  readonly property var links: Pipewire.links ? Pipewire.links.values : []
  readonly property var inputPeakNode: nodes.find(n => n && n.name === "test_mic") || null
  readonly property var inputCaptureLinks: root.opened && !!inputPeakNode
    ? Model.inputCaptureLinks(
        inputPeakNode,
        links,
        function(node) { return Commons.AudioNodes.isShellLevelMeter(node.name) }
      )
    : []
  readonly property bool inputBeingCaptured: Model.hasActiveLink(inputCaptureLinks, PwLinkState.Active)
  readonly property bool inputLevelShown: !!inputPeakNode && inputBeingCaptured

  PwObjectTracker { objects: root.inputPeakNode ? [root.inputPeakNode] : [] }
  PwObjectTracker { objects: root.inputCaptureLinks }

  PwNodePeakMonitor {
    id: inputPeakMonitor
    node: root.opened && root.inputLevelShown ? root.inputPeakNode : null
    enabled: root.opened && root.inputLevelShown
  }

  function hasPeakMonitorNode() {
    for (var i = 0; i < nodes.length; i++) {
      if (nodes[i] && nodes[i].name === "quickshell") return true
    }
    return false
  }

  function advance() {
    if (finished || !inputPeakNode) return
    if (phase === "wait-mic") {
      phase = "idle"
      idleSettle.restart()
      return
    }
    if (phase === "recording" && inputBeingCaptured && inputPeakMonitor.enabled) {
      sawActiveCapture = true
      phase = "stop-recording"
      stepProc.command = ["bash", "-c",
        "pw-link test_mic:monitor_MONO quickshell-peak-monitor:input_MONO && pw-link -d test_mic:monitor_MONO fake_app:input_MONO"]
      stepProc.running = true
      return
    }
    if (phase === "stop-recording" && !inputBeingCaptured && !inputPeakMonitor.enabled) {
      sawInactiveWithOwnMeter = true
      finished = true
      result.setText(JSON.stringify({
        ok: sawIdleWithoutMeter && sawActiveCapture && sawInactiveWithOwnMeter,
        sawIdleWithoutMeter: sawIdleWithoutMeter,
        sawActiveCapture: sawActiveCapture,
        sawInactiveWithOwnMeter: sawInactiveWithOwnMeter
      }))
    }
  }

  onInputPeakNodeChanged: advance()
  onInputBeingCapturedChanged: advance()
  Connections {
    target: inputPeakMonitor
    function onEnabledChanged() { root.advance() }
  }

  // Wait briefly while the panel is open and idle so any erroneous peak monitor
  // stream would have time to appear before we start the real recording link.
  Timer {
    id: idleSettle
    interval: 400
    repeat: false
    onTriggered: {
      if (root.phase !== "idle" || root.finished) return
      if (root.inputBeingCaptured || inputPeakMonitor.enabled || root.hasPeakMonitorNode()) {
        root.finished = true
        result.setText(JSON.stringify({
          ok: false,
          reason: "idle microphone enabled meter",
          inputBeingCaptured: root.inputBeingCaptured,
          monitorEnabled: inputPeakMonitor.enabled,
          hasPeakMonitorNode: root.hasPeakMonitorNode()
        }))
        return
      }
      root.sawIdleWithoutMeter = true
      root.phase = "recording"
      stepProc.command = ["pw-link", "test_mic:monitor_MONO", "fake_app:input_MONO"]
      stepProc.running = true
    }
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    printErrors: false
  }

  Process { id: stepProc }
}
