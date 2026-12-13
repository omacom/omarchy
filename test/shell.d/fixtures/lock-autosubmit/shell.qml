import QtQuick
import Quickshell
import qs.Commons

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var seen: []
  property var view: null
  property int step: 0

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

  Item { id: host; width: 800; height: 600 }

  // Each step waits longer than the view's pause, so a check that was going to
  // start has started before the next assertion.
  Timer {
    interval: 1400
    running: true
    repeat: true
    onTriggered: {
      try {
        if (root.step === 0) {
          var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/lock/LockView.qml", Component.PreferSynchronous)
          if (component.status !== Component.Ready) {
            root.fail("LockView failed to load: " + component.errorString())
            stop()
            root.writeResult()
            return
          }

          root.view = component.createObject(host, { width: 800, height: 600, loadBackground: false, inputEnabled: true })
          if (!root.view) {
            root.fail("LockView failed to instantiate: " + component.errorString())
            stop()
            root.writeResult()
            return
          }

          root.view.autoSubmitPassword.connect(function(password) { root.seen.push(password) })
          // Typed, then left alone: the pause is what a finished password looks like.
          root.view.passwordText = "hunter2"
          root.step = 1
          return
        }

        if (root.step === 1) {
          root.assertTrue(root.seen.length === 1, "a paused password is checked once, got " + root.seen.length)
          root.assertTrue(root.seen[0] === "hunter2", "the checked password is the typed one, got " + root.seen[0])
          // Nothing changed, so nothing more to check.
          root.view.passwordText = "hunter2"
          root.step = 2
          return
        }

        if (root.step === 2) {
          root.assertTrue(root.seen.length === 1, "unchanged text is not checked again, got " + root.seen.length)
          // The cap: three rejected pauses end the automatic path for this lock.
          root.view.autoSubmitFailures = 3
          root.view.passwordText = "hunter2x"
          root.step = 3
          return
        }

        root.assertTrue(root.seen.length === 1, "no check past three automatic failures, got " + root.seen.length)
        root.view.destroy()
        stop()
        root.writeResult()
      } catch (error) {
        root.fail("lock autosubmit fixture threw: " + error)
        stop()
        root.writeResult()
      }
    }
  }
}
