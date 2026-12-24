import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// A button for each window on this screen's workspace: pressed in while its
// window has the focus, and the way back to a minimized one.
BarWidget {
  id: root
  moduleName: "omarchy.window-list"

  readonly property int maxButtonWidth: Math.max(48, Number(setting("maxWidth", 170)) || 170)
  readonly property var monitor: {
    var window = root.QsWindow.window
    return window && window.screen ? Hyprland.monitorFor(window.screen) : Hyprland.focusedMonitor
  }
  // What the bar has left for it: this section may run to the middle of the
  // screen and a little past it before it would reach the other side's.
  readonly property real room: {
    var window = root.QsWindow.window
    return window ? window.width * 0.55 : 800
  }
  readonly property real buttonWidth: open.windows.length > 0
    ? Math.min(maxButtonWidth, Math.max(Style.space(28), Math.floor(room / open.windows.length) - row.spacing)) : 0

  visible: !vertical && open.windows.length > 0
  implicitWidth: visible ? row.implicitWidth : 0
  implicitHeight: barSize

  OpenWindows {
    id: open
    workspaceId: root.monitor && root.monitor.activeWorkspace ? root.monitor.activeWorkspace.id : -1
  }

  Row {
    id: row
    anchors.verticalCenter: parent.verticalCenter
    spacing: Style.space(3)

    Repeater {
      model: open.windows

      BorderSurface {
        id: button

        required property var modelData
        readonly property bool focused: !modelData.minimized && modelData.toplevel.activated
        readonly property var entry: DesktopEntries.heuristicLookup(modelData.appId)
        readonly property bool down: focused || mouse.pressed

        width: root.buttonWidth
        height: root.barSize - Style.space(6)
        radius: Style.cornerRadius
        borderSpec: down
          ? Border.controlSpecOr("pressed", "normal", Commons.Color.bar.text, Commons.Color.accent)
          : Border.controlSpec("normal", Commons.Color.bar.text, Commons.Color.accent)
        texture: Border.controlTexture(down ? "pressed" : "normal")
        color: focused ? Style.pressedFillFor(Commons.Color.bar.text, Commons.Color.accent) : "transparent"

        Row {
          anchors.fill: parent
          anchors.leftMargin: button.contentLeftInset + Style.space(4)
          anchors.rightMargin: button.contentRightInset + Style.space(4)
          spacing: Style.space(4)

          Image {
            id: icon
            anchors.verticalCenter: parent.verticalCenter
            visible: status === Image.Ready
            width: visible ? Style.font.icon + 2 : 0
            height: width
            sourceSize: Qt.size(32, 32)
            source: button.entry && button.entry.icon ? Quickshell.iconPath(button.entry.icon, true) : ""
          }

          Text {
            anchors.verticalCenter: parent.verticalCenter
            width: Math.max(0, parent.width - icon.width - parent.spacing)
            textFormat: Text.PlainText
            text: button.modelData.title
            color: Commons.Color.bar.text
            opacity: button.modelData.minimized ? 0.7 : 1
            font.family: Style.font.family
            font.pixelSize: Style.font.body
            font.bold: button.focused
            elide: Text.ElideRight
          }
        }

        MouseArea {
          id: mouse
          anchors.fill: parent
          hoverEnabled: true
          acceptedButtons: Qt.LeftButton | Qt.MiddleButton
          onClicked: function(event) {
            if (event.button === Qt.MiddleButton) button.modelData.toplevel.close()
            else if (button.focused) root.bar.run("omarchy-hyprland-window-minimize " + Util.shellQuote(button.modelData.address))
            else open.bringForward(button.modelData)
          }
          onEntered: if (root.bar) root.bar.showTooltip(button, button.modelData.title)
          onExited: if (root.bar) root.bar.hideTooltip(button)
        }
      }
    }
  }
}
