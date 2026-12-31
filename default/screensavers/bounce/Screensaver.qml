import QtQuick

// The Omarchy mark changes color at each bounce and just misses the corner.
Rectangle {
  id: root

  property real time: 0
  property var colors: ({})

  color: colors.background ?? "#1a1b26"

  readonly property var tints: [colors.blue, colors.red, colors.green, colors.magenta, colors.cyan, colors.yellow]
  readonly property real unit: Math.min(width, height)
  readonly property int side: 15 * Math.max(1, Math.round(unit / 100))
  readonly property real across: width - side
  readonly property real down: height - side
  readonly property real longer: Math.max(across, down)

  // Cross the long side five times per lap. A coprime number of short
  // crossings keeps the path near 45 degrees and the two edges in sync
  // only once per lap.
  readonly property int crossings: {
    const n = Math.round(5 * longer / Math.min(across, down))
    return n % 5 === 0 ? n + 1 : n
  }
  readonly property real lap: 0.83 + time * unit / (38 * longer)
  readonly property real horizontal: lap * (across > down ? 5 : crossings)
  readonly property real vertical: lap * (across > down ? crossings : 5) + 1 + 2 / down

  // The vertical bounce is two pixels early. Count that close pair as
  // one color change so the mark doesn't flash for a single frame.
  readonly property int hits: Math.floor(horizontal) + Math.floor(vertical) - Math.floor(lap)

  function position(leg, distance) {
    return Math.round((1 - Math.abs(leg % 2 - 1)) * distance)
  }

  Text {
    x: root.position(root.horizontal, root.across)
    y: root.position(root.vertical, root.down) + root.side - baselineOffset
    font.family: "omarchy"
    font.pixelSize: root.side
    renderType: Text.NativeRendering
    text: "\ue900"
    color: root.tints[root.hits % root.tints.length] ?? root.colors.foreground ?? "#c0caf5"
  }
}
