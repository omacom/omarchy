import QtQuick
import Quickshell
import qs.Commons as Commons

// 1px horizontal divider for panel sections. The alpha-on-foreground tint
// keeps the rule legible against the panel background without competing
// with text or borders.
Rectangle {
  id: root

  property color foreground: Commons.Color.foreground
  property real strength: 0.12
  readonly property real pixelRatio: QsWindow.window ? QsWindow.window.devicePixelRatio : 1

  width: parent ? parent.width : implicitWidth
  implicitWidth: 100
  implicitHeight: 1
  height: 1
  color: Qt.rgba(foreground.r, foreground.g, foreground.b, strength)

  // Keep the one-pixel layout slot while sizing the divider in device pixels.
  transform: Scale {
    yScale: root.height === 1 && root.pixelRatio > 1 ? Math.floor(root.pixelRatio) / root.pixelRatio : 1
  }
}
