import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// Move a narrow, click-through strip on each of the two outputs. The same
// point on their shared edge can sit at a different height on each screen.
Variants {
  id: guides
  required property var preview
  model: preview ? Quickshell.screens : []

  delegate: Component {
    PanelWindow {
      id: strip
      required property var modelData

      readonly property int crossing: {
        var p = guides.preview
        if (!p) return -1
        var rect = modelData.name === p.rect.name ? p.rect : p.other
        if (rect.name !== modelData.name) return -1
        return Math.round(p.center - (p.vertical ? rect.x : rect.y))
      }
      readonly property bool vertical: !!guides.preview && guides.preview.vertical
      readonly property int offset: crossing - 2

      screen: modelData
      visible: crossing >= 0
      WlrLayershell.namespace: "omarchy-monitor-guide"
      // Run behind the display panel, but don't disappear behind a fullscreen app.
      WlrLayershell.layer: {
        var monitor = Hyprland.monitorFor(modelData)
        var workspace = monitor ? monitor.activeWorkspace : null
        return workspace && workspace.hasFullscreen ? WlrLayer.Overlay : WlrLayer.Top
      }
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      exclusionMode: ExclusionMode.Ignore
      mask: Region {}
      anchors { top: true; left: true }
      Binding { target: strip; property: "margins.left"; value: strip.vertical ? strip.offset : 0 }
      Binding { target: strip; property: "margins.top"; value: strip.vertical ? 0 : strip.offset }
      implicitWidth: vertical ? 4 : modelData.width
      implicitHeight: vertical ? modelData.height : 4

      // A hairline on either side keeps the accent visible over light and dark windows.
      color: Util.alpha(Commons.Color.background, 0.7)
      Rectangle {
        anchors.centerIn: parent
        width: strip.vertical ? 2 : parent.width
        height: strip.vertical ? parent.height : 2
        color: Commons.Color.accent
      }
    }
  }
}
