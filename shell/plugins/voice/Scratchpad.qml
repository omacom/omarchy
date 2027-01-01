import QtQuick
import QtQuick.Shapes
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons as Commons
import "Scratchpad.js" as Scratch

Item {
  id: root

  required property bool shown
  property var items: []

  function ink(name, label) {
    var hues = Commons.Color.hues
    var index = ["red", "green", "yellow", "blue", "magenta", "cyan"].indexOf(name)
    if (index >= 0 && hues.length === 6) return hues[index]
    return Commons.Color.flatColor(name, label ? Commons.Color.foreground : Commons.Color.accent)
  }

  function apply(payload) {
    try {
      var request = JSON.parse(payload)
      var screens = Quickshell.screens
      var focused = Hyprland.focusedMonitor?.name || screens[0]?.name
      if (request.action === "list") {
        // An agent can pick up an edit without reading another agent's words.
        var displays = screens.map(s => ({name: s.name, x: s.x, y: s.y, width: s.width, height: s.height}))
        return JSON.stringify({screens: displays, focused, items: items.map(item => {
          var summary = Object.assign({}, item)
          delete summary.text
          return summary
        })})
      }
      items = Scratch.edit(items, request, screens.map(s => s.name), focused)
      return JSON.stringify({ok: true, id: request.action === "create" ? items[items.length - 1].id : request.id})
    } catch (error) {
      return JSON.stringify({error: error.message})
    }
  }

  Variants {
    model: root.shown && root.items.length ? Quickshell.screens : []

    PanelWindow {
      id: surface
      required property var modelData
      readonly property var marks: root.items.filter(item => item.screen === modelData.name)

      screen: modelData
      visible: marks.length > 0
      color: "transparent"
      exclusionMode: ExclusionMode.Ignore
      anchors { top: true; bottom: true; left: true; right: true }
      WlrLayershell.namespace: "omarchy-voice"
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      mask: Region {}

      Repeater {
        model: surface.marks

        Item {
          id: mark
          required property var modelData
          readonly property bool label: modelData.type === "text" || modelData.type === "code"
          readonly property bool highlight: modelData.type === "highlight"
          readonly property color ink: root.ink(modelData.color, label)
          x: modelData.x * surface.width
          y: modelData.y * surface.height
          width: (modelData.width || 0) * surface.width
          height: (modelData.height || 0) * surface.height

          Rectangle {
            visible: mark.label
            x: Math.min(0, surface.width - mark.x - width)
            y: Math.min(0, surface.height - mark.y - height)
            width: Math.min(surface.width, words.implicitWidth + 28)
            height: Math.min(surface.height, words.implicitHeight + 20)
            radius: 8
            color: Commons.Color.background
            border.color: Commons.Color.accent
            clip: true

            Text {
              id: words
              x: 14
              y: 10
              width: parent.width - 28
              text: mark.modelData.text || ""
              textFormat: Text.PlainText
              wrapMode: Text.Wrap
              color: mark.ink
              font.family: mark.modelData.type === "code" ? "monospace" : Commons.Style.fontFamily
              font.pixelSize: mark.modelData.size || 22
            }
          }

          // A thin contrasting edge keeps the stroke visible over matching wallpaper or app colors.
          Repeater {
            model: mark.label ? 0 : 2

            Item {
              id: stroke
              required property int index
              anchors.fill: parent
              readonly property color tone: index ? mark.ink : Commons.Color.background
              readonly property real weight: (mark.highlight ? 2 : 4) + (index ? 0 : 2)

              Rectangle {
                visible: mark.highlight || mark.modelData.type === "rectangle"
                anchors.fill: parent
                anchors.margins: stroke.index ? 0 : -1
                color: mark.highlight && stroke.index ? Qt.alpha(mark.ink, 0.24) : "transparent"
                radius: 6
                border.width: stroke.weight
                border.color: stroke.tone
              }

              Shape {
                visible: mark.modelData.type === "ellipse"
                preferredRendererType: Shape.CurveRenderer
                ShapePath {
                  strokeColor: stroke.tone
                  strokeWidth: stroke.weight
                  fillColor: "transparent"
                  PathAngleArc {
                    centerX: mark.width / 2; centerY: mark.height / 2
                    radiusX: centerX; radiusY: centerY
                    sweepAngle: 360
                  }
                }
              }

              Shape {
                id: arrow
                visible: mark.modelData.type === "arrow"
                readonly property real dx: (mark.modelData.x2 || 0) * surface.width - mark.x
                readonly property real dy: (mark.modelData.y2 || 0) * surface.height - mark.y
                readonly property real length: Math.hypot(dx, dy)
                readonly property real head: Math.min(length / 2, 20)
                transformOrigin: Item.TopLeft
                rotation: Math.atan2(dy, dx) * 180 / Math.PI
                preferredRendererType: Shape.CurveRenderer
                ShapePath {
                  strokeColor: stroke.tone
                  strokeWidth: stroke.weight
                  capStyle: ShapePath.RoundCap
                  joinStyle: ShapePath.RoundJoin
                  fillColor: "transparent"
                  PathLine { x: arrow.length; y: 0 }
                  PathMove { x: arrow.length - arrow.head; y: -arrow.head / 2 }
                  PathLine { x: arrow.length; y: 0 }
                  PathLine { x: arrow.length - arrow.head; y: arrow.head / 2 }
                }
              }
            }
          }
        }
      }
    }
  }
}
