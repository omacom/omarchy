import QtQuick
import qs.Commons
import qs.Commons as Commons

// What a labelled item on the bar stands on: nothing at rest, a soft tint under
// the pointer and while it's the one in use. A theme can give them
// an edge and a fill, and others for the one in use.
BorderSurface {
  id: root

  property color ink: Commons.Color.bar.text
  property bool lit: false
  property bool hovered: false
  property string fill: lit ? "active-item-background" : "item-background"

  borderSpec: Border.barItemSpec(lit ? "active-item-border" : "item-border")
  readonly property real restingRadius: Border.isNone(borderSpec) ? Math.max(Style.cornerRadius, Style.space(4)) : Style.cornerRadius
  radius: restingRadius
  color: Util.alpha(ink, lit ? 0.14 : hovered ? 0.08 : 0)
  fillGradient: Commons.Color.ownFill("bar." + fill)

  Behavior on color { ColorAnimation { duration: Style.duration(120) } }

  // The color above is under a fill, so the pointer's tint goes over it.
  CornerRectangle {
    anchors.fill: parent
    visible: root.fillGradient !== null
    radius: root.radius
    color: Util.alpha(root.ink, root.hovered ? 0.12 : 0)

    Behavior on color { ColorAnimation { duration: Style.duration(120); easing.type: Easing.InOutQuad } }
  }
}
