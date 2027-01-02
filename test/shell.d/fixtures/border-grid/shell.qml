import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

// Draws bordered rows at positions partway into a pixel on a fractionally
// scaled output, inside a clip as tight as a panel's list, and saves what was
// drawn, for the test to compare the sides of each. Beside them, lines that
// each start at another part of a pixel.
ShellRoot {
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  PanelWindow {
    id: window
    screen: Quickshell.screens.find(function(screen) { return screen.name === Quickshell.env("BORDER_GRID_OUTPUT") }) ?? null
    // Whole at every scale the test uses, or the grab would be resampled.
    implicitWidth: 480
    implicitHeight: 240
    color: "black"

    Rectangle {
      id: canvas
      anchors.fill: parent
      color: "black"

      Repeater {
        id: rows
        // A native border, one drawn as a path, and both scrolled after they
        // were first drawn.
        model: [
          { at: 15, gradient: false, scroll: 0 },
          { at: 15.3, gradient: true, scroll: 0 },
          { at: 14.5, gradient: false, scroll: 0.7 },
          { at: 14.9, gradient: true, scroll: 0.3 },
        ]

        Item {
          id: list
          required property var modelData
          required property int index
          property real contentY: 0
          x: modelData.at
          y: 10 + index * 45.3
          width: 350
          height: 31
          clip: true

          Item {
            y: -list.contentY
            BorderSurface {
              width: 350
              height: 31
              color: "transparent"
              borderSpec: ({
                color: "#ff0000",
                widths: { top: 1, right: 1, bottom: 1, left: 1 },
                gradient: { colors: ["#ff0000", "#ff0000"], angle: 0, enabled: list.modelData.gradient },
                bevel: []
              })
            }
          }
        }
      }

      // A translucent border drawn as a path, which the fill must meet.
      CornerRectangle {
        id: rounded
        x: 15.3
        y: 195.3
        width: 350
        height: 31
        radius: 8
        roundingPower: 4
        color: "#00ff00"
        border.width: 1
        border.color: "#80ff0000"
      }

      Repeater {
        id: lines
        model: [10.1, 20.35, 30.6, 40.85]

        HairLine {
          required property real modelData
          x: 375
          y: modelData
          width: 20
          height: 1
          color: "#ff0000"
        }
      }
    }

    Timer {
      interval: 300
      running: window.backingWindowVisible
      onTriggered: {
        for (var i = 0; i < rows.count; i++) {
          // Scrolling moves a row's edge past the clip, which cuts it rightly.
          rows.itemAt(i).clip = rows.model[i].scroll === 0
          rows.itemAt(i).contentY = rows.model[i].scroll
        }
        canvas.grabToImage(function(grab) {
          var scale = window.devicePixelRatio
          var expected = Number(Quickshell.env("BORDER_GRID_SCALE"))
          result.setText(JSON.stringify({
            ok: grab.saveToFile(Quickshell.env("GRAB")) && Math.abs(scale - expected) < 0.01,
            scale: scale,
            rounded: [rounded.x, rounded.y, rounded.width, rounded.height].map(function(at) { return at * scale }),
            lines: lines.model.map(function(at) { return [385 * scale, at * scale] }),
            rows: rows.model.map(function(row, i) {
              var item = rows.itemAt(i)
              return [item.x, item.y - row.scroll, item.width, item.height].map(function(at) { return at * scale })
            })
          }))
        })
      }
    }
  }
}
