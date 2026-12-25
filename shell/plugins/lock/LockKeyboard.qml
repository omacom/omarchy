import QtQuick
import qs.Commons as Commons
import qs.Ui as Ui

Rectangle {
  id: root

  required property TextInput field
  signal dismissed()
  signal activity()

  property bool shifted: false
  property string page: "ABC"
  readonly property var rows: {
    if (page === "#+=") return ["!@#$%^&*()", "-_=+[]{}<>", "/?;:'\".,", "\\|`~"]
    if (page === "ÄÉ") return ["äöüßéèêë", "àâáãåæç", "ìîíïñòóô", "ùúûÿœø"]
    return ["1234567890", "qwertyuiop", "asdfghjkl", "zxcvbnm"]
  }

  implicitHeight: (rows.length + 1) * 68
  color: Commons.Color.lock.background

  function press(key) {
    if (!field.enabled || field.readOnly) return
    activity()
    if (key === "⇧") shifted = !shifted
    else if (key === "ABC" || key === "#+=" || key === "ÄÉ") {
      page = key
      shifted = false
    } else if (key === "⌄") dismissed()
    else if (key === "↵") field.accepted()
    else {
      if (field.selectionStart !== field.selectionEnd) field.remove(field.selectionStart, field.selectionEnd)
      else if (key === "⌫" && field.cursorPosition > 0) {
        const end = field.cursorPosition
        // A character entered on the physical keyboard can occupy two UTF-16 units.
        const previous = Array.from(field.getText(Math.max(0, end - 2), end)).pop()
        field.remove(end - previous.length, end)
      }
      if (key !== "⌫") field.insert(field.cursorPosition, key === "␣" ? " " : key)
      shifted = false
    }
  }

  Column {
    anchors.fill: parent
    spacing: 2
    Repeater {
      model: root.rows.concat([["⇧", "ABC", "#+=", "ÄÉ", "␣", "⌫", "⌄", "↵"]])
      Row {
        id: row
        required property var modelData
        required property int index
        readonly property bool controls: index === root.rows.length
        width: parent.width
        height: (root.height - root.rows.length * 2) / (root.rows.length + 1)
        spacing: 2
        LayoutMirroring.enabled: false
        Repeater {
          model: row.controls ? row.modelData : row.modelData.split("")
          Ui.Button {
            required property string modelData
            readonly property bool submitKey: modelData === "↵"
            readonly property string key: root.shifted && !row.controls && modelData.toUpperCase().length === 1 ? modelData.toUpperCase() : modelData
            text: submitKey ? Commons.I18n.t("common.confirm") : key
            fontSize: Math.round(Commons.Style.font.heading * 1.15)
            active: submitKey
            width: (row.width - row.spacing * (row.modelData.length - 1)) / (row.modelData.length + (row.controls ? 1 : 0)) * (submitKey ? 2 : 1)
            height: row.height
            foreground: Commons.Color.lock.text
            bordered: true
            selected: text === "⇧" && root.shifted
            horizontalPadding: 0
            verticalPadding: 0
            onClicked: root.press(key)
          }
        }
      }
    }
  }
}
