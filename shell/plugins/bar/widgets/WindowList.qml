import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// The windows on this screen's workspace, by icon and title: the focused one
// lit, the minimized ones faint, and each a click away.
//   maxWidth - how wide a window's title may make it
BarWidget {
  id: root
  moduleName: "omarchy.window-list"

  readonly property color ink: bar ? (bar.foregroundForItem ? bar.foregroundForItem(root) : bar.barForeground) : Commons.Color.bar.text
  readonly property var appLibrary: bar && bar.shell ? bar.shell.appLibrary : null
  readonly property int maxItemWidth: Math.max(48, Number(setting("maxWidth", 180)) || 180)
  // About what a section has beside the menu and workspaces, clear of the clock.
  readonly property real room: root.QsWindow.window ? root.QsWindow.window.width * 0.3 : 600
  readonly property real share: Math.floor(room / Math.max(1, open.windows.length)) - row.spacing

  visible: !vertical && open.windows.length > 0
  implicitWidth: visible ? row.implicitWidth + Style.space(12) : 0
  implicitHeight: barSize

  OpenWindows {
    id: open
    window: root.QsWindow.window
    // Off beside a notch that leaves its section no room.
    bringsBack: root.enabled && !root.vertical && !(root.bar && root.bar.barHidden)
  }

  Row {
    id: row
    anchors.centerIn: parent
    spacing: Style.space(2)

    Repeater {
      // The list is made anew with every change. Keyed by window, its buttons
      // stay, and so does what the pointer is on.
      model: ScriptModel {
        objectProp: "address"
        values: open.windows
      }

      BarChip {
        id: item

        required property var modelData
        readonly property bool focused: !modelData.minimized && modelData.toplevel.activated
        readonly property var entry: DesktopEntries.heuristicLookup(modelData.appId)
        readonly property bool tooltipHovered: mouse.containsMouse
        // The bar takes the left button, to drag widgets by, and passes it on here.
        property int heldButtons: Qt.NoButton

        function triggerPress(button) {
          if (focused) root.bar.run("omarchy-hyprland-window-minimize " + Util.shellQuote(modelData.address))
          else open.bringForward(modelData)
        }

        // The bar may come after the item.
        readonly property var bar: root.bar
        onBarChanged: if (bar) bar.registerClickTarget(item)
        Component.onCompleted: if (bar) bar.registerClickTarget(item)
        Component.onDestruction: if (root.bar) root.bar.unregisterClickTarget(item)

        ink: root.ink
        lit: focused
        hovered: mouse.containsMouse
        // Too many to name are shown by their icons.
        readonly property bool named: root.share >= Style.space(64)
        width: named ? Math.min(root.maxItemWidth, root.share, Math.ceil(icon.width + title.anchors.leftMargin + title.implicitWidth + Style.space(16)))
          : Math.min(Style.bar.iconSlot, root.share)
        height: root.barSize - Style.space(4)

        Image {
          id: icon
          anchors.verticalCenter: parent.verticalCenter
          x: item.named ? Style.space(7) : (parent.width - width) / 2
          width: Style.space(15)
          height: width
          sourceSize: Qt.size(48, 48)
          mipmap: true
          opacity: title.opacity
          readonly property var names: [item.entry ? item.entry.icon : "", item.modelData.appId, "application-x-executable"]
          source: root.appLibrary ? root.appLibrary.iconSource(names) : Quickshell.iconPath(names[0] || names[1], names[2])
        }

        Text {
          id: title
          anchors.left: icon.right
          anchors.leftMargin: Style.space(6)
          anchors.right: parent.right
          anchors.rightMargin: Style.space(8)
          anchors.verticalCenter: parent.verticalCenter
          visible: item.named
          textFormat: Text.PlainText
          text: open.title(item.modelData)
          color: root.ink
          opacity: item.modelData.minimized ? 0.4 : item.focused || item.hovered ? 1 : 0.7
          font.family: root.bar ? root.bar.fontFamily : Style.font.family
          font.pixelSize: Style.font.body
          elide: Text.ElideRight

          Behavior on opacity { NumberAnimation { duration: Style.duration(120) } }
        }

        MouseArea {
          id: mouse
          anchors.fill: parent
          hoverEnabled: true
          acceptedButtons: Qt.MiddleButton
          onClicked: item.modelData.toplevel.close()
          onEntered: if (root.bar) root.bar.showTooltip(item, open.title(item.modelData))
          onExited: if (root.bar) root.bar.hideTooltip(item)
        }
      }
    }
  }
}
