import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../panels/elsewhen" as Elsewhen
import "../panels/elsewhen/GlobeModel.js" as Solar

// Pieces standing on the desktop, under every window, as shell.json's
// desktop.widgets lists them. They are only looked at, so the desktop gets
// every click.
Item {
  id: root

  property var shell: null
  property var manifest: null

  readonly property var widgets: Util.widgetList(shell?.shellConfig?.desktop?.widgets)
  readonly property var media: widgets.some(function(widget) { return widget.id === "playing" }) ? shell.firstPartyServiceFor("omarchy.media") : null
  readonly property var moons: widgets.filter(widget => widget.id === "moon")
  readonly property real moonPhase: moons.length ? Solar.moonPhase(clock.date.getTime()) : 0

  WallClock { id: clock }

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
        id: placed
        model: root.widgets.filter(widget => widget.id !== "moon")
        now: clock.date
        shades: root.shell?.serviceFor("omarchy.background")?.shades ?? null
        playing: root.media?.activePlayer?.isPlaying ? [root.media.title, root.media.artist].filter(Boolean).join("\n") : ""
      }

      Repeater {
        model: root.moons
        Elsewhen.MoonDot {
          id: moon
          required property var modelData
          readonly property point place: Util.placed(modelData, width, height, parent)
          readonly property color ink: Util.standout([].concat(modelData.color || Commons.Color.foreground), placed.shades, moon, parent)
          x: place.x
          y: place.y
          width: Style.space(modelData.size || 96)
          height: width
          phase: root.moonPhase
          color: Util.alpha(ink, 1)
          opacity: ink.a
        }
      }
    }
  }
}
