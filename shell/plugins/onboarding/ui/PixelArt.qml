import QtQuick

// Pixels as squares of a whole number of device pixels, so they stay sharp and
// even: `runs` is [x, y, width] (Ui.pixelRuns), `columns` by `rows` in all, as
// close to `size` wide as that allows.
Item {
  id: art

  property var runs: []
  property int columns: 11
  property int rows: 9
  property real size: 11
  property color color: "white"
  property real dpr: Window.window ? Window.window.devicePixelRatio : 1
  readonly property real dot: Math.max(1, Math.round(size * dpr / columns)) / dpr

  width: columns * dot
  height: rows * dot

  Repeater {
    model: art.runs
    delegate: Rectangle {
      required property var modelData
      x: modelData[0] * art.dot
      y: modelData[1] * art.dot
      width: modelData[2] * art.dot
      height: art.dot
      color: art.color
    }
  }
}
