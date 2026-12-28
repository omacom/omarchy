// Omarchy Dictation
//
// While dictate records, a band of fluted glass stands on the bottom border of
// the active window. Every word lifts it in the middle and runs out to both sides,
// and when recording stops it flattens into one last glint as the text lands.
import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Mpris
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
  // 0 to 1, read off the microphone, since the peak monitor drops every reading
  // of dictate's own mono stream when the microphone is stereo. The room's noise
  // is a floor that drops at once and creeps up slowly. Speech starts 8 dB above
  // it, or 19 dB below the loudest syllable, so syllables stay distinct in a
  // quiet room.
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

  PwNodePeakMonitor {
    node: Pipewire.defaultAudioSource
    enabled: root.recording
    onPeakChanged: root.followPeak(peak)
  }

  // Read from the start, since players are only looked for once something asks.
  readonly property var players: Mpris.players.values
  // The ones paused for this recording, to play on after it.
  property var paused: []

  onRecordingChanged: {
    level = 0
    if (recording) {
      paused = players.filter(player => player.isPlaying && player.canPause)
      paused.forEach(player => player.pause())
      leave.stop()
      floorDb = 0
      ceilingDb = -70
      glass.reset()
      Hyprland.refreshToplevels()
    } else {
      players.filter(player => paused.includes(player)).forEach(player => player.play())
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
      property vector4d near
      property vector4d mid
      property vector4d far
      property vector4d edge
      property real swell: 0
      property real live: 0
      property real release: 0
      fragmentShader: "glass.frag.qsb"

      function reset() {
        t = swell = release = 0
        past = Array(32).fill(0)
        live = Style.reduceMotion ? 1 : 0.72
      }

      // The voice over the last half second, newest first. A word starts in the
      // middle and runs out to both sides. Without motion all of it rises at once.
      property var past: Array(32).fill(0)
      property real tick: 0

      function step(dt) {
        if (!Style.reduceMotion) t += dt
        live += (1 - live) * (1 - Math.exp(-dt * 14))
        for (tick += dt * 60; tick >= 1; tick--) {
          past.unshift(past[0] + (root.level - past[0]) * (root.level > past[0] ? 0.6 : 0.25))
          past.pop()
        }
        swell += (past[0] - swell) * (1 - Math.exp(-dt * 12))
        var at = i => Style.reduceMotion ? past[0] : past[2 * i] * (1 - tick) + past[Math.max(0, 2 * i - 1)] * tick
        near = Qt.vector4d(at(0), at(1), at(2), at(3))
        mid = Qt.vector4d(at(4), at(5), at(6), at(7))
        far = Qt.vector4d(at(8), at(9), at(10), at(11))
        edge = Qt.vector4d(at(12), at(13), at(14), at(15))
      }

      FrameAnimation {
        running: window.visible
        onTriggered: glass.step(Math.min(0.05, frameTime))
      }
    }
  }
}
