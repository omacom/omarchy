import QtQuick
import qs.Commons
import qs.Commons as Commons

// USA NEMA 5-15 wall outlet and matching Type-B plug. While critical, the plug
// eases toward the outlet in a short loop; a soft glow marks the contact point.
Item {
  id: root

  property bool active: false
  property color ink: Commons.Color.popups.text
  property color accent: Commons.Color.urgent
  property color plate: Util.alpha(Commons.Color.popups.text, 0.12)
  property color plateBorder: Util.alpha(Commons.Color.popups.text, 0.35)

  readonly property int sceneW: Style.space(280)
  readonly property int sceneH: Style.space(160)
  readonly property int outletSize: Style.space(92)
  readonly property int plugW: Style.space(88)
  readonly property int plugH: Style.space(56)

  // 0 = pulled back, 1 = seated in the outlet.
  property real approach: 0
  property real glow: 0

  width: sceneW
  height: sceneH

  SequentialAnimation {
    id: connectLoop
    running: root.active && !Style.reduceMotion
    loops: Animation.Infinite

    ParallelAnimation {
      NumberAnimation {
        target: root
        property: "approach"
        from: 0
        to: 0.92
        duration: Style.duration(240)
        easing.type: Easing.Bezier
        easing.bezierCurve: Style.easeOut
      }
      NumberAnimation {
        target: root
        property: "glow"
        from: 0
        to: 1
        duration: Style.duration(240)
        easing.type: Easing.OutCubic
      }
    }

    PauseAnimation { duration: Style.duration(100) }

    ParallelAnimation {
      NumberAnimation {
        target: root
        property: "approach"
        to: 0.18
        duration: Style.duration(160)
        easing.type: Easing.OutCubic
      }
      NumberAnimation {
        target: root
        property: "glow"
        to: 0.15
        duration: Style.duration(160)
        easing.type: Easing.OutCubic
      }
    }

    PauseAnimation { duration: Style.duration(100) }
  }

  onActiveChanged: {
    if (!active) {
      connectLoop.stop()
      approach = 0
      glow = 0
    }
  }

  Rectangle {
    id: aura
    anchors.centerIn: outlet
    width: outlet.width + Style.space(36)
    height: outlet.height + Style.space(36)
    radius: width / 2
    color: Util.alpha(root.accent, 0.18 + 0.28 * root.glow)
    scale: 0.86 + 0.14 * root.glow
    opacity: root.active ? 1 : 0

    Behavior on opacity {
      NumberAnimation { duration: Style.duration(180); easing.type: Easing.OutCubic }
    }
  }

  // Wall plate + NEMA 5-15 receptacle (two vertical slots + round ground).
  Item {
    id: outlet
    width: root.outletSize
    height: root.outletSize
    anchors.verticalCenter: parent.verticalCenter
    anchors.right: parent.right
    anchors.rightMargin: Style.space(18)

    Rectangle {
      anchors.fill: parent
      radius: Style.space(10)
      color: root.plate
      border.width: Math.max(1, Style.space(2))
      border.color: root.plateBorder
    }

    // Neutral (taller left slot)
    Rectangle {
      width: Style.space(10)
      height: Style.space(28)
      radius: Style.space(2)
      color: Util.alpha(Commons.Color.background, 0.88)
      anchors.verticalCenter: parent.verticalCenter
      anchors.verticalCenterOffset: -Style.space(6)
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.horizontalCenterOffset: -Style.space(14)
    }

    // Hot (shorter right slot)
    Rectangle {
      width: Style.space(10)
      height: Style.space(22)
      radius: Style.space(2)
      color: Util.alpha(Commons.Color.background, 0.88)
      anchors.verticalCenter: parent.verticalCenter
      anchors.verticalCenterOffset: -Style.space(3)
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.horizontalCenterOffset: Style.space(14)
    }

    // Ground
    Rectangle {
      width: Style.space(14)
      height: Style.space(14)
      radius: width / 2
      color: Util.alpha(Commons.Color.background, 0.88)
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Style.space(16)
    }
  }

  Canvas {
    id: cord
    anchors.fill: parent
    z: 0
    onPaint: {
      var ctx = getContext("2d")
      ctx.reset()
      var plugLeft = plug.x
      var plugMidY = plug.y + plug.height / 2
      ctx.strokeStyle = Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.55)
      ctx.lineWidth = Math.max(2, Style.space(3))
      ctx.lineCap = "round"
      ctx.beginPath()
      ctx.moveTo(0, plugMidY + Style.space(18))
      ctx.bezierCurveTo(
        Style.space(36), plugMidY + Style.space(42),
        plugLeft - Style.space(28), plugMidY + Style.space(8),
        plugLeft + Style.space(4), plugMidY
      )
      ctx.stroke()
    }

    Connections {
      target: root
      function onApproachChanged() { cord.requestPaint() }
      function onInkChanged() { cord.requestPaint() }
    }
    Connections {
      target: plug
      function onXChanged() { cord.requestPaint() }
      function onYChanged() { cord.requestPaint() }
    }
    Component.onCompleted: requestPaint()
  }

  // Type-B plug: body on the left of the pins so blades reach toward the outlet.
  Item {
    id: plug
    width: root.plugW
    height: root.plugH
    anchors.verticalCenter: parent.verticalCenter
    z: 1

    readonly property real startX: Style.space(28)
    readonly property real endX: outlet.x - width + Style.space(8)
    x: startX + (endX - startX) * root.approach

    Rectangle {
      id: body
      width: Style.space(46)
      height: parent.height
      anchors.left: parent.left
      radius: Style.space(8)
      color: Util.alpha(root.ink, 0.16)
      border.width: Math.max(1, Style.space(2))
      border.color: Util.alpha(root.ink, 0.45)

      Column {
        anchors.centerIn: parent
        spacing: Style.space(4)
        Repeater {
          model: 3
          Rectangle {
            width: Style.space(22)
            height: Math.max(1, Style.space(2))
            radius: height
            color: Util.alpha(root.ink, 0.35)
          }
        }
      }
    }

    // Neutral blade — flat vertical USA prong (taller)
    Rectangle {
      width: Style.space(8)
      height: Style.space(22)
      radius: Style.space(1)
      color: Util.alpha(root.ink, 0.78)
      anchors.left: body.right
      anchors.leftMargin: Style.space(2)
      anchors.verticalCenter: parent.verticalCenter
      anchors.verticalCenterOffset: -Style.space(8)
    }

    // Hot blade — shorter vertical prong
    Rectangle {
      width: Style.space(8)
      height: Style.space(18)
      radius: Style.space(1)
      color: Util.alpha(root.ink, 0.78)
      anchors.left: body.right
      anchors.leftMargin: Style.space(18)
      anchors.verticalCenter: parent.verticalCenter
      anchors.verticalCenterOffset: -Style.space(6)
    }

    // Round ground pin
    Rectangle {
      width: Style.space(10)
      height: Style.space(10)
      radius: width / 2
      color: Util.alpha(root.ink, 0.78)
      anchors.left: body.right
      anchors.leftMargin: Style.space(10)
      anchors.verticalCenter: parent.verticalCenter
      anchors.verticalCenterOffset: Style.space(14)
    }
  }
}
