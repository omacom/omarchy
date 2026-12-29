import QtQuick
import qs.Commons

// What Omi says: one short line in a box of the cards' own style, with a
// small step pointing at Omi: down, or left when it sits beside Omi. It types
// itself out when it changes.
Item {
  id: says

  property var tones
  property string text: ""
  // How far in the pointer is.
  property real tip: Style.space(26)
  // To Omi's right, the box wraps its words within widest.
  property bool beside: false
  property real widest: 0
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
  function escaped(words) {
    return words.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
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
    width: Math.ceil(says.beside ? full.contentWidth : full.implicitWidth) + 2 * Style.space(12)
    // From one line to the next; the first one is there at its size.
    Behavior on width { enabled: says.opacity === 1; NumberAnimation { duration: Style.duration(240); easing.type: Easing.OutQuint } }
    height: says.beside ? full.contentHeight + Style.space(16) : Style.space(32)
    color: says.tones.background
    border.width: 1
    border.color: says.tones.line

    // The whole line, for its width: the box doesn't grow with the typing.
    Text {
      id: full
      visible: false
      text: says.shownText
      textFormat: Text.PlainText
      font: line.font
      lineHeight: line.lineHeight
      lineHeightMode: line.lineHeightMode
      width: says.beside ? says.widest - 2 * Style.space(12) : implicitWidth
      wrapMode: says.beside ? Text.Wrap : Text.NoWrap
    }
    Words {
      id: line
      tones: says.tones
      x: Style.space(12)
      anchors.verticalCenter: parent.verticalCenter
      // Wrapped, the rest of the line is there unseen, so a word being typed
      // doesn't start on one row and jump to the next.
      width: says.beside ? full.width : implicitWidth
      wrapMode: full.wrapMode
      textFormat: says.beside ? Text.StyledText : Text.PlainText
      text: says.beside
        ? says.escaped(says.shownText.slice(0, says.typed)) + '<font color="#00000000">' + says.escaped(says.shownText.slice(says.typed)) + "</font>"
        : says.shownText.slice(0, says.typed)
    }
  }

  // The pointer: two pixel steps, open into the box.
  Repeater {
    model: [[10, 0], [4, 1]]
    delegate: Item {
      required property var modelData
      readonly property real step: Style.space(3)
      readonly property real across: Style.space(modelData[0])
      x: says.beside ? -(modelData[1] + 1) * step : Math.round(says.tip - width / 2)
      y: says.beside ? Math.round((box.height - height) / 2) : box.height - 1 + modelData[1] * step
      width: says.beside ? step + 1 : across
      height: says.beside ? across : step + 1
      Rectangle { anchors.fill: parent; color: says.tones.line }
      Rectangle {
        x: 1
        y: says.beside ? 1 : 0
        width: parent.width - (says.beside ? 1 : 2)
        height: parent.height - (says.beside ? 2 : 1)
        color: says.tones.background
      }
    }
  }
}
