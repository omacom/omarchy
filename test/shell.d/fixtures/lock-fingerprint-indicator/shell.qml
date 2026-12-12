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

  Item { id: host; width: 1280; height: 720 }

  TextMetrics {
    id: probe
  }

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

        var view = component.createObject(host, { width: 1280, height: 720 })
        if (!view) {
          root.fail("LockView failed to instantiate: " + component.errorString())
          return
        }

        var logo = findByObjectName(view, "lockLogo")
        root.assertTrue(logo !== null && logo.visible, "splash logo is shown in the lock view")

        var inputField = findByObjectName(view, "lockInputField")
        var eye = findByObjectName(view, "lockPasswordEye")
        root.assertTrue(inputField !== null && eye !== null, "input field and reveal eye exist in the lock view")

        // Long passwords shrink the dots instead of clipping, and keep
        // shrinking as they grow while staying clear of the reveal eye.
        view.passwordText = "x".repeat(6)
        root.assertTrue(view.passwordDotScale === 1, "short passwords keep full-size dots, got scale " + view.passwordDotScale)

        view.passwordText = "x".repeat(40)
        var longScale = view.passwordDotScale
        root.assertTrue(longScale > 0 && longScale < 1, "overflowing passwords shrink the dots, got scale " + longScale)

        view.passwordText = "x".repeat(80)
        root.assertTrue(view.passwordDotScale < longScale, "dots keep shrinking as the password grows, got " + view.passwordDotScale + " vs " + longScale)

        var clearWidth = view.fieldWidth - 18 - view.eyeReserve
        probe.font.family = view.monoFamily
        probe.font.pixelSize = Math.max(1, Math.floor(view.passwordDotFontSize * view.passwordDotScale))
        probe.font.letterSpacing = view.passwordDotLetterSpacing * view.passwordDotScale
        probe.text = "\u25CF".repeat(80)
        root.assertTrue(probe.advanceWidth <= clearWidth,
          "80 dots stay clear of the reveal eye, need " + probe.advanceWidth + "px of " + clearWidth)

        var indicator = findByObjectName(view, "fingerprintIndicator")
        root.assertTrue(indicator !== null, "fingerprint indicator exists in the lock view")

        if (indicator && inputField) {
          view.fingerprintConfigured = false
          root.assertTrue(!indicator.visible, "fingerprint indicator is hidden when no sensor is configured")

          view.fingerprintConfigured = true
          root.assertTrue(indicator.visible, "fingerprint indicator is shown when a sensor is configured")
          root.assertTrue(indicator.x >= inputField.x + inputField.width,
            "fingerprint indicator sits outside the password field so dots never collide with it")

          // An unreachable reader must announce itself instead of silently
          // inviting touches that can never unlock.
          var notice = findByObjectName(view, "fingerprintUnavailableNotice")
          root.assertTrue(notice !== null, "unavailable notice exists in the lock view")

          if (notice) {
            var workingGlyph = indicator.text
            root.assertTrue(!notice.visible, "notice stays hidden while the reader works")

            view.fingerprintUnavailable = true
            root.assertTrue(notice.visible, "notice appears when the reader is unavailable")
            root.assertTrue(indicator.visible, "icon stays visible when the reader is unavailable")
            root.assertTrue(indicator.text !== workingGlyph, "icon crosses out when the reader is unavailable")

            view.fingerprintUnavailable = false
            root.assertTrue(!notice.visible, "notice clears when the reader recovers")
            root.assertTrue(indicator.text === workingGlyph, "icon restores when the reader recovers")
          }
        }

        // Layout switcher stays hidden on single-layout seats and shows for multiple layouts.
        var layoutIndicator = findByObjectName(view, "lockLayoutIndicator")
        root.assertTrue(layoutIndicator !== null, "layout indicator exists in the lock view")
        if (layoutIndicator) {
          view.layoutCount = 1
          view.layoutLabel = "US"
          root.assertTrue(!layoutIndicator.visible, "layout indicator is hidden with a single layout")

          view.layoutCount = 2
          view.layoutLabel = "DK"
          root.assertTrue(layoutIndicator.visible, "layout indicator is shown when multiple layouts exist")
        }

        // Checking state hides the field and shows the splash progress bar.
        var progressBar = findByObjectName(view, "lockProgressBar")
        root.assertTrue(progressBar !== null && !progressBar.visible, "progress bar is hidden while idle")
        view.authenticatingPassword = true
        root.assertTrue(progressBar !== null && progressBar.visible, "progress bar is shown while checking password")
        view.authenticatingPassword = false
        root.assertTrue(progressBar !== null && !progressBar.visible, "progress bar hides when checking ends")

        view.destroy()
      } catch (error) {
        root.fail("lock fingerprint indicator fixture threw: " + error)
      } finally {
        root.writeResult()
      }
    }
  }

  function findByObjectName(node, name) {
    if (!node) return null
    if (node.objectName === name) return node
    var kids = node.children || []
    for (var i = 0; i < kids.length; i++) {
      var found = findByObjectName(kids[i], name)
      if (found) return found
    }
    return null
  }
}
