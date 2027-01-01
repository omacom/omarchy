import QtQuick
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons

Item {
  id: root

  property real size: Style.font.icon
  property real artworkScale: 0.96
  property color color: Commons.Color.foreground

  width: size
  height: size
  implicitWidth: size
  implicitHeight: size

  Shape {
    anchors.fill: parent
    antialiasing: true
    layer.enabled: true
    layer.samples: 4
    scale: root.artworkScale

    // Isometric VM cube: top face (brightest)
    ShapePath {
      fillColor: root.color
      strokeWidth: 0
      startX: root.width * 0.50
      startY: root.height * 0.04
      PathLine { x: root.width * 0.868; y: root.height * 0.252 }
      PathLine { x: root.width * 0.50;  y: root.height * 0.464 }
      PathLine { x: root.width * 0.132; y: root.height * 0.252 }
      PathLine { x: root.width * 0.50;  y: root.height * 0.04 }
    }

    // Left face (medium shade)
    ShapePath {
      fillColor: Qt.alpha(root.color, 0.72)
      strokeWidth: 0
      startX: root.width * 0.10
      startY: root.height * 0.308
      PathLine { x: root.width * 0.468; y: root.height * 0.520 }
      PathLine { x: root.width * 0.468; y: root.height * 0.944 }
      PathLine { x: root.width * 0.10;  y: root.height * 0.732 }
      PathLine { x: root.width * 0.10;  y: root.height * 0.308 }
    }

    // Right face (subtle shade)
    ShapePath {
      fillColor: Qt.alpha(root.color, 0.48)
      strokeWidth: 0
      startX: root.width * 0.532
      startY: root.height * 0.520
      PathLine { x: root.width * 0.90;  y: root.height * 0.308 }
      PathLine { x: root.width * 0.90;  y: root.height * 0.732 }
      PathLine { x: root.width * 0.532; y: root.height * 0.944 }
      PathLine { x: root.width * 0.532; y: root.height * 0.520 }
    }
  }
}
