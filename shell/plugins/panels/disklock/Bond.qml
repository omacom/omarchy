import QtQuick
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons

// The disk as three open rings around this computer's chip. While the disk
// changes the rings turn like tumblers, each carrying a short lit arc. Locked,
// they close and light up from the outside in, and the chip seals with a
// keyhole. Turning the lock off runs the same thing backwards.
Item {
  id: bond

  // Whether the disk is locked to the chip, and whether that is changing now.
  property bool locked: false
  property bool working: false
  // The chip refused: a wrong password, or the change failed.
  property bool refused: false
  // Off while the panel is hidden, so a new state is simply there on opening.
  property bool animated: true

  property color tone: refused ? "#ff6b6b" : Commons.Color.accent
  readonly property color unlit: Qt.rgba(1, 1, 1, 0.3)
  // Degrees the tumblers have turned. It only ever grows, so a second try
  // carries on from where the first one stopped.
  property real turned: 0

  // One step of the change: later for the parts nearer the chip.
  component Step: SequentialAnimation {
    property int order: 0
    PauseAnimation { duration: Style.duration(70 * order) }
    NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic }
  }

  FrameAnimation {
    running: bond.working && bond.animated && !Style.reduceMotion
    onTriggered: bond.turned += frameTime * 60
  }

  Behavior on tone {
    enabled: bond.animated
    ColorAnimation { duration: Style.duration(160); easing.type: Easing.InOutQuad }
  }

  // Drawn on a 48-unit grid and scaled up, strokes and all.
  Item {
    width: 48
    height: 48
    transform: Scale { xScale: bond.width / 48; yScale: bond.height / 48 }

    Repeater {
      // Each ring's radius, where its gap rests, and how fast it turns.
      model: [
        { radius: 12.5, rest: 20, speed: 1.5 },
        { radius: 17.5, rest: 150, speed: -1 },
        { radius: 22.5, rest: 265, speed: 0.6 }
      ]

      Shape {
        id: ring
        required property var modelData
        required property int index
        // How much of the ring is lit, and how far its gap stands open, 0 to 1.
        property real lit: bond.working ? 0.2 : bond.locked ? 1 : 0
        property real gap: bond.locked && !bond.working ? 0 : 1

        Behavior on lit { enabled: bond.animated; Step { order: 2 - ring.index } }
        Behavior on gap { enabled: bond.animated; Step { order: 2 - ring.index } }

        anchors.fill: parent
        rotation: modelData.rest + bond.turned * modelData.speed
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
          strokeWidth: 1.1
          strokeColor: bond.unlit
          fillColor: "transparent"
          capStyle: ShapePath.RoundCap
          PathAngleArc {
            centerX: 24; centerY: 24
            radiusX: ring.modelData.radius; radiusY: ring.modelData.radius
            sweepAngle: 360 - 56 * ring.gap
          }
        }
        ShapePath {
          strokeWidth: 1.1
          strokeColor: ring.lit > 0.005 ? Commons.Color.accent : "transparent"
          fillColor: "transparent"
          capStyle: ShapePath.RoundCap
          PathAngleArc {
            centerX: 24; centerY: 24
            radiusX: ring.modelData.radius; radiusY: ring.modelData.radius
            sweepAngle: 360 * ring.lit
          }
        }
      }
    }

    Shape {
      id: chip
      // Hollow while the disk is free, solid with a keyhole once it is locked.
      property real sealed: bond.locked && !bond.working ? 1 : 0

      Behavior on sealed { enabled: bond.animated; Step { order: 3 } }

      anchors.fill: parent
      preferredRendererType: Shape.CurveRenderer

      ShapePath {
        strokeWidth: 1.1
        strokeColor: bond.tone
        fillColor: Qt.alpha(bond.tone, chip.sealed)
        joinStyle: ShapePath.RoundJoin
        PathRectangle { x: 18.5; y: 18.5; width: 11; height: 11; radius: 2 }
      }
      // Two pins on every side.
      ShapePath {
        strokeWidth: 1.1
        strokeColor: bond.tone
        fillColor: "transparent"
        capStyle: ShapePath.RoundCap
        PathSvg { path: "M22 18.5V16.2M26 18.5V16.2M22 29.5V31.8M26 29.5V31.8M18.5 22H16.2M18.5 26H16.2M29.5 22H31.8M29.5 26H31.8" }
      }
      ShapePath {
        strokeWidth: 0
        strokeColor: "transparent"
        fillColor: Qt.rgba(0, 0, 0, 0.85 * chip.sealed)
        PathSvg { path: "M24 20.9A1.7 1.7 0 0 1 24.85 24.07L25.4 27.1H22.6L23.15 24.07A1.7 1.7 0 0 1 24 20.9Z" }
      }
    }
  }
}
