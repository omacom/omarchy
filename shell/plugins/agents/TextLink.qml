import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// A plain-text control: dim until hovered or picked, accent when it's the
// current choice. Stands in for bordered buttons, which pile up here.
Text {
  id: link
  required property var panel
  signal clicked()
  signal hovered()
  property bool current: false
  property bool picked: false
  property string tooltip: ""
  property color idleColor: panel.dim
  property color hotColor: panel.foreground
  readonly property bool hot: linkMouse.containsMouse || picked
  onPickedChanged: if (picked) panel.revealItem(link)
  textFormat: Text.PlainText
  color: current ? Commons.Color.accent : (hot ? hotColor : idleColor)
  font.family: panel.fontFamily
  font.pixelSize: Style.font.caption
  font.bold: current
  font.underline: hot && !current

  MouseArea {
    id: linkMouse
    anchors.fill: parent
    anchors.margins: -Style.space(4)
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onEntered: link.hovered()
    onClicked: link.clicked()
  }

  PanelToolTip {
    visible: link.tooltip !== "" && linkMouse.containsMouse
    text: link.tooltip
  }
}
