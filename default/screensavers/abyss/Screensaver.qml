import QtQuick

// Glowing jellyfish rising through dark water. Each is two meshes shaped by its
// vertex shader, a pulsing bell and the curtain of tentacles it trails, so the
// GPU only pays for the pixels they cover.
Rectangle {
  id: root

  property real time: 0
  property var colors: ({})
  property int fps: 24
  readonly property int flecks: Math.round(240 * width / height)
  readonly property bool light: colors.mode === "light"
  readonly property color deep: light ? "#07080d" : Qt.darker(colors.darker_background ?? "#16161e", 2.2)
  function glow(name, standIn) {
    var color = colors[name] ?? standIn
    return light ? Qt.lighter(color, 1.5) : color
  }
  readonly property var tints: [glow("accent", "#7aa2f7"), glow("magenta", "#bb9af7"), glow("cyan", "#7dcfff"), glow("orange", "#ff9e64"), glow("magenta", "#bb9af7"), glow("green", "#9ece6a"), glow("accent", "#7aa2f7")]
  readonly property var rims: [glow("cyan", "#7dcfff"), glow("red", "#f7768e"), glow("foreground", "#c0caf5"), glow("yellow", "#e0af68"), glow("accent", "#7aa2f7"), glow("cyan", "#7dcfff"), glow("magenta", "#bb9af7")]

  color: "black"

  component Water: ShaderEffect {
    property color deep: root.deep
    property color shaft: root.glow("accent", "#7aa2f7")
    property color far: root.glow("cyan", "#7dcfff")
    property real aspect: root.width / root.height
    property real tall: root.height
    property real time: root.time

    anchors.fill: parent
  }

  Water { blending: false; mesh: GridMesh { resolution: Qt.size(256, 12) } vertexShader: "sea.vert.qsb"; fragmentShader: "sea.frag.qsb" }

  Water {
    property color fleck: root.colors.foreground ?? "#c0caf5"
    property real flecks: root.flecks

    cullMode: ShaderEffect.NoCulling
    mesh: GridMesh { resolution: Qt.size(root.flecks * 4 - 1, 1) }
    vertexShader: "snow.vert.qsb"
    fragmentShader: "snow.frag.qsb"
  }

  Repeater {
    model: 11

    Item {
      id: jelly

      required property int index
      // Far ones first: small, slow and dim.
      readonly property real near: [0.09, 0.12, 0.15, 0.19, 0.24, 0.3, 0.38, 0.48, 0.6, 0.74, 0.96][index]
      readonly property color tint: root.tints[(index + 1) % 7]
      readonly property color rim: root.rims[(index + 1) % 7]
      readonly property real seed: index * 1.618 + 0.4

      anchors.fill: parent

      component Part: ShaderEffect {
        property color tint: jelly.tint
        property color rim: jelly.rim
        property color deep: root.deep
        property size view: Qt.size(root.width, root.height)
        property real near: jelly.near
        property real seed: jelly.seed
        property real time: root.time

        anchors.fill: parent
        supportsAtlasTextures: false
        cullMode: ShaderEffect.NoCulling
      }

      Part { mesh: GridMesh { resolution: jelly.near < 0.3 ? Qt.size(32, 20) : Qt.size(64, 48) } vertexShader: "arms.vert.qsb"; fragmentShader: "arms.frag.qsb" }
      Part { mesh: GridMesh { resolution: jelly.near < 0.3 ? Qt.size(32, 14) : Qt.size(64, 28) } vertexShader: "bell.vert.qsb"; fragmentShader: "bell.frag.qsb" }
    }
  }
}
