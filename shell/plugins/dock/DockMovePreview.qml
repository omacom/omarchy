import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "DockModel.js" as DockModel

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
  // The space other surfaces, such as the bar, reserve: left, top, right,
  // bottom. The dock's own exclusiveZone is removed so the outline stays on
  // the screen edge when visibility is always.
  readonly property var rawReserved: monitor && monitor.lastIpcObject && monitor.lastIpcObject.reserved ? monitor.lastIpcObject.reserved : [0, 0, 0, 0]
  readonly property var reserved: DockModel.externalReserved(rawReserved, dock ? dock.position : "bottom", dock ? dock.moveExclusiveZone : 0)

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

  CornerRectangle {
    readonly property real gap: Style.spacing.xs
    readonly property real keepLeft: preview.reserved[0] || 0
    readonly property real keepTop: preview.reserved[1] || 0
    readonly property real keepRight: preview.reserved[2] || 0
    readonly property real keepBottom: preview.reserved[3] || 0
    // As many slots as the dock has, as large as they fit along this edge.
    readonly property int slots: preview.dock ? preview.dock.itemModel.count + 1 : 1
    readonly property real room: (preview.vertical ? preview.height - keepTop - keepBottom : preview.width - keepLeft - keepRight) - gap * 2
    readonly property int thickness: DockModel.slotSize(preview.dock ? preview.dock.moveSlotSize : 0, room, slots)

    x: preview.edge === "left" ? keepLeft + gap
      : preview.edge === "right" ? preview.width - keepRight - gap - width
      : keepLeft + Math.round((preview.width - keepLeft - keepRight - width) / 2)
    y: preview.edge === "top" ? keepTop + gap
      : preview.edge === "bottom" ? preview.height - keepBottom - gap - height
      : keepTop + Math.round((preview.height - keepTop - keepBottom - height) / 2)
    width: preview.vertical ? thickness : thickness * slots
    height: preview.vertical ? thickness * slots : thickness
    radius: Style.cornerRadius
    color: Qt.rgba(Commons.Color.accent.r, Commons.Color.accent.g, Commons.Color.accent.b, 0.18)
    border.color: Commons.Color.accent
    border.width: Style.normalBorderWidth
  }
}
