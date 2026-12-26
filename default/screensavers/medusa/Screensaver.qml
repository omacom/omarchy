import QtQuick

// Translucent jellyfish swimming toward the light. Each is a still picture on a
// mesh its vertex shader bends, so the GPU only pays for the pixels it covers.
Item {
  id: root

  property real time: 0
  property var colors: ({})
  property int fps: 30
  // Everything repeats after four minutes, without a seam.
  readonly property real clock: time % 240

  Image { id: bell; visible: false; source: "bell.png"; mipmap: true }
  Image { id: veil; visible: false; source: "veil.png"; mipmap: true }
  Image { id: haze; visible: false; source: "haze.png" }
  Image { id: aura; visible: false; source: "aura.png" }

  component Water: ShaderEffect {
    property color deep: root.colors.blue ?? "#7aa2f7"
    property color sky: root.colors.cyan ?? "#7dcfff"
    property size view: Qt.size(width, height)
    property real clock: root.clock

    anchors.fill: parent
  }

  Water {
    blending: false
    mesh: GridMesh { resolution: Qt.size(320, 24) }
    vertexShader: "water.vert.qsb"
    fragmentShader: "water.frag.qsb"
  }

  // Specks drift in three layers, each a grid with one speck to a cell.
  Repeater {
    model: [{ cells: 24, speed: 0.3, bright: 0.64 }, { cells: 9, speed: 0.15, bright: 0.64 }, { cells: 4, speed: 0.15, bright: 0.19 }]

    Water {
      required property var modelData
      property real cells: modelData.cells
      property real speed: modelData.speed
      property real bright: modelData.bright
      property real across: Math.ceil(cells * width / height) + 3
      readonly property int specks: across * (cells + 2)

      cullMode: ShaderEffect.NoCulling
      mesh: GridMesh { resolution: Qt.size(specks * 4 - 1, 1) }
      vertexShader: "specks.vert.qsb"
      fragmentShader: "specks.frag.qsb"
    }
  }

  Repeater {
    id: swarm

    model: Math.max(12, Math.ceil(14 * root.width / root.height))

    ShaderEffect {
      required property int index
      property variant body: index % 2 ? bell : veil
      property variant halo: index % 2 ? haze : aura
      property real clock: root.clock
      property real number: index
      property real count: swarm.count
      property size view: Qt.size(width, height)
      property color ice: root.colors.cyan ?? "#7dcfff"
      property color coral: root.colors.magenta ?? "#bb9af7"
      property color pearl: root.colors.yellow ?? "#e0af68"
      property color sea: root.colors.blue ?? "#7aa2f7"

      anchors.fill: parent
      mesh: GridMesh { resolution: Qt.size(12, 66) }
      vertexShader: "swim.vert.qsb"
      fragmentShader: "swim.frag.qsb"
    }
  }
}
