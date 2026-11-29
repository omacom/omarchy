import QtQuick

// A demo in the old style: copper bars and stars from one shader, the branding
// logo swaying over them, and a scroller riding a sine wave. Everything that
// moves is moved by the GPU or by an animator on the render thread.
Rectangle {
  id: root

  property var colors: ({})
  property string branding: ""
  readonly property string message: "OMARCHY   ...   GREETINGS TO EVERYONE WHO STILL WATCHES THE SCREENSAVER   ...   MADE WITH OMARCHY-MAKE-SCREENSAVER   ...   "
  readonly property real cell: height * 0.07

  color: "black"

  ShaderEffect {
    property color first: root.colors.accent ?? "#7aa2f7"
    property color second: root.colors.magenta ?? "#bb9af7"
    property color third: root.colors.cyan ?? "#7dcfff"
    property real aspect: width / Math.max(1, height)
    property real time

    anchors.fill: parent
    fragmentShader: "copper.frag.qsb"

    UniformAnimator on time { from: 0; to: 3600; duration: 3600000; loops: Animation.Infinite }
  }

  Text {
    id: logo

    anchors.horizontalCenter: parent.horizontalCenter
    y: root.height * 0.16
    text: root.branding
    textFormat: Text.PlainText
    color: root.colors.foreground ?? "#c0caf5"
    font.family: "monospace"
    // Sized to fit from the text itself: its lines and its longest line.
    readonly property var lines: root.branding.split("\n")
    readonly property int longest: lines.reduce(function(most, line) { return Math.max(most, line.length) }, 1)
    font.pixelSize: Math.max(8, Math.min(root.height * 0.42 / lines.length, root.width * 0.8 / longest / 0.6))

    SequentialAnimation on scale {
      loops: Animation.Infinite
      ScaleAnimator { from: 0.94; to: 1.04; duration: 3200; easing.type: Easing.InOutSine }
      ScaleAnimator { from: 1.04; to: 0.94; duration: 3200; easing.type: Easing.InOutSine }
    }
  }

  Item {
    y: root.height * 0.76

    Repeater {
      model: root.message.length

      Text {
        id: letter

        x: index * root.cell * 0.7
        text: root.message[index]
        textFormat: Text.PlainText
        color: root.colors.yellow ?? "#e0af68"
        font.family: "monospace"
        font.bold: true
        font.pixelSize: root.cell

        // Every letter bobs the same way, each a beat after the one before it,
        // which is what makes the wave travel along the line.
        SequentialAnimation {
          running: true

          PauseAnimation { duration: index * 90 % 2400 }
          SequentialAnimation {
            loops: Animation.Infinite
            YAnimator { target: letter; from: 0; to: root.cell * 1.6; duration: 1200; easing.type: Easing.InOutSine }
            YAnimator { target: letter; from: root.cell * 1.6; to: 0; duration: 1200; easing.type: Easing.InOutSine }
          }
        }
      }
    }

    XAnimator on x {
      from: root.width
      to: -root.message.length * root.cell * 0.7
      duration: (root.width + root.message.length * root.cell * 0.7) / root.cell * 260
      loops: Animation.Infinite
    }
  }
}
