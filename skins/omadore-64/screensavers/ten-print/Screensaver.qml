import QtQuick
import QtQuick.Window

// 10 PRINT CHR$(205.5+RND(1)); : GOTO 10, which draws a maze for as long as
// nobody presses RUN/STOP, with raster bars drifting behind the lines. One
// shader draws all of it.
//
// The colors are its own rather than the theme's: this one belongs to the
// Omadore 64 skin, whose machine had sixteen of them.
ShaderEffect {
  // Each big pixel is a whole number of real ones.
  readonly property real pixel: Math.max(1, Math.round(Math.min(width, height) * Screen.devicePixelRatio / 200)) / Screen.devicePixelRatio
  property size grid: Qt.size(width / pixel, height / pixel)
  property real time: 0

  fragmentShader: "maze.frag.qsb"
}
