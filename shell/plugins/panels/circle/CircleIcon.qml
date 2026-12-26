import QtQuick
import qs.Commons
import qs.Commons as Commons

// Six dots arranged on a ring — a crisp dot-grid sibling to TailscaleIcon.
// Integer coordinates on a 16-unit grid keep it pixel-exact at 16px (bar)
// and 32px (PanelHero).
Item {
  id: root

  property real iconSize: Style.font.icon
  property color color: Commons.Color.foreground
  property color errorColor: Commons.Color.urgent
  property bool active: true
  property bool syncing: false
  property bool error: false
  property int step: 0

  width: iconSize
  height: iconSize
  implicitWidth: iconSize
  implicitHeight: iconSize

  readonly property real u: iconSize / 16
  readonly property var pts: [[8, 2], [13, 5], [13, 11], [8, 14], [3, 11], [3, 5]]

  Timer {
    interval: 150
    repeat: true
    running: root.syncing && root.visible && !Style.reduceMotion
    onTriggered: root.step = (root.step + 1) % 6
    onRunningChanged: if (!running) root.step = 0
  }

  Repeater {
    model: root.pts

    Rectangle {
      required property var modelData
      required property int index

      width: Math.max(2, 4 * root.u)
      height: width
      radius: width / 2
      x: (modelData[0] - 2) * root.u
      y: (modelData[1] - 2) * root.u
      color: root.error ? root.errorColor : root.color
      antialiasing: true
      opacity: root.error ? 1.0
        : (!root.active ? 0.35
          : (root.syncing ? (index === root.step ? 1.0 : 0.45) : 1.0))

      Behavior on opacity {
        NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic }
      }
    }
  }
}
