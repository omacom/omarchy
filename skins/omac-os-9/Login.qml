import QtQuick

// A platinum dialog on lavender, with a bomb for a wrong password.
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
  readonly property string typed: shown !== "" ? shown : "•".repeat(length)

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

  Rectangle { anchors.fill: parent; color: "#6666a5" }

  Rectangle {
    anchors.centerIn: parent
    width: Math.round(380 * root.u)
    height: Math.round(190 * root.u)
    color: "black"

    // The black hairline, the lit edge, the shaded one, then the face.
    Rectangle { anchors { fill: parent; margins: 1 } color: "#999999" }
    Rectangle { anchors { fill: parent; margins: 1; rightMargin: 2; bottomMargin: 2 } color: "white" }
    Rectangle { anchors { fill: parent; margins: 2 } color: "#dddddd" }

    // The bomb, for a wrong password.
    Item {
      visible: root.failed
      anchors.horizontalCenter: parent.horizontalCenter
      y: 24 * root.u; width: 48 * root.u; height: 48 * root.u
      Rectangle { x: 2 * root.u; y: 14 * root.u; width: 34 * root.u; height: width; radius: width / 2; color: "black" }
      Rectangle { x: 9 * root.u; y: 21 * root.u; width: 7 * root.u; height: width; radius: width / 2; color: "white" }
      Rectangle { x: 25 * root.u; y: 9 * root.u; width: 11 * root.u; height: width; rotation: 45; color: "black" }
      Rectangle { x: 32 * root.u; y: 6 * root.u; width: 9 * root.u; height: 2 * root.u; rotation: -35; color: "black" }
      Repeater {
        model: 4
        Rectangle {
          x: 38 * root.u; y: 4 * root.u; width: 10 * root.u; height: 1.5 * root.u; rotation: index * 45; color: "#dd6600"
          SequentialAnimation on opacity { loops: Animation.Infinite; running: root.failed; PropertyAction { value: 1 } PauseAnimation { duration: 160 + index * 40 } PropertyAction { value: 0 } PauseAnimation { duration: 160 } }
        }
      }
    }
    Text {
      visible: !root.failed
      anchors.horizontalCenter: parent.horizontalCenter
      y: 24 * root.u
      text: "\ue900"
      font.family: "omarchy"
      font.pixelSize: Math.round(44 * root.u)
      color: "#333399"
    }

    Rectangle {
      x: 40 * root.u; y: 92 * root.u; width: parent.width - 2 * x; height: 28 * root.u
      color: "#333399"
      radius: 2
      Rectangle { anchors { fill: parent; margins: 2 } color: "white"; border { width: 1; color: "black" } }
      Item {
        anchors { fill: parent; margins: 6 * root.u }
        clip: true
        Text { id: dots; anchors.verticalCenter: parent.verticalCenter; x: Math.min(0, parent.width - width - 3); textFormat: Text.PlainText; text: root.typed; font.family: "Liberation Sans"; font.pixelSize: Math.round(14 * root.u) }
        Rectangle { x: dots.x + dots.width + 1; width: 1; height: parent.height; color: "black"; visible: !root.checking }
      }
    }

    // The barber pole, for as long as the password is being checked.
    Rectangle {
      visible: root.checking
      x: 40 * root.u; y: 144 * root.u; width: 210 * root.u; height: 14 * root.u
      color: "#ccccff"
      border { width: 1; color: "black" }
      clip: true
      Row {
        id: pole
        x: -24 * root.u
        XAnimator on x { from: -24 * root.u; to: 0; duration: 500; loops: Animation.Infinite; running: root.checking }
        Repeater { model: 12; Item { width: 24 * root.u; height: 14 * root.u; Rectangle { x: 6 * root.u; y: -4 * root.u; width: 10 * root.u; height: 24 * root.u; rotation: 35; color: "#6666cc" } } }
      }
    }

    // The ring says Return presses it.
    Rectangle {
      x: parent.width - width - 40 * root.u; y: 135 * root.u; width: 76 * root.u; height: 32 * root.u
      radius: 7 * root.u
      color: "#bbbbbb"
      border { width: 1; color: "black" }
      Rectangle {
        anchors { fill: parent; margins: Math.round(3 * root.u) }
        radius: 4 * root.u
        color: press.pressed ? "#666666" : "#dddddd"
        border { width: 1; color: "black" }
        Pixels { anchors.centerIn: parent; size: Math.max(1, Math.round(1.5 * root.u)); colors: ({ "#": press.pressed ? "white" : "black" }); rows: ["      #", "      #", "  #   #", " ##   #", "#######", " ##    ", "  #    "] }
      }
      MouseArea { id: press; anchors.fill: parent; onClicked: root.submit() }
    }
  }
}
