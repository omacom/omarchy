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
  readonly property var shades: widgets.length ? shell.serviceFor("omarchy.background")?.shades : null
  readonly property var daylight: widgets.filter(widget => widget.id === "daylight")
  readonly property var media: widgets.some(function(widget) { return widget.id === "playing" }) ? shell.firstPartyServiceFor("omarchy.media") : null

  WallClock { id: clock }

  // One solar calculation for all screens, only while a theme asks for it.
  Loader {
    id: sun
    active: root.daylight.length > 0
    sourceComponent: Daylight {
      now: clock.date
      shades: root.shades
      here: {
        const config = root.shell.shellConfig
        const place = root.shell.pluginRegistry.findRelativeBarLocation(config, "omarchy.elsewhen", "")
        return place.found ? config.bar.layout[place.section][place.index].here : null
      }
    }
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
        model: root.widgets.filter(widget => widget.id !== "daylight")
        now: clock.date
        shades: root.shades
        playing: root.media?.activePlayer?.isPlaying ? [root.media.title, root.media.artist].filter(Boolean).join("\n") : ""
      }

      Repeater {
        model: root.daylight
        delegate: sun.item?.strip ?? null
      }
    }
  }
}
