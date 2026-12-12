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

  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " (expected " + JSON.stringify(expected) + ", got " + JSON.stringify(actual) + ")")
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

        var requested = []
        var wakes = 0
        view.powerRequested.connect(function(action) { requested.push(action) })
        view.wakeRequested.connect(function() {
          wakes += 1
          // Mirror Service.runWake(), which lights the display synchronously.
          view.displayBlanked = false
        })
        // The service holds the armed button and hands it back to every view.
        view.armPowerRequested.connect(function(action) { view.armedPowerAction = action })

        // One click arms and asks; a double-click right after does not confirm,
        // and only a second click after the arm dwell acts.
        view.requestPower("shutdown")
        root.assertEqual(view.armedPowerAction, "shutdown", "the first click arms the button")
        root.assertEqual(requested.length, 0, "the first click does not act")
        view.requestPower("shutdown")
        root.assertEqual(requested.length, 0, "an immediate double-click does not confirm")
        view.armedAtMs = 0
        view.requestPower("shutdown")
        root.assertEqual(requested.join(","), "shutdown", "the second click after the dwell acts")
        view.armedPowerAction = ""

        // The other button takes the arming over rather than acting.
        view.requestPower("reboot")
        view.requestPower("shutdown")
        root.assertEqual(view.armedPowerAction, "shutdown", "clicking another button moves the arming to it")
        root.assertEqual(requested.length, 1, "switching buttons does not act")

        // Typing or clicking elsewhere calls it off.
        view.disarmPower()
        root.assertEqual(view.armedPowerAction, "", "disarming clears the armed button")
        view.requestPower("shutdown")
        root.assertEqual(requested.length, 1, "a click after disarming only arms again")

        // A click on a dark display only lights it, and so does one right
        // after: a double-click to wake the screen must not arm and confirm.
        view.disarmPower()
        view.displayBlanked = true
        var wakesBefore = wakes
        view.requestPower("shutdown")
        root.assertEqual(view.armedPowerAction, "", "a click while blanked does not arm")
        root.assertEqual(wakes, wakesBefore + 1, "a click while blanked asks for a wake")
        view.requestPower("shutdown")
        root.assertEqual(view.armedPowerAction, "", "a click just after the display lit does not arm")
        view.litAtMs = 0
        view.requestPower("shutdown")
        root.assertEqual(view.armedPowerAction, "shutdown", "a click once the display has been lit a while arms")
        view.disarmPower()

        // A password check in flight keeps the buttons out of it.
        view.authenticatingPassword = true
        view.requestPower("shutdown")
        root.assertEqual(view.armedPowerAction, "", "a password check ignores the buttons")
        view.authenticatingPassword = false

        // An action under way, or a view that takes no input (the preview), ignores clicks.
        view.disarmPower()
        view.powerAction = "shutdown"
        view.requestPower("reboot")
        root.assertEqual(view.armedPowerAction, "", "a running action ignores the buttons")
        view.powerAction = ""
        view.inputEnabled = false
        view.requestPower("reboot")
        root.assertEqual(view.armedPowerAction, "", "a view without input ignores the buttons")
        root.assertEqual(requested.length, 1, "neither acted")

        view.destroy()
      } catch (error) {
        root.fail("lock power fixture threw: " + error)
      } finally {
        root.writeResult()
      }
    }
  }
}
