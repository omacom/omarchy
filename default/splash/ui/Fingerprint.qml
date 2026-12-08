import QtQuick
import QtQuick.Shapes

// The fingerprint reader under the login screen's field (Splash.qml), drawn on
// a 48x48 grid so it takes the theme's colors, as Lock.qml is. `mode` is
// Reader.qml's:
//   ready      listening, no finger yet: the ridges, still and soft
//   reading    a finger is on the sensor: the accent sweeps up them
//   retry      a touch that didn't match: they flash in the error color and shake
//   success    they fill, then turn into a check mark
//   ended      the reader stopped listening: dimmed until Enter scans again
//   off        no reader listening: hidden
Item {
  id: fp

  property string mode: "off"
  property color color
  property color accent
  property color error

  readonly property real unit: width / 48
  height: width

  // Leaving takes two thirds of arriving.
  opacity: mode === "off" ? 0 : mode === "ended" ? 0.5 : 1
  visible: opacity > 0
  Behavior on opacity {
    NumberAnimation { duration: fp.mode === "off" ? 150 : 220; easing.type: Easing.OutCubic }
  }

  property real shake: 0
  transform: Translate { x: fp.shake }

  // How much of the highlight shows, from the bottom up, and how strongly.
  property real reveal: 0
  property real glow: 1
  readonly property color highlight: mode === "retry" ? error : accent

  // One ridge: an arc around (24, 25), in degrees clockwise from 3 o'clock.
  component Ridge: ShapePath {
    property real r
    property real from
    property real sweep
    property color tint

    strokeColor: tint
    strokeWidth: 3 * fp.unit
    fillColor: "transparent"
    capStyle: ShapePath.RoundCap

    // A fingertip is taller than it is wide.
    PathAngleArc {
      centerX: 24 * fp.unit
      centerY: 25 * fp.unit
      radiusX: r * fp.unit
      radiusY: r * 1.18 * fp.unit
      startAngle: from
      sweepAngle: sweep
    }
  }

  // Oval ridges around a whorl, broken in different places as a fingertip's
  // are, and the whorl's stem.
  component Ridges: Shape {
    id: ridges

    property color tint

    preferredRendererType: Shape.CurveRenderer

    Ridge { tint: ridges.tint; r: 19; from: 196; sweep: 148 }
    Ridge { tint: ridges.tint; r: 15; from: 148; sweep: 116 }
    Ridge { tint: ridges.tint; r: 15; from: 284; sweep: 98 }
    Ridge { tint: ridges.tint; r: 11; from: 128; sweep: 112 }
    Ridge { tint: ridges.tint; r: 11; from: 258; sweep: 152 }
    Ridge { tint: ridges.tint; r: 7; from: 112; sweep: 296 }
    Ridge { tint: ridges.tint; r: 3; from: 180; sweep: 200 }

    ShapePath {
      strokeColor: ridges.tint
      strokeWidth: 3 * fp.unit
      fillColor: "transparent"
      capStyle: ShapePath.RoundCap
      startX: 27 * fp.unit
      startY: 25 * fp.unit
      PathLine { x: 27 * fp.unit; y: 32 * fp.unit }
    }
  }

  Item {
    id: ridgesLayer
    anchors.fill: parent

    Ridges {
      anchors.fill: parent
      tint: fp.color
      // Faded as one layer, so ridges that touch don't brighten where they meet.
      opacity: fp.mode === "ready" ? 0.55 : 0.32
      layer.enabled: true
    }

    // The highlight, clipped to rise from the bottom as a scan does.
    Item {
      id: sweep
      anchors.bottom: parent.bottom
      width: parent.width
      height: parent.height * fp.reveal
      clip: true
      opacity: fp.glow

      Ridges {
        y: sweep.height - fp.height
        width: fp.width
        height: fp.height
        tint: fp.highlight
        Behavior on tint {
          ColorAnimation { duration: 160; easing.type: Easing.OutCubic }
        }
      }
    }
  }

  // The check mark success turns the ridges into.
  Shape {
    id: check
    anchors.fill: parent
    preferredRendererType: Shape.CurveRenderer
    opacity: 0
    scale: 0.95

    ShapePath {
      strokeColor: fp.accent
      strokeWidth: 4 * fp.unit
      fillColor: "transparent"
      capStyle: ShapePath.RoundCap
      joinStyle: ShapePath.RoundJoin
      startX: 12 * fp.unit
      startY: 25 * fp.unit
      PathLine { x: 20.5 * fp.unit; y: 33.5 * fp.unit }
      PathLine { x: 36 * fp.unit; y: 16 * fp.unit }
    }
  }

  // The ridges at rest, ready for any mode.
  function settle() {
    scanning.stop()
    retry.stop()
    success.stop()
    check.opacity = 0
    check.scale = 0.95
    ridgesLayer.opacity = 1
    shake = 0
    glow = 1
    reveal = 0
  }

  onModeChanged: {
    if (mode === "success") {
      scanning.stop()
      retry.stop()
      success.start()
      return
    }
    settle()
    if (mode === "reading") scanning.start()
    else if (mode === "retry") retry.start()
  }

  Component.onCompleted: if (mode === "reading") scanning.start()

  // While a finger rests on the sensor: constant motion, so it reads as at
  // work rather than as a transition.
  SequentialAnimation {
    id: scanning
    loops: Animation.Infinite

    NumberAnimation { target: fp; property: "reveal"; from: 0; to: 1; duration: 900; easing.type: Easing.OutCubic }
    NumberAnimation { target: fp; property: "glow"; from: 1; to: 0; duration: 360; easing.type: Easing.OutCubic }
    ScriptAction { script: { fp.reveal = 0; fp.glow = 1 } }
    PauseAnimation { duration: 200 }
  }

  // A no-match: the ridges fill with the error color and shake once.
  SequentialAnimation {
    id: retry

    NumberAnimation { target: fp; property: "reveal"; to: 1; duration: 120; easing.type: Easing.OutCubic }
    NumberAnimation { target: fp; property: "shake"; to: -6; duration: 50; easing.type: Easing.OutQuad }
    NumberAnimation { target: fp; property: "shake"; to: 5; duration: 70; easing.type: Easing.OutQuad }
    NumberAnimation { target: fp; property: "shake"; to: -3; duration: 60; easing.type: Easing.OutQuad }
    NumberAnimation { target: fp; property: "shake"; to: 0; duration: 50; easing.type: Easing.OutQuad }
  }

  // A match: the accent fills the ridges, which give way to a check mark.
  SequentialAnimation {
    id: success

    ScriptAction { script: fp.glow = 1 }
    NumberAnimation { target: fp; property: "reveal"; to: 1; duration: 180; easing.type: Easing.OutCubic }
    ParallelAnimation {
      NumberAnimation { target: ridgesLayer; property: "opacity"; to: 0; duration: 120; easing.type: Easing.OutCubic }
      NumberAnimation { target: check; property: "opacity"; to: 1; duration: 200; easing.type: Easing.OutCubic }
      NumberAnimation { target: check; property: "scale"; to: 1; duration: 220; easing.type: Easing.Bezier; easing.bezierCurve: [0.23, 1, 0.32, 1, 1, 1] }
    }
  }
}
