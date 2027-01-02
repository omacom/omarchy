import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// The Omarchy mark, which opens the menu.
//   label    - a word beside the mark, such as "Start"
//   attached - opens the menu against this button, not in the middle of the screen
//   mark     - "theme" draws the mark from the theme's own bar icons, its longer side
//              `markSize` pixels
BarWidget {
  id: root
  moduleName: "omarchy.menu"

  readonly property string label: vertical ? "" : String(setting("label", ""))

  readonly property bool themeMark: setting("mark", "") === "theme" && Style.bar.iconFamily !== ""

  readonly property bool flush: label !== "" && setting("flush", false) === true && !!bar && bar.menuFillsCorner === true
  readonly property var labelStyle: String(setting("labelStyle", "")).split(" ")
  readonly property real markSize: Number(setting("markSize", Style.bar.iconSize))
  readonly property real flushLead: Style.space(8)
  readonly property real flushGap: Style.space(5)
  readonly property real flushTrail: Style.space(14)
  readonly property real flushRadius: Style.space(10)

  implicitWidth: flush ? word.x + word.width : label !== "" ? button.width + word.width + Style.space(4) : button.implicitWidth
  implicitHeight: button.implicitHeight

  function press(button) {
    if (!root.bar) return
    if (button === Qt.RightButton) root.bar.run("xdg-terminal-exec")
    else if (!root.bar.shell || typeof root.bar.shell.toggle !== "function" || !root.bar.shell.toggle("omarchy.menu", JSON.stringify({ menu: "root" })))
      root.bar.run("omarchy-shell shell toggle omarchy.menu '{\"menu\":\"root\"}'")
  }

  BarChip {
    anchors.fill: parent
    anchors.margins: root.flush ? 0 : Style.space(2)
    anchors.leftMargin: root.flush ? -root.flushRadius : Style.space(2)
    radius: root.flush ? root.flushRadius : restingRadius
    visible: root.label !== ""
    ink: button.foreground
    fill: Commons.Color.ownFill("bar.menu-background") ? "menu-background" : "item-background"
    hovered: button.tooltipHovered || word.tooltipHovered
  }

  BarIconButton {
    id: button
    width: root.flush ? root.markSize + root.flushLead * 2 : root.label !== "" ? implicitWidth : parent.width
    height: parent.height
    bar: root.bar
    text: "\ue900"
    fontFamily: root.themeMark ? Style.bar.iconFamily : "omarchy"
    visualIconSize: root.markSize
    slotSize: Style.bar.iconSlot + visualIconSize - Style.bar.iconSize
    onPressed: function(button) { root.press(button) }
  }

  WidgetButton {
    id: word
    anchors.left: button.right
    anchors.leftMargin: root.flush ? root.flushGap - root.flushLead - root.flushTrail : -Style.space(4)
    height: parent.height
    bar: root.bar
    text: root.label
    fontSize: Number(root.setting("labelSize", Style.font.body))
    bold: root.labelStyle.includes("bold")
    italic: root.labelStyle.includes("italic")
    shadow: root.labelStyle.includes("shadow")
    fixedWidth: Math.ceil(labelWidth + (root.flush ? root.flushTrail * 2 : Style.space(10)))
    onPressed: function(button) { root.press(button) }
  }
}
