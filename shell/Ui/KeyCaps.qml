import QtQuick
import qs.Commons

// A hotkey, drawn as the keys to press. "← ↑ ↓ →" is the four arrow keys, where they sit on a keyboard.
Row {
  id: root

  property var keys: []
  property bool highlighted: false
  property bool pressed: false

  spacing: Style.space(10)
  LayoutMirroring.enabled: false
  LayoutMirroring.childrenInherit: true

  Repeater {
    model: root.keys

    Loader {
      id: slot
      required property string modelData
      sourceComponent: modelData.indexOf(" ") > 0 && modelData.indexOf("↑") >= 0 ? arrows : cap

      Component {
        id: cap
        KeyCap { key: slot.modelData; highlighted: root.highlighted; pressed: root.pressed }
      }

      Component {
        id: arrows
        Item {
          readonly property real half: Style.space(37)
          implicitWidth: 3 * half + 2 * Style.space(4)
          implicitHeight: up.implicitHeight + half

          KeyCap { id: up; key: "↑"; size: parent.half; x: size + Style.space(4); highlighted: root.highlighted; pressed: root.pressed }
          Repeater {
            model: ["←", "↓", "→"]
            KeyCap {
              required property string modelData
              required property int index
              key: modelData
              size: parent.half
              x: index * (size + Style.space(4))
              y: size
              highlighted: root.highlighted
              pressed: root.pressed
            }
          }
        }
      }
    }
  }
}
