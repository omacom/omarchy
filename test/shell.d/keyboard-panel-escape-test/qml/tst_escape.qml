import QtQuick
import QtTest

// Exercises shell/Ui/KeyboardPanel.qml's `openingKeys` pattern: a plain Item
// that holds Qt focus while a panel's lazy content is still loading and closes
// on Escape. Without this, an Escape typed right after the summon hotkey —
// while the panel surface has compositor focus but no Qt item has active
// focus yet — is dropped and the panel stays open.
Item {
  id: root
  width: 200
  height: 200

  property bool open: false
  property var focusTarget: null
  property bool closed: false

  function close() { closed = true }

  Item {
    id: openingKeys
    anchors.fill: parent
    visible: open
    focus: open && !focusTarget
    Keys.onPressed: function(event) {
      if (event.key === Qt.Key_Escape) {
        root.close()
        event.accepted = true
      }
    }
  }

  TestCase {
    name: "OpeningKeysEscape"
    when: windowShown

    function test_escapeClosesWhenOpenWithoutFocusTarget() {
      root.open = true
      root.focusTarget = null
      keyClick(Qt.Key_Escape)
      compare(root.closed, true, "panel closes on Escape when open without focusTarget")
    }

    function test_escapeIgnoredWhenClosed() {
      root.open = false
      root.closed = false
      keyClick(Qt.Key_Escape)
      compare(root.closed, false, "Escape ignored when panel is not open")
    }

    function test_escapeIgnoredWhenFocusTargetExists() {
      root.open = true
      root.focusTarget = {}
      keyClick(Qt.Key_Escape)
      compare(root.closed, false, "Escape ignored when focusTarget already exists")
    }
  }
}
