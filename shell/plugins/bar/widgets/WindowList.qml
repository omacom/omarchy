import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// A button for each window on this screen's workspace: pressed in while its
// window has the focus, and the way back to a minimized one.
BarWidget {
  id: root
  moduleName: "omarchy.window-list"

  readonly property color ink: bar ? bar.barForeground : Commons.Color.bar.text
  readonly property var appLibrary: bar && bar.shell ? bar.shell.appLibrary : null
  readonly property int maxButtonWidth: Math.max(48, Number(setting("maxWidth", 170)) || 170)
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
    window: root.QsWindow.window
    bringsBack: !root.vertical && !(root.bar && root.bar.barHidden)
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
        readonly property bool down: focused || mouse.pressed || heldButtons !== Qt.NoButton
        readonly property bool tooltipHovered: mouse.containsMouse
        // The bar takes the left button, to drag widgets by, and passes it on here.
        property int heldButtons: Qt.NoButton

        function triggerPress(button) {
          if (focused) root.bar.run("omarchy-hyprland-window-minimize " + Util.shellQuote(modelData.address))
          else open.bringForward(modelData)
        }

        // The bar may come after the button.
        readonly property var bar: root.bar
        onBarChanged: if (bar) bar.registerClickTarget(button)
        Component.onCompleted: if (bar) bar.registerClickTarget(button)
        Component.onDestruction: if (root.bar) root.bar.unregisterClickTarget(button)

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
            source: !button.entry || !button.entry.icon ? ""
              : root.appLibrary ? root.appLibrary.iconSource(button.entry.icon) : Quickshell.iconPath(button.entry.icon, true)
          }

          Text {
            anchors.verticalCenter: parent.verticalCenter
            width: Math.max(0, parent.width - icon.width - parent.spacing)
            textFormat: Text.PlainText
            text: open.title(button.modelData)
            color: root.ink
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
          acceptedButtons: Qt.MiddleButton
          onClicked: button.modelData.toplevel.close()
          onEntered: if (root.bar) root.bar.showTooltip(button, open.title(button.modelData))
          onExited: if (root.bar) root.bar.hideTooltip(button)
        }
      }
    }
  }
}
