import QtQuick
import QtQuick.Shapes

// The ✕, in thin lines on a grid of 16.
Shape {
  id: icon
  property color color: "white"

  width: 16
  height: width
  preferredRendererType: Shape.CurveRenderer

  ShapePath {
    scale: Qt.size(icon.width / 16, icon.height / 16)
    strokeColor: icon.color
    strokeWidth: 1.4 * icon.width / 16
    fillColor: "transparent"
    capStyle: ShapePath.FlatCap
    joinStyle: ShapePath.MiterJoin
    PathSvg { path: "M3 3l10 10M13 3 3 13" }
  }
}
