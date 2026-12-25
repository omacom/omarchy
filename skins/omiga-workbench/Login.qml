import QtQuick

// A white-framed requester on blue, and a blinking alert for a wrong password.
//
// Drawn by the login screen (default/splash/ui/Splash.qml) and the lock screen
// (shell/plugins/lock/LockView.qml), which take the keys and check the password
// themselves. This is told only what to show. docs/skins.md has the contract.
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
  readonly property string typed: shown !== "" ? shown : "*".repeat(length)
  readonly property string note: checking ? (labels.checking || "Checking…") : message !== "" ? message
    : failed ? "That password is not right. Please try again." : ""

  FontLoader { id: face; source: "fonts/MicroKnight.ttf" }

  component Label: Text {
    textFormat: Text.PlainText
    color: "white"
    font.family: "MicroKnight"
    font.pixelSize: Math.round(16 * root.u)
  }

  Rectangle { anchors.fill: parent; color: "#0055aa" }

  // The bar along the top of the screen.
  Rectangle {
    width: parent.width
    height: Math.round(22 * root.u)
    color: "white"
    Label { anchors.verticalCenter: parent.verticalCenter; x: 10 * root.u; text: "Omiga Workbench.  Please insert password in drive df0:"; color: "#0055aa" }
  }

  // Shown for a wrong password, in the place and the colors of a bad crash.
  Rectangle {
    visible: root.failed
    y: Math.round(22 * root.u)
    width: parent.width
    height: Math.round(92 * root.u)
    color: "black"
    Rectangle {
      anchors { fill: parent; margins: Math.round(8 * root.u) }
      color: "transparent"
      border { width: Math.round(6 * root.u); color: "#ff2200" }
      SequentialAnimation on border.color {
        running: root.failed
        loops: Animation.Infinite
        PropertyAction { value: "#ff2200" }
        PauseAnimation { duration: 700 }
        PropertyAction { value: "#000000" }
        PauseAnimation { duration: 700 }
      }
    }
    Label {
      anchors.centerIn: parent
      horizontalAlignment: Text.AlignHCenter
      lineHeight: 1.3
      color: "#ff2200"
      text: "Password Failure.    Press the right keys to continue.\nGuru Meditation #0BADC0DE.00000000"
    }
  }

  Rectangle {
    anchors.centerIn: parent
    width: Math.round(460 * root.u)
    height: Math.round(200 * root.u)
    color: "#0055aa"
    border { width: Math.round(2 * root.u); color: "white" }

    Rectangle {
      width: parent.width
      height: Math.round(22 * root.u)
      color: "white"
      Rectangle { y: 5 * root.u; width: parent.width; height: 3 * root.u; color: "#0055aa" }
      Rectangle { y: 14 * root.u; width: parent.width; height: 3 * root.u; color: "#0055aa" }
      Rectangle {
        x: 8 * root.u; height: parent.height; width: heading.width + 14 * root.u; color: "white"
        Label { id: heading; anchors.centerIn: parent; color: "#0055aa"; text: root.labels.request || "System Request" }
      }
    }

    Label { x: 24 * root.u; y: 46 * root.u; text: root.user }
    Label { x: 24 * root.u; y: 72 * root.u; width: parent.width - 2 * x; elide: Text.ElideRight; text: root.note !== "" ? root.note : root.labels.prompt || "Please type your password" }

    Rectangle {
      x: 24 * root.u; y: 102 * root.u; width: parent.width - 2 * x; height: 28 * root.u
      color: "#000022"
      border { width: Math.round(2 * root.u); color: "white" }
      Item {
        anchors { fill: parent; margins: 5 * root.u }
        clip: true
        Label { id: dots; anchors.verticalCenter: parent.verticalCenter; x: Math.min(0, parent.width - width - 9 * root.u); text: root.typed }
        Rectangle { x: dots.x + dots.width; width: 8 * root.u; height: parent.height; color: "#ff8800"; visible: !root.checking }
      }
    }

    Rectangle {
      x: 24 * root.u; y: 150 * root.u; width: 110 * root.u; height: 30 * root.u
      color: press.pressed ? "#ff8800" : "white"
      Rectangle {
        anchors { fill: parent; margins: Math.round(2 * root.u) }
        color: press.pressed ? "#000022" : "#0055aa"
        border { width: Math.round(2 * root.u); color: press.pressed ? "#000022" : "#0055aa" }
        Label { anchors.centerIn: parent; text: root.labels.ok || "Continue" }
      }
      MouseArea { id: press; anchors.fill: parent; onClicked: root.submit() }
    }
  }
}
