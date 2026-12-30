import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

ShellRoot {
  id: test
  property bool failed: false
  property var passwordField: null
  property var revealButton: null
  property bool awaitingEscape: false

  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  function findChild(item, name) {
    if (!item) return null
    if (item.objectName === name) return item
    var children = item.children || []
    for (var i = 0; i < children.length; i++) {
      var found = findChild(children[i], name)
      if (found) return found
    }
    return null
  }

  component Ap: QtObject {
    property string name: "Cafe"
    property bool connected: false
    property bool known: false
    property bool stateChanging: false
    property real signalStrength: 0.8
    property int security: WifiSecurityType.Wpa2Psk
    signal connectionFailed(int reason)
  }

  Ap { id: cafe }

  Item {
    Network.Panel {
      id: panel
      bar: QtObject {
        property color foreground: Commons.Color.foreground
        property color barForeground: Commons.Color.foreground
        property color urgent: Commons.Color.urgent
        property string fontFamily: Style.font.family
        property string position: "top"
        property int barSize: 24
        property bool vertical: false
        property bool foregroundAnimationEnabled: false
        property var activePopout: null
        function requestPopout(owner) { activePopout = owner }
        function releasePopout(owner) { activePopout = null }
        function registerClickTarget(target) {}
        function unregisterClickTarget(target) {}
        function hideTooltip(target) {}
        function showTooltip(target, text) {}
      }
    }
  }

  Component.onCompleted: {
    NetworkMock.wifi.connected = false
    NetworkMock.wifi.networks = { values: [cafe] }
    panel.open()
  }

  Timer {
    interval: 300
    running: true
    onTriggered: {
      check(panel.testNetworkList !== null, "the panel builds its network list")
      panel.selectedIndex = 0
      panel.openPasswordPrompt("Cafe")
      panel.passwordText = "hunter"
      waitForPrompt.start()
    }
  }

  // A callLater can run before the first frame of the prompt's fade-in.
  // Wait for the same visible, focused entry a keyboard user starts from.
  Timer {
    id: waitForPrompt
    interval: 25
    repeat: true
    property int attempts: 0
    onTriggered: {
      var delegate = panel.testNetworkList.itemAtIndex(0)
      passwordField = findChild(delegate, "testPasswordField")
      revealButton = findChild(delegate, "testRevealButton")
      if (passwordField && passwordField.visible && passwordField.activeFocus && revealButton && revealButton.visible) {
        stop()
        opened()
      } else if (++attempts >= 80) {
        stop()
        check(false, "the prompt shows both controls and focuses the passphrase")
        done.start()
      }
    }
  }

  function opened() {
    check(passwordField._masked, "the passphrase starts masked")
    check(passwordField.text === "hunter", "the passphrase remains entered")
    check(revealButton.tooltipText === "Show password", "the reveal action starts labelled")
    check(revealButton.Accessible.role === Accessible.Button, "the reveal action exposes its button role")
    check(revealButton.Accessible.name === "Show password", "the reveal action exposes its current label")
    check(revealButton.activeFocusOnTab, "the reveal action participates in Tab navigation")
    revealButton.forceActiveFocus()
    check(revealButton.activeFocus, "the reveal action has focus before activation")
    revealButton.Accessible.pressAction()
    Qt.callLater(revealed)
  }

  function revealed() {
    check(!passwordField._masked, "the accessible reveal action unmasks the passphrase")
    check(passwordField.text === "hunter", "revealing does not change the passphrase")
    check(revealButton.tooltipText === "Hide password", "the reveal action describes its next state")
    check(revealButton.Accessible.name === "Hide password", "the accessible label follows the next action")
    check(passwordField.activeFocus, "revealing returns focus to passphrase entry")
    revealButton.forceActiveFocus()
    revealButton.clicked()
    Qt.callLater(hidden)
  }

  function hidden() {
    check(passwordField._masked, "a second reveal action masks the passphrase again")
    check(passwordField.activeFocus, "hiding returns focus to passphrase entry")
    revealButton.forceActiveFocus()
    check(revealButton.activeFocus, "the reveal action can own keyboard focus")
    var path = Quickshell.env("NETWORK_TEST_SCREENSHOT")
    if (path) {
      screenshotCapture.start()
      return
    }
    requestEscape()
  }

  function requestEscape() {
    awaitingEscape = true
    console.log("INPUT escape")
  }

  Timer {
    id: screenshotCapture
    interval: 500
    onTriggered: {
      // Capture the settled synthetic row itself so the list viewport does
      // not crop the passphrase controls at the bottom of a short display.
      var delegate = panel.testNetworkList.itemAtIndex(0)
      delegate.grabToImage(function(result) {
        check(result.saveToFile(Quickshell.env("NETWORK_TEST_SCREENSHOT")), "save fresh password-action screenshot")
        requestEscape()
      })
    }
  }

  Timer {
    interval: 50
    repeat: true
    running: test.awaitingEscape
    onTriggered: {
      if (panel.passwordSsid !== "") return
      stop()
      check(!passwordField.revealed, "Escape on the reveal action closes and resets the prompt")
      if (!failed) console.log("RESULT pass")
      done.start()
    }
  }

  Timer { id: done; interval: 200; onTriggered: Qt.quit() }
}
