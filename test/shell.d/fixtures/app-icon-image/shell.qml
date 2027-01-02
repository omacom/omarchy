import QtQuick
import Quickshell
import Quickshell.Io
import qs.Ui

// Draws a striped icon at positions partway into a pixel and saves what was
// drawn, for the test to look for blended stripes.
ShellRoot {
  id: root

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  FileView { id: stripes; path: Quickshell.env("GRAB") + ".svg"; blockWrites: true }

  PanelWindow {
    id: window
    implicitWidth: 300
    implicitHeight: 100
    color: "white"

    Rectangle {
      id: canvas
      property url iconSource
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
          source: canvas.iconSource
        }
      }
    }

    Timer {
      interval: 300
      running: window.backingWindowVisible
      onTriggered: {
        // One physical pixel per stripe, across the top and down the bottom.
        var size = Math.round(40 * window.devicePixelRatio)
        var top = Math.floor(size / 2)
        var svg = '<svg xmlns="http://www.w3.org/2000/svg" width="' + size + '" height="' + size + '"><rect width="100%" height="100%" fill="white"/>'
        for (var x = 0; x < size; x += 2)
          svg += '<rect x="' + x + '" width="1" height="' + top + '"/>'
        for (var y = top; y < size; y += 2)
          svg += '<rect y="' + y + '" width="' + size + '" height="1"/>'
        stripes.setText(svg + '</svg>')
        canvas.iconSource = "file://" + stripes.path
        canvas.grabToImage(function(grab) {
          var saved = grab.saveToFile(Quickshell.env("GRAB"))
          result.setText(JSON.stringify({ ok: saved && icons.itemAt(0).status === Image.Ready, pixels: size }))
        })
      }
    }
  }
}
