import QtQuick

// A pinstriped sheet over deep blue, with a wet button.
//
// Drawn by the login screen (default/splash/ui/Splash.qml) and the lock screen
// (shell/plugins/lock/LockView.qml), which take the keys and check the password
// themselves. This is told only what to show. docs/overhauls.md has the contract.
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

  component Label: Text {
    textFormat: Text.PlainText
    color: "#222222"
    font.family: "Adwaita Sans"
    font.pixelSize: Math.round(14 * root.u)
  }

  Rectangle {
    anchors.fill: parent
    gradient: Gradient {
      GradientStop { position: 0; color: "#1c4f9c" }
      GradientStop { position: 0.55; color: "#4a86d0" }
      GradientStop { position: 1; color: "#8fbbe8" }
    }
  }

  onFailedChanged: if (failed) shake.restart()

  // What the sheet throws on the blue behind it.
  Repeater {
    model: 8
    Rectangle {
      anchors.centerIn: sheet
      anchors.verticalCenterOffset: 6 * root.u
      width: sheet.width + index * 5 * root.u; height: sheet.height + index * 5 * root.u
      radius: 10 * root.u + index * 2
      color: "black"
      opacity: 0.045
    }
  }

  Rectangle {
    id: sheet
    x: (parent.width - width) / 2
    y: (parent.height - height) / 2
    width: Math.round(400 * root.u)
    height: Math.round(330 * root.u)
    radius: 9 * root.u
    color: "#f7f7f7"
    border { width: 1; color: "#9a9a9a" }

    transform: Translate { id: nudge }
    SequentialAnimation {
      id: shake
      loops: 3
      NumberAnimation { target: nudge; property: "x"; to: 14 * root.u; duration: 60 }
      NumberAnimation { target: nudge; property: "x"; to: -14 * root.u; duration: 90 }
      NumberAnimation { target: nudge; property: "x"; to: 0; duration: 60 }
    }

    Column {
      anchors { fill: parent; margins: 1; topMargin: sheet.radius; bottomMargin: sheet.radius }
      clip: true
      Repeater { model: Math.floor((sheet.height - 2 * sheet.radius) / 4); Item { width: sheet.width - 2; height: 4; Rectangle { width: parent.width; height: 2; color: "#ececec" } } }
    }

    Label {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 30 * root.u
      text: "\ue900"
      font.family: "omarchy"
      font.pixelSize: Math.round(64 * root.u)
      color: "#3b78d8"
    }
    Label { anchors.horizontalCenter: parent.horizontalCenter; y: 112 * root.u; text: root.failed ? "Think again." : root.labels.title || "Welcome to Omarchy"; font.pixelSize: Math.round(19 * root.u) }
    Label { anchors.horizontalCenter: parent.horizontalCenter; y: 156 * root.u; text: root.user; font.bold: true }

    Rectangle {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 188 * root.u; width: 250 * root.u; height: 28 * root.u
      radius: 3
      color: "#7db0f2"
      Rectangle {
        anchors { fill: parent; margins: 3 }
        color: "white"
        border { width: 1; color: "#7a7a7a" }
        Item {
          anchors { fill: parent; margins: 4 * root.u }
          clip: true
          Label { visible: root.length === 0 && !root.checking; anchors.verticalCenter: parent.verticalCenter; x: 6 * root.u; text: root.labels.password || "Password"; color: "#8a8a8a" }
          Label { id: dots; anchors.verticalCenter: parent.verticalCenter; x: Math.min(0, parent.width - width - 3); text: root.typed }
          Rectangle { x: dots.x + dots.width + 1; width: 1; height: parent.height; color: "black"; visible: !root.checking }
        }
      }
    }

    Label { anchors.horizontalCenter: parent.horizontalCenter; y: 226 * root.u; width: parent.width - 40 * root.u; horizontalAlignment: Text.AlignHCenter; elide: Text.ElideRight; text: root.note; font.pixelSize: Math.round(12 * root.u); color: root.failed ? "#b01c12" : "#555555" }

    Rectangle {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 262 * root.u; width: 104 * root.u; height: 28 * root.u
      radius: height / 2
      border { width: 1; color: "#1c4f9c" }
      gradient: Gradient {
        GradientStop { position: 0; color: press.pressed ? "#5a8fd8" : "#8fc0f8" }
        GradientStop { position: 0.5; color: press.pressed ? "#2a62b4" : "#4a8be6" }
        GradientStop { position: 1; color: press.pressed ? "#7cbdf0" : "#b4e4ff" }
      }
      Rectangle {
        x: parent.height * 0.3; y: 2; width: parent.width - 2 * x; height: parent.height * 0.42
        radius: height / 2
        gradient: Gradient { GradientStop { position: 0; color: "#e6ffffff" } GradientStop { position: 1; color: "#30ffffff" } }
      }
      Label { anchors.centerIn: parent; text: root.labels.ok || "Log In"; color: "black" }
      MouseArea { id: press; anchors.fill: parent; onClicked: root.submit() }
    }
  }
}
