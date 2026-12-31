import QtQuick
import QtQuick.Shapes

// An icon in thin lines on a grid of 16: the ✕, the check for what is done, or
// Back and Skip, which are the same arrow with Skip's running into a bar.
Shape {
  id: icon
  property string name: "close"
  property color color: "white"
  readonly property var paths: ({
    close: "M3 3l10 10M13 3 3 13",
    check: "M2.5 8.5l3.5 3.5 7.5-8",
    back: "M10 3 5 8l5 5",
    skip: "M4 3l5 5-5 5M12.5 3v10"
  })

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
    PathSvg { path: icon.paths[icon.name] }
  }
}
