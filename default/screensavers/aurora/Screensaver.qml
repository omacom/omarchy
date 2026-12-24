import QtQuick

// Northern lights over a starry sky, in one shader: three curtains of light
// that sway and ripple, each a few sines per pixel.
ShaderEffect {
  property var colors: ({})
  // A night scene keeps its dark, whatever the theme.
  property color sky: colors.mode === "light" ? "#0e0e14" : (colors.darker_background ?? "#0e0e14")
  property color low: hue("green", "#9ece6a")
  property color mid: hue("cyan", "#449dab")
  property color high: hue("magenta", "#ad8ee6")
  // A light theme's colors are made to stand out on white, so on this dark
  // sky they are lifted.
  function hue(name, standIn) {
    var color = colors[name] ?? standIn
    return colors.mode === "light" ? Qt.lighter(color, 1.5) : color
  }

  property real aspect: width / Math.max(1, height)
  property real time

  fragmentShader: "aurora.frag.qsb"

  UniformAnimator on time { from: 0; to: 3600; duration: 3600000; loops: Animation.Infinite }
}
