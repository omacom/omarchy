import QtQuick

// A lava lamp: blobs of the theme's colors that rise, sink, merge and pull
// apart, in one shader that adds up eight of them for every pixel.
ShaderEffect {
  property var colors: ({})
  // A night scene keeps its dark, whatever the theme.
  property color glass: colors.mode === "light" ? "#0e0e14" : (colors.darker_background ?? "#0e0e14")
  property color first: hue("red", "#f7768e")
  property color second: hue("yellow", "#e0af68")
  property color third: hue("magenta", "#ad8ee6")
  property color fourth: hue("cyan", "#449dab")
  // A light theme's colors are made to stand out on white, so on this dark
  // sky they are lifted.
  function hue(name, standIn) {
    var color = colors[name] ?? standIn
    return colors.mode === "light" ? Qt.lighter(color, 1.5) : color
  }

  property real aspect: width / Math.max(1, height)
  property real time

  fragmentShader: "lava.frag.qsb"

  UniformAnimator on time { from: 0; to: 3600; duration: 3600000; loops: Animation.Infinite }
}
