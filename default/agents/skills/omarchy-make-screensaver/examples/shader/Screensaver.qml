import QtQuick

// One shader over the whole screen, in the theme's colors. The GPU draws every
// pixel, each time Omarchy moves the time on.
ShaderEffect {
  property real time: 0
  property var colors: ({})
  property color low: colors.background ?? "#1a1b26"
  property color mid: colors.accent ?? "#7aa2f7"
  property color high: colors.magenta ?? "#bb9af7"
  property real aspect: width / Math.max(1, height)

  blending: false
  fragmentShader: "plasma.frag.qsb"
}
