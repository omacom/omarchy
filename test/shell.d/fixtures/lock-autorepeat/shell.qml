import QtQuick
import Quickshell
import qs.Commons

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    })

    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  // A hidden window lets Qt exercise item focus without taking the desktop's keyboard.
  Window {
    id: lockWindow
    visible: false
    width: 800
    height: 600

    TextInput { id: otherInput }
  }

  function checkPasswordFocus(view) {
    var passwordInput = lockWindow.activeFocusItem
    assertTrue(passwordInput && passwordInput.echoMode === TextInput.Password, "password field starts focused")

    view.authenticatingPassword = true
    otherInput.forceActiveFocus()
    assertTrue(lockWindow.activeFocusItem === otherInput, "focus moves away during the password check")
    // Let the focus-change handler run while PAM still has the field disabled.
    Qt.callLater(function() {
      view.authenticatingPassword = false
      Qt.callLater(function() {
        root.assertTrue(passwordInput && lockWindow.activeFocusItem === passwordInput, "password field regains focus when the check finishes")
        view.destroy()
        root.writeResult()
      })
    })
  }

  Timer {
    interval: 1
    running: true
    repeat: false
    onTriggered: {
      try {
        var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/lock/LockView.qml", Component.PreferSynchronous)
        if (component.status !== Component.Ready) throw new Error(component.errorString())

        var view = component.createObject(lockWindow.contentItem, { width: 800, height: 600, loadBackground: false })
        if (!view) throw new Error(component.errorString())

        var dropped = [Qt.Key_A, Qt.Key_Z, Qt.Key_0, Qt.Key_Space, Qt.Key_Return, Qt.Key_Enter, Qt.Key_Escape]
        for (var i = 0; i < dropped.length; i++) {
          root.assertTrue(view.dropsAutoRepeat(dropped[i]), "auto-repeat of key " + dropped[i] + " is dropped")
        }

        var kept = [Qt.Key_Backspace, Qt.Key_Delete]
        for (var j = 0; j < kept.length; j++) {
          root.assertTrue(!view.dropsAutoRepeat(kept[j]), "auto-repeat of key " + kept[j] + " still edits the field")
        }

        Qt.callLater(root.checkPasswordFocus, view)
      } catch (error) {
        root.fail("LockView fixture threw: " + error)
        root.writeResult()
      }
    }
  }
}
