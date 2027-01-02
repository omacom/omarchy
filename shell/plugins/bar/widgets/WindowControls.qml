import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "WindowControlsModel.js" as WindowControlsModel

// Unity-style window controls in the bar for the focused floating window.
// Flush with the screen edge so top-left/top-right corner clicks land on
// real window controls, and optionally hides per-window hyprbars titlebars
// while enabled.
//   floatingOnly  - only show for floating windows (default: true)
//   hideTitlebars - hide per-window hyprbars titlebars while active (default: true)
//   order         - custom button order array, e.g. ["close", "minimize", "maximize"]
BarWidget {
  id: root
  moduleName: "omarchy.window-controls"

  readonly property color ink: bar ? bar.barForeground : Commons.Color.bar.text
  readonly property bool floatingOnly: setting("floatingOnly", true) !== false
  readonly property bool hideTitlebars: setting("hideTitlebars", true) !== false
  readonly property bool canHideTitlebars: hideTitlebars && !vertical && !(bar && bar.barHidden)
  readonly property var buttonList: WindowControlsModel.buttonOrder(root.fixedEdge, setting("order", null))

  readonly property var monitor: root.QsWindow.window && root.QsWindow.window.screen
    ? Hyprland.monitorFor(root.QsWindow.window.screen)
    : Hyprland.focusedMonitor

  readonly property var activeWindow: WindowControlsModel.activeWindowForMonitor(
    Hyprland.toplevels.values,
    root.monitor,
    root.floatingOnly
  )

  visible: !vertical && activeWindow !== null
  implicitWidth: visible ? row.implicitWidth : 0
  implicitHeight: barSize

  function syncTitlebars(excludingSelf) {
    var peers = root.bar && typeof root.bar.moduleWidgets === "function"
      ? root.bar.moduleWidgets(root.moduleName)
      : (excludingSelf ? [] : [root])
    var shouldHide = WindowControlsModel.anyWidgetHidesTitlebars(peers, excludingSelf ? root : null)
    var cmd = WindowControlsModel.titlebarsSyncDispatch(shouldHide, WindowControlsModel.titlebarsSuppressed)
    if (!cmd) return
    WindowControlsModel.titlebarsSuppressed = shouldHide
    Hyprland.dispatch(cmd)
  }

  function triggerAction(action) {
    if (!root.activeWindow) return
    var address = root.activeWindow.address
    if (action === "close") {
      var closeCmd = WindowControlsModel.closeDispatch(address)
      if (closeCmd) Hyprland.dispatch(closeCmd)
    } else if (action === "maximize") {
      var maxCmd = WindowControlsModel.maximizeDispatch(address)
      if (maxCmd) Hyprland.dispatch(maxCmd)
    } else if (action === "minimize") {
      if (root.bar) root.bar.run("omarchy-hyprland-window-minimize " + Util.shellQuote(address))
    }
  }

  function glyphFor(action) {
    if (action === "close") return "×"
    if (action === "maximize") return root.activeWindow && root.activeWindow.maximized ? "❐" : "□"
    if (action === "minimize") return "−"
    return ""
  }

  function labelFor(action) {
    if (action === "close") return I18n.t("bar.windowClose")
    if (action === "maximize") return root.activeWindow && root.activeWindow.maximized ? I18n.t("bar.windowRestore") : I18n.t("bar.windowMaximize")
    if (action === "minimize") return I18n.t("bar.windowMinimize")
    return ""
  }

  Component.onCompleted: syncTitlebars(false)
  onCanHideTitlebarsChanged: syncTitlebars(false)
  Component.onDestruction: syncTitlebars(true)

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (event && event.name === "configreloaded" && root.canHideTitlebars)
        root.syncTitlebars(false)
    }
  }

  Row {
    id: row
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    spacing: 0

    Repeater {
      model: root.buttonList

      Item {
        id: button

        required property string modelData
        readonly property bool edgeClickable: true
        readonly property bool hovered: mouse.containsMouse
        readonly property bool tooltipHovered: mouse.containsMouse
        property int heldButtons: Qt.NoButton

        function triggerPress(mouseButton) {
          if (mouseButton === Qt.LeftButton) root.triggerAction(button.modelData)
        }

        readonly property var bar: root.bar
        onBarChanged: if (bar) bar.registerClickTarget(button)
        Component.onCompleted: if (bar) bar.registerClickTarget(button)
        Component.onDestruction: if (root.bar) root.bar.unregisterClickTarget(button)

        width: Math.max(Style.bar.iconSlot, root.barSize)
        height: root.barSize

        Rectangle {
          anchors.fill: parent
          color: button.modelData === "close" && button.hovered
            ? Qt.rgba(0.85, 0.25, 0.25, 0.85)
            : (button.hovered ? Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.14) : "transparent")

          Behavior on color { ColorAnimation { duration: Style.duration(120); easing.type: Easing.InOutQuad } }
        }

        Text {
          anchors.centerIn: parent
          textFormat: Text.PlainText
          text: root.glyphFor(button.modelData)
          color: button.modelData === "close" && button.hovered ? "#ffffff" : root.ink
          opacity: button.hovered ? 1 : 0.8
          font.family: root.bar ? root.bar.fontFamily : Style.font.family
          font.pixelSize: Style.font.body + 2
        }

        MouseArea {
          id: mouse
          anchors.fill: parent
          hoverEnabled: true
          acceptedButtons: Qt.NoButton
          cursorShape: Qt.PointingHandCursor
          onEntered: if (root.bar) root.bar.showTooltip(button, root.labelFor(button.modelData))
          onExited: if (root.bar) root.bar.hideTooltip(button)
        }
      }
    }
  }
}
