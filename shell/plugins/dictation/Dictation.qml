// Omarchy Dictation
//
// While dictate records, a band of fluted glass stands on the bottom border of
// the active window. The voice lifts and widens it, and when recording stops it
// flattens into one last glint as the text lands.
import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

Item {
  id: root

  // Dictate names the stream it records through, so its presence is the state.
  readonly property var stream: Pipewire.nodes.values.find(node => node.isStream && !node.isSink && node.name === "dictate") || null
  readonly property bool recording: !!stream

  function open(payloadJson) {}
  function close() {}

  // ── Voice level ────────────────────────────────────────────────────────────
  // 0 to 1, read off dictate's own stream, so no second recording of the
  // microphone is opened. The room's noise is a floor that drops at once and
  // creeps up slowly. Speech starts 8 dB above it, or 19 dB below the loudest
  // syllable, so syllables stay distinct in a quiet room.
  property real level: 0
  property real floorDb: 0
  property real ceilingDb: -70

  function followPeak(peak) {
    var db = peak > 0 ? 60 * Math.log(peak) / Math.LN10 : -100
    if (db < -70) {
      level *= 0.7
      return
    }
    floorDb = Math.min(db, floorDb + (db - floorDb) * 0.0015)
    ceilingDb = Math.max(db, ceilingDb - 0.04)
    var heard = Math.max(0, (db - Math.max(floorDb + 8, ceilingDb - 19)) / 19)
    level = Math.max(heard, level + (heard - level) * 0.55)
  }

  PwObjectTracker { objects: root.stream ? [root.stream] : [] }

  PwNodePeakMonitor {
    node: root.stream
    enabled: root.recording
    onPeakChanged: root.followPeak(peak)
  }

  onRecordingChanged: {
    level = 0
    if (recording) {
      leave.stop()
      floorDb = 0
      ceilingDb = -70
      glass.reset()
      Hyprland.refreshToplevels()
    } else {
      leave.start()
    }
  }

  // The text follows about this long after recording stops.
  NumberAnimation {
    id: leave
    target: glass
    property: "release"
    to: 1
    duration: Style.duration(260)
    easing.type: Easing.Bezier
    easing.bezierCurve: Style.easeOut
  }

  // ── The window dictated into ───────────────────────────────────────────────
  readonly property var target: Hyprland.toplevels.values.find(window => window.wayland && window.wayland === ToplevelManager.activeToplevel) || null
  readonly property var frame: target && target.lastIpcObject.at ? target.lastIpcObject : null
  readonly property var monitor: frame ? Hyprland.monitors.values.find(monitor => monitor.id === frame.monitor) || null : null
  readonly property var screen: monitor ? Quickshell.screens.find(screen => screen.name === monitor.name) || null : null

  // Hyprland says nothing when a window is resized or dragged.
  Timer {
    interval: 200
    repeat: true
    running: root.recording
    onTriggered: Hyprland.refreshToplevels()
  }

  PanelWindow {
    id: window
    visible: (root.recording || leave.running) && !!root.screen
    screen: root.screen
    color: "transparent"
    anchors { top: true; left: true }
    // The shader draws its foot 8 pixels up, on the border just below the window,
    // or on the screen's edge when the window hangs below it.
    // qmllint disable unresolved-type
    margins {
      left: root.screen ? root.frame.at[0] + (root.frame.size[0] - implicitWidth) / 2 - root.screen.x : 0
      top: root.screen ? Math.min(root.frame.at[1] + root.frame.size[1] - root.screen.y, root.screen.height) + 9 - implicitHeight : 0
    }
    // qmllint enable unresolved-type
    implicitWidth: root.frame ? Math.min(root.frame.size[0], 1152) : 1
    implicitHeight: 96
    exclusionMode: ExclusionMode.Ignore
    mask: Region {}
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-dictation"

    ShaderEffect {
      id: glass
      anchors.fill: parent

      property color accent: Commons.Color.accent
      property color cyan: Commons.Color.cyan
      property color magenta: Commons.Color.magenta
      property real dark: Commons.Color.background.hslLightness < 0.5 ? 1 : 0
      property real flutes: width / 30
      property real t: 0
      property real voice: 0
      property real swell: 0
      property real live: 0
      property real release: 0
      fragmentShader: "glass.frag.qsb"

      function reset() {
        t = voice = swell = release = 0
        live = Style.reduceMotion ? 1 : 0.72
      }

      // Width trails height, and only the voice moves the glass without motion.
      FrameAnimation {
        running: window.visible
        onTriggered: {
          var dt = Math.min(0.05, frameTime)
          if (!Style.reduceMotion) glass.t += dt
          glass.voice += (root.level - glass.voice) * (1 - Math.exp(-dt * 20))
          glass.swell += (glass.voice - glass.swell) * (1 - Math.exp(-dt * 12))
          glass.live += (1 - glass.live) * (1 - Math.exp(-dt * 14))
        }
      }
    }
  }
}
