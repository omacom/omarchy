import QtMultimedia
import QtQuick
import QtQuick.Window
import Quickshell

// Draws a screensaver that has no code of its own to run: a fragment shader with
// up to four images, or a movie. It's what a theme can bring.
// docs/screensavers.md says what the shader is given.
Rectangle {
  id: root

  readonly property var settings: JSON.parse(Quickshell.env("OMARCHY_SCREENSAVER_SETTINGS"))
  readonly property int fps: settings.fps ?? 30
  readonly property bool soft: settings.smooth ?? false
  property real time: 0
  property var colors: ({})

  // How many real pixels one of the shader's takes up: a whole number, so big
  // ones are all the same size.
  readonly property int pixel: settings.rows ? Math.max(1, Math.round(Math.min(width, height) * Screen.devicePixelRatio / settings.rows)) : 1
  readonly property size grid: Qt.size(Math.ceil(width * Screen.devicePixelRatio / pixel), Math.ceil(height * Screen.devicePixelRatio / pixel))

  color: "black"

  Loader {
    anchors.fill: parent
    sourceComponent: root.settings.movie ? movie : shader
  }

  Component {
    id: movie

    Video {
      source: Qt.resolvedUrl("scene/" + root.settings.movie)
      fillMode: VideoOutput.PreserveAspectCrop
      loops: MediaPlayer.Infinite
      muted: true
      onErrorOccurred: {
        console.log("SCREENSAVER_FAILED")
        Qt.quit()
      }
      Component.onCompleted: play()
    }
  }

  Component {
    id: shader

    Item {
      component Picture: Image {
        required property int number

        visible: false
        smooth: root.soft
        source: root.settings.images?.[number] ? Qt.resolvedUrl("scene/" + root.settings.images[number]) : ""
      }

      Picture { id: first; number: 1 }
      Picture { id: second; number: 2 }
      Picture { id: third; number: 3 }
      Picture { id: fourth; number: 4 }

      ShaderEffect {
        id: scene

        property real time: root.time
        property real seed: 0
        property size size: root.grid
        property variant image1: first
        property variant image2: second
        property variant image3: third
        property variant image4: fourth
        property variant last: root.settings.feedback ? shown : null
        property color background: root.colors.background ?? "#1a1b26"
        property color foreground: root.colors.foreground ?? "#a9b1d6"
        property color accent: root.colors.accent ?? "#7aa2f7"
        property color red: root.colors.red ?? "#f7768e"
        property color orange: root.colors.orange ?? "#ff9e64"
        property color yellow: root.colors.yellow ?? "#e0af68"
        property color green: root.colors.green ?? "#9ece6a"
        property color cyan: root.colors.cyan ?? "#7dcfff"
        property color blue: root.colors.blue ?? "#7aa2f7"
        property color magenta: root.colors.magenta ?? "#bb9af7"

        width: root.grid.width
        height: root.grid.height
        blending: false
        fragmentShader: "scene/screensaver.frag.qsb"
        Component.onCompleted: seed = Math.random()
      }

      ShaderEffectSource {
        id: shown

        width: root.grid.width * root.pixel / Screen.devicePixelRatio
        height: root.grid.height * root.pixel / Screen.devicePixelRatio
        sourceItem: scene
        textureSize: root.grid
        recursive: root.settings.feedback ?? false
        // Live, one that draws on itself would never stop: it goes on when the time does.
        live: !recursive
        hideSource: true
        smooth: root.soft

        Connections {
          target: shown.recursive ? root : null
          function onTimeChanged() { shown.scheduleUpdate() }
        }
      }
    }
  }
}
