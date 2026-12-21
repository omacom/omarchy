import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pipewire
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../../Commons/AudioNodesModel.js" as AudioNodesModel
import "../panels/audio/Model.js" as AudioModel
import "ScreenrecordModel.js" as Model

Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null

  property bool opened: false
  property bool isRecording: false
  property bool hasGpuRecorder: true

  // Independent capture settings: target mode is exclusive; Desktop, Mic, and
  // Camera toggle freely without collapsing combinations into a preset list.
  // Respect an existing OMARCHY_SCREENRECORD_USE_PORTAL=true default on first
  // launch before any user prefs are saved.
  property string targetMode: Quickshell.env("OMARCHY_SCREENRECORD_USE_PORTAL") === "true" ? "portal" : "region"
  property bool desktopAudio: true
  property bool micAudio: false
  property string selectedMicName: ""        // empty follows Pipewire.defaultAudioSource
  property bool cameraEnabled: false         // resets off on open for privacy
  property string cameraSize: "medium"       // "small" | "medium" | "large"
  property string cameraDevice: ""
  property var webcams: []                   // [{ device, label }]
  property var sourceAvailability: ({})

  // Countdown (3-2-1) for Screen + (Mic or Camera)
  property int countdownValue: 0
  property var pendingLaunchCommand: null

  // Live PipeWire mic level (0..1), active only while overlay is open & Mic armed
  property real micLevel: 0

  readonly property string stateHome: Quickshell.env("XDG_STATE_HOME") || (Quickshell.env("HOME") + "/.local/state")
  readonly property string statePath: stateHome + "/omarchy/screenrecord.json"

  readonly property var allPwNodes: Pipewire.nodes ? Pipewire.nodes.values : []
  readonly property var allNodeNames: {
    var names = []
    for (var i = 0; i < allPwNodes.length; i++) {
      if (allPwNodes[i] && allPwNodes[i].name) names.push(String(allPwNodes[i].name))
    }
    return names
  }
  readonly property var defaultSource: Pipewire.defaultAudioSource
  readonly property var candidateMicNodes: {
    var list = []
    for (var i = 0; i < allPwNodes.length; i++) {
      var n = allPwNodes[i]
      if (!n || n.isSink || n.isStream) continue
      if (!AudioModel.isAudioSource(n) && !AudioModel.isUntypedSource(n, root.sourceAvailability)) continue
      var nm = String(n.name || "")
      if (!nm || nm.indexOf(".monitor") !== -1) continue
      if (AudioNodes.isShellLevelMeter(nm) || AudioNodes.platformHides(nm, allNodeNames)) continue
      list.push(n)
    }
    return list
  }
  readonly property var micNodes: {
    var current = defaultSource && candidateMicNodes.indexOf(defaultSource) >= 0 ? defaultSource : null
    return AudioModel.availableDevices(candidateMicNodes, root.sourceAvailability, current)
  }
  readonly property var micNodeNames: {
    var names = []
    for (var i = 0; i < micNodes.length; i++) {
      if (micNodes[i] && micNodes[i].name) names.push(String(micNodes[i].name))
    }
    return names
  }
  readonly property string defaultSourceName: defaultSource && defaultSource.name ? String(defaultSource.name) : ""
  readonly property string activeMicName: Model.resolveSelectedMicName(root.selectedMicName, micNodeNames, defaultSourceName)
  readonly property var activeMicNode: {
    for (var i = 0; i < micNodes.length; i++) {
      if (micNodes[i] && String(micNodes[i].name || "") === activeMicName) return micNodes[i]
    }
    if (defaultSource && (!activeMicName || String(defaultSource.name || "") === activeMicName)) return defaultSource
    return micNodes.length > 0 ? micNodes[0] : null
  }
  // Project to primitives so Repeaters never hold raw PwNode QObjects that
  // PipeWire can destroy mid-update.
  readonly property var micRows: {
    var rows = []
    for (var i = 0; i < micNodes.length; i++) {
      var n = micNodes[i]
      var row = AudioModel.nodeRow(n)
      if (!row || !row.name) continue
      rows.push({
        nodeId: row.id,
        nodeName: row.name,
        label: friendlySourceLabel(n),
        isCurrent: row.name === activeMicName
      })
    }
    return rows
  }
  readonly property bool hasMicSource: !!activeMicNode
  readonly property bool activeMicIsDefault: !!activeMicNode && !!defaultSource && String(activeMicNode.name || "") === defaultSourceName
  readonly property bool selectedUntypedNonDefault: !!activeMicNode && !activeMicNode.audio && !activeMicIsDefault
  readonly property int selectedUntypedNodeId: selectedUntypedNonDefault && activeMicNode.id !== undefined ? activeMicNode.id : -1
  property bool selectedUntypedKnown: false
  property bool selectedUntypedMuted: false
  property int selectedUntypedGeneration: 0
  property int selectedUntypedReadGen: -1
  property bool selectedUntypedReadAgain: false
  property var pendingUntypedMute: null
  readonly property bool micMuted: {
    if (!activeMicNode) return false
    if (activeMicNode.audio) return !!activeMicNode.audio.muted
    if (activeMicIsDefault && UntypedInput.active) return UntypedInput.known && UntypedInput.muted
    if (selectedUntypedNonDefault) return selectedUntypedKnown && selectedUntypedMuted
    return false
  }
  readonly property bool canMonitorMicPeak: !!(activeMicNode && activeMicNode.audio)
  readonly property string micName: activeMicNode ? friendlySourceLabel(activeMicNode) : I18n.t("screenrecord.micNone")
  readonly property bool hasWebcams: webcams.length > 0
  readonly property string selectedCameraLabel: currentCameraLabel()
  readonly property bool showDetailsBar: !root.isRecording && root.countdownValue === 0 && (root.micAudio || root.cameraEnabled)

  // Theme tokens only — urgent fill pairs with whichever of surfaceBg or
  // surfaceFg yields stronger WCAG contrast, so the Record action stays legible
  // across dark, monochrome, and light stock themes.
  readonly property color surfaceBg: Commons.Color.menu.background
  readonly property color surfaceFg: Commons.Color.menu.text
  readonly property color opaqueSurfaceBg: Util.alpha(surfaceBg, 1.0)
  readonly property color surfaceBorder: Commons.Color.menu.border
  readonly property var surfaceBorderSpec: Border.surfaceSpec("menu", "border", surfaceBorder, Math.max(1, Style.space(2)))
  readonly property color urgentColor: Commons.Color.urgent
  readonly property color warningColor: Commons.Color.warning
  readonly property color recordFill: Commons.Color.urgent
  readonly property color recordFillHover: Util.luminance(recordFill) > 0.35
    ? Qt.darker(recordFill, 1.12)
    : Qt.lighter(recordFill, 1.15)
  readonly property color recordFillPressed: Util.luminance(recordFill) > 0.35
    ? Qt.darker(recordFill, 1.24)
    : Qt.darker(recordFill, 1.15)
  readonly property color recordOnFill: Util.alpha(
    Model.pickContrastIndex(Util.luminance(recordFill), Util.luminance(surfaceBg), Util.luminance(surfaceFg)) === 0
      ? surfaceBg
      : surfaceFg,
    1.0
  )
  readonly property int cornerRad: Style.cornerRadius
  readonly property int innerRad: Math.max(0, Style.cornerRadius - Style.space(2))
  readonly property string uiFont: Style.font.menuFamily

  function friendlySourceLabel(node) {
    if (!node) return I18n.t("screenrecord.micNone")
    var label = Model.compactMicLabel(AudioModel.nodeLabel(node, Commons.I18n.t))
    return label || I18n.t("audio.unknownDevice")
  }

  function selectMicByName(nodeName) {
    var name = String(nodeName || "")
    if (!name) return
    root.selectedMicName = name
    root.micLevel = 0
    savePrefs()
  }

  function cycleMicSource() {
    var names = root.micNodeNames
    if (!names || names.length <= 1) return
    var idx = names.indexOf(root.activeMicName)
    selectMicByName(names[(idx + 1) % names.length])
  }

  function currentCameraLabel() {
    if (webcams.length === 0) return I18n.t("screenrecord.cameraNone")
    for (var i = 0; i < webcams.length; i++) {
      if (webcams[i].device === cameraDevice) return webcams[i].label
    }
    return webcams[0].label
  }

  function applyWebcams(stdoutText) {
    var list = Model.parseWebcams(stdoutText)
    root.webcams = list
    if (list.length === 0) {
      root.cameraEnabled = false
      root.cameraDevice = ""
    } else {
      var found = false
      for (var j = 0; j < list.length; j++) {
        if (list[j].device === root.cameraDevice) { found = true; break }
      }
      if (!found) root.cameraDevice = list[0].device
    }
  }

  function loadPrefs(raw) {
    var prefs = Model.parsePrefs(raw)
    if (prefs.targetMode !== undefined) {
      root.targetMode = (prefs.targetMode === "portal" && !root.hasGpuRecorder) ? "region" : prefs.targetMode
    }
    if (prefs.desktopAudio !== undefined) root.desktopAudio = prefs.desktopAudio
    if (prefs.micAudio !== undefined) root.micAudio = prefs.micAudio
    if (prefs.selectedMicName !== undefined) root.selectedMicName = prefs.selectedMicName
    if (prefs.cameraSize !== undefined) root.cameraSize = prefs.cameraSize
    if (prefs.cameraDevice !== undefined) root.cameraDevice = prefs.cameraDevice
  }

  function savePrefs() {
    prefsFile.setText(Model.serializePrefs({
      targetMode: root.targetMode,
      desktopAudio: root.desktopAudio,
      micAudio: root.micAudio,
      selectedMicName: root.selectedMicName,
      cameraSize: root.cameraSize,
      cameraDevice: root.cameraDevice
    }))
  }

  function setTargetMode(mode) {
    if (mode === "portal" && !root.hasGpuRecorder) return
    root.targetMode = mode
    savePrefs()
  }

  function toggleDesktop() {
    root.desktopAudio = !root.desktopAudio
    savePrefs()
  }

  function toggleMic() {
    root.micAudio = !root.micAudio
    if (!root.micAudio) root.micLevel = 0
    savePrefs()
  }

  function toggleCamera() {
    if (!root.hasWebcams) return
    root.cameraEnabled = !root.cameraEnabled
  }

  function cycleCameraDevice() {
    if (root.webcams.length <= 1) return
    var idx = 0
    for (var i = 0; i < root.webcams.length; i++) {
      if (root.webcams[i].device === root.cameraDevice) { idx = i; break }
    }
    root.cameraDevice = root.webcams[(idx + 1) % root.webcams.length].device
    savePrefs()
  }

  function setCameraSize(size) {
    root.cameraSize = size
    savePrefs()
  }

  function stepCameraSize(delta) {
    var order = ["small", "medium", "large"]
    var idx = order.indexOf(root.cameraSize)
    if (idx < 0) idx = 1
    var next = Math.max(0, Math.min(order.length - 1, idx + delta))
    setCameraSize(order[next])
  }

  function unmuteMic() {
    if (!root.activeMicNode) return
    if (root.activeMicNode.audio && root.activeMicNode.audio.muted) {
      root.activeMicNode.audio.muted = false
    } else if (root.activeMicIsDefault && UntypedInput.active && UntypedInput.known && UntypedInput.muted) {
      UntypedInput.setMuted(false)
    } else if (root.selectedUntypedNodeId >= 0 && root.selectedUntypedKnown && root.selectedUntypedMuted) {
      root.selectedUntypedGeneration += 1
      root.selectedUntypedMuted = false
      root.pendingUntypedMute = [String(root.selectedUntypedNodeId), "0"]
      flushUntypedMute()
    }
  }

  function resetSelectedUntypedMute() {
    root.selectedUntypedGeneration += 1
    root.selectedUntypedKnown = false
    root.selectedUntypedMuted = false
    root.selectedUntypedReadAgain = false
    root.pendingUntypedMute = null
    refreshSelectedUntypedMute()
  }

  function refreshSelectedUntypedMute() {
    if (!root.opened || root.selectedUntypedNodeId < 0) return
    if (untypedMuteReader.running || untypedMuteWriter.running) {
      root.selectedUntypedReadAgain = true
      return
    }
    root.selectedUntypedReadAgain = false
    root.selectedUntypedReadGen = root.selectedUntypedGeneration
    untypedMuteReader.command = ["wpctl", "get-volume", String(root.selectedUntypedNodeId)]
    untypedMuteReader.running = true
  }

  function flushUntypedMute() {
    if (untypedMuteReader.running || untypedMuteWriter.running) return true
    if (root.pendingUntypedMute === null) return false
    var args = ["wpctl", "set-mute"].concat(root.pendingUntypedMute)
    root.pendingUntypedMute = null
    untypedMuteWriter.command = args
    untypedMuteWriter.running = true
    return true
  }

  function settleUntypedMute() {
    if (flushUntypedMute()) return
    if (root.opened && (root.selectedUntypedReadAgain || root.selectedUntypedReadGen !== root.selectedUntypedGeneration)) {
      root.selectedUntypedReadAgain = false
      refreshSelectedUntypedMute()
    }
  }

  function buildCommand() {
    return Model.buildRecorderCommand({
      targetMode: root.targetMode,
      desktopAudio: root.desktopAudio,
      micAudio: root.micAudio,
      micDevice: root.activeMicName,
      cameraEnabled: root.cameraEnabled,
      hasWebcams: root.hasWebcams,
      cameraDevice: root.cameraDevice,
      cameraSize: root.cameraSize
    })
  }

  function dismissAndLaunch(command) {
    var argv = command || buildCommand()
    root.dismiss()
    Qt.callLater(function() { Util.execArgv(argv) })
  }

  function startOrStop(skipCountdown) {
    if (!root.opened) return
    if (root.isRecording) {
      root.dismiss()
      Util.execArgv(["omarchy-capture-screenrecording", "--stop-recording"])
      return
    }

    savePrefs()
    // Snapshot the command while the strip is still open and PipeWire nodes are
    // tracked so neither dismissal nor a mid-countdown unplug silently swaps mics.
    var cmd = buildCommand()

    // 3-2-1 countdown when human is on Mic or Camera for instant Screen capture.
    // Dismiss the overlay before launching the recorder so the countdown card
    // and scrim are never captured in the video.
    if (Model.needsCountdown(root.targetMode, root.micAudio, root.cameraEnabled, skipCountdown)) {
      root.pendingLaunchCommand = cmd
      root.countdownValue = 3
      countdownTimer.restart()
      return
    }

    dismissAndLaunch(cmd)
  }

  function skipActiveCountdown() {
    if (!root.opened || root.countdownValue <= 0) return
    countdownTimer.stop()
    var cmd = root.pendingLaunchCommand || buildCommand()
    root.countdownValue = 0
    root.pendingLaunchCommand = null
    dismissAndLaunch(cmd)
  }

  function cancelCountdown() {
    countdownTimer.stop()
    root.countdownValue = 0
    root.pendingLaunchCommand = null
    root.dismiss()
  }

  function open(payloadJson) {
    countdownTimer.stop()
    prefsFile.reload()
    // Privacy default: Camera never restores armed uninvited; Desktop + Mic are sticky.
    root.cameraEnabled = false
    root.countdownValue = 0
    root.pendingLaunchCommand = null
    root.micLevel = 0
    root.opened = true

    statusProc.running = false
    statusProc.running = true
    webcamProc.running = false
    webcamProc.running = true
    gsrCheckProc.running = false
    gsrCheckProc.running = true
    sourceAvailabilityProc.running = false
    sourceAvailabilityProc.running = true
    root.resetSelectedUntypedMute()

    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function close() {
    countdownTimer.stop()
    root.countdownValue = 0
    root.pendingLaunchCommand = null
    root.isRecording = false
    root.micLevel = 0
    root.opened = false
  }

  function dismiss() {
    close()
    if (root.shell && typeof root.shell.hide === "function") {
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.screenrecord")
    }
  }

  function toggle() {
    if (root.countdownValue > 0) root.cancelCountdown()
    else if (root.opened) root.dismiss()
    else root.open("{}")
  }

  // Smooth peak envelope matching Omarchy's ScreenRecording.qml (-45 to -15 dBFS)
  function followMicPeak(peak) {
    var level = peak > 0 ? Math.max(0, Math.min(1, (60 * Math.log(peak) / Math.LN10 + 45) / 30)) : 0
    root.micLevel = level > root.micLevel ? level : root.micLevel + (level - root.micLevel) * 0.22
  }

  onActiveMicNameChanged: root.micLevel = 0
  onSelectedUntypedNodeIdChanged: root.resetSelectedUntypedMute()

  FileView {
    id: prefsFile
    path: root.statePath
    watchChanges: false
    printErrors: false
    onLoaded: root.loadPrefs(text())
  }

  Process {
    id: statusProc
    command: ["omarchy-capture-screenrecording", "--status"]
    onExited: function(code) {
      root.isRecording = (code === 0)
    }
  }

  Process {
    id: webcamProc
    command: ["omarchy-capture-webcam-list"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.applyWebcams(text)
    }
  }

  Process {
    id: gsrCheckProc
    command: ["omarchy-cmd-present", "gpu-screen-recorder"]
    onExited: function(code) {
      root.hasGpuRecorder = (code === 0)
      if (!root.hasGpuRecorder && root.targetMode === "portal") {
        root.targetMode = "region"
      }
    }
  }

  Process {
    id: sourceAvailabilityProc
    command: ["omarchy-audio-sink-availability", "sources"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.sourceAvailability = AudioModel.parseSinkAvailability(text)
    }
  }

  Process {
    id: untypedMuteReader
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var level = AudioNodesModel.parseWpctlVolume(text)
        if (!level || root.selectedUntypedNodeId < 0 || root.selectedUntypedReadGen !== root.selectedUntypedGeneration) return
        if (root.pendingUntypedMute !== null || untypedMuteWriter.running) return
        root.selectedUntypedMuted = level.muted
        root.selectedUntypedKnown = true
      }
    }
    onExited: Qt.callLater(root.settleUntypedMute)
  }

  Process {
    id: untypedMuteWriter
    onExited: {
      root.selectedUntypedReadAgain = true
      Qt.callLater(root.settleUntypedMute)
    }
  }

  Connections {
    target: PulseAudio
    enabled: root.opened && root.selectedUntypedNodeId >= 0
    function onSourceChanged() { root.refreshSelectedUntypedMute() }
    function onConnected() { root.refreshSelectedUntypedMute() }
  }

  PwObjectTracker {
    objects: {
      if (!root.opened) return []
      var tracked = []
      for (var i = 0; i < root.micNodes.length; i++) tracked.push(root.micNodes[i])
      if (root.activeMicNode && tracked.indexOf(root.activeMicNode) === -1) tracked.push(root.activeMicNode)
      if (root.defaultSource && tracked.indexOf(root.defaultSource) === -1) tracked.push(root.defaultSource)
      return tracked
    }
  }

  PwNodePeakMonitor {
    id: micPeakMonitor
    node: root.canMonitorMicPeak ? root.activeMicNode : null
    enabled: root.opened && root.micAudio && !root.micMuted && root.canMonitorMicPeak
    onPeakChanged: root.followMicPeak(peak)
  }

  Timer {
    id: countdownTimer
    interval: 850
    repeat: true
    onTriggered: {
      if (root.countdownValue > 1) {
        root.countdownValue -= 1
      } else {
        countdownTimer.stop()
        var cmd = root.pendingLaunchCommand || root.buildCommand()
        root.countdownValue = 0
        root.pendingLaunchCommand = null
        root.dismissAndLaunch(cmd)
      }
    }
  }

  OverlayWindow {
    id: panel
    shown: root.opened
    WlrLayershell.namespace: "omarchy-screenrecord"

    // Light scrim keeps desktop context visible so you see what you're about to record
    Rectangle {
      anchors.fill: parent
      color: Util.alpha(Commons.Color.background, root.countdownValue > 0 ? 0.22 : 0.14)
      Behavior on color { ColorAnimation { duration: Style.duration(140); easing.type: Easing.OutCubic } }
    }

    MouseArea {
      anchors.fill: parent
      onClicked: {
        if (root.countdownValue > 0) root.cancelCountdown()
        else root.dismiss()
      }
    }

    Item {
      id: keyCatcher
      anchors.fill: parent
      focus: true

      Keys.priority: Keys.BeforeItem
      Keys.onPressed: function(event) {
        if (!root.opened) return

        if (event.key === Qt.Key_Escape) {
          if (root.countdownValue > 0) root.cancelCountdown()
          else root.dismiss()
          event.accepted = true
          return
        }

        if (root.countdownValue > 0) {
          if (!event.isAutoRepeat && (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || event.key === Qt.Key_Space)) {
            root.skipActiveCountdown()
            event.accepted = true
          }
          return
        }

        if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
          if (event.isAutoRepeat) {
            event.accepted = true
            return
          }
          var skip = (event.modifiers & Qt.ShiftModifier) !== 0
          root.startOrStop(skip)
          event.accepted = true
        } else if (root.isRecording) {
          return
        } else if (event.key === Qt.Key_R) {
          root.setTargetMode("region")
          event.accepted = true
        } else if (event.key === Qt.Key_F) {
          root.setTargetMode("screen")
          event.accepted = true
        } else if (event.key === Qt.Key_P) {
          root.setTargetMode("portal")
          event.accepted = true
        } else if (event.key === Qt.Key_D) {
          root.toggleDesktop()
          event.accepted = true
        } else if (event.key === Qt.Key_M) {
          if ((event.modifiers & Qt.ShiftModifier) !== 0) {
            if (!root.micAudio) root.toggleMic()
            else root.cycleMicSource()
          } else {
            root.toggleMic()
          }
          event.accepted = true
        } else if (event.key === Qt.Key_C) {
          if ((event.modifiers & Qt.ShiftModifier) !== 0) {
            if (!root.cameraEnabled) root.toggleCamera()
            else root.cycleCameraDevice()
          } else {
            root.toggleCamera()
          }
          event.accepted = true
        } else if (event.key === Qt.Key_BracketLeft && root.cameraEnabled) {
          root.stepCameraSize(-1)
          event.accepted = true
        } else if (event.key === Qt.Key_BracketRight && root.cameraEnabled) {
          root.stepCameraSize(1)
          event.accepted = true
        }
      }
    }

    // ----------------------------------------------------------------- Countdown HUD
    BorderSurface {
      id: countdownCard
      visible: root.countdownValue > 0
      anchors.centerIn: parent
      width: Math.max(Style.space(220), countdownCol.implicitWidth + Style.space(48))
      height: countdownCol.implicitHeight + Style.space(36)
      radius: root.cornerRad
      color: root.surfaceBg
      borderSpec: root.surfaceBorderSpec

      MouseArea { anchors.fill: parent; onClicked: {} }

      Column {
        id: countdownCol
        anchors.centerIn: parent
        spacing: Style.space(8)

        Text {
          textFormat: Text.PlainText
          anchors.horizontalCenter: parent.horizontalCenter
          text: I18n.formatNumber(root.countdownValue)
          color: root.urgentColor
          font.family: root.uiFont
          font.pixelSize: Style.space(64)
          font.bold: true
        }

        Text {
          textFormat: Text.PlainText
          anchors.horizontalCenter: parent.horizontalCenter
          text: I18n.t("screenrecord.countdownHint")
          color: Util.alpha(root.surfaceFg, 0.72)
          font.family: root.uiFont
          font.pixelSize: Style.font.caption
        }
      }
    }

    // ----------------------------------------------------------------- Bottom Record Strip
    Column {
      id: hudStack
      visible: root.countdownValue === 0
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Style.space(64)
      spacing: Style.space(8)

      opacity: panel.contentRevealed && root.opened && root.countdownValue === 0 ? 1 : 0
      scale: panel.contentRevealed && root.opened && root.countdownValue === 0 ? 1 : 0.97

      Behavior on opacity {
        NumberAnimation { duration: Style.duration(180); easing.type: Easing.OutCubic }
      }
      Behavior on scale {
        NumberAnimation { duration: Style.duration(180); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
      }

      // Contextual secondary strip: expands in-place only when Mic or Camera is armed
      BorderSurface {
        id: detailsStrip
        visible: root.showDetailsBar
        anchors.horizontalCenter: parent.horizontalCenter
        width: detailsRow.implicitWidth + Style.space(22)
        height: Style.space(38)
        radius: root.cornerRad
        color: Util.alpha(root.surfaceBg, 0.94)
        borderSpec: root.surfaceBorderSpec

        MouseArea { anchors.fill: parent; onClicked: {} }

        Row {
          id: detailsRow
          anchors.centerIn: parent
          spacing: Style.space(12)

          // Active mic picker (inline touching capsule for 2-3 mics; cycle pill for 4+) + one-click unmute
          Row {
            visible: root.micAudio
            spacing: Style.space(6)
            anchors.verticalCenter: parent.verticalCenter

            Text {
              textFormat: Text.PlainText
              anchors.verticalCenter: parent.verticalCenter
              text: root.micMuted || !root.hasMicSource ? "󰍭" : "󰍬"
              color: !root.hasMicSource ? root.urgentColor : (root.micMuted ? root.warningColor : root.surfaceFg)
              font.family: root.uiFont
              font.pixelSize: Style.font.body
            }

            // Touching segmented capsule of mics (exclusive choice) when 2-3 mics exist
            Rectangle {
              visible: root.micRows.length >= 2 && root.micRows.length <= 3
              anchors.verticalCenter: parent.verticalCenter
              height: Style.space(24)
              width: micSegRow.implicitWidth + 2
              radius: root.innerRad
              color: Util.alpha(root.surfaceFg, 0.05)
              border.width: 1
              border.color: Util.alpha(root.surfaceFg, 0.22)
              clip: true

              Row {
                id: micSegRow
                anchors.centerIn: parent
                spacing: 0

                Repeater {
                  model: root.micRows

                  delegate: Rectangle {
                    required property var modelData
                    required property int index
                    readonly property bool isCurrentMic: modelData.isCurrent
                    height: Style.space(22)
                    width: micSegText.implicitWidth + Style.space(16)
                    color: isCurrentMic
                      ? root.surfaceFg
                      : (micSegMa.containsMouse ? Util.alpha(root.surfaceFg, 0.14) : "transparent")

                    Behavior on color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }

                    Rectangle {
                      visible: index > 0 && !isCurrentMic
                      anchors.left: parent.left
                      anchors.top: parent.top
                      anchors.bottom: parent.bottom
                      anchors.topMargin: Style.space(4)
                      anchors.bottomMargin: Style.space(4)
                      width: 1
                      color: Util.alpha(root.surfaceFg, 0.16)
                    }

                    Text {
                      id: micSegText
                      textFormat: Text.PlainText
                      anchors.centerIn: parent
                      text: modelData.label
                      color: isCurrentMic ? root.opaqueSurfaceBg : Util.alpha(root.surfaceFg, 0.82)
                      font.family: root.uiFont
                      font.pixelSize: Style.font.caption
                      font.bold: isCurrentMic
                    }

                    MouseArea {
                      id: micSegMa
                      anchors.fill: parent
                      hoverEnabled: true
                      cursorShape: Qt.PointingHandCursor
                      onClicked: root.selectMicByName(modelData.nodeName)
                    }
                  }
                }
              }
            }

            // Fallback single/many mic pill (click or Shift+M to cycle when 4+ mics)
            Rectangle {
              visible: root.micRows.length < 2 || root.micRows.length > 3
              anchors.verticalCenter: parent.verticalCenter
              height: Style.space(24)
              width: micFallbackRow.implicitWidth + Style.space(10)
              radius: root.innerRad
              color: micFallbackMa.containsMouse && root.micRows.length > 1
                ? Util.alpha(root.surfaceFg, 0.12)
                : "transparent"

              Row {
                id: micFallbackRow
                anchors.centerIn: parent
                spacing: Style.space(5)

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: root.micName
                  color: Util.alpha(root.surfaceFg, 0.88)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.caption
                }

                Text {
                  visible: root.micRows.length > 1
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: "▾"
                  color: Util.alpha(root.surfaceFg, 0.55)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.caption
                }
              }

              MouseArea {
                id: micFallbackMa
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: root.micRows.length > 1 ? Qt.PointingHandCursor : Qt.ArrowCursor
                onClicked: root.cycleMicSource()
              }
            }

            Rectangle {
              visible: root.micMuted || !root.hasMicSource
              anchors.verticalCenter: parent.verticalCenter
              height: Style.space(20)
              width: micStatusLabel.implicitWidth + Style.space(12)
              radius: Math.max(Style.space(3), root.innerRad)
              color: !root.hasMicSource ? Util.alpha(root.urgentColor, 0.24) : Util.alpha(root.warningColor, 0.22)
              border.width: 1
              border.color: !root.hasMicSource ? root.urgentColor : root.warningColor

              Text {
                id: micStatusLabel
                textFormat: Text.PlainText
                anchors.centerIn: parent
                text: !root.hasMicSource ? I18n.t("screenrecord.micNone") : I18n.t("screenrecord.micMuted")
                color: !root.hasMicSource ? root.urgentColor : root.warningColor
                font.family: root.uiFont
                font.pixelSize: Style.font.caption
                font.bold: true
              }

              MouseArea {
                anchors.fill: parent
                enabled: root.micMuted
                cursorShape: root.micMuted ? Qt.PointingHandCursor : Qt.ArrowCursor
                onClicked: root.unmuteMic()
              }
            }
          }

          Rectangle {
            visible: root.micAudio && root.cameraEnabled
            width: 1
            height: Style.space(16)
            anchors.verticalCenter: parent.verticalCenter
            color: Util.alpha(root.surfaceFg, 0.18)
          }

          // Camera device + S|M|L touching size selector
          Row {
            visible: root.cameraEnabled
            spacing: Style.space(8)
            anchors.verticalCenter: parent.verticalCenter

            Rectangle {
              anchors.verticalCenter: parent.verticalCenter
              height: Style.space(24)
              width: camDeviceRow.implicitWidth + Style.space(12)
              radius: root.innerRad
              color: camDeviceArea.containsMouse && root.webcams.length > 1
                ? Util.alpha(root.surfaceFg, 0.12)
                : "transparent"

              Row {
                id: camDeviceRow
                anchors.centerIn: parent
                spacing: Style.space(6)

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: "󰕧"
                  color: root.surfaceFg
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: root.selectedCameraLabel
                  color: Util.alpha(root.surfaceFg, 0.88)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.caption
                }

                Text {
                  visible: root.webcams.length > 1
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: "▾"
                  color: Util.alpha(root.surfaceFg, 0.55)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.caption
                }
              }

              MouseArea {
                id: camDeviceArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: root.webcams.length > 1 ? Qt.PointingHandCursor : Qt.ArrowCursor
                onClicked: root.cycleCameraDevice()
              }
            }

            // Touching S | M | L capsule (exclusive choice grammar)
            Rectangle {
              anchors.verticalCenter: parent.verticalCenter
              height: Style.space(22)
              width: camSizeRow.implicitWidth + 2
              radius: root.innerRad
              color: Util.alpha(root.surfaceFg, 0.05)
              border.width: 1
              border.color: Util.alpha(root.surfaceFg, 0.22)
              clip: true

              Row {
                id: camSizeRow
                anchors.centerIn: parent
                spacing: 0

                Repeater {
                  model: [
                    { key: "small", label: I18n.t("screenrecord.cameraSizeSmall") },
                    { key: "medium", label: I18n.t("screenrecord.cameraSizeMedium") },
                    { key: "large", label: I18n.t("screenrecord.cameraSizeLarge") }
                  ]

                  delegate: Rectangle {
                    required property var modelData
                    required property int index
                    readonly property bool activeSeg: root.cameraSize === modelData.key
                    width: Style.space(24)
                    height: Style.space(20)
                    color: activeSeg
                      ? root.surfaceFg
                      : (sizeMa.containsMouse ? Util.alpha(root.surfaceFg, 0.14) : "transparent")

                    Behavior on color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }

                    Rectangle {
                      visible: index > 0 && !activeSeg
                      anchors.left: parent.left
                      anchors.top: parent.top
                      anchors.bottom: parent.bottom
                      width: 1
                      color: Util.alpha(root.surfaceFg, 0.14)
                    }

                    Text {
                      textFormat: Text.PlainText
                      anchors.centerIn: parent
                      text: modelData.label
                      color: activeSeg ? root.opaqueSurfaceBg : Util.alpha(root.surfaceFg, 0.8)
                      font.family: root.uiFont
                      font.pixelSize: Style.font.caption
                      font.bold: activeSeg
                    }

                    MouseArea {
                      id: sizeMa
                      anchors.fill: parent
                      hoverEnabled: true
                      cursorShape: Qt.PointingHandCursor
                      onClicked: root.setCameraSize(modelData.key)
                    }
                  }
                }
              }
            }
          }
        }
      }

      // Main Record Strip card
      BorderSurface {
        id: mainCard
        anchors.horizontalCenter: parent.horizontalCenter
        width: mainRow.implicitWidth + Style.space(22)
        height: Style.space(52)
        radius: root.cornerRad
        color: root.surfaceBg
        borderSpec: root.surfaceBorderSpec

        MouseArea { anchors.fill: parent; onClicked: {} }

        Row {
          id: mainRow
          anchors.centerIn: parent
          spacing: Style.space(10)

          // Active-recording state (compact Stop bar)
          Row {
            visible: root.isRecording
            spacing: Style.space(14)
            anchors.verticalCenter: parent.verticalCenter

            Row {
              spacing: Style.space(8)
              anchors.verticalCenter: parent.verticalCenter

              Rectangle {
                width: Style.space(9)
                height: Style.space(9)
                radius: width / 2
                anchors.verticalCenter: parent.verticalCenter
                color: root.urgentColor
              }

              Text {
                textFormat: Text.PlainText
                anchors.verticalCenter: parent.verticalCenter
                text: I18n.t("screenrecord.statusRecording")
                color: root.surfaceFg
                font.family: root.uiFont
                font.pixelSize: Style.font.body
                font.bold: true
              }
            }

            Rectangle {
              id: stopBtn
              height: Style.space(34)
              width: stopRow.implicitWidth + Style.space(20)
              radius: root.innerRad
              scale: stopArea.pressed ? 0.97 : 1.0
              color: stopArea.pressed
                ? root.recordFillPressed
                : (stopArea.containsMouse ? root.recordFillHover : root.recordFill)

              Behavior on color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }
              Behavior on scale { NumberAnimation { duration: Style.duration(160); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }

              Row {
                id: stopRow
                anchors.centerIn: parent
                spacing: Style.space(6)

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: "󰓛"
                  color: root.recordOnFill
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: I18n.t("screenrecord.actionStop")
                  color: root.recordOnFill
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                  font.bold: true
                }
              }

              MouseArea {
                id: stopArea
                anchors.fill: parent
                scale: 1 / parent.scale
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.startOrStop(true)
              }
            }
          }

          // --------------------------------------------- 1) TARGET (Exclusive: touching boxes)
          Rectangle {
            visible: !root.isRecording
            anchors.verticalCenter: parent.verticalCenter
            height: Style.space(34)
            width: targetSegRow.implicitWidth + 2
            radius: root.innerRad
            color: Util.alpha(root.surfaceFg, 0.04)
            border.width: 1
            border.color: Util.alpha(root.surfaceFg, 0.22)
            clip: true

            Row {
              id: targetSegRow
              anchors.centerIn: parent
              spacing: 0

              Repeater {
                model: [
                  { mode: "region", icon: "󰆞", label: I18n.t("screenrecord.targetRegion"), hotkey: "R", disabled: false },
                  { mode: "screen", icon: "󰍹", label: I18n.t("screenrecord.targetScreen"), hotkey: "F", disabled: false },
                  { mode: "portal", icon: "󰘔", label: I18n.t("screenrecord.targetPortal"), hotkey: "P", disabled: !root.hasGpuRecorder }
                ]

                delegate: Rectangle {
                  required property var modelData
                  required property int index
                  readonly property bool isSelected: root.targetMode === modelData.mode
                  readonly property bool isDisabled: modelData.disabled
                  height: Style.space(32)
                  width: segContent.implicitWidth + Style.space(18)
                  color: isSelected
                    ? root.surfaceFg
                    : (!isDisabled && segArea.containsMouse ? Util.alpha(root.surfaceFg, 0.12) : "transparent")

                  Behavior on color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }

                  Rectangle {
                    visible: index > 0 && !isSelected
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.topMargin: Style.space(5)
                    anchors.bottomMargin: Style.space(5)
                    width: 1
                    color: Util.alpha(root.surfaceFg, 0.16)
                  }

                  Row {
                    id: segContent
                    anchors.centerIn: parent
                    spacing: Style.space(6)
                    opacity: isDisabled ? 0.35 : 1.0

                    Text {
                      textFormat: Text.PlainText
                      anchors.verticalCenter: parent.verticalCenter
                      text: modelData.icon
                      color: isSelected ? root.opaqueSurfaceBg : Util.alpha(root.surfaceFg, 0.85)
                      font.family: root.uiFont
                      font.pixelSize: Style.font.body
                    }

                    Text {
                      textFormat: Text.PlainText
                      anchors.verticalCenter: parent.verticalCenter
                      text: modelData.label
                      color: isSelected ? root.opaqueSurfaceBg : Util.alpha(root.surfaceFg, 0.85)
                      font.family: root.uiFont
                      font.pixelSize: Style.font.body
                      font.bold: isSelected
                    }

                    Text {
                      textFormat: Text.PlainText
                      anchors.verticalCenter: parent.verticalCenter
                      text: modelData.hotkey
                      color: isSelected ? Util.alpha(root.opaqueSurfaceBg, 0.6) : Util.alpha(root.surfaceFg, 0.38)
                      font.family: root.uiFont
                      font.pixelSize: Style.font.caption
                    }
                  }

                  MouseArea {
                    id: segArea
                    anchors.fill: parent
                    enabled: !isDisabled
                    hoverEnabled: true
                    cursorShape: isDisabled ? Qt.ArrowCursor : Qt.PointingHandCursor
                    onClicked: root.setTargetMode(modelData.mode)
                  }
                }
              }
            }
          }

          // Divider
          Rectangle {
            visible: !root.isRecording
            width: 1
            height: Style.space(22)
            anchors.verticalCenter: parent.verticalCenter
            color: Util.alpha(root.surfaceFg, 0.18)
          }

          // --------------------------------------------- 2) SOURCES (Independent: separated boxes)
          Row {
            visible: !root.isRecording
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.space(8)

            // Desktop audio chip
            Rectangle {
              height: Style.space(34)
              width: desktopChipRow.implicitWidth + Style.space(18)
              radius: root.innerRad
              color: root.desktopAudio
                ? Util.alpha(root.surfaceFg, 0.18)
                : (desktopMa.containsMouse ? Util.alpha(root.surfaceFg, 0.09) : Util.alpha(root.surfaceFg, 0.03))
              border.width: 1
              border.color: root.desktopAudio ? root.surfaceFg : Util.alpha(root.surfaceFg, 0.22)

              Behavior on color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }
              Behavior on border.color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }

              Row {
                id: desktopChipRow
                anchors.centerIn: parent
                spacing: Style.space(6)

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: root.desktopAudio ? "󰕾" : "󰖁"
                  color: root.desktopAudio ? root.surfaceFg : Util.alpha(root.surfaceFg, 0.55)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: I18n.t("screenrecord.sourceDesktop")
                  color: root.desktopAudio ? root.surfaceFg : Util.alpha(root.surfaceFg, 0.65)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                  font.bold: root.desktopAudio
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: "D"
                  color: root.desktopAudio ? Util.alpha(root.surfaceFg, 0.65) : Util.alpha(root.surfaceFg, 0.35)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.caption
                }
              }

              MouseArea {
                id: desktopMa
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.toggleDesktop()
              }
            }

            // Microphone chip with live 5-bar PipeWire level meter
            Rectangle {
              readonly property bool micAlert: root.micAudio && (!root.hasMicSource || root.micMuted)
              height: Style.space(34)
              width: micChipRow.implicitWidth + Style.space(18)
              radius: root.innerRad
              color: root.micAudio
                ? (micAlert
                    ? Util.alpha(!root.hasMicSource ? root.urgentColor : root.warningColor, 0.16)
                    : Util.alpha(root.surfaceFg, 0.18))
                : (micMa.containsMouse ? Util.alpha(root.surfaceFg, 0.09) : Util.alpha(root.surfaceFg, 0.03))
              border.width: 1
              border.color: root.micAudio
                ? (micAlert ? (!root.hasMicSource ? root.urgentColor : root.warningColor) : root.surfaceFg)
                : Util.alpha(root.surfaceFg, 0.22)

              Behavior on color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }
              Behavior on border.color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }

              Row {
                id: micChipRow
                anchors.centerIn: parent
                spacing: Style.space(6)

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: (!root.micAudio || root.micMuted || !root.hasMicSource) ? "󰍭" : "󰍬"
                  color: root.micAudio
                    ? (!root.hasMicSource ? root.urgentColor : (root.micMuted ? root.warningColor : root.surfaceFg))
                    : Util.alpha(root.surfaceFg, 0.55)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: I18n.t("screenrecord.sourceMic")
                  color: root.micAudio ? root.surfaceFg : Util.alpha(root.surfaceFg, 0.65)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                  font.bold: root.micAudio
                }

                // Live 5-bar PipeWire peak meter (visible when Mic armed, unmuted & monitorable)
                Row {
                  visible: root.micAudio && root.canMonitorMicPeak && !root.micMuted
                  anchors.verticalCenter: parent.verticalCenter
                  spacing: Style.space(2)
                  height: Style.space(14)

                  Repeater {
                    model: 5
                    delegate: Rectangle {
                      required property int index
                      readonly property real threshold: (index + 1) * 0.18
                      readonly property real barFraction: Math.max(0.2, Math.min(1.0, (root.micLevel - index * 0.14) * 2.2))
                      width: Style.space(2.5)
                      height: Math.max(Style.space(3), Style.space(14) * barFraction)
                      radius: 1
                      anchors.verticalCenter: parent.verticalCenter
                      color: root.micLevel >= threshold
                        ? (index === 4 ? root.urgentColor : root.surfaceFg)
                        : Util.alpha(root.surfaceFg, 0.22)
                    }
                  }
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: "M"
                  color: root.micAudio ? Util.alpha(root.surfaceFg, 0.65) : Util.alpha(root.surfaceFg, 0.35)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.caption
                }
              }

              MouseArea {
                id: micMa
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.toggleMic()
              }
            }

            // Camera chip
            Rectangle {
              height: Style.space(34)
              width: camChipRow.implicitWidth + Style.space(18)
              radius: root.innerRad
              opacity: root.hasWebcams ? 1.0 : 0.4
              color: root.cameraEnabled
                ? Util.alpha(root.surfaceFg, 0.18)
                : (root.hasWebcams && camMa.containsMouse ? Util.alpha(root.surfaceFg, 0.09) : Util.alpha(root.surfaceFg, 0.03))
              border.width: 1
              border.color: root.cameraEnabled ? root.surfaceFg : Util.alpha(root.surfaceFg, 0.22)

              Behavior on color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }
              Behavior on border.color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }

              Row {
                id: camChipRow
                anchors.centerIn: parent
                spacing: Style.space(6)

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: root.cameraEnabled ? "󰕧" : "󰕨"
                  color: root.cameraEnabled ? root.surfaceFg : Util.alpha(root.surfaceFg, 0.55)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: I18n.t("screenrecord.sourceCamera")
                  color: root.cameraEnabled ? root.surfaceFg : Util.alpha(root.surfaceFg, 0.65)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.body
                  font.bold: root.cameraEnabled
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: "C"
                  color: root.cameraEnabled ? Util.alpha(root.surfaceFg, 0.65) : Util.alpha(root.surfaceFg, 0.35)
                  font.family: root.uiFont
                  font.pixelSize: Style.font.caption
                }
              }

              MouseArea {
                id: camMa
                anchors.fill: parent
                enabled: root.hasWebcams
                hoverEnabled: true
                cursorShape: root.hasWebcams ? Qt.PointingHandCursor : Qt.ArrowCursor
                onClicked: root.toggleCamera()
              }
            }
          }

          // Divider
          Rectangle {
            visible: !root.isRecording
            width: 1
            height: Style.space(22)
            anchors.verticalCenter: parent.verticalCenter
            color: Util.alpha(root.surfaceFg, 0.18)
          }

          // --------------------------------------------- 3) PRIMARY ACTION (Record)
          Rectangle {
            visible: !root.isRecording
            anchors.verticalCenter: parent.verticalCenter
            height: Style.space(34)
            width: recBtnRow.implicitWidth + Style.space(22)
            radius: root.innerRad
            scale: recMa.pressed ? 0.97 : 1.0
            color: recMa.pressed
              ? root.recordFillPressed
              : (recMa.containsMouse ? root.recordFillHover : root.recordFill)

            Behavior on color { ColorAnimation { duration: Style.duration(90); easing.type: Easing.InOutQuad } }
            Behavior on scale { NumberAnimation { duration: Style.duration(160); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }

            Row {
              id: recBtnRow
              anchors.centerIn: parent
              spacing: Style.space(7)

              Text {
                textFormat: Text.PlainText
                anchors.verticalCenter: parent.verticalCenter
                text: "󰑋"
                color: root.recordOnFill
                font.family: root.uiFont
                font.pixelSize: Style.font.body
              }

              Text {
                textFormat: Text.PlainText
                anchors.verticalCenter: parent.verticalCenter
                text: I18n.t("screenrecord.actionRecord")
                color: root.recordOnFill
                font.family: root.uiFont
                font.pixelSize: Style.font.body
                font.bold: true
              }

              Text {
                textFormat: Text.PlainText
                anchors.verticalCenter: parent.verticalCenter
                text: "⏎"
                color: Util.alpha(root.recordOnFill, 0.78)
                font.family: root.uiFont
                font.pixelSize: Style.font.caption
              }
            }

            MouseArea {
              id: recMa
              anchors.fill: parent
              scale: 1 / parent.scale
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: root.startOrStop(false)
            }
          }
        }
      }
    }
  }
}
