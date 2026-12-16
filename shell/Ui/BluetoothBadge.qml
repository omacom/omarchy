import QtQuick
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons

// A round Bluetooth badge on the bottom-left of an output glyph's ink, so the
// volume OSD and the audio panel can show that sound is going to a Bluetooth
// device. Make it a child of the glyph's Text and pass that Text as `glyph`.
//
// The rune is a stroked path rather than the Nerd Font glyph, whose hairline
// strokes vanish at badge size. The disc is ringed in the surface colour so it
// reads as cut out of the icon underneath.
BorderSurface {
  id: root

  required property Text glyph
  property color runeColor: Commons.Color.background
  property color ringColor: Commons.Color.background

  readonly property rect ink: inkMetrics.tightBoundingRect

  width: Math.round(root.glyph.font.pixelSize * 0.66)
  height: width
  radius: width / 2
  x: Math.round(root.ink.x - width * 0.4)
  y: Math.round(root.glyph.baselineOffset + root.ink.y + root.ink.height - height * 0.6)
  color: Commons.Color.foreground
  borderSpec: Border.flat(root.ringColor, Math.max(2, Style.space(2)))

  TextMetrics {
    id: inkMetrics
    font: root.glyph.font
    text: root.glyph.text
  }

  // The rune in a 24-unit box: it spans 7-17 across and 2-22 down.
  Shape {
    id: rune
    readonly property real unit: root.width * 0.62 / 20
    readonly property var points: [[7, 7], [17, 17], [12, 22], [12, 2], [17, 7], [7, 17]]
    width: 24 * unit
    height: 24 * unit
    anchors.centerIn: parent
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      strokeColor: root.runeColor
      strokeWidth: rune.unit * 3
      fillColor: "transparent"
      capStyle: ShapePath.RoundCap
      joinStyle: ShapePath.RoundJoin
      PathPolyline {
        path: rune.points.map(function(p) { return Qt.point(p[0] * rune.unit, p[1] * rune.unit) })
      }
    }
  }
}
