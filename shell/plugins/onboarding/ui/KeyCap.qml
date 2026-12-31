import QtQuick
import qs.Commons

// One key, drawn as a key cap. `big` is the 40 s idle hint, and the Super key's step.
Rectangle {
  id: cap

  property var tones
  property string label: ""
  property bool big: false
  property bool lit: false
  // Outlined in the accent: the key to look for.
  property bool marked: false

  implicitWidth: Math.max(implicitHeight, text.implicitWidth + 2 * Style.space(big ? 10 : 7))
  implicitHeight: Style.space(big ? 32 : 22)
  radius: Style.space(4)
  color: lit ? tones.accent : Qt.rgba(tones.accent.r, tones.accent.g, tones.accent.b, 0)
  border.width: 1
  border.color: lit || marked ? tones.accent : tones.over(tones.foreground, 0.35)

  Behavior on implicitHeight { NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic } }
  Behavior on color { ColorAnimation { duration: Style.duration(160) } }

  Words {
    id: text
    anchors.centerIn: parent
    tones: cap.tones
    level: "key"
    text: cap.label
    color: cap.lit ? cap.tones.accentInk : cap.marked ? cap.tones.accent : cap.tones.foreground
    font.pixelSize: cap.big ? Style.font.subtitle : Style.font.bodySmall
  }
}
