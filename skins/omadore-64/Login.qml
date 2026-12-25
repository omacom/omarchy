import QtQuick

// Forty columns and twenty-five rows, where logging in is loading yourself from
// disk, with stripes in the border while the password is checked.
//
// Drawn by the login screen (default/splash/ui/Splash.qml) and the lock screen
// (shell/plugins/lock/LockView.qml), which take the keys and check the password
// themselves. This is told only what to show. docs/skins.md has the contract.
Rectangle {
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

  // One character, and a whole number of pixels for each of its eight.
  readonly property int cell: 8 * Math.max(1, Math.floor(Math.min(width / 352, height / 216)))
  readonly property string typed: shown !== "" ? shown : "*".repeat(length)
  readonly property string name: user.toUpperCase().slice(0, 16)
  readonly property string note: checking ? (labels.checking || "") : message !== "" ? message
    : failed ? "THAT PASSWORD IS NOT RIGHT. TRY AGAIN." : ""
  readonly property color blue: "#2d2173"
  readonly property color light: "#9a90ec"

  color: light

  FontLoader { source: "fonts/omadore.ttc" }

  component Line: Text {
    property real row: 0
    y: row * root.cell
    textFormat: Text.PlainText
    color: root.light
    font.family: "Omadore 64"
    font.pixelSize: root.cell
  }

  // They climb rather than flash.
  Column {
    id: stripes
    readonly property var colors: ["#d5df7c", "#2d2173", "#8cc8d8", "#6f3d86", "#9ad284", "#000000", "#dd9083", "#9a90ec"]
    property int step: 0
    visible: root.checking
    y: -step * root.cell / 4
    Repeater {
      model: root.checking ? Math.ceil(root.height / root.cell * 2) + 16 : 0
      Rectangle {
        required property int index
        width: root.width
        height: root.cell / 2
        color: stripes.colors[index * 5 % 8]
      }
    }
    Timer {
      interval: 60
      repeat: true
      running: root.checking
      onTriggered: stripes.step = (stripes.step + 1) % 16
    }
  }

  Rectangle {
    anchors.centerIn: parent
    width: 40 * root.cell
    height: 25 * root.cell
    color: root.blue

    Line { row: 1; text: "    **** OMADORE 64 BASIC V2 ****" }
    Line { row: 3; text: " 64G RAM SYSTEM  38911 BASIC BYTES FREE" }
    Line { row: 5; text: "READY.\nLOAD\"" + root.name + "\",8,1\n\nSEARCHING FOR " + root.name + "\nFOUND " + root.name }

    Line { id: prompt; row: 11; text: (root.labels.prompt || "PASSWORD") + "? "; width: Math.min(implicitWidth, 24 * root.cell); elide: Text.ElideRight }
    Item {
      x: prompt.width
      y: prompt.y
      width: parent.width - x
      height: root.cell
      clip: true
      Line { id: dots; x: Math.min(0, parent.width - width - root.cell); color: "white"; text: root.typed }
      Rectangle {
        x: dots.x + dots.width
        width: root.cell
        height: root.cell
        color: root.light
        visible: !root.checking && blink.on
        Timer { id: blink; property bool on: true; interval: 530; repeat: true; running: root.visible && !root.checking; onTriggered: on = !on }
      }
    }

    Line { row: 13; visible: root.failed && !root.checking; color: "white"; text: "?PASSWORD MISMATCH  ERROR" }
    Line { row: 14; text: root.note; color: "white"; width: parent.width; wrapMode: Text.Wrap; maximumLineCount: 3; elide: Text.ElideRight }
    Line { row: 17; text: root.checking ? "LOADING" : "READY." }

    Rectangle {
      y: 19 * root.cell - root.cell / 4
      width: press.width
      height: root.cell * 1.5
      color: tap.pressed ? "white" : root.light
      Line { id: press; anchors.centerIn: parent; y: 0; color: root.blue; text: " RETURN " }
      MouseArea { id: tap; anchors.fill: parent; onClicked: root.submit() }
    }

    Line { row: 23; color: "#8cc8d8"; text: "TIP: BLOWING ON THE CABLE NEVER HELPED" }
  }
}
