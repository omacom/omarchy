import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.active-window"

  property bool menuOpen: false
  readonly property bool marksOwnPanel: true

  readonly property var appLibrary: bar && bar.shell ? bar.shell.appLibrary : null
  // Wayland focus is global, so show the title only on the window's Hyprland monitor.
  readonly property var activeWayland: ToplevelManager.activeToplevel
  readonly property var barScreen: root.QsWindow.window?.screen
  readonly property var activeMonitor: activeWayland?.HyprlandToplevel?.handle?.monitor
  readonly property var toplevel: barScreen?.name && barScreen.name === activeMonitor?.name ? activeWayland : null
  readonly property int maxLabelWidth: Number(setting("maxWidth", 280))
  // Holds this much room whatever the title, so what stands beside it keeps still.
  readonly property int minLabelWidth: Number(setting("minWidth", 0))
  // Shown while no window is focused so a reserved slot doesn't sit empty.
  readonly property string emptyLabel: String(setting("label", "")) || (minLabelWidth > 0 ? Commons.I18n.t("menuBar.desktop") : "")
  readonly property real labelWidth: minLabelWidth >= maxLabelWidth ? minLabelWidth
    : Math.max(minLabelWidth, Math.min(maxLabelWidth, labelText.implicitWidth))
  readonly property string title: titleFor(toplevel)
  readonly property bool showDivider: minLabelWidth > 0 && fixedEdge === "end"
  readonly property bool canSwitch: open.windows.length > 0
  readonly property bool tooltipHovered: visible && opacity > 0 && mouseArea.containsMouse && !menuOpen

  function titleFor(window) {
    if (window) return window.title || window.appId || ""
    return emptyLabel
  }

  function close() {
    root.menuOpen = false
  }

  // Closing the popup can destroy the clicked row before it dispatches the switch.
  function choose(window) {
    close()
    open.bringForward(window)
  }

  onCanSwitchChanged: if (!canSwitch) menuOpen = false

  visible: (title !== "" || minLabelWidth > 0) && !vertical
  implicitWidth: visible ? labelWidth + Style.spacing.controlPaddingX * 2 : 0
  implicitHeight: barSize

  Behavior on implicitWidth {
    NumberAnimation { duration: Style.duration(180); easing.type: Easing.OutCubic }
  }

  OpenWindows {
    id: open
    window: root.QsWindow.window
    bringsBack: root.enabled && root.visible && !(root.bar && root.bar.barHidden) && root.emptyLabel !== ""
  }

  Rectangle {
    visible: root.showDivider
    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    width: 1
    height: Math.max(Style.space(10), root.barSize - Style.space(8))
    color: root.bar ? root.bar.barForeground : Commons.Color.foreground
    opacity: 0.28
  }

  BarChip {
    anchors.fill: parent
    anchors.margins: Style.space(2)
    anchors.leftMargin: root.showDivider ? Style.space(4) : Style.space(2)
    ink: labelText.color
    lit: root.menuOpen
    hovered: root.canSwitch && mouseArea.containsMouse
  }

  Item {
    anchors.fill: parent
    anchors.leftMargin: root.showDivider ? Style.space(10) : Style.space(8)
    anchors.rightMargin: Style.space(8)
    clip: true

    Text {
      id: labelText
      textFormat: Text.PlainText
      anchors.verticalCenter: parent.verticalCenter
      anchors.left: parent.left
      width: parent.width
      text: root.title
      color: root.bar ? root.bar.barForeground : Commons.Color.foreground
      font.family: root.bar ? root.bar.fontFamily : Style.font.family
      font.pixelSize: Style.font.body
      elide: Text.ElideRight
      opacity: 0.85
    }
  }

  MouseArea {
    id: mouseArea
    anchors.fill: parent
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
    cursorShape: root.canSwitch || root.toplevel ? Qt.PointingHandCursor : Qt.ArrowCursor

    onClicked: function(mouse) {
      if (mouse.button === Qt.MiddleButton || mouse.button === Qt.RightButton) {
        if (root.toplevel) root.toplevel.close()
        return
      }
      if (!root.canSwitch) return
      root.menuOpen = !root.menuOpen
      if (root.menuOpen && root.bar) root.bar.hideTooltip(root)
    }
    onEntered: if (root.bar && root.toplevel && root.title && !root.menuOpen) root.bar.showTooltip(root, root.title)
    onExited: if (root.bar) root.bar.hideTooltip(root)
  }

  PopupCard {
    id: popup
    anchorItem: root
    owner: root
    bar: root.bar
    open: root.menuOpen && root.canSwitch
    margin: 0
    alignStart: root.fixedEdge !== "end"
    padding: Style.space(6)
    contentWidth: Math.max(Style.space(190), column.naturalWidth + padding * 2 + Border.left(borderSpec) + Border.right(borderSpec))
    contentHeight: fittedContentHeight(column.implicitHeight)

    Flickable {
      id: scroller
      anchors.fill: parent
      contentHeight: column.implicitHeight
      clip: true
      interactive: contentHeight > height
      boundsBehavior: Flickable.StopAtBounds

      WheelScroll { flickable: scroller }

      Column {
        id: column
        readonly property real naturalWidth: {
          var most = 0
          for (var i = 0; i < children.length; i++) most = Math.max(most, children[i].contentWidth || 0)
          return Math.min(most, Style.space(360))
        }
        width: parent.width

        Repeater {
          model: popup.visible ? open.windows : []

          Item {
            id: row

            required property var modelData
            readonly property var entry: DesktopEntries.heuristicLookup(modelData.appId)
            readonly property bool focused: !modelData.minimized && modelData.toplevel === root.toplevel
            readonly property bool lit: rowMouse.containsMouse
            readonly property real contentWidth: rowText.implicitWidth + Style.space(58)

            width: column.width
            height: Style.spacing.popupRowHeight - Style.space(2)

            CornerRectangle {
              anchors.fill: parent
              visible: row.lit
              radius: Style.cornerRadius
              color: Commons.Color.menu.selectedBackground
              fillGradient: Commons.Color.menu.selectedBackgroundGradient
            }

            Text {
              anchors.verticalCenter: parent.verticalCenter
              x: row.LayoutMirroring.enabled ? row.width - width - Style.space(5) : Style.space(5)
              visible: row.focused
              textFormat: Text.PlainText
              text: "✓"
              color: rowText.color
              font: rowText.font
            }

            Image {
              id: rowIcon
              anchors.verticalCenter: parent.verticalCenter
              x: row.LayoutMirroring.enabled ? row.width - width - Style.space(20) : Style.space(20)
              width: Style.space(15)
              height: width
              sourceSize: Qt.size(48, 48)
              mipmap: true
              opacity: row.modelData.minimized ? 0.45 : 1
              readonly property var names: [row.entry ? row.entry.icon : "", row.modelData.appId, "application-x-executable"]
              source: root.appLibrary ? root.appLibrary.iconSource(names) : Quickshell.iconPath(names[0] || names[1], names[2])
            }

            Text {
              id: rowText
              anchors.verticalCenter: parent.verticalCenter
              x: row.LayoutMirroring.enabled ? row.width - width - Style.space(40) : Style.space(40)
              width: Math.min(implicitWidth, row.width - Style.space(48))
              textFormat: Text.PlainText
              text: open.title(row.modelData)
              color: row.lit ? Commons.Color.menu.selectedText : Commons.Color.popups.text
              opacity: row.modelData.minimized ? 0.5 : 1
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              elide: Text.ElideRight
            }

            MouseArea {
              id: rowMouse
              anchors.fill: parent
              hoverEnabled: true
              onClicked: root.choose(row.modelData)
            }
          }
        }
      }
    }
  }
}
