import QtQuick
import qs.Commons
import qs.Ui

// A mark beside the name when the numbers aren't current, with why and
// what to do on hover.
Text {
  id: noteMark
  required property var panel
  property var record: null
  readonly property string message: panel.usageNote(record)
  visible: message !== ""
  text: "󰋽"
  textFormat: Text.PlainText
  color: panel.dim
  font.family: panel.fontFamily
  font.pixelSize: Style.font.caption

  HoverHandler { id: noteHover }

  PanelToolTip {
    visible: noteHover.hovered && noteMark.visible
    // Capped through implicitWidth, which the tooltip centers itself by.
    implicitWidth: Math.min(implicitContentWidth + leftPadding + rightPadding, Style.space(320))
    text: noteMark.message
  }
}
