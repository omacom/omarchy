import QtQuick
import qs.Commons

// A thin line, across or down, that is as thick wherever it lands. At a
// fractional scale one logical pixel covers one physical pixel in some places
// and two in others, so the line is drawn a whole number of them thick instead,
// while its layout stays put.
Item {
  id: root

  property color color: "white"
  readonly property real gridScale: PixelGrid.scaleFor(root)
  readonly property rect drawn: {
    if (gridScale === 1) return Qt.rect(0, 0, width, height)
    var at = PixelGrid.positionOf(root)
    var x = PixelGrid.start(at.x, gridScale), y = PixelGrid.start(at.y, gridScale)
    return Qt.rect(x - at.x, y - at.y,
      width < height ? PixelGrid.thickness(width, gridScale) : PixelGrid.end(at.x + width, x, gridScale) - x,
      width < height ? PixelGrid.end(at.y + height, y, gridScale) - y : PixelGrid.thickness(height, gridScale))
  }

  Rectangle {
    x: root.drawn.x
    y: root.drawn.y
    width: root.drawn.width
    height: root.drawn.height
    color: root.color
  }
}
