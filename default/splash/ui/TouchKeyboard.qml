pragma ComponentBehavior: Bound
import QtQuick

// On-screen US QWERTY keyboard for the boot splash's drive-unlock prompt.
// Emits key, backspace and enter requests so Splash.qml routes them through
// Password.qml alongside physical keyboard input.
Item {
  id: keyboard

  implicitWidth: 900
  implicitHeight: 260

  property color backgroundColor: "transparent"
  property color keyColor
  property color activeColor
  property color borderColor
  property color textColor
  property string keyFontFamily: ""
  property bool shifted: false
  property bool symbols: false

  signal keyPressed(string value)
  signal backspaceRequested()
  signal enterRequested()
  signal closeRequested()

  readonly property var alphabet: [
    ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0"],
    ["q", "w", "e", "r", "t", "y", "u", "i", "o", "p"],
    ["a", "s", "d", "f", "g", "h", "j", "k", "l"],
    ["@shift", "z", "x", "c", "v", "b", "n", "m", "@back"],
    ["@symbols", "@space", "@close", "@enter"]
  ]
  readonly property var symbolLayout: [
    ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0"],
    ["!", "@", "#", "$", "%", "^", "&", "*", "(", ")"],
    ["-", "_", "=", "+", "[", "]", "{", "}", "\\", "|"],
    ["~", "`", ".", ",", ":", ";", "'", "\"", "/", "?", "<", ">"],
    ["@symbols", "@space", "@back", "@close", "@enter"]
  ]
  readonly property var shiftedDigits: ({
    "1": "!", "2": "@", "3": "#", "4": "$", "5": "%",
    "6": "^", "7": "&", "8": "*", "9": "(", "0": ")"
  })

  function keyWeight(value) {
    if (value === "@space") return 4
    if (value === "@enter" || value === "@symbols" || value === "@shift" || value === "@back" || value === "@close") return 2
    return 1
  }

  function labelFor(value) {
    switch (value) {
    case "@shift": return "Shift"
    case "@back": return "Del"
    case "@symbols": return symbols ? "ABC" : "123"
    case "@space": return "Space"
    case "@close": return "Hide"
    case "@enter": return "Enter"
    default:
      if (shifted && !symbols) return shiftedDigits[value] || value.toUpperCase()
      return value
    }
  }

  function activate(value) {
    switch (value) {
    case "@shift":
      shifted = !shifted
      break
    case "@symbols":
      symbols = !symbols
      shifted = false
      break
    case "@back":
      backspaceRequested()
      break
    case "@close":
      closeRequested()
      break
    case "@enter":
      enterRequested()
      break
    case "@space":
      keyPressed(" ")
      if (shifted && !symbols) shifted = false
      break
    default:
      keyPressed(labelFor(value))
      if (shifted && !symbols) shifted = false
    }
  }

  Rectangle {
    anchors.fill: parent
    color: keyboard.backgroundColor
    radius: 10
  }

  Column {
    anchors.fill: parent
    anchors.margins: 6
    spacing: 5

    Repeater {
      model: keyboard.symbols ? keyboard.symbolLayout : keyboard.alphabet

      delegate: Row {
        id: keyRow
        required property var modelData
        width: keyboard.width - 12
        height: (keyboard.height - 12 - 4 * 5) / 5
        spacing: 5
        readonly property int totalWeight: modelData.reduce((sum, key) => sum + keyboard.keyWeight(key), 0)
        readonly property real keyUnit: (width - (modelData.length - 1) * spacing) / totalWeight

        Repeater {
          model: keyRow.modelData

          delegate: Rectangle {
            id: keycap
            required property string modelData
            objectName: "key-" + modelData
            width: keyRow.keyUnit * keyboard.keyWeight(modelData)
            height: keyRow.height
            radius: 6
            color: tap.pressed || (modelData === "@shift" && keyboard.shifted) ? keyboard.activeColor : keyboard.keyColor
            border.color: keyboard.borderColor

            Text {
              objectName: "key-label"
              anchors.centerIn: parent
              text: keyboard.labelFor(keycap.modelData)
              textFormat: Text.PlainText
              color: keyboard.textColor
              font.family: keyboard.keyFontFamily
              // By the label's own length, so a one-character key isn't sized
              // for a word: a monospace glyph is about 0.6 em wide.
              font.pixelSize: Math.max(1, Math.min(22, keycap.height * 0.49, keycap.width * 0.8 / (0.6 * Math.max(1, text.length))))
            }

            TapHandler {
              id: tap
              onTapped: keyboard.activate(keycap.modelData)
            }
          }
        }
      }
    }
  }
}
