import QtQuick
import qs.Commons
import qs.Ui

// Full-size 1200px preview lightbox overlay. Closed by Escape, Enter,
// Space or clicking anywhere.
Item {
  id: lightbox

  property bool active: false
  property string imageSource: ""
  property string titleText: ""
  property color scrimColor: "#cc000000"
  property color surfaceColor: "#141414"
  property color textColor: "#f5f5f5"
  property color borderColor: "#333333"
  property string fontFamily: ""
  property int cornerRadius: 8
  signal closed()

  anchors.fill: parent
  visible: active
  z: 20

  Rectangle {
    anchors.fill: parent
    color: lightbox.scrimColor
  }

  MouseArea {
    anchors.fill: parent
    // Hover and the wheel stop here: a tile under it would take the selection,
    // and with it the picture being looked at.
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: lightbox.closed()
    onWheel: function(wheel) { wheel.accepted = true }
  }

  Rectangle {
    anchors.centerIn: parent
    width: Math.min(parent.width - Style.spacing.huge * 2, Style.space(1200))
    height: Math.min(parent.height - Style.spacing.huge * 2, Math.round(width * 9 / 16))
    radius: lightbox.cornerRadius
    clip: true
    color: lightbox.surfaceColor
    border.width: 1
    border.color: lightbox.borderColor

    Image {
      anchors.fill: parent
      source: lightbox.active ? lightbox.imageSource : ""
      fillMode: Image.PreserveAspectFit
      asynchronous: true
      cache: true
    }

    Rectangle {
      visible: lightbox.titleText !== ""
      anchors.left: parent.left
      anchors.bottom: parent.bottom
      anchors.margins: Style.spacing.lg
      width: titleLabel.implicitWidth + Style.spacing.lg * 2
      height: titleLabel.implicitHeight + Style.spacing.md * 2
      radius: Math.max(2, lightbox.cornerRadius - 2)
      color: Util.alpha(lightbox.surfaceColor, 0.85)
      border.width: 1
      border.color: lightbox.borderColor

      Text {
        id: titleLabel
        textFormat: Text.PlainText
        anchors.centerIn: parent
        text: lightbox.titleText
        color: lightbox.textColor
        font.family: lightbox.fontFamily
        font.pixelSize: Style.font.bodySmall
        font.bold: true
      }
    }
  }
}
