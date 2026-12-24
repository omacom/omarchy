import QtQuick

// A striped sun going down over a neon grid that rolls toward you, all of it
// one shader: the GPU works out every pixel, and no code runs per frame.
ShaderEffect {
  property var colors: ({})
  // A night scene keeps its dark, whatever the theme.
  property color sky: colors.mode === "light" ? "#0e0e14" : (colors.darker_background ?? "#0e0e14")
  property color haze: hue("magenta", "#ad8ee6")
  property color sunTop: hue("yellow", "#e0af68")
  property color sunBottom: hue("red", "#f7768e")
  property color grid: hue("cyan", "#449dab")
  // A light theme's colors are made to stand out on white, so on this dark
  // sky they are lifted.
  function hue(name, standIn) {
    var color = colors[name] ?? standIn
    return colors.mode === "light" ? Qt.lighter(color, 1.5) : color
  }

  property real aspect: width / Math.max(1, height)
  property real time

  fragmentShader: "sunset.frag.qsb"

  UniformAnimator on time { from: 0; to: 3600; duration: 3600000; loops: Animation.Infinite }
}
