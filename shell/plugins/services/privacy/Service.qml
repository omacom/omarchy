import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import qs.Commons
import "PrivacyModel.js" as PrivacyModel

// Event-driven camera, microphone, and location privacy state service.
// Combines live in-process PipeWire capture streams with a single long-lived
// `omarchy-privacy watch --no-pipewire` process (Linux inotify + GeoClue2
// signal monitor) so an idle shell spawns zero processes.
Item {
  id: root

  property var shell: null

  property bool destroying: false
  property bool actionBusy: false
  property real watchStartedAt: 0
  property int quickExits: 0

  property var monitorSnapshot: ({
    camera: false,
    microphone: false,
    gps: false,
    cameraUsers: [],
    micUsers: [],
    gpsUsers: [],
    cameraBlocked: false,
    micBlocked: false
  })

  readonly property var nodes: Pipewire.nodes ? Pipewire.nodes.values : []
  readonly property var nodeNames: {
    var names = []
    for (var i = 0; i < nodes.length; i++) {
      if (nodes[i] && nodes[i].name) names.push(String(nodes[i].name))
    }
    return names
  }
  readonly property var captureStreams: {
    var streams = []
    for (var i = 0; i < nodes.length; i++) {
      if (nodes[i] && nodes[i].isStream && nodes[i].isSink === false) streams.push(nodes[i])
    }
    return streams
  }
  readonly property var pipewireState: PrivacyModel.pipewireCaptureState(
    captureStreams,
    nodeNames,
    function(name) { return AudioNodes.isShellLevelMeter(name) },
    function(name, allNames) { return AudioNodes.platformHides(name, allNames) }
  )
  readonly property var combined: PrivacyModel.combineState(monitorSnapshot, pipewireState)

  readonly property bool cameraActive: combined.cameraActive
  readonly property bool micActive: combined.micActive
  readonly property bool gpsActive: combined.gpsActive
  readonly property bool cameraBlocked: combined.cameraBlocked
  readonly property bool micBlocked: combined.micBlocked
  readonly property var cameraUsers: combined.cameraUsers
  readonly property var micUsers: combined.micUsers
  readonly property var gpsUsers: combined.gpsUsers

  property string _refreshBuf: ""
  property string _actionBuf: ""

  function applySnapshotLine(raw) {
    var parsed = PrivacyModel.parseSnapshot(raw)
    if (!parsed) return false
    root.monitorSnapshot = parsed
    return true
  }

  function refresh() {
    if (refreshProc.running) return
    root._refreshBuf = ""
    refreshProc.running = true
  }

  function setSensorBlocked(sensor, blocked) {
    if (actionProc.running) return false
    if (sensor !== "camera" && sensor !== "microphone") return false
    root._actionBuf = ""
    root.actionBusy = true
    actionProc.command = ["omarchy-privacy", blocked ? "block" : "allow", sensor, "--json", "--no-pipewire", "--no-notify"]
    actionProc.running = true
    return true
  }

  function setCameraBlocked(blocked) { return root.setSensorBlocked("camera", !!blocked) }
  function setMicBlocked(blocked) { return root.setSensorBlocked("microphone", !!blocked) }
  function toggleCameraBlock() { return root.setSensorBlocked("camera", !root.cameraBlocked) }
  function toggleMicBlock() { return root.setSensorBlocked("microphone", !root.micBlocked) }

  PwObjectTracker { objects: root.captureStreams }

  ShellIpc {
    target: "omarchy.privacy"

    function refresh(): void { root.refresh() }
    function toggleCameraBlock(): void { root.toggleCameraBlock() }
    function toggleMicBlock(): void { root.toggleMicBlock() }
  }

  Process {
    id: watchProc
    command: ["setpriv", "--pdeathsig", "TERM", "omarchy-privacy", "watch", "--no-pipewire"]
    onStarted: {
      root.watchStartedAt = Date.now()
    }
    stdout: SplitParser {
      onRead: function(line) { root.applySnapshotLine(line) }
    }
    onExited: function(exitCode) {
      if (root.destroying || exitCode === 127) return
      var ranMs = Date.now() - root.watchStartedAt
      root.quickExits = ranMs < 2000 ? root.quickExits + 1 : 0
      // Never spin in an idle loop if the environment cannot run the watcher.
      if (root.quickExits >= 3) return
      reconnectTimer.interval = Math.min(60000, 2000 * Math.pow(2, Math.max(0, root.quickExits - 1)))
      reconnectTimer.restart()
    }
  }

  Timer {
    id: reconnectTimer
    repeat: false
    onTriggered: {
      if (!root.destroying && !watchProc.running) watchProc.running = true
    }
  }

  Process {
    id: refreshProc
    command: ["omarchy-privacy", "status", "--json", "--no-pipewire"]
    stdout: SplitParser {
      onRead: function(line) { root._refreshBuf += String(line || "") }
    }
    onExited: function(exitCode) {
      if (exitCode === 0) root.applySnapshotLine(root._refreshBuf)
    }
  }

  Process {
    id: actionProc
    stdout: SplitParser {
      onRead: function(line) { root._actionBuf += String(line || "") }
    }
    onExited: function(exitCode) {
      root.actionBusy = false
      if (exitCode !== 0 || !root.applySnapshotLine(root._actionBuf)) {
        root.refresh()
      }
    }
  }

  Component.onCompleted: {
    watchProc.running = true
  }

  Component.onDestruction: {
    root.destroying = true
    reconnectTimer.stop()
    watchProc.running = false
    refreshProc.running = false
    actionProc.running = false
  }
}
