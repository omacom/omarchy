import QtQuick
import qs.Commons
import qs.Commons as Commons

Item {
  id: capTrack
  required property int value
  required property int minimum
  required property int maximum
  required property int increment
  required property color ink
  required property string family
  readonly property real inset: Style.space(15)
  readonly property real span: Math.max(1, width - 2 * inset)
  readonly property real midline: Style.space(17)
  readonly property bool mirrored: LayoutMirroring.enabled
  readonly property int intervals: Math.max(1, Math.round((maximum - minimum) / increment))
  readonly property int labelStride: {
    var room = Math.max(1, Math.floor(span / Style.space(34)))
    for (var stride of [1, 2, 5, 10, 20, 25, 50, 100]) {
      if (stride * room >= intervals) return stride
    }
    return intervals
  }
  readonly property int barStride: Math.max(1, Math.ceil(intervals / 55))
  readonly property real pitch: Math.min(Style.space(9), span * barStride / intervals)
  // Always include both ends, even on a range such as 57 to 100.
  readonly property var labels: {
    var marks = [minimum]
    for (var i = intervals - labelStride; i > 0; i -= labelStride) {
      if (i * span / intervals >= Style.space(32)) marks.splice(1, 0, minimum + i * increment)
    }
    marks.push(maximum)
    return marks
  }
  signal preview(int percent)

  implicitHeight: Style.space(52)

  function position(percent) {
    var fraction = (percent - minimum) / Math.max(1, maximum - minimum)
    return inset + span * (mirrored ? 1 - fraction : fraction)
  }

  function selectAt(x) {
    var fraction = Math.max(0, Math.min(1, (x - inset) / span))
    var index = Math.round((mirrored ? 1 - fraction : fraction) * intervals)
    preview(minimum + index * increment)
  }

  Repeater {
    model: capTrack.visible ? Math.ceil(capTrack.intervals / capTrack.barStride) + 1 : 0
    Rectangle {
      required property int index
      readonly property int percent: Math.min(capTrack.maximum, capTrack.minimum + index * capTrack.barStride * capTrack.increment)
      readonly property bool major: capTrack.labels.indexOf(percent) >= 0
      readonly property bool filled: percent <= capTrack.value
      width: Math.max(2, Math.round(capTrack.pitch * 0.54))
      height: Style.space(major ? 23 : 15)
      radius: width / 2
      x: Math.round(capTrack.position(percent) - width / 2)
      y: Math.round(capTrack.midline - height / 2)
      color: filled ? Commons.Color.accent : capTrack.ink
      opacity: filled ? 1 : 0.27
    }
  }

  Rectangle {
    width: Math.max(3, Math.round(capTrack.pitch * 0.85))
    height: Style.space(31)
    radius: width / 2
    color: capTrack.ink
    x: Math.round(capTrack.position(capTrack.value) - width / 2)
    y: Math.round(capTrack.midline - height / 2)
  }

  Repeater {
    model: capTrack.visible ? capTrack.labels : []
    Text {
      required property int modelData
      textFormat: Text.PlainText
      x: Math.round(capTrack.position(modelData) - width / 2)
      y: Style.space(34)
      font.family: capTrack.family
      font.pixelSize: Style.font.caption
      font.bold: capTrack.value === modelData
      color: capTrack.value === modelData ? Commons.Color.accent : capTrack.ink
      text: Commons.I18n.formatNumber(modelData) + "%"
    }
  }

  MouseArea {
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    onPressed: function(mouse) { capTrack.selectAt(mouse.x) }
    onPositionChanged: function(mouse) { if (pressed) capTrack.selectAt(mouse.x) }
    onWheel: function(wheel) {
      if (wheel.angleDelta.y) capTrack.preview(capTrack.value + (wheel.angleDelta.y > 0 ? increment : -increment))
    }
  }
}
