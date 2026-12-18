import QtQuick
import Quickshell
import qs.Commons

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var seen: []
  property var explicitSeen: []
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
          root.view.submitPassword.connect(function(password) { root.explicitSeen.push(password) })
          // Typed, then left alone: the pause is what a finished password looks like.
          root.view.passwordText = "hunter2"
          root.step = 1
          return
        }

        if (root.step === 1) {
          root.assertTrue(root.seen.length === 1, "a paused password is checked once, got " + root.seen.length)
          root.assertTrue(root.seen[0] === "hunter2", "the checked password is the typed one, got " + root.seen[0])
          // A check ends and the view re-arms the pause with the text it just
          // checked. That restart is what the repeat guard exists for.
          root.view.autoChecking = true
          root.view.autoChecking = false
          root.step = 2
          return
        }

        if (root.step === 2) {
          root.assertTrue(root.seen.length === 1, "re-arming the pause does not check the same text again, got " + root.seen.length)
          // A check is still in flight when the user finishes typing. The
          // service drops a submit it is busy with, so the view must not record
          // this text as checked, or the restart afterwards would skip it.
          // It is an automatic check, which is the case the field stays
          // editable through.
          root.view.autoChecking = true
          root.view.authenticatingPassword = true
          root.view.passwordText = "hunter2x"
          root.step = 3
          return
        }

        if (root.step === 3) {
          root.assertTrue(root.seen.length === 1, "a pause during a check is not submitted, got " + root.seen.length)
          root.view.authenticatingPassword = false
          root.view.autoChecking = false
          root.step = 4
          return
        }

        if (root.step === 4) {
          root.assertTrue(root.seen.length === 2, "the text finished during a check is checked once it ends, got " + root.seen.length)
          root.assertTrue(root.seen[1] === "hunter2x", "the check after a settled one carries the finished text, got " + root.seen[1])
          // The cap: three rejected pauses end the automatic path for this lock.
          root.view.autoSubmitFailures = 3
          root.view.passwordText = "hunter2xy"
          root.step = 5
          return
        }

        if (root.step === 5) {
          root.assertTrue(root.seen.length === 2, "no check past three automatic failures, got " + root.seen.length)
          // Enter pressed while a check runs is held, not dropped: the password
          // typed during the check has to survive it.
          root.view.authenticatingPassword = true
          root.view.pendingExplicitSubmit = "hunter2z"
          root.step = 6
          return
        }

        if (root.step === 6) {
          root.assertTrue(root.explicitSeen.length === 0, "a held Enter waits for the running check, got " + root.explicitSeen.length)
          root.view.authenticatingPassword = false
          root.step = 7
          return
        }

        if (root.step === 7) {
          root.assertTrue(root.explicitSeen.length === 1, "the held Enter is submitted once the check ends, got " + root.explicitSeen.length)
          root.assertTrue(root.explicitSeen[0] === "hunter2z", "the held Enter submits the typed password, got " + root.explicitSeen[0])
          // Enter held on one text, then the field is edited before the check
          // ends. The hold belongs to the old text: editing cancels it, or the
          // answer would submit the old password over the correction.
          root.view.authenticatingPassword = true
          root.view.pendingExplicitSubmit = "hunter2old"
          root.view.passwordText = "hunter2new"
          root.step = 8
          return
        }

        if (root.step === 8) {
          root.assertTrue(root.view.pendingExplicitSubmit.length === 0, "editing the field cancels a held Enter, got " + root.view.pendingExplicitSubmit)
          root.view.authenticatingPassword = false
          root.step = 9
          return
        }

        if (root.step === 9) {
          root.assertTrue(root.explicitSeen.length === 1, "a cancelled Enter submits nothing when the check ends, got " + root.explicitSeen.length)
          root.assertTrue(root.view.passwordText === "hunter2new", "the correction stays in the field, got " + root.view.passwordText)
          root.view.destroy()
          stop()
          root.writeResult()
          return
        }

        root.assertTrue(false, "fixture ran off the end of its steps at " + root.step)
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
