import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import qs.Ui

// Pieces standing on the desktop, under every window, as shell.json's
// desktop.widgets lists them. They are only looked at, so the desktop gets
// every click.
Item {
  id: root

  property var shell: null
  property var manifest: null

  readonly property var widgets: Util.widgetList(shell?.shellConfig?.desktop?.widgets)
  readonly property var media: widgets.some(function(widget) { return widget.id === "playing" }) ? shell.firstPartyServiceFor("omarchy.media") : null
  readonly property bool hasTimeWidget: widgets.some(function(widget) { return widget.id === "clock" || widget.id === "date" })
  readonly property bool clockActive: hasTimeWidget && !(shell && shell.sessionLocked)

  WallClock {
    id: clock
    active: root.clockActive
  }

  Variants {
    model: root.widgets.length > 0 ? Quickshell.screens : []

    PanelWindow {
      required property var modelData

      screen: modelData
      color: "transparent"
      exclusionMode: ExclusionMode.Normal
      exclusiveZone: 0
      anchors { top: true; bottom: true; left: true; right: true }
      WlrLayershell.namespace: "omarchy-desktop-widgets"
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      mask: Region {}

      PlacedWidgets {
        model: root.widgets
        now: clock.date
        shades: root.shell?.serviceFor("omarchy.background")?.shades ?? null
        playing: root.media?.activePlayer?.isPlaying ? [root.media.title, root.media.artist].filter(Boolean).join("\n") : ""
      }
    }
  }
}
