import QtQuick
import qs.Commons
import "../lib/Ui.js" as Ui

// A shortcut such as "Super + Shift + Return" as key caps side by side.
// Keys pressed one after the other read "then" between them
// (Ui.keyCapItems).
Row {
  id: caps

  property var tones
  property string keys: ""
  property bool big: false

  spacing: Style.space(4)

  Repeater {
    model: Ui.keyCapItems(caps.keys)
    delegate: Row {
      required property var modelData
      spacing: Style.space(4)

      KeyHint {
        anchors.verticalCenter: parent.verticalCenter
        tones: caps.tones
        text: modelData.then ? I18n.t("onboarding.then") : ""
      }
      KeyCap {
        tones: caps.tones
        label: modelData.label
        big: caps.big
      }
    }
  }
}
