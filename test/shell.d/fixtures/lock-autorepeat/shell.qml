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

  function focusedInput(item) {
    if (item.focus && item instanceof TextInput) return item
    for (var child of item.children) {
      var input = focusedInput(child)
      if (input) return input
    }
    return null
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

  Item { id: host; width: 800; height: 600 }

  Timer {
    interval: 1
    running: true
    repeat: false
    onTriggered: {
      try {
        var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/lock/LockView.qml", Component.PreferSynchronous)
        if (component.status !== Component.Ready) {
          root.fail("LockView failed to load: " + component.errorString())
          return
        }

        var view = component.createObject(host, { width: 800, height: 600, loadBackground: false })
        if (!view) {
          root.fail("LockView failed to instantiate: " + component.errorString())
          return
        }

        // Query the effective hints seen by the IME, not inputMethodHints:
        // Qt can remove ImhHiddenText even when explicitly requested.
        view.forcePasswordFocus()
        var input = root.focusedInput(view)
        root.assertTrue(input && (input.inputMethodQuery(Qt.ImHints, null) & Qt.ImhHiddenText),
          "the focused lock field identifies itself as hidden text to input methods")

        // A composed character arrives as a text edit without a printable
        // key event. It must reach the same buffer as the preceding keys.
        if (input) {
          view.passwordText = "a"
          var edited = ""
          view.passwordTextEdited.connect(function(value) { edited = value })
          input.insert(input.cursorPosition, "é")
          input.textEdited()
          root.assertTrue(edited === "aé", "a composed character reaches the password buffer once")
        }

        var dropped = [Qt.Key_A, Qt.Key_Z, Qt.Key_0, Qt.Key_Space, Qt.Key_Return, Qt.Key_Enter, Qt.Key_Escape]
        for (var i = 0; i < dropped.length; i++) {
          root.assertTrue(view.dropsAutoRepeat(dropped[i]), "auto-repeat of key " + dropped[i] + " is dropped")
        }

        var kept = [Qt.Key_Backspace, Qt.Key_Delete]
        for (var j = 0; j < kept.length; j++) {
          root.assertTrue(!view.dropsAutoRepeat(kept[j]), "auto-repeat of key " + kept[j] + " still edits the field")
        }

        view.destroy()
      } catch (error) {
        root.fail("lock autorepeat fixture threw: " + error)
      } finally {
        root.writeResult()
      }
    }
  }
}
