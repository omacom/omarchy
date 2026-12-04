import QtQuick
import QtQuick.Window
import qs.Commons as Commons
import qs.Ui
import "." as Stats

BarWidget {
  id: root
  moduleName: "omarchy.system-stats"
  readonly property bool compact: !vertical && Screen.width > 0 && Screen.width < 1360
  readonly property var values: Stats.Samples.values
  readonly property color ink: bar ? bar.barForeground : Commons.Color.foreground
  readonly property int rowHeight: compact ? Math.floor(barSize / 2) : barSize
  readonly property real numberWidth: Math.ceil(Math.max(metrics.advanceWidth("888"), metrics.advanceWidth("8.8")))
  readonly property int span: fields.implicitWidth + 2 * Commons.Style.space(5)
  implicitWidth: vertical ? barSize : span
  implicitHeight: vertical ? span : barSize

  // Keep a single sampler alive while at least one bar can show its readings.
  Loader {
    active: !!root.bar && root.visible && !root.bar.barHidden && !root.bar.sessionLocked && !root.underFullscreen
    sourceComponent: QtObject {
      Component.onCompleted: Stats.Samples.readers++
      Component.onDestruction: Stats.Samples.readers--
    }
  }

  function percent(value) {
    return value === null ? "–" : Commons.I18n.formatNumber(value, 0)
  }

  function rate(bytes) {
    if (bytes === null) return ["–", ""]
    const units = ["B/s", "kB/s", "MB/s", "GB/s", "TB/s", "PB/s", "EB/s"]
    let index = 0
    while (Math.round(bytes) >= 1000 && index < units.length - 1) {
      bytes /= 1000
      index++
    }
    return [Commons.I18n.formatNumber(bytes, index && bytes < 9.95 ? 1 : 0), units[index]]
  }

  FontMetrics {
    id: metrics
    font.family: root.bar ? root.bar.fontFamily : Commons.Style.font.family
    font.pixelSize: root.compact ? Commons.Style.font.caption : Commons.Style.font.bodySmall
  }

  component Label: Text {
    font: metrics.font
    color: root.ink
    textFormat: Text.PlainText
    verticalAlignment: Text.AlignVCenter
    height: root.rowHeight
  }

  component Field: Item {
    id: field
    required property string icon
    required property string number
    required property string unit
    property bool network: false
    property bool divider: false
    implicitWidth: content.implicitWidth
    implicitHeight: root.rowHeight

    // Fixed slots keep the icon, number's right edge and unit aligned.
    Row {
      id: content
      Label { text: field.icon; width: Math.ceil(metrics.advanceWidth("")) + Commons.Style.space(2) }
      Label { text: field.number; width: root.numberWidth; horizontalAlignment: Text.AlignRight }
      Label { text: field.unit; width: Math.ceil(metrics.advanceWidth(field.network ? "MB/s" : "%")) }
    }

    Rectangle {
      visible: parent.divider
      anchors.right: parent.left
      anchors.rightMargin: Math.floor(fields.columnSpacing / 2)
      anchors.verticalCenter: parent.verticalCenter
      width: 1
      height: metrics.font.pixelSize
      color: root.ink
      opacity: 0.5
    }
  }

  Grid {
    id: fields
    anchors.centerIn: parent
    rotation: !root.vertical ? 0 : root.bar.position === "left" ? -90 : 90
    columns: root.compact ? 2 : 4
    columnSpacing: Commons.Style.space(8)
    Field { icon: ""; number: root.percent(root.values[0]); unit: "%" }
    Field { icon: ""; number: root.percent(root.values[1]); unit: "%"; divider: true }
    Field {
      readonly property var reading: root.rate(root.values[2])
      icon: "↑"; number: reading[0]; unit: reading[1]; network: true; divider: !root.compact
    }
    Field {
      readonly property var reading: root.rate(root.values[3])
      icon: "↓"; number: reading[0]; unit: reading[1]; network: true; divider: true
    }
  }
}
