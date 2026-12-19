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

  function hyprlandToplevelFor(waylandToplevel, values) {
    if (!waylandToplevel || !values) return null

    for (var i = 0; i < values.length; i++) {
      if (values[i] && values[i].wayland === waylandToplevel) return values[i]
    }

    return null
  }

  function activeToplevelForScreen(waylandToplevel, screen, monitor) {
    if (!waylandToplevel || !screen || !monitor) return null
    var screenName = String(screen.name || "")
    var monitorName = String(monitor.name || "")
    return screenName !== "" && monitorName !== "" && screenName === monitorName ? waylandToplevel : null
  }

  // Wayland's activeToplevel is compositor-global; match it to Hyprland's
  // toplevel monitor so non-focused bars hide the title instead of mirroring it.
  readonly property var activeWayland: ToplevelManager.activeToplevel
  readonly property var barScreen: QsWindow.window ? QsWindow.window.screen : null
  readonly property var hyprlandToplevel: hyprlandToplevelFor(activeWayland, Hyprland.toplevels ? Hyprland.toplevels.values : null)
  readonly property var activeMonitor: hyprlandToplevel ? hyprlandToplevel.monitor : null
  readonly property var toplevel: activeToplevelForScreen(activeWayland, barScreen, activeMonitor)
  readonly property string title: toplevel ? (toplevel.title || toplevel.appId || "") : ""
  readonly property int maxLabelWidth: Number(setting("maxWidth", 280))
  readonly property bool tooltipHovered: visible && opacity > 0 && mouseArea.containsMouse

  visible: title !== "" && !vertical
  implicitWidth: visible ? Math.min(maxLabelWidth, labelText.implicitWidth) + Style.spacing.controlPaddingX * 2 : 0
  implicitHeight: barSize

  Behavior on implicitWidth {
    NumberAnimation { duration: Style.duration(180); easing.type: Easing.OutCubic }
  }

  Item {
    anchors.fill: parent
    anchors.leftMargin: Style.space(8)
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
    cursorShape: Qt.PointingHandCursor

    onClicked: function(mouse) {
      if (!root.toplevel) return
      if (mouse.button === Qt.MiddleButton) {
        root.toplevel.close()
      } else if (mouse.button === Qt.RightButton) {
        root.toplevel.close()
      } else {
        root.toplevel.activate()
      }
    }
    onEntered: if (root.bar) root.bar.showTooltip(root, root.title)
    onExited: if (root.bar) root.bar.hideTooltip(root)
  }
}
