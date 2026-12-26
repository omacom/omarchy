import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// What a screen's title bar once said: which release this is, and how much
// memory is left, to the byte.
BarWidget {
  id: root
  moduleName: "omarchy.screen-title"

  Component.onCompleted: ScreenTitleState.titles = ScreenTitleState.titles.concat([root])
  Component.onDestruction: ScreenTitleState.titles = ScreenTitleState.titles.filter(title => title !== root)

  visible: !vertical && ScreenTitleState.version !== ""
  implicitWidth: visible ? label.implicitWidth + Style.space(16) : 0
  implicitHeight: barSize

  Text {
    id: label
    anchors.centerIn: parent
    textFormat: Text.PlainText
    text: Commons.I18n.t("screenTitle.label").arg(ScreenTitleState.version).arg(String(ScreenTitleState.freeMemory))
    color: root.bar ? root.bar.barForeground : Commons.Color.bar.text
    font.family: Style.font.family
    font.pixelSize: Style.font.body
  }
}
