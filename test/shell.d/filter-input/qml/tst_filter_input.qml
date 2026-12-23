import QtQuick
import QtTest
import "../../../../shell/Ui"

// The search line types what its panel leaves alone, and nothing else.
Item {
  id: root
  width: 200
  height: 100
  property var shellConfig: ({})
  FilterNavigation { id: navigation; shell: root }

  Item {
    id: handler
    property var handled: []
    Keys.onPressed: function(event) {
      if (navigation.handleModeKey(event)) return
      if (navigation.navigating(event) && event.key === Qt.Key_J) {
        handler.handled = handler.handled.concat([Qt.Key_Down])
        event.accepted = true
        return
      }
      if (event.key === Qt.Key_Up || event.key === Qt.Key_Return) {
        handler.handled = handler.handled.concat([event.key])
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
      root.shellConfig = {}
      navigation.filterable = true
      input.readOnly = false
      input.text = ""
      handler.handled = []
      input.forceActiveFocus()
    }

    function test_vimNavigationKeepsQuery() {
      input.readOnly = Qt.binding(() => !navigation.editing)
      keyClick("j")
      keyClick("/")
      compare(input.text, "j/")
      input.clear()
      root.shellConfig = {navigation: {vimMode: true}}
      keyClick("x")
      keyClick(Qt.Key_J, Qt.ControlModifier)
      keyClick("j")
      compare(input.text, "")
      compare(handler.handled, [Qt.Key_Down])
      keyClick("/")
      keyClick("j")
      keyClick("/")
      keyClick(Qt.Key_Escape)
      keyClick("j")
      compare(handler.handled, [Qt.Key_Down, Qt.Key_Down])
      compare(input.text, "j/")
      keyClick("/")
      keyClick("k")
      compare(input.text, "j/k")
      root.shellConfig = {navigation: {vimMode: false}}
      keyClick("j")
      compare(input.text, "j/kj")
    }

    function test_heldSearchKeyDoesNotType() {
      root.shellConfig = {navigation: {vimMode: true}}
      input.text = "term"
      keyPress("/")
      const repeat = {key: Qt.Key_Slash, text: "/", modifiers: Qt.NoModifier, isAutoRepeat: true, accepted: false}
      verify(navigation.handleModeKey(repeat))
      verify(repeat.accepted)
      keyRelease("/")
      compare(input.text, "term")

      // A separate press in search is literal, including its repeats.
      keyPress("/")
      compare(input.text, "term/")
      verify(!navigation.handleModeKey(repeat))
      keyRelease("/")
    }

    function test_unfilterablePickerStaysInNavigation() {
      root.shellConfig = {navigation: {vimMode: true}}
      navigation.filterable = false
      keyClick("/")
      keyClick("j")
      compare(handler.handled, [Qt.Key_Down])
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
  }
}
