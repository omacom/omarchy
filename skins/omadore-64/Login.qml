import QtQuick

// Forty columns and twenty-five rows, with stripes in the border while the
// password is checked and a red one when it is wrong.
//
// Drawn by the login screen (default/splash/ui/Splash.qml) and the lock screen
// (shell/plugins/lock/LockView.qml), which take the keys and check the password
// themselves. This is told only what to show, and says it without words.
// docs/skins.md has the contract.
Rectangle {
  id: root

  // How many characters are typed, and the password itself only while shown.
  property int length: 0
  property string shown: ""
  property bool failed: false
  property bool checking: false
  signal submit()

  // One character, and a whole number of pixels for each of its eight.
  readonly property int cell: 8 * Math.max(1, Math.floor(Math.min(width / 352, height / 216)))
  readonly property string typed: shown !== "" ? shown : "*".repeat(length)
  readonly property color light: "#9a90ec"

  color: failed ? "#9f4e44" : light

  FontLoader { source: "fonts/omadore.ttc" }

  // A picture of square pixels, one character each; a space is left clear.
  component Pixels: Column {
    id: picture
    property var rows: []
    property var colors: ({})
    property real size: root.cell / 2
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
    color: "#2d2173"

    // A cassette, turning while the password is checked.
    Pixels {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 4 * root.cell
      colors: ({ "#": root.failed ? "#dd9083" : root.light, "y": "#d5df7c", "o": "white", "x": reels.turned ? "white" : "#2d2173", "z": reels.turned ? "#2d2173" : "white" })
      rows: ["  ##########################  ", " ############################ ", "##yyyyyyyyyyyyyyyyyyyyyyyyyy##", "##yyyyyyyyyyyyyyyyyyyyyyyyyy##", "##                          ##", "##    oozoo        oozoo    ##", "##   oo x oo      oo x oo   ##", "##   zx   xz      zx   xz   ##", "##   oo x oo      oo x oo   ##", "##    oozoo        oozoo    ##", "##                          ##", "##############################", "######                  ######", "#####  ##  ##    ##  ##  #####", " ###                      ### ", "  ##########################  "]
      Timer { id: reels; property bool turned: false; interval: 180; repeat: true; running: root.checking; onTriggered: turned = !turned }
    }

    Item {
      x: 8 * root.cell
      y: 16 * root.cell
      width: 24 * root.cell
      height: root.cell
      clip: true
      Text { id: dots; x: Math.min(0, parent.width - width - root.cell); textFormat: Text.PlainText; text: root.typed; color: "white"; font.family: "Omadore 64"; font.pixelSize: root.cell }
      Rectangle {
        x: dots.x + dots.width
        width: root.cell
        height: root.cell
        color: root.light
        visible: !root.checking && blink.on
        Timer { id: blink; property bool on: true; interval: 530; repeat: true; running: root.visible && !root.checking; onTriggered: on = !on }
      }
    }
    Rectangle { x: 8 * root.cell; y: 17.5 * root.cell; width: 24 * root.cell; height: root.cell / 4; color: root.light }

    Rectangle {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 19.5 * root.cell
      width: 5 * root.cell
      height: 2 * root.cell
      color: tap.pressed ? "white" : root.light
      Pixels { anchors.centerIn: parent; size: root.cell / 8; colors: ({ "#": "#2d2173" }); rows: ["      #", "      #", "  #   #", " ##   #", "#######", " ##    ", "  #    "] }
      MouseArea { id: tap; anchors.fill: parent; onClicked: root.submit() }
    }
  }
}
