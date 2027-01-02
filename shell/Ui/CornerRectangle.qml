import QtQuick
import QtQuick.Shapes
import qs.Commons
import "../Commons/BorderGeometry.js" as Geometry

// Theme-shaped Rectangle replacement. Intentional circles and pills should
// remain Rectangles, or explicitly set roundingPower: 2.
Item {
  id: root

  antialiasing: true

  // Own these properties rather than aliasing the backing Rectangle: bindings
  // such as radius: parent.radius must resolve in the caller's item context.
  property color color: "white"
  property real radius: 0
  component BorderProperties: QtObject {
    property color color: "black"
    property real width: 0
  }
  readonly property BorderProperties border: BorderProperties {}
  // A gradient from Commons.Color, such as menu.backgroundGradient, drawn in
  // place of the color. Null keeps the color.
  property var fillGradient: null
  property real roundingPower: Style.cornerRoundingPower
  readonly property real effectiveRadius: Geometry.effectiveRadius(radius, roundingPower)
  readonly property bool customCorners: radius > 0 && Geometry.roundingPower(roundingPower) !== 2
  // What a native Rectangle cannot draw goes through a Shape.
  readonly property bool drawsShape: customCorners || !!fillGradient
  // Like a native Rectangle, a translucent border doesn't show the fill. An
  // opaque one covers it, which leaves no seam between the two, and an
  // invisible one isn't there. The fill starts where the drawn border ends.
  readonly property real drawnBorderWidth: Geometry.gridWidth(border.width, gridScale)
  readonly property real fillInset: border.color.a > 0 && border.color.a < 1 ? drawnBorderWidth : 0

  // Where the surface is drawn, in its own coordinates. At a fractional scale
  // most items start or end partway into a physical pixel, which would split a
  // border's line over two on some sides, and a clip around the item would cut
  // one of them off. A bordered surface is drawn out to whole pixels instead,
  // while its layout stays put.
  property bool drawsBorder: border.width > 0
  readonly property real gridScale: drawsBorder ? PixelGrid.scaleFor(root) : 1
  readonly property rect drawn: {
    if (gridScale === 1) return Qt.rect(0, 0, width, height)
    var at = PixelGrid.positionOf(root)
    var x = PixelGrid.start(at.x, gridScale), y = PixelGrid.start(at.y, gridScale)
    return Qt.rect(x - at.x, y - at.y,
      PixelGrid.end(at.x + width, x, gridScale) - x, PixelGrid.end(at.y + height, y, gridScale) - y)
  }

  Rectangle {
    x: root.drawn.x
    y: root.drawn.y
    width: root.drawn.width
    height: root.drawn.height
    visible: !root.drawsShape
    color: root.color
    radius: root.radius
    border.color: root.border.color
    border.width: root.border.width
    antialiasing: root.antialiasing
  }

  Loader {
    x: root.drawn.x
    y: root.drawn.y
    width: root.drawn.width
    height: root.drawn.height
    active: root.drawsShape
    sourceComponent: Item {
      Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer
        LinearGradient {
          id: gradient
          readonly property var ends: Geometry.gradientEndpoints(root.drawn.width, root.drawn.height, root.fillGradient?.angle ?? 0)
          x1: ends.x1
          y1: ends.y1
          x2: ends.x2
          y2: ends.y2

          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 0); color: Geometry.stopColor(root.fillGradient?.colors, 0) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 1); color: Geometry.stopColor(root.fillGradient?.colors, 1) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 2); color: Geometry.stopColor(root.fillGradient?.colors, 2) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 3); color: Geometry.stopColor(root.fillGradient?.colors, 3) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 4); color: Geometry.stopColor(root.fillGradient?.colors, 4) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 5); color: Geometry.stopColor(root.fillGradient?.colors, 5) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 6); color: Geometry.stopColor(root.fillGradient?.colors, 6) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 7); color: Geometry.stopColor(root.fillGradient?.colors, 7) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 8); color: Geometry.stopColor(root.fillGradient?.colors, 8) }
          GradientStop { position: Geometry.stopPosition(root.fillGradient?.colors, 9); color: Geometry.stopColor(root.fillGradient?.colors, 9) }
        }

        ShapePath {
          strokeWidth: 0
          fillColor: root.color
          fillGradient: root.fillGradient ? gradient : null
          PathSvg { path: Geometry.surfacePath(root.drawn.width, root.drawn.height, root.effectiveRadius, root.roundingPower, root.fillInset) }
        }
      }

      Loader {
        anchors.fill: parent
        active: root.border.width > 0
        sourceComponent: BorderOverlay {
          radius: root.effectiveRadius
          roundingPower: root.roundingPower
          borderSpec: ({ color: root.border.color, widths: Geometry.parseWidthSpec(root.drawnBorderWidth, 0) })
        }
      }
    }
  }
}
