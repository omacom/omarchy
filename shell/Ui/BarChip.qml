import QtQuick
import qs.Commons
import qs.Commons as Commons

// What a labelled item on the bar stands on: nothing at rest, a soft tint under
// the pointer and while it's the one in use. A theme can give them
// an edge, and another for the one in use.
BorderSurface {
  id: root

  property color ink: Commons.Color.bar.text
  property bool lit: false
  property bool hovered: false

  // Its own width alone: the bar's belongs to the bar.
  readonly property string edge: lit ? "active-item-border" : "item-border"
  borderSpec: Border.value("bar", edge) === "" ? Border.none()
    : Border.withWidth(Border.surfaceSpec("bar", edge, "transparent", 0), Border.value("bar", edge + "-width") || 1)
  radius: Border.isNone(borderSpec) ? Math.max(Style.cornerRadius, Style.space(4)) : Style.cornerRadius
  color: Util.alpha(ink, lit ? 0.14 : hovered ? 0.08 : 0)

  Behavior on color { ColorAnimation { duration: Style.duration(120) } }
}
