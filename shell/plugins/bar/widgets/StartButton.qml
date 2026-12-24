import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// The Omarchy mark and a word on a button of the theme's own kind, for a bar
// along the bottom that has one in its corner.
BarWidget {
  id: root
  moduleName: "omarchy.start-button"

  implicitWidth: vertical ? barSize : button.implicitWidth
  implicitHeight: barSize

  function open() {
    if (!root.bar) return
    var shell = root.bar.shell
    var payload = { menu: "root" }
    if (!root.vertical) payload.corner = { bottom: root.bar.position === "bottom", inset: root.barSize }
    if (!shell || typeof shell.toggle !== "function" || !shell.toggle("omarchy.menu", JSON.stringify(payload)))
      root.bar.run("omarchy-shell shell toggle omarchy.menu " + Util.shellQuote(JSON.stringify(payload)))
  }

  BorderSurface {
    id: button
    anchors.verticalCenter: parent.verticalCenter
    implicitWidth: content.implicitWidth + Style.space(12) + borderLeft + borderRight
    width: parent.width
    height: root.barSize - Style.space(6)
    radius: Style.cornerRadius
    color: Commons.Color.bar.background
    borderSpec: mouse.pressed
      ? Border.controlSpecOr("pressed", "normal", Commons.Color.bar.text, Commons.Color.accent)
      : Border.controlSpec("normal", Commons.Color.bar.text, Commons.Color.accent)
    texture: Border.controlTexture(mouse.pressed ? "pressed" : mouse.containsMouse ? "hover-cursor" : "normal")

    Row {
      id: content
      anchors.centerIn: parent
      // Held down, what is on the button moves with it.
      anchors.horizontalCenterOffset: mouse.pressed ? 1 : 0
      anchors.verticalCenterOffset: mouse.pressed ? 1 : 0
      spacing: Style.space(5)

      Text {
        anchors.verticalCenter: parent.verticalCenter
        textFormat: Text.PlainText
        text: "\ue900"
        color: Commons.Color.bar.text
        font.family: "omarchy"
        font.pixelSize: Style.font.icon
      }

      Text {
        anchors.verticalCenter: parent.verticalCenter
        visible: !root.vertical
        textFormat: Text.PlainText
        text: Commons.I18n.t("startButton.label")
        color: Commons.Color.bar.text
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        font.bold: true
      }
    }
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    onClicked: function(event) {
      if (event.button === Qt.RightButton) root.bar.run("xdg-terminal-exec")
      else root.open()
    }
  }
}
