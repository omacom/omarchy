import QtQuick
import qs.Commons
import qs.Commons as Commons
import "KeyCaps.js" as KeyCaps

// One key, standing up from the screen until it is pressed.
Item {
  id: root

  required property string key
  property bool highlighted: false
  property bool pressed: false
  property real size: Style.space(72)

  readonly property string label: KeyCaps.label(key)
  readonly property string icon: KeyCaps.icon(label)
  readonly property bool named: label.length > 1
  readonly property color face: Qt.alpha(highlighted ? Commons.Color.accent : Commons.Color.popups.background, 1)
  readonly property color ink: highlighted ? Commons.Color.background : Commons.Color.popups.text
  readonly property real depth: Math.round(size * 0.11)
  readonly property real radius: size * 0.18

  implicitWidth: named ? Math.max(size, name.implicitWidth + size * 0.44) : size
  implicitHeight: size + depth

  Rectangle {
    y: root.depth
    width: parent.width
    height: root.size
    radius: root.radius
    color: Util.mix(root.face, Qt.rgba(0, 0, 0, 1), 0.5)
    border.color: Util.mix(root.face, root.ink, 0.25)
    border.width: Math.max(1, Style.space(1))
  }

  Rectangle {
    y: root.pressed ? root.depth * 0.8 : 0
    width: parent.width
    height: root.size
    radius: root.radius
    border.color: Util.mix(root.face, root.ink, 0.25)
    border.width: Math.max(1, Style.space(1))
    gradient: Gradient {
      GradientStop { position: 0; color: Util.mix(root.face, Qt.rgba(1, 1, 1, 1), 0.14) }
      GradientStop { position: 1; color: root.face }
    }

    Behavior on y { NumberAnimation { duration: Style.duration(90); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }

    Text {
      visible: root.icon !== ""
      anchors { top: parent.top; right: parent.right; margins: root.size * 0.15 }
      text: root.icon
      textFormat: Text.PlainText
      color: root.ink
      font.family: root.label === "Super" ? "omarchy" : Commons.Style.fontFamily
      font.pixelSize: root.size * (root.label === "Super" ? 0.24 : 0.3)
    }

    Text {
      id: name
      x: root.icon !== "" ? root.size * 0.18 : (parent.width - width) / 2
      y: root.icon !== "" ? parent.height - height - root.size * 0.1 : (parent.height - height) / 2
      text: root.label
      textFormat: Text.PlainText
      color: root.ink
      font.family: Commons.Style.fontFamily
      font.pixelSize: root.size * (root.named ? 0.25 : 0.42)
      font.bold: true
    }
  }
}
