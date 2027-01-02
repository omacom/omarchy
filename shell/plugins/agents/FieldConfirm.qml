import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Confirm button seated inside the right edge of an inline TextField.
PanelActionButton {
  required property var panel
  property real inset: Style.space(4)
  anchors.right: parent ? parent.right : undefined
  anchors.rightMargin: inset
  anchors.verticalCenter: parent ? parent.verticalCenter : undefined
  iconText: "󰄬"
  tooltipText: Commons.I18n.t("common.confirm")
  foreground: panel.foreground
  fontFamily: panel.fontFamily
}
