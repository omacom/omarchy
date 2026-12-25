import QtQuick
import QtQuick.Shapes

// Many things crossing the screen. Each plane is drawn once and then only
// moved, to where the time says it is.
Rectangle {
  id: root

  property real time: 0
  property var colors: ({})
  readonly property int count: 28

  color: colors.background ?? "#1a1b26"

  // The same scatter every time, without a random number that would differ
  // between displays.
  function scatter(index, salt) {
    return (Math.sin(index * 127.1 + salt * 311.7) * 43758.5453) % 1 * 0.5 + 0.5
  }

  Repeater {
    model: root.count

    Item {
      id: plane

      // Far planes are small, faint and slow; near ones large, bright and fast.
      readonly property real depth: 0.35 + root.scatter(index, 1) * 0.65
      readonly property real size: root.height * 0.11 * depth
      readonly property real lane: root.height * (0.04 + root.scatter(index, 2) * 0.86)
      readonly property real crossing: 26 / depth
      readonly property real head: root.scatter(index, 3)

      width: size
      height: size * 0.6
      // Each starts partway across, so the screen is full from the first frame.
      x: (root.width + size) * ((head + root.time / crossing) % 1) - size
      y: lane + size * 0.25 * (1 - Math.cos(root.time * (0.8 + head * 0.5)))
      z: depth
      opacity: 0.25 + depth * 0.75

      Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
          strokeWidth: 0
          fillColor: root.colors.foreground ?? "#c0caf5"
          PathPolyline {
            path: [Qt.point(0, 0), Qt.point(plane.width, plane.height * 0.45), Qt.point(plane.width * 0.3, plane.height * 0.55), Qt.point(0, 0)]
          }
        }

        ShapePath {
          strokeWidth: 0
          fillColor: root.colors.accent ?? "#7aa2f7"
          PathPolyline {
            path: [Qt.point(plane.width * 0.3, plane.height * 0.55), Qt.point(plane.width, plane.height * 0.45), Qt.point(plane.width * 0.38, plane.height), Qt.point(plane.width * 0.3, plane.height * 0.55)]
          }
        }
      }
    }
  }
}
