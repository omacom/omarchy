import QtQuick
import qs.Commons
import qs.Commons as Commons

// Previews the four essential Day-1 keyboard shortcuts on a miniature desktop:
// Super + Space (Omarchy menu), Super + Return (Terminal split), Super + W
// (Close window), and Super + K (All hotkeys). Plays only the picked card.
Desk {
  id: root

  property string shot: "menu"
  property var keys: ["Super", "Space"]

  // Six beats: 0 rest, 1 press, 2..4 result, 5 reset. Reduced motion rests on
  // beat 2 (result frame with keys highlighted).
  property int turn: 0
  readonly property int beat: Style.reduceMotion ? 2 : turn
  readonly property bool pressed: Style.reduceMotion ? true : (beat === 1 || beat === 2)
  readonly property bool applied: beat >= 2 && beat <= 4

  property bool opened: false
  property bool switching: false
  property real shotFade: 1

  Component.onCompleted: opened = true
  onShotChanged: {
    if (!opened) return
    turn = 1
    if (!Style.reduceMotion) shotSettle.restart()
  }

  SequentialAnimation {
    id: shotSettle
    PropertyAction { target: root; property: "switching"; value: true }
    PropertyAction { target: root; property: "shotFade"; value: 0.35 }
    PauseAnimation { duration: Style.duration(16) }
    PropertyAction { target: root; property: "switching"; value: false }
    NumberAnimation {
      target: root
      property: "shotFade"
      to: 1
      duration: Style.duration(180)
      easing.type: Easing.Bezier
      easing.bezierCurve: Style.easeOut
    }
  }

  Timer {
    interval: Style.duration(900)
    repeat: true
    running: root.visible && !Style.reduceMotion
    onTriggered: root.turn = (root.turn + 1) % 6
  }

  // Geometry and focus state per shot for the two miniature windows:
  // win0 = editor (variant 0), win1 = terminal (variant 1).
  readonly property var spec: {
    var halfLeft = Qt.rect(0, 0, 0.5, 1)
    var halfRight = Qt.rect(0.5, 0, 0.5, 1)
    var full = Qt.rect(0, 0, 1, 1)
    if (shot === "terminal") {
      return {
        from: [
          { rect: full, open: true, active: true },
          { rect: halfRight, open: false, active: false }
        ],
        to: [
          { rect: halfLeft, open: true, active: false },
          { rect: halfRight, open: true, active: true }
        ],
        overlay: ""
      }
    }
    if (shot === "close") {
      return {
        from: [
          { rect: halfLeft, open: true, active: false },
          { rect: halfRight, open: true, active: true }
        ],
        to: [
          { rect: full, open: true, active: true },
          { rect: halfRight, open: false, active: false }
        ],
        overlay: ""
      }
    }
    return {
      from: [
        { rect: halfLeft, open: true, active: true },
        { rect: halfRight, open: true, active: false }
      ],
      to: [
        { rect: halfLeft, open: true, active: false },
        { rect: halfRight, open: true, active: false }
      ],
      overlay: shot === "hotkeys" ? "hotkeys" : "menu"
    }
  }

  Item {
    anchors.fill: parent
    opacity: root.shotFade

    Repeater {
      model: 2

      Win {
        id: win
        required property int index
        readonly property var frame: root.applied ? root.spec.to[index] : root.spec.from[index]

        x: frame.rect.x * root.stage.width + root.gap / 2
        y: frame.rect.y * root.stage.height + root.gap / 2
        width: frame.rect.width * root.stage.width - root.gap
        height: frame.rect.height * root.stage.height - root.gap
        variant: index
        active: frame.active
        opacity: frame.open ? 1 : 0
        scale: frame.open ? 1 : 0.97
        foreground: root.foreground
        accent: root.accent

        Behavior on x { enabled: !root.switching; NumberAnimation { duration: Style.duration(240); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
        Behavior on y { enabled: !root.switching; NumberAnimation { duration: Style.duration(240); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
        Behavior on width { enabled: !root.switching; NumberAnimation { duration: Style.duration(240); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
        Behavior on height { enabled: !root.switching; NumberAnimation { duration: Style.duration(240); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
        Behavior on opacity { NumberAnimation { duration: Style.duration(win.frame.open ? 180 : 120); easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: Style.duration(180); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
      }
    }

    // Miniature Omarchy menu overlay (fade only, 120ms, matching real menu).
    Rectangle {
      readonly property bool shown: root.applied && root.spec.overlay === "menu"
      readonly property real maxH: Math.max(Style.space(48), comboPill.y - Style.space(16))
      anchors.horizontalCenter: parent.horizontalCenter
      y: Math.max(Style.space(6), (comboPill.y - height) * 0.45)
      width: Math.min(parent.width * 0.34, Style.space(210))
      height: Math.min(Style.space(108), maxH)
      clip: true
      radius: Style.cornerRadius
      color: Commons.Color.menu.background
      border.width: Math.max(1, Style.space(1.5))
      border.color: root.accent
      opacity: shown ? 1 : 0
      z: 3

      Behavior on opacity { NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic } }

      Column {
        anchors.fill: parent
        anchors.margins: Style.space(8)
        spacing: Style.space(5)

        // Search input bar
        Rectangle {
          width: parent.width
          height: Style.space(14)
          radius: Style.cornerRadius > 0 ? Style.space(2) : 0
          color: Util.alpha(root.foreground, 0.08)
          border.width: Style.spacing.hairline
          border.color: Util.alpha(root.foreground, 0.18)

          Rectangle {
            anchors.left: parent.left
            anchors.leftMargin: Style.space(5)
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width * 0.36
            height: Style.space(3)
            color: Util.alpha(root.accent, 0.65)
          }
        }

        Repeater {
          model: [0.62, 0.48, 0.56, 0.42]

          Rectangle {
            required property int index
            required property real modelData
            width: parent.width
            height: Style.space(13)
            radius: Style.cornerRadius > 0 ? Style.space(2) : 0
            color: index === 0 ? Util.alpha(root.accent, 0.18) : "transparent"

            Row {
              anchors.left: parent.left
              anchors.leftMargin: Style.space(5)
              anchors.verticalCenter: parent.verticalCenter
              spacing: Style.space(6)

              Rectangle {
                width: Style.space(5)
                height: width
                radius: Style.cornerRadius > 0 ? 1 : 0
                color: index === 0 ? root.accent : Util.alpha(root.foreground, 0.35)
                anchors.verticalCenter: parent.verticalCenter
              }

              Rectangle {
                width: (parent.parent.width - Style.space(22)) * modelData
                height: Style.space(3.5)
                color: index === 0 ? Util.alpha(root.foreground, 0.85) : Util.alpha(root.foreground, 0.32)
                anchors.verticalCenter: parent.verticalCenter
              }
            }
          }
        }
      }
    }

    // Miniature two-column hotkey cheat-sheet overlay (fade only, 120ms).
    Rectangle {
      readonly property bool shown: root.applied && root.spec.overlay === "hotkeys"
      readonly property real maxH: Math.max(Style.space(48), comboPill.y - Style.space(16))
      anchors.horizontalCenter: parent.horizontalCenter
      y: Math.max(Style.space(6), (comboPill.y - height) * 0.45)
      width: Math.min(parent.width * 0.56, Style.space(340))
      height: Math.min(Style.space(112), maxH)
      clip: true
      radius: Style.cornerRadius
      color: Commons.Color.menu.background
      border.width: Math.max(1, Style.space(1.5))
      border.color: root.accent
      opacity: shown ? 1 : 0
      z: 3

      Behavior on opacity { NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic } }

      Column {
        anchors.fill: parent
        anchors.margins: Style.space(9)
        spacing: Style.space(5)

        Repeater {
          model: [
            { k: 0.28, v: 0.44 },
            { k: 0.34, v: 0.38 },
            { k: 0.24, v: 0.50 },
            { k: 0.32, v: 0.36 },
            { k: 0.26, v: 0.42 }
          ]

          Rectangle {
            required property int index
            required property var modelData
            width: parent.width
            height: Style.space(12)
            radius: Style.cornerRadius > 0 ? Style.space(2) : 0
            color: index === 0 ? Util.alpha(root.accent, 0.16) : "transparent"

            Rectangle {
              anchors.left: parent.left
              anchors.leftMargin: Style.space(6)
              anchors.verticalCenter: parent.verticalCenter
              width: parent.width * modelData.k
              height: Style.space(3.5)
              color: index === 0 ? root.accent : Util.alpha(root.accent, 0.52)
            }

            Rectangle {
              anchors.left: parent.horizontalCenter
              anchors.verticalCenter: parent.verticalCenter
              width: parent.width * modelData.v * 0.85
              height: Style.space(3.5)
              color: index === 0 ? Util.alpha(root.foreground, 0.82) : Util.alpha(root.foreground, 0.3)
            }
          }
        }
      }
    }
  }

  // Bottom-centre combo chip pill echoing LayoutScene's floating dock.
  Rectangle {
    id: comboPill
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.bottom
    anchors.bottomMargin: Style.space(4)
    z: 5
    width: comboRow.implicitWidth + Style.space(16)
    height: comboRow.implicitHeight + Style.space(8)
    radius: Style.cornerRadius
    color: Commons.Color.menu.background
    border.width: Style.spacing.hairline
    border.color: root.pressed ? Util.alpha(root.accent, 0.7) : Util.alpha(root.foreground, 0.3)

    Behavior on border.color { ColorAnimation { duration: Style.duration(140) } }

    Row {
      id: comboRow
      anchors.centerIn: parent
      spacing: Style.space(5)
      LayoutMirroring.enabled: false

      Repeater {
        model: root.keys

        Row {
          required property int index
          required property string modelData
          spacing: Style.space(5)

          Text {
            visible: index > 0
            textFormat: Text.PlainText
            text: "+"
            color: Util.alpha(root.foreground, 0.45)
            font.family: Style.font.menuFamily
            font.pixelSize: Style.font.caption
            anchors.verticalCenter: parent.verticalCenter
          }

          Keycap {
            legend: modelData
            held: root.pressed
            foreground: root.foreground
            accent: root.accent
            anchors.verticalCenter: parent.verticalCenter
          }
        }
      }
    }
  }
}
