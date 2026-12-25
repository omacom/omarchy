import QtQuick
import QtQuick.Window

// A chequered ball bouncing around a room of purple lines, in big pixels. One
// shader draws all of it, and no code runs per frame.
//
// The colors are its own rather than the theme's: this one belongs to the Omiga
// Workbench makeover, whose machine had a handful of them.
ShaderEffect {
  // Each big pixel is a whole number of real ones.
  readonly property real pixel: Math.max(1, Math.round(Math.min(width, height) * Screen.devicePixelRatio / 256)) / Screen.devicePixelRatio
  property size grid: Qt.size(width / pixel, height / pixel)
  property real time

  fragmentShader: "ball.frag.qsb"

  UniformAnimator on time { from: 0; to: 3600; duration: 3600000; loops: Animation.Infinite }
}
