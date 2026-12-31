import QtQuick
import qs.Commons
import "../lib/Ui.js" as Ui

// The display step: what Hyprland reports for each screen, live as the scale changes.
Column {
  id: panel
  property var host
  property var tones
  spacing: Style.space(10)

  Repeater {
    model: panel.host.monitors
    delegate: Words {
      required property var modelData
      width: panel.width
      text: Ui.monitorLine(modelData, panel.host.monitors.length, panel.host.tr)
      tones: panel.tones
      level: "note"
      elide: Text.ElideRight
    }
  }
  // Omarchy's own bind, so it's shown as key caps beside the button, like
  // a sub-task's, not as the button's key.
  Item {
    width: parent.width
    implicitHeight: settings.implicitHeight
    TextButton {
      id: settings
      tones: panel.tones
      text: I18n.t("onboarding.displaySettings")
      onClicked: panel.host.openPanel("omarchy.monitor")
    }
    KeyCaps {
      anchors { right: parent.right; verticalCenter: parent.verticalCenter }
      tones: panel.tones
      keys: "Super + Ctrl + D"
    }
  }
}
