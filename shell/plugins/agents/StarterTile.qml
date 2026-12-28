import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// A starter: its glyph and what it makes, on a soft tile that warms to the
// accent on hover.
CornerRectangle {
  id: tile
  required property var panel
  signal clicked()
  signal hovered()
  property string glyph: ""
  property string title: ""
  property bool hasCursor: false
  readonly property bool hot: hasCursor || tileMouse.containsMouse
  implicitHeight: tileBody.implicitHeight + Style.space(20)
  radius: Style.cornerRadius
  color: hot ? panel.alpha(Commons.Color.accent, 0.14) : panel.alpha(panel.foreground, 0.05)
  onHasCursorChanged: if (hasCursor) panel.revealItem(tile)

  Row {
    id: tileBody
    anchors.centerIn: parent
    spacing: Style.space(8)

    Text {
      anchors.verticalCenter: parent.verticalCenter
      textFormat: Text.PlainText
      text: tile.glyph
      color: Commons.Color.accent
      font.family: tile.panel.fontFamily
      font.pixelSize: Style.font.heading
    }

    Text {
      anchors.verticalCenter: parent.verticalCenter
      textFormat: Text.PlainText
      text: tile.title
      color: tile.hot ? Commons.Color.accent : tile.panel.foreground
      font.family: tile.panel.fontFamily
      font.pixelSize: Style.font.body
      font.bold: true
    }
  }

  MouseArea {
    id: tileMouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onEntered: tile.hovered()
    onClicked: tile.clicked()
  }

  PanelToolTip {
    visible: tileMouse.containsMouse
    text: Commons.I18n.t("agents.startOnNew").arg(tile.title.toLowerCase())
  }
}
