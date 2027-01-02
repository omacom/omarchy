import QtQuick
import QtQuick.Controls
import QtTest
import Quickshell

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []

  function assertEqual(actual, expected, message) {
    if (actual !== expected) failures.push(message + ": got " + JSON.stringify(actual) + ", expected " + JSON.stringify(expected))
  }

  function writeResult() {
    var payload = JSON.stringify({ ok: failures.length === 0, failures: failures })
    Quickshell.execDetached(["bash", "-c", "printf '%s' \"$1\" >\"$2\"", "bash", payload, resultPath])
  }

  function findByObjectName(node, name) {
    if (node.objectName === name) return node
    for (var i = 0; i < node.children.length; i++) {
      var found = findByObjectName(node.children[i], name)
      if (found) return found
    }
    return null
  }

  FloatingWindow {
    id: window
    implicitWidth: 800
    implicitHeight: 600

    Item { id: host; anchors.fill: parent }

    // Puts text on the clipboard, and shows that it can be pasted at all.
    TextInput { id: clip; parent: host; width: 100; height: 20 }

    // Only for its key and mouse events: Quickshell does not run test cases.
    TestCase { id: input; when: false }

    Timer {
      interval: 20
      running: true
      repeat: true
      onTriggered: {
        clip.forceActiveFocus()
        if (!clip.activeFocus || !clip.Window.active) return
        running = false
        try {
          root.check()
        } catch (error) {
          root.failures.push("lock reveal fixture threw: " + error)
        }
        root.writeResult()
      }
    }
  }

  function check() {
    clip.text = "clipboard"
    clip.forceActiveFocus()
    clip.selectAll()
    clip.copy()
    clip.text = ""
    input.keyClick(Qt.Key_V, Qt.ControlModifier)
    assertEqual(clip.text, "clipboard", "the test clipboard pastes into an ordinary field")

    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/lock/LockView.qml", Component.PreferSynchronous)
    var view = component.createObject(host, { width: 800, height: 600, loadBackground: false })
    if (!view) throw component.errorString()
    view.passwordTextEdited.connect(text => view.passwordText = text)
    view.forcePasswordFocus()
    var field = findByObjectName(view, "passwordInput")
    var eye = findByObjectName(view, "revealToggle")

    input.keyClick(Qt.Key_Tab)
    assertEqual(field.revealed, false, "Tab shows nothing while the field is empty")
    assertEqual(eye.enabled, false, "the eye does nothing while the field is empty")
    assertEqual(field.ContextMenu.menu, null, "the field has no menu to paste from")

    input.keyClick("a")
    input.keyClick(Qt.Key_V, Qt.ControlModifier)
    input.keyClick(Qt.Key_Insert, Qt.ShiftModifier)
    input.mouseClick(field, field.width / 2, field.height / 2, Qt.MiddleButton)
    assertEqual(view.passwordText, "a", "the clipboard does not paste into the password")

    input.keyClick(Qt.Key_Tab)
    assertEqual(field.revealed, true, "Tab shows the password")
    input.mouseClick(eye)
    assertEqual(field.revealed, false, "the eye hides it again")
    input.mouseClick(eye)
    assertEqual(field.revealed, true, "the eye shows it")
    input.keyClick("b")
    assertEqual(view.passwordText, "ab", "typing carries on after the eye is clicked")

    input.keyClick(Qt.Key_Return)
    input.keyClick("c")
    assertEqual(view.passwordText, "c", "the field starts over after an attempt")
    assertEqual(field.revealed, false, "a new attempt starts hidden")
    input.keyClick(Qt.Key_Tab)
    input.keyClick(Qt.Key_Z, Qt.ControlModifier)
    assertEqual(view.passwordText, "c", "undo does not bring back an earlier password")
  }
}
