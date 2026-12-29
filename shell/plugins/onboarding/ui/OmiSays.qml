import QtQuick
import qs.Commons

// What Omi says: one short line in a box of the cards' own style, with a
// small step pointing down at Omi. It types itself out when it changes.
Item {
  id: says

  property var tones
  property string text: ""
  // How far in the pointer is.
  property real tip: Style.space(26)
  // Keeps its words while it fades out.
  property string shownText: ""
  property int typed: 0

  width: box.width
  height: box.height
  opacity: text !== "" ? 1 : 0
  visible: opacity > 0
  Behavior on opacity { NumberAnimation { duration: Style.duration(200) } }

  Accessible.role: Accessible.StaticText
  Accessible.name: text

  function speak() {
    if (text === "") return;
    typing.stop();
    shownText = text;
    typed = Style.reduceMotion ? text.length : 0;
    if (!Style.reduceMotion) typing.start();
  }
  onTextChanged: speak()
  Component.onCompleted: speak()

  Timer {
    id: typing
    interval: 28
    repeat: true
    onTriggered: {
      says.typed++;
      if (says.typed >= says.shownText.length) stop();
    }
  }

  Rectangle {
    id: box
    width: full.implicitWidth + 2 * Style.space(12)
    // From one line to the next; the first one is there at its size.
    Behavior on width { enabled: says.opacity === 1; NumberAnimation { duration: Style.duration(240); easing.type: Easing.OutQuint } }
    height: Style.space(32)
    color: says.tones.background
    border.width: 1
    border.color: says.tones.line

    // The whole line, for its width: the box doesn't grow with the typing.
    Text { id: full; visible: false; text: says.shownText; textFormat: Text.PlainText; font: line.font }
    Words {
      id: line
      tones: says.tones
      x: Style.space(12)
      anchors.verticalCenter: parent.verticalCenter
      text: says.shownText.slice(0, says.typed)
    }
  }

  // The pointer: two pixel steps, open into the box above.
  Repeater {
    model: [[10, 0], [4, 1]]
    delegate: Item {
      required property var modelData
      readonly property real step: Style.space(3)
      x: Math.round(says.tip - width / 2)
      y: box.height - 1 + modelData[1] * step
      width: Style.space(modelData[0])
      height: step + 1
      Rectangle { anchors.fill: parent; color: says.tones.line }
      Rectangle { x: 1; width: parent.width - 2; height: parent.height - 1; color: says.tones.background }
    }
  }
}
