import QtQuick

// It asks for the password as it once asked for a disk, and a blinking alert
// takes the top of the screen for a wrong one.
//
// Drawn by the login screen (default/splash/ui/Splash.qml) and the lock screen
// (shell/plugins/lock/LockView.qml), which take the keys and check the password
// themselves. This is told only what to show, and says it without words.
// docs/skins.md has the contract.
Item {
  id: root

  // How many characters are typed, and the password itself only while shown.
  property int length: 0
  property string shown: ""
  property bool failed: false
  property bool checking: false
  signal submit()

  readonly property real u: Math.max(1, Math.min(width / 1280, height / 900))
  readonly property string typed: shown !== "" ? shown : "*".repeat(length)

  FontLoader { source: "fonts/MicroKnight.ttf" }

  // A picture of square pixels, one character each; a space is left clear.
  component Pixels: Column {
    id: picture
    property var rows: []
    property var colors: ({})
    property real size: Math.max(1, Math.round(2 * root.u))
    Repeater {
      model: picture.rows
      Row {
        id: line
        required property string modelData
        Repeater {
          model: line.modelData.length
          Rectangle { required property int index; width: picture.size; height: width; color: picture.colors[line.modelData[index]] || "transparent" }
        }
      }
    }
  }

  Rectangle { anchors.fill: parent; color: "#0055aa" }

  // Shown for a wrong password, in the place and the colors of a bad crash.
  Rectangle {
    visible: root.failed
    width: parent.width
    height: Math.round(120 * root.u)
    color: "black"
    Rectangle {
      id: alarm
      property color light: "#ff2200"
      anchors { fill: parent; margins: Math.round(8 * root.u) }
      color: "transparent"
      border { width: Math.round(6 * root.u); color: light }
      SequentialAnimation on light {
        running: root.failed
        loops: Animation.Infinite
        PropertyAction { value: "#ff2200" }
        PauseAnimation { duration: 700 }
        PropertyAction { value: "#000000" }
        PauseAnimation { duration: 700 }
      }
    }
    Pixels {
      anchors.centerIn: parent
      size: Math.round(4 * root.u)
      colors: ({ "#": "#ff2200" })
      rows: ["  #########  ", " ########### ", "#############", "##   ###   ##", "##   ###   ##", "##   ###   ##", "###### ######", " ##### ##### ", "  #########  ", "  # # # # #  ", "  # # # # #  "]
    }
  }

  // The disk goes in while the password is checked.
  Item {
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: drive.top
    width: disk.width
    height: disk.height
    clip: true
    Pixels {
      id: disk
      size: Math.round(6 * root.u)
      y: root.checking ? height * 0.75 : 0
      Behavior on y { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
      colors: ({ "#": "#000022", "o": "white", "b": "#88bbee", "g": "#c4c4c4", "r": "#ff8800" })
      rows: ["##################", "#bb############bb#", "#bb#oooooooooo#bb#", "#bb#orrrrrrrro#bb#", "#bb#oooooooooo#bb#", "#bb#orrrrrrrro#bb#", "#bb#oooooooooo#bb#", "#bb############bb#", "#bbbbbbbbbbbbbbbb#", "#bbbbbbbbbbbbbbbb#", "#bbb##########bbb#", "#bbb#ggggg##g#bbb#", "#bbb#ggggg##g#bbb#", "#bbb#ggggg##g#bbb#", "#bbb#ggggg##g#bbb#", " #################"]
    }
  }

  Rectangle {
    id: drive
    anchors.horizontalCenter: parent.horizontalCenter
    y: Math.round(parent.height / 2 + 20 * root.u)
    width: Math.round(360 * root.u)
    height: Math.round(76 * root.u)
    color: "white"

    // The slot, and the light that says it is reading.
    Rectangle { x: 60 * root.u; width: parent.width - 2 * x; height: 8 * root.u; color: "#000022" }
    Rectangle { x: parent.width - 40 * root.u; y: 8 * root.u; width: 18 * root.u; height: 8 * root.u; color: root.checking ? "#ff8800" : "#000022" }

    Rectangle {
      x: 14 * root.u; y: 26 * root.u; width: 266 * root.u; height: 34 * root.u
      color: "#000022"
      Item {
        anchors { fill: parent; margins: 8 * root.u }
        clip: true
        Text { id: dots; anchors.verticalCenter: parent.verticalCenter; x: Math.min(0, parent.width - width - 9 * root.u); textFormat: Text.PlainText; text: root.typed; color: "white"; font.family: "MicroKnight"; font.pixelSize: Math.round(16 * root.u) }
        Rectangle { x: dots.x + dots.width; width: 8 * root.u; height: parent.height; color: "#ff8800"; visible: !root.checking }
      }
    }

    Rectangle {
      x: 290 * root.u; y: 26 * root.u; width: 56 * root.u; height: 34 * root.u
      color: press.pressed ? "#ff8800" : "#0055aa"
      Pixels { anchors.centerIn: parent; colors: ({ "#": "white" }); rows: ["      #", "      #", "  #   #", " ##   #", "#######", " ##    ", "  #    "] }
      MouseArea { id: press; anchors.fill: parent; onClicked: root.submit() }
    }
  }
}
