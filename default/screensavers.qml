//@ pragma AppId org.omarchy.screensaver-look

import QtQuick
import Quickshell
import Quickshell.Wayland

// Shows one screensaver, a folder with a Screensaver.qml or one that
// default/screensaver.qml can draw, on every display until
// the first key, click, scroll or mouse movement. omarchy-screensaver-run puts
// it beside the screensaver's folder and starts it.
ShellRoot {
  id: root

  readonly property url scene: Qt.resolvedUrl(Quickshell.env("OMARCHY_SCREENSAVER_SETTINGS") ? "screensaver.qml" : "scene/Screensaver.qml")
  readonly property var colors: JSON.parse(Quickshell.env("OMARCHY_SCREENSAVER_PALETTE") || "{}")
  readonly property string branding: Quickshell.env("OMARCHY_SCREENSAVER_BRANDING") || ""
  readonly property string look: Quickshell.env("OMARCHY_SCREENSAVER_LOOK") || ""
  readonly property int lookSeconds: parseInt(Quickshell.env("OMARCHY_SCREENSAVER_SECONDS") || "8")

  // Made at its screen's size once that has settled, and again if it changes,
  // since an animator takes its ends when it starts.
  component Scene: Item {
    id: scene

    property bool shown: false
    // The rate its time is set at, or 0 for a screensaver with neither a time nor a rate.
    readonly property int fps: Math.min(60, Math.max(clock.running ? 1 : 0, loader.item?.fps ?? (clock.running ? 30 : 0)))

    anchors.fill: parent
    onWidthChanged: settle.restart()
    onHeightChanged: settle.restart()

    Timer {
      id: settle
      interval: 30
      onTriggered: loader.setSource(root.scene, { width: scene.width, height: scene.height })
    }

    // Seconds since it was shown, for a screensaver that declares a time. A
    // window is drawn again only when something in it changes, so this holds
    // one to its fps on a display that refreshes at 120, where an animator
    // would have it drawn at every refresh.
    Timer {
      id: clock

      property real began: 0

      interval: Math.round(1000 / Math.max(1, scene.fps))
      repeat: true
      onRunningChanged: began = Date.now()
      onTriggered: loader.item.time = (Date.now() - began) / 1000
    }

    // Disabled, so a screensaver doesn't take the input that dismisses it.
    Loader {
      id: loader

      enabled: false
      // Quickshell has no exit status to give, so the log says how it went,
      // for omarchy-screensaver-run to read.
      onLoaded: {
        if ("colors" in item) item.colors = root.colors
        if ("branding" in item) item.branding = root.branding
        if ("time" in item) clock.start()
        scene.shown = true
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

      // Counts the frames drawn without asking for any.
      Connections {
        target: lookScene.Window.window
        function onFrameSwapped() { lookWindow.frames++ }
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
          console.log("SCREENSAVER_FPS " + Math.round(lookWindow.frames / (root.lookSeconds - 1)) + " " + lookScene.fps)
          Qt.quit()
        })
      }
    }
  }
}
