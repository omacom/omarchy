import QtQuick

// Ribbons of blue light folding slowly through each other. One shader draws
// them, at half size since they are soft, and no code runs per frame.
//
// The blues are fixed rather than the theme's: this one belongs to the Omac OS X
// overhaul, and is the color of its buttons.
Rectangle {
  id: root

  color: "#0a3a8c"

  ShaderEffect {
    property real aspect: width / Math.max(1, height)
    property real time

    width: root.width / 2
    height: root.height / 2
    scale: 2
    transformOrigin: Item.TopLeft
    layer.enabled: true
    layer.smooth: true
    fragmentShader: "ribbons.frag.qsb"

    UniformAnimator on time { from: 0; to: 3600; duration: 3600000; loops: Animation.Infinite }
  }
}
