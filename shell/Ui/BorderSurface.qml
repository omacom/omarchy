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

  // Callers may pass either a section name (`shadowSection: "popups"`) or an
  // explicit `shadowSpec` (e.g. `Shadow.tokenSpec("controls", "field-shadows")`).
  property string shadowSection: ""
  property var shadowSpec: shadowSection ? Shadow.surfaceSpec(shadowSection) : null
  readonly property bool _hasOuterShadow: !!root.shadowSpec && !!root.shadowSpec.enabled
    && (root.shadowSpec.outerLayers ? root.shadowSpec.outerLayers.length > 0 : true)
  readonly property bool _hasInsetShadow: !!root.shadowSpec && !!root.shadowSpec.enabled
    && !!(root.shadowSpec.insetLayers && root.shadowSpec.insetLayers.length > 0)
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

  border.color: Border.canUseNative(borderSpec) ? Border.color(borderSpec) : "transparent"
  border.width: Border.canUseNative(borderSpec) ? Border.uniformWidth(borderSpec) : 0

  // First, so everything the surface holds is drawn over it, and inside the
  // border, which a Rectangle draws beneath its children.
  Loader {
    anchors.fill: parent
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
        PathSvg { path: Geometry.surfacePath(root.width, root.height, root.effectiveRadius, root.roundingPower, root.border.width) }
      }
    }
  }

  Loader {
    anchors.fill: parent
    z: -1
    active: root._hasOuterShadow
    sourceComponent: SurfaceShadow {
      spec: root.shadowSpec
      radius: root.radius
      roundingPower: root.roundingPower
    }
  }

  Loader {
    anchors.fill: parent
    z: 99999
    active: root._hasInsetShadow
    sourceComponent: SurfaceShadow {
      spec: root.shadowSpec
      inset: true
      radius: root.radius
      roundingPower: root.roundingPower
    }
  }

  Loader {
    anchors.fill: parent
    active: root.usesOverlayBorder

    sourceComponent: BorderOverlay {
      anchors.fill: parent
      radius: root.effectiveRadius
      roundingPower: root.roundingPower
      borderSpec: root.borderSpec
    }
  }
}
