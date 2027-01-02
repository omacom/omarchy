import QtQuick
import Quickshell
import Quickshell.Io
import qs.Ui

// Draws a striped icon at positions partway into a pixel and saves what was
// drawn, for the test to look for blended stripes.
ShellRoot {
  id: root

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  PanelWindow {
    id: window
    implicitWidth: 300
    implicitHeight: 100
    color: "white"

    Rectangle {
      id: canvas
      anchors.fill: parent
      color: "white"

      Repeater {
        id: icons
        model: [0.25, 0.5, 0.75]

        AppIconImage {
          required property real modelData
          required property int index
          x: 10 + index * 100 + modelData
          y: 10 + modelData
          width: 40
          height: 40
          asynchronous: false
          // Striped pixel by pixel, for the size it covers at this scale.
          source: "file://" + Quickshell.env("ICONS") + "/" + pixels + ".svg"
        }
      }
    }

    Timer {
      interval: 300
      running: window.backingWindowVisible
      onTriggered: canvas.grabToImage(function(grab) {
        var saved = grab.saveToFile(Quickshell.env("GRAB"))
        result.setText(JSON.stringify({ ok: saved && icons.itemAt(0).status === Image.Ready, pixels: icons.itemAt(0).pixels }))
      })
    }
  }
}
