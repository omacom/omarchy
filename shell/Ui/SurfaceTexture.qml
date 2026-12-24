import QtQuick
import "../Commons/BorderGeometry.js" as Geometry

// The fill a theme lays over a surface's color: "stripes(#fff #eee 2)" or
// "gradient(#fff #ddd)", from a section's background-texture in shell.toml.
Item {
  id: root

  property string texture: ""
  property real radius: 0

  readonly property var _texture: Geometry.parseTexture(texture)
  readonly property var _colors: _texture ? _texture.colors : ["transparent", "transparent"]

  Loader {
    anchors.fill: parent
    active: !!root._texture && root._texture.kind === "gradient"

    sourceComponent: Rectangle {
      radius: root.radius
      gradient: Gradient {
        GradientStop { position: Geometry.stopPosition(root._colors, 0); color: Geometry.stopColor(root._colors, 0) }
        GradientStop { position: Geometry.stopPosition(root._colors, 1); color: Geometry.stopColor(root._colors, 1) }
        GradientStop { position: Geometry.stopPosition(root._colors, 2); color: Geometry.stopColor(root._colors, 2) }
        GradientStop { position: Geometry.stopPosition(root._colors, 3); color: Geometry.stopColor(root._colors, 3) }
      }
    }
  }

  // One small tile the GPU repeats. It stops short of rounded corners, which
  // it would fill square.
  Loader {
    anchors.fill: parent
    anchors.topMargin: root.radius
    anchors.bottomMargin: root.radius
    active: !!root._texture && root._texture.kind === "stripes"

    sourceComponent: Image {
      readonly property int size: root._texture ? root._texture.size : 1

      source: "data:image/svg+xml;utf8," + encodeURIComponent("<svg xmlns='http://www.w3.org/2000/svg' width='8' height='" + size * 2 + "'>"
        + "<rect width='8' height='" + size + "' fill='" + root._colors[0] + "'/>"
        + "<rect y='" + size + "' width='8' height='" + size + "' fill='" + root._colors[1] + "'/></svg>")
      fillMode: Image.Tile
      smooth: false
    }
  }
}
