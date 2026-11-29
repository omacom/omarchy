import QtQuick

// One shader over the whole screen, in the theme's colors. The GPU draws every
// pixel, and time advances on the render thread, so no code runs per frame.
ShaderEffect {
  property var colors: ({})
  property color low: colors.background ?? "#1a1b26"
  property color mid: colors.accent ?? "#7aa2f7"
  property color high: colors.magenta ?? "#bb9af7"
  property real aspect: width / Math.max(1, height)
  property real time

  fragmentShader: "plasma.frag.qsb"

  UniformAnimator on time { from: 0; to: 3600; duration: 3600000; loops: Animation.Infinite }
}
