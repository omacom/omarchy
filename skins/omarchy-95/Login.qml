import QtQuick

// A gray dialog on teal, with an hourglass while the password is checked.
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

  Rectangle { anchors.fill: parent; color: "#008080" }

  Slab {
    anchors.centerIn: parent
    width: Math.round(380 * root.u)
    height: Math.round(112 * root.u)

    Rectangle {
      x: Math.round(3 * root.u); y: x
      width: parent.width - 2 * x
      height: Math.round(20 * root.u)
      color: "#000080"
    }

    Item {
      x: 20 * root.u; y: 40 * root.u; width: 52 * root.u; height: 52 * root.u

      Text {
        anchors.centerIn: parent
        visible: !root.failed && !root.checking
        text: "\ue900"
        font.family: "omarchy"
        font.pixelSize: Math.round(38 * root.u)
        color: "#000080"
      }
      Pixels {
        anchors.centerIn: parent
        visible: root.checking
        size: Math.max(1, Math.round(2.5 * root.u))
        colors: ({ "#": "black", "o": "white", ":": "#808080" })
        rows: ["#############", " #ooooooooo# ", " #ooooooooo# ", " #o:o:o:o:o# ", "  #o:o:o:o#  ", "   #o:o:o#   ", "    #o:o#    ", "     #:#     ", "    #o:o#    ", "   #oo:oo#   ", "  #ooo:ooo#  ", " #ooo:o:ooo# ", " #oo:o:o:oo# ", " #o:o:o:o:o# ", "#############"]
      }
      Pixels {
        anchors.centerIn: parent
        visible: root.failed && !root.checking
        size: Math.max(1, Math.round(2.5 * root.u))
        colors: ({ "#": "#ff0000", "o": "white", ".": "#800000" })
        rows: ["     #####     ", "   #########.  ", "  ###########. ", " #############.", " ###oo###oo###.", "####ooo#ooo####", "#####ooooo#####", "######ooo######", "#####ooooo#####", "####ooo#ooo####", " ###oo###oo###.", " #############.", "  ###########. ", "   #########.  ", "     #####.    "]
      }
    }

    Slab {
      sunken: true
      x: 92 * root.u; y: 53 * root.u; width: 190 * root.u; height: 26 * root.u
      Item {
        anchors { fill: parent; margins: 5 * root.u }
        clip: true
        Text { id: dots; anchors.verticalCenter: parent.verticalCenter; x: Math.min(0, parent.width - width - 3); textFormat: Text.PlainText; text: root.typed; font.family: "Liberation Sans"; font.pixelSize: Math.round(14 * root.u) }
        Rectangle {
          x: dots.x + dots.width + 1; width: Math.max(1, Math.round(root.u)); height: parent.height; color: "black"; visible: !root.checking
          SequentialAnimation on opacity { loops: Animation.Infinite; PropertyAction { value: 1 } PauseAnimation { duration: 530 } PropertyAction { value: 0 } PauseAnimation { duration: 530 } }
        }
      }
    }

    Rectangle {
      x: 296 * root.u; y: 53 * root.u; width: 62 * root.u; height: 26 * root.u
      color: "black"
      Slab {
        anchors { fill: parent; margins: Math.max(1, Math.round(root.u)) }
        Pixels { anchors.centerIn: parent; size: Math.max(1, Math.round(1.5 * root.u)); opacity: root.checking ? 0.4 : 1; colors: ({ "#": "black" }); rows: ["      #", "      #", "  #   #", " ##   #", "#######", " ##    ", "  #    "] }
        MouseArea { anchors.fill: parent; onClicked: root.submit() }
      }
    }
  }
}
