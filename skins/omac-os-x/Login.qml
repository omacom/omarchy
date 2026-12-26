import QtQuick

// A pinstriped sheet over deep blue, with a wet button. It shakes its head at a
// wrong password.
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
    height: Math.round(232 * root.u)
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

    Text {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 30 * root.u
      text: "\ue900"
      font.family: "omarchy"
      font.pixelSize: Math.round(64 * root.u)
      color: "#3b78d8"
    }

    Rectangle {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 124 * root.u; width: 250 * root.u; height: 30 * root.u
      radius: 3
      color: root.failed ? "#e88a80" : "#7db0f2"
      Rectangle {
        anchors { fill: parent; margins: 3 }
        color: "white"
        border { width: 1; color: "#7a7a7a" }
        Item {
          anchors { fill: parent; margins: 4 * root.u }
          clip: true
          Text { id: dots; anchors.verticalCenter: parent.verticalCenter; x: Math.min(0, parent.width - width - 3); textFormat: Text.PlainText; text: root.typed; font.family: "Adwaita Sans"; font.pixelSize: Math.round(14 * root.u); color: "#222222" }
          Rectangle { x: dots.x + dots.width + 1; width: 1; height: parent.height; color: "black"; visible: !root.checking }
        }
      }
    }

    Rectangle {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 178 * root.u; width: 76 * root.u; height: 28 * root.u
      radius: height / 2
      // It throbs while the password is checked.
      SequentialAnimation on opacity {
        running: root.checking
        loops: Animation.Infinite
        alwaysRunToEnd: true
        NumberAnimation { to: 0.45; duration: 450; easing.type: Easing.InOutSine }
        NumberAnimation { to: 1; duration: 450; easing.type: Easing.InOutSine }
      }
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
      Text { anchors.centerIn: parent; anchors.verticalCenterOffset: -root.u; text: "→"; font.family: "Adwaita Sans"; font.pixelSize: Math.round(20 * root.u); color: "#10305c" }
      MouseArea { id: press; anchors.fill: parent; onClicked: root.submit() }
    }
  }
}
