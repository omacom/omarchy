import QtQuick
import qs.Commons
import qs.Commons as Commons

// What a labelled item on the bar stands on: nothing at rest, a soft tint under
// the pointer and while it's the one in use.
CornerRectangle {
  id: root

  property color ink: Commons.Color.bar.text
  property bool lit: false
  property bool hovered: false

  radius: Math.max(Style.cornerRadius, Style.space(4))
  color: Util.alpha(ink, lit ? 0.14 : hovered ? 0.08 : 0)

  Behavior on color { ColorAnimation { duration: Style.duration(120) } }
}
