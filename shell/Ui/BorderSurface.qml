import QtQuick
import qs.Commons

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

  border.color: Border.canUseNative(borderSpec) ? Border.color(borderSpec) : "transparent"
  border.width: Border.canUseNative(borderSpec) ? Border.uniformWidth(borderSpec) : 0

  // First, so everything the surface holds is drawn over it, and inside the
  // border, which a Rectangle draws beneath its children.
  Loader {
    anchors.fill: parent
    anchors.margins: root.border.width
    anchors.topMargin: Math.max(root.radius, root.border.width)
    anchors.bottomMargin: anchors.topMargin
    active: !!root.texture

    // One small tile the GPU repeats. It stops short of rounded corners, which
    // it would fill square.
    sourceComponent: Image {
      readonly property int size: root.texture.size

      source: "data:image/svg+xml;utf8," + encodeURIComponent("<svg xmlns='http://www.w3.org/2000/svg' width='8' height='" + size * 2 + "'>"
        + "<rect width='8' height='" + size + "' fill='" + root.texture.colors[0] + "'/>"
        + "<rect y='" + size + "' width='8' height='" + size + "' fill='" + root.texture.colors[1] + "'/></svg>")
      fillMode: Image.Tile
      smooth: false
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
