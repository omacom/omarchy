import QtQuick
import QtQuick.Shapes
import qs.Commons
import "../Commons/BorderGeometry.js" as Geometry

// Visual-only border renderer. It draws closed side-run contours, or a
// compound winding path for all four sides, so asymmetric/gradient borders
// do not require touching odd-even paths. Flat uniform borders use Rectangle.border.
Item {
  id: root

  property var borderSpec: Border.none()
  property real radius: 0

  readonly property var _widths: borderSpec && borderSpec.widths ? borderSpec.widths : Geometry.parseWidthSpec(0, 0)
  readonly property bool hasBorder: Geometry.maxWidth(_widths) > 0
  readonly property var _bevel: Geometry.bevelRings(borderSpec ? borderSpec.bevel : [])
  readonly property var _gradient: borderSpec && borderSpec.gradient ? borderSpec.gradient : ({ colors: [], angle: 0, enabled: false })
  readonly property var _colors: _gradient.enabled ? _gradient.colors : [Border.color(borderSpec), Border.color(borderSpec)]
  readonly property var _endpoints: Geometry.gradientEndpoints(width, height, _gradient.angle || 0)
  readonly property string _path: Geometry.ringPath(width, height, radius, _widths)

  visible: hasBorder && width > 0 && height > 0
  anchors.fill: parent
  z: 100000

  // A bevel is square and made of whole strips: the light ones first, and the
  // dark ones over their ends, which is how the corners of one meet.
  Repeater {
    model: root._bevel

    Item {
      id: ring

      required property int index
      required property var modelData
      readonly property real topLine: line(root._widths.top)
      readonly property real rightLine: line(root._widths.right)
      readonly property real bottomLine: line(root._widths.bottom)
      readonly property real leftLine: line(root._widths.left)

      // Each ring takes its share of a side's width, and none of a side without.
      function line(width) {
        return width > 0 ? Math.max(1, Math.round(width / root._bevel.length)) : 0
      }

      anchors.fill: parent
      anchors.topMargin: index * topLine
      anchors.rightMargin: index * rightLine
      anchors.bottomMargin: index * bottomLine
      anchors.leftMargin: index * leftLine

      Rectangle { width: parent.width; height: ring.topLine; color: ring.modelData.light }
      Rectangle { width: ring.leftLine; height: parent.height; color: ring.modelData.light }
      Rectangle { y: parent.height - height; width: parent.width; height: ring.bottomLine; color: ring.modelData.dark }
      Rectangle { x: parent.width - width; width: ring.rightLine; height: parent.height; color: ring.modelData.dark }
    }
  }

  Shape {
    visible: root._bevel.length === 0
    anchors.fill: parent
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      fillRule: ShapePath.WindingFill
      strokeWidth: 0
      fillGradient: LinearGradient {
        x1: root._endpoints.x1
        y1: root._endpoints.y1
        x2: root._endpoints.x2
        y2: root._endpoints.y2

        GradientStop { position: Geometry.stopPosition(root._colors, 0); color: Geometry.stopColor(root._colors, 0) }
        GradientStop { position: Geometry.stopPosition(root._colors, 1); color: Geometry.stopColor(root._colors, 1) }
        GradientStop { position: Geometry.stopPosition(root._colors, 2); color: Geometry.stopColor(root._colors, 2) }
        GradientStop { position: Geometry.stopPosition(root._colors, 3); color: Geometry.stopColor(root._colors, 3) }
        GradientStop { position: Geometry.stopPosition(root._colors, 4); color: Geometry.stopColor(root._colors, 4) }
        GradientStop { position: Geometry.stopPosition(root._colors, 5); color: Geometry.stopColor(root._colors, 5) }
        GradientStop { position: Geometry.stopPosition(root._colors, 6); color: Geometry.stopColor(root._colors, 6) }
        GradientStop { position: Geometry.stopPosition(root._colors, 7); color: Geometry.stopColor(root._colors, 7) }
        GradientStop { position: Geometry.stopPosition(root._colors, 8); color: Geometry.stopColor(root._colors, 8) }
        GradientStop { position: Geometry.stopPosition(root._colors, 9); color: Geometry.stopColor(root._colors, 9) }
      }

      PathSvg { path: root._path }
    }
  }
}
