import QtQuick
import qs.Commons

// One line of a card: what to do and its keys, with a small square that fills
// once it's done. Without `ticks` it is only something to remember.
Item {
  id: row

  property var tones
  property string label: ""
  property string keys: ""
  property bool ticks: true
  property bool done: false
  property bool big: false

  // The square and the keys are in line with the label's first line.
  readonly property real first: Math.max(Style.space(22), caps.implicitHeight)
  implicitHeight: Math.max(first, line.y + line.height)
  // How wide the key caps are, so the card can make room for them.
  readonly property real capsWidth: caps.implicitWidth

  Rectangle {
    id: mark
    visible: row.ticks
    y: Math.round((row.first - height) / 2)
    width: Style.space(9)
    height: width
    color: row.done ? row.tones.accent : "transparent"
    border.width: 1
    border.color: row.done ? row.tones.accent : row.tones.over(row.tones.foreground, 0.5)
    Behavior on color { ColorAnimation { duration: Style.duration(160) } }
  }

  Words {
    id: line
    y: Math.round((row.first - oneLine.height) / 2)
    anchors { left: parent.left; leftMargin: row.ticks ? Style.space(21) : 0; right: caps.left; rightMargin: Style.space(16) }
    tones: row.tones
    text: row.label
    color: row.done ? row.tones.soft : row.tones.foreground
    wrapMode: Text.Wrap
  }

  FontMetrics { id: oneLine; font: line.font }

  KeyCaps {
    id: caps
    y: Math.round((row.first - height) / 2)
    anchors.right: parent.right
    tones: row.tones
    keys: row.keys
    big: row.big && !row.done
    opacity: row.done ? 0.45 : 1
  }
}
