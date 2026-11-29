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

  // A screensaver is made at the size of its screen, once that has settled, and
  // made again if it ever changes: an animator takes its start and end when it
  // starts, so a screensaver has to know its size from its first line. One that
  // declares colors or branding gets the theme's colors and the branding text.
  // It is disabled, so it can never keep the input that dismisses it.
  component Scene: Item {
    id: scene

    anchors.fill: parent
    onWidthChanged: settle.restart()
    onHeightChanged: settle.restart()

    Timer {
      id: settle
      interval: 30
      onTriggered: loader.setSource(root.scene, { width: scene.width, height: scene.height })
    }

    Loader {
      id: loader

      enabled: false
      onLoaded: {
        if ("colors" in item) item.colors = root.colors
        if ("branding" in item) item.branding = root.branding
      }
      // Quickshell has no exit status to give, so the log carries the failure.
      onStatusChanged: {
        if (status === Loader.Error) {
          console.log("SCREENSAVER_ERROR")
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

      // The early picture is taken before omarchy-screensaver-run starts
      // measuring, so what it measures is the screensaver alone.
      Timer {
        interval: 1000
        running: true
        onTriggered: lookScene.grabToImage(function(result) {
          result.saveToFile(root.look + "/early.png")
          lookWindow.frames = 0
        })
      }

      Timer {
        interval: root.lookSeconds * 1000
        running: true
        onTriggered: lookScene.grabToImage(function(result) {
          result.saveToFile(root.look + "/late.png")
          console.log("SCREENSAVER_FPS " + Math.round(lookWindow.frames / (root.lookSeconds - 1)))
          Qt.quit()
        })
      }
    }
  }
}
