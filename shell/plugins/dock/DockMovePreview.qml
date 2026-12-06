import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// Where the dock would land while it is dragged by its apps button: an
// outline of it on the nearest edge, jumping between edges as the pointer
// does. The dock itself does not move until the drop, so without this the
// drag shows nothing until it is over. Mapped only for the drag, covering the
// screen and letting every click through.
PanelWindow {
  id: preview

  property var dock: null
  // The screen this preview is for. Its own `screen` settles as the window
  // maps, so reading that to decide whether to map loops back on itself.
  property var showOn: null

  readonly property string edge: dock ? dock.moveEdge : ""
  readonly property bool vertical: edge === "left" || edge === "right"
  readonly property var monitor: Hyprland.monitorFor(screen)
  readonly property var dockWindow: dock ? dock.dockOn(showOn) : null
  // The space other surfaces, such as the bar, reserve: left, top, right,
  // bottom. A hidden dock ignores reserved space; otherwise the outline clears
  // other surfaces without counting the dock's own exclusive zone.
  readonly property var reserved: {
    if (dock && dock.visibility === "hidden") return [0, 0, 0, 0]
    var raw = monitor && monitor.lastIpcObject && monitor.lastIpcObject.reserved ? monitor.lastIpcObject.reserved : [0, 0, 0, 0]
    var left = raw[0] || 0, top = raw[1] || 0, right = raw[2] || 0, bottom = raw[3] || 0
    var own = dockWindow ? dockWindow.exclusiveZone : 0
    if (own > 0 && dock) {
      if (dock.position === "left") left = Math.max(0, left - own)
      else if (dock.position === "top") top = Math.max(0, top - own)
      else if (dock.position === "right") right = Math.max(0, right - own)
      else bottom = Math.max(0, bottom - own)
    }
    return [left, top, right, bottom]
  }

  visible: !!dock && dock.moveScreen === showOn && edge !== ""
  color: "transparent"
  WlrLayershell.namespace: "omarchy-dock-preview"
  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
  exclusionMode: ExclusionMode.Ignore
  mask: Region {}

  anchors {
    top: true
    bottom: true
    left: true
    right: true
  }

  Rectangle {
    readonly property real thickness: preview.dock ? preview.dock.moveThickness : 0
    readonly property real length: preview.dock ? preview.dock.moveLength : 0
    readonly property real gap: Style.spacing.xs
    readonly property real keepLeft: preview.reserved[0] || 0
    readonly property real keepTop: preview.reserved[1] || 0
    readonly property real keepRight: preview.reserved[2] || 0
    readonly property real keepBottom: preview.reserved[3] || 0

    x: preview.edge === "left" ? keepLeft + gap
      : preview.edge === "right" ? preview.width - keepRight - gap - width
      : keepLeft + Math.round((preview.width - keepLeft - keepRight - width) / 2)
    y: preview.edge === "top" ? keepTop + gap
      : preview.edge === "bottom" ? preview.height - keepBottom - gap - height
      : keepTop + Math.round((preview.height - keepTop - keepBottom - height) / 2)
    width: preview.vertical ? thickness : length
    height: preview.vertical ? length : thickness
    radius: Style.cornerRadius
    color: Qt.rgba(Commons.Color.accent.r, Commons.Color.accent.g, Commons.Color.accent.b, 0.18)
    border.color: Commons.Color.accent
    border.width: Style.normalBorderWidth
  }
}
