import QtQuick

// A gray dialog on teal, asking for a password.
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
  property bool cancelled: false
  signal submit()

  readonly property real u: Math.max(1, Math.min(width / 1280, height / 900))
  readonly property string typed: shown !== "" ? shown : "*".repeat(length)
  readonly property string note: message !== "" ? message : failed ? (labels.failed || "That password is not right. Please try again.")
    : checking ? (labels.checking || "Checking…") : ""

  onLengthChanged: cancelled = false

  component Label: Text {
    textFormat: Text.PlainText
    color: "black"
    font.family: "Liberation Sans"
    font.pixelSize: Math.round(13 * root.u)
  }

  // A raised or sunken slab.
  component Slab: Rectangle {
    id: slab
    property bool sunken: false
    property int line: Math.max(1, Math.round(root.u))
    color: sunken ? "white" : "#c0c0c0"
    Rectangle { width: parent.width; height: slab.line; color: slab.sunken ? "#808080" : "#ffffff" }
    Rectangle { width: slab.line; height: parent.height; color: slab.sunken ? "#808080" : "#ffffff" }
    Rectangle { x: slab.line; y: slab.line; width: parent.width - 2 * slab.line; height: slab.line; color: slab.sunken ? "#000000" : "#dfdfdf" }
    Rectangle { x: slab.line; y: slab.line; width: slab.line; height: parent.height - 2 * slab.line; color: slab.sunken ? "#000000" : "#dfdfdf" }
    Rectangle { x: slab.line; y: parent.height - 2 * slab.line; width: parent.width - 2 * slab.line; height: slab.line; color: slab.sunken ? "#dfdfdf" : "#808080" }
    Rectangle { x: parent.width - 2 * slab.line; y: slab.line; width: slab.line; height: parent.height - 2 * slab.line; color: slab.sunken ? "#dfdfdf" : "#808080" }
    Rectangle { y: parent.height - slab.line; width: parent.width; height: slab.line; color: slab.sunken ? "#ffffff" : "#000000" }
    Rectangle { x: parent.width - slab.line; width: slab.line; height: parent.height; color: slab.sunken ? "#ffffff" : "#000000" }
  }

  Rectangle { anchors.fill: parent; color: "#008080" }

  Slab {
    anchors.centerIn: parent
    width: Math.round(440 * root.u)
    height: Math.round(196 * root.u)

    Rectangle {
      id: title
      x: Math.round(3 * root.u); y: x
      width: parent.width - 2 * x
      height: Math.round(20 * root.u)
      color: "#000080"
      Label { anchors.verticalCenter: parent.verticalCenter; x: 5 * root.u; text: root.labels.title || "Welcome to Omarchy"; color: "white"; font.bold: true }
    }

    Label {
      x: 24 * root.u
      y: 46 * root.u
      text: "\ue900"
      font.family: "omarchy"
      font.pixelSize: Math.round(34 * root.u)
      color: "#000080"
    }

    Label { x: 78 * root.u; y: 40 * root.u; width: 240 * root.u; wrapMode: Text.WordWrap; text: root.note || root.labels.prompt || "Type your password to log on to Omarchy."; color: root.failed ? "#800000" : "black" }

    Label { x: 78 * root.u; y: 88 * root.u; text: root.labels.user || "User name:" }
    Slab {
      sunken: true
      x: 160 * root.u; y: 83 * root.u; width: 164 * root.u; height: 24 * root.u
      color: "#c0c0c0"
      Label { anchors.verticalCenter: parent.verticalCenter; x: 6 * root.u; width: parent.width - 2 * x; elide: Text.ElideRight; text: root.user }
    }

    Label { x: 78 * root.u; y: 120 * root.u; text: root.labels.password || "Password:" }
    Slab {
      sunken: true
      x: 160 * root.u; y: 115 * root.u; width: 164 * root.u; height: 24 * root.u
      Item {
        anchors { fill: parent; margins: 4 * root.u }
        clip: true
        Label { id: dots; anchors.verticalCenter: parent.verticalCenter; x: Math.min(0, parent.width - width - 3); text: root.typed }
        Rectangle { id: caret; x: dots.x + dots.width + 1; width: Math.max(1, Math.round(root.u)); height: parent.height; color: "black"; visible: !root.checking
          SequentialAnimation on opacity { loops: Animation.Infinite; PropertyAction { value: 1 } PauseAnimation { duration: 530 } PropertyAction { value: 0 } PauseAnimation { duration: 530 } }
        }
      }
    }

    Rectangle {
      x: 344 * root.u; y: 40 * root.u; width: 76 * root.u; height: 25 * root.u
      color: "black"
      Slab {
        anchors { fill: parent; margins: Math.max(1, Math.round(root.u)) }
        Label { anchors.centerIn: parent; text: root.labels.ok || "OK"; opacity: root.checking ? 0.4 : 1 }
        MouseArea { anchors.fill: parent; onClicked: root.submit() }
      }
    }

    // This once let anyone in.
    Slab {
      x: 344 * root.u; y: 72 * root.u; width: 76 * root.u; height: 25 * root.u
      Label { anchors.centerIn: parent; text: "Cancel" }
      MouseArea { anchors.fill: parent; onClicked: root.cancelled = true }
    }

    Label {
      x: 78 * root.u; y: 153 * root.u; width: 340 * root.u; wrapMode: Text.WordWrap
      text: root.cancelled ? "Nice try. That only worked in 1995."
        : root.failed ? "This password has performed an illegal operation and will be shut down." : ""
    }
  }
}
