import QtQuick
import QtQuick.Shapes
import qs.Commons
import "../Commons/BorderGeometry.js" as Geometry

// Item-based surface with Omarchy border specs. Its color/radius/border
// subset is Rectangle-like, but it is not a Rectangle: plugins using
// Rectangle-only properties (gradient, corner radii, border.pixelAligned,
// antialiasing) must use a native Rectangle instead. Native flat/uniform
// borders stay cheap; gradients and per-side widths use BorderOverlay.
CornerRectangle {
  id: root

  // Opt in only on outer cards, never ordinary controls or the bar.
  property string shadowSection: ""
  readonly property var shadowSpec: shadowSection ? Shadow.surfaceSpec(shadowSection) : null
  property var borderSpec: Border.none()
  // Lines over the fill, from Border.texture(section).
  property var texture: null
  property real padding: 0
  property real topPadding: padding
  property real rightPadding: padding
  property real bottomPadding: padding
  property real leftPadding: padding

  readonly property real borderTop: Border.top(borderSpec)
  readonly property real borderRight: Border.right(borderSpec)
  readonly property real borderBottom: Border.bottom(borderSpec)
  readonly property real borderLeft: Border.left(borderSpec)
  readonly property real contentTopInset: borderTop + topPadding
  readonly property real contentRightInset: borderRight + rightPadding
  readonly property real contentBottomInset: borderBottom + bottomPadding
  readonly property real contentLeftInset: borderLeft + leftPadding
  readonly property bool usesOverlayBorder: Border.needsOverlay(borderSpec)

  drawsBorder: !Border.isNone(borderSpec)
  // A bevel and a picture frame are laid out in whole logical pixels.
  readonly property var overlaySpec: gridScale === 1 || borderSpec?.image || Geometry.bevelRings(borderSpec?.bevel).length > 0
    ? borderSpec
    : Object.assign({}, borderSpec, { widths: Geometry.gridWidths(borderSpec?.widths, gridScale) })

  border.color: Border.canUseNative(borderSpec) ? Border.color(borderSpec) : "transparent"
  border.width: Border.canUseNative(borderSpec) ? Border.uniformWidth(borderSpec) : 0

  // First, so everything the surface holds is drawn over it, and inside the
  // border, which a Rectangle draws beneath its children.
  Loader {
    x: root.drawn.x
    y: root.drawn.y
    width: root.drawn.width
    height: root.drawn.height
    active: !!root.texture

    sourceComponent: Shape {
      preferredRendererType: Shape.CurveRenderer

      ShapePath {
        strokeWidth: 0
        fillGradient: LinearGradient {
          y1: root.border.width
          y2: y1 + root.texture.size * 2
          spread: ShapeGradient.RepeatSpread

          // Qt puts a stop before another at the same place, so these are a hair apart.
          GradientStop { position: 0; color: root.texture.colors[0] }
          GradientStop { position: 0.499; color: root.texture.colors[0] }
          GradientStop { position: 0.501; color: root.texture.colors[1] }
          GradientStop { position: 1; color: root.texture.colors[1] }
        }
        PathSvg { path: Geometry.surfacePath(root.drawn.width, root.drawn.height, root.effectiveRadius, root.roundingPower, root.drawnBorderWidth) }
      }
    }
  }

  Loader {
    anchors.fill: parent
    z: -1
    active: root.shadowSpec !== null && root.shadowSpec.enabled
    sourceComponent: SurfaceShadow {
      spec: root.shadowSpec
      radius: root.radius
      roundingPower: root.roundingPower
    }
  }

  Loader {
    x: root.drawn.x
    y: root.drawn.y
    width: root.drawn.width
    height: root.drawn.height
    active: root.usesOverlayBorder

    sourceComponent: BorderOverlay {
      anchors.fill: parent
      radius: root.effectiveRadius
      roundingPower: root.roundingPower
      borderSpec: root.overlaySpec
    }
  }
}
