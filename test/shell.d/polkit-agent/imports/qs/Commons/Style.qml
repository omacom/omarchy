pragma Singleton
import QtQuick

// Just the Style names PolkitAgent.qml reads, with fixed sizes.
QtObject {
  readonly property int cornerRadius: 8
  readonly property int gapsOut: 8
  readonly property var easeOut: [0.2, 0.8, 0.2, 1, 1, 1]
  function hoverFillFor(foreground, accent) { return "#20ffffff" }
  readonly property QtObject font: QtObject {
    readonly property int body: 14
    readonly property int bodySmall: 12
    readonly property int iconLarge: 20
    readonly property string menuFamily: "sans"
  }
  readonly property QtObject spacing: QtObject {
    readonly property int controlHeight: 36
    readonly property int panelPadding: 12
  }
  readonly property bool reduceMotion: false
  function space(n) { return n }
  function duration(n) { return n }
}
