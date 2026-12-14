import QtQuick
import QtTest
import "../../../../shell/Ui"

// The search line types what its panel leaves alone, and nothing else.
Item {
  id: root
  width: 200
  height: 100

  Item {
    id: handler
    property var handled: []
    Keys.onPressed: function(event) {
      if (event.key === Qt.Key_Up || event.key === Qt.Key_Return) {
        handler.handled = handler.handled.concat([event.key])
        event.accepted = true
      } else if (input.handleEditKey(event)) {
        event.accepted = true
      }
    }
  }

  FilterInput {
    id: input
    width: parent.width
    keyHandler: handler
  }

  TestCase {
    name: "FilterInput"
    when: windowShown

    function init() {
      input.readOnly = false
      input.text = ""
      handler.handled = []
      input.forceActiveFocus()
    }

    function test_typesPrintableKeys() {
      keyClick("t")
      keyClick(Qt.Key_Space)
      keyClick("e")
      compare(input.text, "t e")
    }

    function test_handlerSeesKeysFirst() {
      keyClick(Qt.Key_Up)
      keyClick(Qt.Key_Return)
      compare(handler.handled, [Qt.Key_Up, Qt.Key_Return])
      compare(input.text, "")
    }

    function test_altAndSuperChordsDoNotType() {
      keyClick(Qt.Key_T, Qt.AltModifier)
      keyClick(Qt.Key_T, Qt.MetaModifier)
      compare(input.text, "")
    }

    function test_readOnlyTypesNothing() {
      input.readOnly = true
      keyClick(Qt.Key_T)
      compare(input.text, "")
    }

    function test_caretStaysAtTheEnd() {
      input.text = "term"
      input.cursorPosition = 0
      compare(input.cursorPosition, 4)
      input.selectAll()
      compare(input.selectedText, "")
      keyClick(Qt.Key_S)
      compare(input.text, "terms")
    }

    function test_effectiveTextTracksText() {
      var changes = 0
      var conn = function() { changes += 1 }
      input.effectiveTextChanged.connect(conn)
      try {
        compare(input.effectiveText, "")
        keyClick("a")
        compare(input.effectiveText, "a")
        compare(changes, 1)
        input.clearAll()
        compare(input.effectiveText, "")
        compare(changes, 2)
      } finally {
        input.effectiveTextChanged.disconnect(conn)
      }
    }

    function test_backspaceRemovesSupplementaryCharacter() {
      input.text = "A\uD83D\uDE00"
      keyClick(Qt.Key_Backspace)
      compare(input.text, "A")
    }

    function test_handleEditKeyEditsAndClears() {
      input.text = "hello world"
      compare(input.handleEditKey({ key: Qt.Key_Backspace, modifiers: Qt.ControlModifier }), true)
      compare(input.text, "hello ")
      compare(input.handleEditKey({ key: Qt.Key_U, modifiers: Qt.ControlModifier | Qt.ShiftModifier }), false)
      compare(input.text, "hello ")
      compare(input.handleEditKey({ key: Qt.Key_Backspace, modifiers: Qt.AltModifier }), false)
      compare(input.text, "hello ")
      compare(input.handleEditKey({ key: Qt.Key_U, modifiers: Qt.ControlModifier }), true)
      compare(input.text, "")
      compare(input.handleEditKey({ key: Qt.Key_Backspace, modifiers: Qt.NoModifier }), false)
    }

    function test_readOnlyBlocksHandleEditKey() {
      input.text = "hello"
      input.readOnly = true
      compare(input.handleEditKey({ key: Qt.Key_Backspace, modifiers: Qt.NoModifier }), false)
      compare(input.handleEditKey({ key: Qt.Key_Backspace, modifiers: Qt.ControlModifier }), false)
      compare(input.handleEditKey({ key: Qt.Key_U, modifiers: Qt.ControlModifier }), false)
      compare(input.text, "hello")
    }
  }
}
