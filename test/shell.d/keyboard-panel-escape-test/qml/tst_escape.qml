import QtQuick
import QtTest

// Regression test for the openingKeys pattern: an Item that holds focus while
// open and closes on Escape. Tests the Qt behavior that KeyboardPanel's
// `openingKeys` relies on (shell/Ui/KeyboardPanel.qml). The real-code check
// that openingKeys exists and is force-focused on open lives in
// test/shell.d/keyboard-panel-escape-test.sh.
Item {
  id: root
  width: 200
  height: 200

  property bool open: false
  property bool closed: false

  function close() { closed = true }

  Item {
    anchors.fill: parent
    visible: open
    focus: open
    Keys.onPressed: function(event) {
      if (event.key === Qt.Key_Escape) {
        root.close()
        event.accepted = true
      }
    }
  }

  TestCase {
    name: "EscapeClosesFocusedItem"
    when: windowShown

    function test_escapeClosesWhenOpen() {
      root.open = true
      keyClick(Qt.Key_Escape)
      compare(root.closed, true, "Escape closes the focused item when open")
    }

    function test_escapeIgnoredWhenClosed() {
      root.open = false
      root.closed = false
      keyClick(Qt.Key_Escape)
      compare(root.closed, false, "Escape does nothing when closed")
    }
  }
}
