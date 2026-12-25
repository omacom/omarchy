import QtQuick

// A platinum dialog on lavender.
//
// Drawn by the login screen (default/splash/ui/Splash.qml) and the lock screen
// (shell/plugins/lock/LockView.qml), which take the keys and check the password
// themselves. This is told only what to show. docs/makeovers.md has the contract.
Item {
  id: root

  property string user: ""
  // How many characters are typed, and the password itself only while shown.
  property int length: 0
  property string shown: ""
  property bool failed: false
  property bool checking: false
  property string message: ""
  property var labels: ({})
  signal submit()

  readonly property real u: Math.max(1, Math.min(width / 1280, height / 900))
  readonly property string typed: shown !== "" ? shown : "•".repeat(length)
  readonly property string note: message !== "" ? message : failed ? (labels.failed || "That password is not right. Please try again.")
    : checking ? (labels.checking || "Checking…") : ""

  FontLoader { id: face; source: "fonts/ChicagoFLF.ttf" }

  component Label: Text {
    textFormat: Text.PlainText
    color: "black"
    font.family: "ChicagoFLF"
    font.pixelSize: Math.round(13 * root.u)
  }

  Rectangle { anchors.fill: parent; color: "#6666a5" }

  Rectangle {
    anchors.centerIn: parent
    width: Math.round(420 * root.u)
    height: Math.round(270 * root.u)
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
    Label {
      visible: !root.failed
      anchors.horizontalCenter: parent.horizontalCenter
      y: 24 * root.u
      text: "\ue900"
      font.family: "omarchy"
      font.pixelSize: Math.round(44 * root.u)
      color: "#333399"
    }
    Label { anchors.horizontalCenter: parent.horizontalCenter; y: 84 * root.u; text: root.failed ? "Sorry, a user error has occurred." : root.labels.title || "Welcome to Omarchy"; font.pixelSize: Math.round(16 * root.u) }

    Label { x: 40 * root.u; y: 126 * root.u; text: root.labels.user || "Name:" }
    Label { x: 140 * root.u; y: 126 * root.u; text: root.user }
    Label { x: 40 * root.u; y: 158 * root.u; text: root.labels.password || "Password:" }

    Rectangle {
      x: 138 * root.u; y: 152 * root.u; width: 236 * root.u; height: 26 * root.u
      color: "#333399"
      radius: 2
      Rectangle { anchors { fill: parent; margins: 2 } color: "white"; border { width: 1; color: "black" } }
      Item {
        anchors { fill: parent; margins: 6 * root.u }
        clip: true
        Label { id: dots; anchors.verticalCenter: parent.verticalCenter; x: Math.min(0, parent.width - width - 3); text: root.typed }
        Rectangle { x: dots.x + dots.width + 1; width: 1; height: parent.height; color: "black"; visible: !root.checking }
      }
    }

    Label { x: 40 * root.u; y: 190 * root.u; width: 220 * root.u; wrapMode: Text.WordWrap; text: root.checking ? "" : root.note; color: "#aa1111"; font.pixelSize: Math.round(11 * root.u) }

    // The barber pole, for as long as the password is being checked.
    Rectangle {
      visible: root.checking
      x: 40 * root.u; y: 218 * root.u; width: 210 * root.u; height: 14 * root.u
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
      x: parent.width - width - 40 * root.u; y: 208 * root.u; width: 86 * root.u; height: 32 * root.u
      radius: 7 * root.u
      color: "#bbbbbb"
      border { width: 1; color: "black" }
      Rectangle {
        anchors { fill: parent; margins: Math.round(3 * root.u) }
        radius: 4 * root.u
        color: press.pressed ? "#666666" : "#dddddd"
        border { width: 1; color: "black" }
        Label { anchors.centerIn: parent; text: root.labels.ok || "OK"; color: press.pressed ? "white" : "black" }
      }
      MouseArea { id: press; anchors.fill: parent; onClicked: root.submit() }
    }
  }
}
