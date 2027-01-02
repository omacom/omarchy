import QtQuick
import qs.Commons
import "AgentsModel.js" as AgentsModel

// Rounded track showing the percentage of the allowance used.
Item {
  id: meter
  required property var panel
  property real value: -1
  property bool alarming: false
  property real thickness: Math.max(Style.space(4), Math.round(Style.spacing.controlHeight * 0.14))

  // Other allowances on the same clock, drawn as ticks across the track.
  property var markers: []

  implicitHeight: thickness

  Rectangle {
    id: meterTrack
    anchors.fill: parent
    radius: height / 2
    color: meter.panel.track
  }

  Rectangle {
    anchors.left: meterTrack.left
    anchors.verticalCenter: meterTrack.verticalCenter
    height: meterTrack.height
    radius: meterTrack.radius
    width: meterTrack.width * AgentsModel.clamp(meter.value, 0, 1)
    color: meter.alarming ? meter.panel.urgent : meter.panel.foreground

    Behavior on width {
      NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic }
    }
  }

  Repeater {
    model: meter.markers

    Rectangle {
      required property var modelData
      width: Math.max(2, Math.round(meter.thickness * 0.5))
      height: meter.thickness * 2.5
      radius: width / 2
      anchors.verticalCenter: meterTrack.verticalCenter
      // Explicit x doesn't mirror, so the tick measures from the end the
      // fill grows from.
      readonly property real along: AgentsModel.clamp(meterTrack.width * AgentsModel.clamp(Number(modelData.percent), 0, 1) - width / 2, 0, meterTrack.width - width)
      x: LayoutMirroring.enabled ? meterTrack.width - width - along : along
      color: meter.alarming ? meter.panel.urgent : meter.panel.foreground
    }
  }
}
