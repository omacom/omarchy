import QtQuick
import qs.Commons

// A bare button: just its icon or letter (this item's children),
// drawn in `ink`.
Item {
  id: button

  property var tones
  property string label: ""
  // The label, with its key, also shows above it on hover.
  property bool tipped: false
  property string key: ""
  property string tipLabel: label
  property bool tipFlush: false
  property bool ringed: false
  property color restColor: tones.soft
  readonly property bool hot: enabled && mouse.containsMouse
  readonly property color ink: hot ? tones.foreground : restColor

  signal clicked()

  implicitWidth: Style.space(32)
  implicitHeight: Style.space(34)

  Accessible.role: Accessible.Button
  Accessible.name: label
  Accessible.focusable: true
  Accessible.onPressAction: clicked()

  Rectangle {
    anchors.fill: parent
    visible: button.ringed && button.activeFocus
    color: "transparent"
    border.width: 1
    border.color: button.tones.accent
  }

  Tip {
    tones: button.tones
    text: button.tipLabel
    key: button.key
    flush: button.tipFlush
    shown: button.tipped && button.hot
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: button.clicked()
  }
}
