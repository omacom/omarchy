//@ pragma AppId org.omarchy.screensaver-look

import QtQuick
import Quickshell
import Quickshell.Wayland

// Shows one screensaver, a folder with a Screensaver.qml, on every display until
// the first key, click, scroll or mouse movement. omarchy-screensaver-run starts
// it, inside its sandbox.
ShellRoot {
  id: root

  readonly property url scene: "file://" + Quickshell.env("OMARCHY_SCREENSAVER_SCENE") + "/Screensaver.qml"
  readonly property var colors: JSON.parse(Quickshell.env("OMARCHY_SCREENSAVER_PALETTE") || "{}")
  readonly property string branding: Quickshell.env("OMARCHY_SCREENSAVER_BRANDING") || ""
  readonly property string look: Quickshell.env("OMARCHY_SCREENSAVER_LOOK") || ""
  readonly property int lookSeconds: parseInt(Quickshell.env("OMARCHY_SCREENSAVER_SECONDS") || "8")

  // Made at its screen's size once that has settled, and again if it changes,
  // since an animator takes its ends when it starts.
  component Scene: Item {
    id: scene

    property bool shown: false

    anchors.fill: parent
    onWidthChanged: settle.restart()
    onHeightChanged: settle.restart()

    Timer {
      id: settle
      interval: 30
      onTriggered: loader.setSource(root.scene, { width: scene.width, height: scene.height })
    }

    // Disabled so a screensaver gets no input by accident. One that sets out
    // to keep it is what the guard outside the sandbox is for.
    Loader {
      id: loader

      enabled: false
      // Quickshell has no exit status to give, so the log says how it went,
      // for omarchy-screensaver-run to read.
      onLoaded: {
        if ("colors" in item) item.colors = root.colors
        if ("branding" in item) item.branding = root.branding
        scene.shown = true
        console.log("SCREENSAVER_SHOWN")
      }
      onStatusChanged: {
        if (status === Loader.Error) {
          console.log("SCREENSAVER_FAILED")
          Qt.quit()
        }
      }
    }
  }

  Variants {
    model: root.look === "" ? Quickshell.screens : []

    PanelWindow {
      required property var modelData

      screen: modelData
      color: "black"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.namespace: "org.omarchy.screensaver"
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

      Scene {}

      Item {
        anchors.fill: parent
        focus: true
        Keys.onPressed: Qt.quit()
      }

      // The pointer arrives wherever it already was, so only movement from
      // there counts as the user coming back.
      MouseArea {
        property bool placed: false
        property point origin

        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.AllButtons
        cursorShape: Qt.BlankCursor
        onPressed: Qt.quit()
        onWheel: Qt.quit()
        onPositionChanged: function(mouse) {
          if (!placed) {
            origin = Qt.point(mouse.x, mouse.y)
            placed = true
          } else if (Math.abs(mouse.x - origin.x) + Math.abs(mouse.y - origin.y) > 8) {
            Qt.quit()
          }
        }
      }
    }
  }

  // omarchy agent look screensaver: a window instead of the overlay, which
  // counts its frames, saves an early and a late picture, and closes itself.
  // The app id above is this window's, and what its window rule matches.
  LazyLoader {
    active: root.look !== ""

    FloatingWindow {
      id: lookWindow

      property int frames: 0

      implicitWidth: 1280
      implicitHeight: 720
      color: "black"
      title: "Omarchy Screensaver"

      Scene { id: lookScene }

      FrameAnimation {
        running: true
        onTriggered: lookWindow.frames++
      }

      // Both pictures are timed from the screensaver loading, as the
      // measuring between them in omarchy-screensaver-run is.
      Timer {
        interval: 1000
        running: lookScene.shown
        onTriggered: lookScene.grabToImage(function(result) {
          result.saveToFile(root.look + "/early.png")
          lookWindow.frames = 0
        })
      }

      Timer {
        interval: root.lookSeconds * 1000
        running: lookScene.shown
        onTriggered: lookScene.grabToImage(function(result) {
          result.saveToFile(root.look + "/late.png")
          console.log("SCREENSAVER_FPS " + Math.round(lookWindow.frames / (root.lookSeconds - 1)))
          Qt.quit()
        })
      }
    }
  }
}
