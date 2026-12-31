import QtQuick
import qs.Commons

// A button's label and its key, above it while it's pointed at. Beside a label
// the key is in brackets: "Back [Ctrl + ←]".
Rectangle {
  id: tip

  property var tones
  property string text: ""
  property string key: ""
  // In line with the button's right edge, for one by the edge of the screen.
  property bool flush: false
  property bool shown: false

  x: flush ? parent.width - width : (parent.width - width) / 2
  anchors.bottom: parent.top
  anchors.bottomMargin: Style.space(10)
  width: words.width + 2 * Style.space(8)
  height: words.height + 2 * Style.space(4)
  color: tones.foreground
  opacity: shown && text + key !== "" ? 1 : 0
  visible: opacity > 0
  Behavior on opacity { NumberAnimation { duration: Style.duration(150) } }

  Row {
    id: words
    anchors.centerIn: parent
    spacing: Style.space(8)
    Words {
      visible: text !== ""
      tones: tip.tones
      level: "key"
      text: tip.text
      color: tip.tones.background
    }
    Words {
      visible: text !== ""
      tones: tip.tones
      level: "key"
      text: tip.key !== "" && tip.text !== "" ? "[" + tip.key + "]" : tip.key
      color: tip.tones.background
      opacity: tip.text !== "" ? 0.7 : 1
    }
  }
}
