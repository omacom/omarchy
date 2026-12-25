import QtQuick

// Ribbons of blue light folding slowly through each other. One shader draws
// them, at half size since they are soft.
//
// The blues are fixed rather than the theme's: this one belongs to the Omac OS X
// makeover, and is the color of its buttons.
Rectangle {
  id: root

  property real time: 0
  // Slow enough to move smoothly at this rate, and Qt draws a second frame for
  // each one to fill the half-size layer.
  property int fps: 20

  color: "#0a3a8c"

  ShaderEffect {
    property real aspect: width / Math.max(1, height)
    property real time: root.time

    width: root.width / 2
    height: root.height / 2
    scale: 2
    transformOrigin: Item.TopLeft
    layer.enabled: true
    layer.smooth: true
    fragmentShader: "ribbons.frag.qsb"
  }
}
