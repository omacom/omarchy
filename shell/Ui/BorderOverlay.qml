import QtQuick
import QtQuick.Shapes
import "../Commons"
import "../Commons/BorderGeometry.js" as Geometry

// Visual-only border renderer. It draws closed side-run contours, or a
// compound winding path for all four sides, so asymmetric/gradient borders
// do not require touching odd-even paths. Flat uniform borders use Rectangle.border.
Item {
  id: root

  property var borderSpec: Border.none()
  property real radius: 0
  property real roundingPower: 2

  readonly property var _widths: borderSpec && borderSpec.widths ? borderSpec.widths : Geometry.parseWidthSpec(0, 0)
  readonly property bool hasBorder: Geometry.maxWidth(_widths) > 0
  readonly property var _bevel: radius > 0 ? [] : Geometry.bevelRings(borderSpec ? borderSpec.bevel : [])
  readonly property var _gradient: borderSpec && borderSpec.gradient ? borderSpec.gradient : ({ colors: [], angle: 0, enabled: false })
  readonly property var _colors: _gradient.enabled ? _gradient.colors : [Border.color(borderSpec), Border.color(borderSpec)]
  readonly property var _endpoints: Geometry.gradientEndpoints(width, height, _gradient.angle || 0)
  readonly property string _path: _bevel.length > 0 ? "" : Geometry.ringPath(width, height, radius, _widths, roundingPower)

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
      readonly property real topLine: edge(root._widths.top, index + 1) - edge(root._widths.top, index)
      readonly property real rightLine: edge(root._widths.right, index + 1) - edge(root._widths.right, index)
      readonly property real bottomLine: edge(root._widths.bottom, index + 1) - edge(root._widths.bottom, index)
      readonly property real leftLine: edge(root._widths.left, index + 1) - edge(root._widths.left, index)

      // Where a ring starts on a side: the rings share its width out, so they
      // never reach past it.
      function edge(width, ring) {
        return Math.round(width * ring / root._bevel.length)
      }

      anchors.fill: parent
      anchors.topMargin: edge(root._widths.top, index)
      anchors.rightMargin: edge(root._widths.right, index)
      anchors.bottomMargin: edge(root._widths.bottom, index)
      anchors.leftMargin: edge(root._widths.left, index)
      clip: true

      Rectangle { width: parent.width; height: ring.topLine; color: ring.modelData.light }
      Rectangle { width: ring.leftLine; height: parent.height; color: ring.modelData.light }
      Rectangle { y: parent.height - height; width: parent.width; height: ring.bottomLine; color: ring.modelData.dark }
      Rectangle { x: parent.width - width; width: ring.rightLine; height: parent.height; color: ring.modelData.dark }
    }
  }

  // Drawn at twice its size, as omarchy-theme-unpack makes it, and halved here.
  Loader {
    active: !!root.borderSpec?.image

    sourceComponent: BorderImage {
      width: root.width * 2
      height: root.height * 2
      scale: 0.5
      transformOrigin: Item.TopLeft
      source: root.borderSpec.image
      border { top: root._widths.top * 2; right: root._widths.right * 2; bottom: root._widths.bottom * 2; left: root._widths.left * 2 }
      horizontalTileMode: BorderImage.Round
      verticalTileMode: BorderImage.Round
    }
  }

  Shape {
    visible: root._bevel.length === 0 && !root.borderSpec?.image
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
