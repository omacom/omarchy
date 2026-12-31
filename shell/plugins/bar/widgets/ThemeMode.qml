import QtQuick
import Quickshell.Io
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.theme-mode"

  property string otherMode: ""
  readonly property bool toLight: otherMode === "light"
  visible: toLight || otherMode === "dark"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  FileView {
    id: modeFile
    path: Commons.Color.currentThemePath + "/unpacked/other-mode"
    printErrors: false
    onLoaded: root.otherMode = text().trim()
    onLoadFailed: root.otherMode = ""
  }

  // A theme switch replaces the whole directory, and the file only exists
  // for themes with both modes. Read it when the new palette lands.
  Connections {
    target: Commons.Color
    function onThemeRevisionChanged() { modeFile.reload() }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.toLight ? "󰖨" : "󰖔"
    tooltipText: root.toLight ? Commons.I18n.t("bar.switchToLightMode") : Commons.I18n.t("bar.switchToDarkMode")
    onTooltipTextChanged: hideOwnTooltip()
    pressFeedbackButtons: Qt.LeftButton | Qt.RightButton
    onPressed: function(mouseButton) {
      if (!root.visible || !root.bar) return
      if (mouseButton === Qt.LeftButton) {
        Commons.Util.execArgv(["omarchy-theme-mode", root.otherMode])
      } else if (mouseButton === Qt.RightButton) {
        var shell = root.bar.shell
        var payload = JSON.stringify({ source: "themes" })
        if (!shell || typeof shell.summon !== "function" || !shell.summon("omarchy.image-picker", payload))
          Commons.Util.execArgv(["omarchy-shell", "shell", "summon", "omarchy.image-picker", payload])
      }
    }
  }
}
