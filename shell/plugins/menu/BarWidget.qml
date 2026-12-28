import QtQuick
import qs.Commons
import qs.Ui

// The Omarchy mark, which opens the menu.
//   label    - a word beside the mark, such as "Start"
//   attached - opens the menu against this button, not in the middle of the screen
BarWidget {
  id: root
  moduleName: "omarchy.menu"

  readonly property string label: vertical ? "" : String(setting("label", ""))

  implicitWidth: label !== "" ? button.width + word.width + Style.space(4) : button.implicitWidth
  implicitHeight: button.implicitHeight

  function press(button) {
    if (!root.bar) return
    if (button === Qt.RightButton) root.bar.run("xdg-terminal-exec")
    else if (!root.bar.shell || typeof root.bar.shell.toggle !== "function" || !root.bar.shell.toggle("omarchy.menu", JSON.stringify({ menu: "root" })))
      root.bar.run("omarchy-shell shell toggle omarchy.menu '{\"menu\":\"root\"}'")
  }

  BarChip {
    anchors.fill: parent
    anchors.margins: Style.space(2)
    visible: root.label !== ""
    ink: button.foreground
    hovered: button.tooltipHovered || word.tooltipHovered
  }

  BarIconButton {
    id: button
    width: root.label !== "" ? implicitWidth : parent.width
    height: parent.height
    bar: root.bar
    text: "\ue900"
    fontFamily: "omarchy"
    onPressed: function(button) { root.press(button) }
  }

  WidgetButton {
    id: word
    anchors.left: button.right
    anchors.leftMargin: -Style.space(4)
    height: parent.height
    bar: root.bar
    text: root.label
    fixedWidth: Math.ceil(labelWidth + Style.space(10))
    onPressed: function(button) { root.press(button) }
  }
}
