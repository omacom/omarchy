import QtQuick
import qs.Commons

// How far along they are: a thin line along the bottom of a lesson's card, in as many pieces as there are steps this user gets
// (Engine.along). The ones reached are in the accent.
Item {
  id: along

  property var tones
  // {at, of}, or null for no line.
  property var place: null
  readonly property int of: place ? place.of : 0

  anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: 1 }
  height: Style.space(2)
  visible: of > 0

  Repeater {
    model: along.of
    delegate: Rectangle {
      required property int index
      readonly property real gap: Style.space(2)
      readonly property real step: (along.width + gap) / along.of
      x: Math.round(index * step)
      width: Math.round((index + 1) * step - gap) - x
      height: along.height
      color: along.tones.line
      // Fills from the left as it is reached.
      Rectangle {
        height: parent.height
        width: along.place && index < along.place.at ? parent.width : 0
        color: along.tones.accent
        Behavior on width { NumberAnimation { duration: Style.duration(420); easing.type: Easing.OutQuint } }
      }
    }
  }
}
