import QtQuick
import qs.Commons

// A button that is a word: outlined, or filled for the main one. With `keyed`
// it takes the keyboard's focus; the corner card's never do. The key that does
// the same shows in its tooltip.
PlainButton {
  id: button

  property string text: ""
  property bool filled: false
  property bool keyed: false
  label: text
  tipped: key !== ""
  tipLabel: ""
  restColor: filled ? tones.accentInk : tones.foreground
  ringed: keyed
  activeFocusOnTab: keyed
  implicitWidth: word.implicitWidth + 2 * Style.space(14)

  readonly property color face: filled && hot ? tones.background : ink

  Keys.enabled: keyed
  Keys.onReturnPressed: clicked()
  Keys.onEnterPressed: clicked()
  Keys.onSpacePressed: clicked()

  Rectangle {
    anchors.fill: parent
    // Inside the ring its focus draws.
    anchors.margins: button.keyed && button.activeFocus ? 3 : 0
    color: !button.filled ? "transparent" : button.hot ? button.tones.foreground : button.tones.accent
    border.width: button.filled ? 0 : 1
    border.color: button.hot ? button.tones.foreground : button.tones.line
  }
  // Only the main one is heavy.
  Words {
    id: word
    anchors.centerIn: parent
    tones: button.tones
    text: button.text
    color: button.face
    font.weight: button.filled ? Font.DemiBold : Font.Normal
  }
}
