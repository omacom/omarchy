import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// A failed connect from the inline passphrase prompt keeps the field, selects
// what was typed, and says why in a caption that the next keystroke clears.
ShellRoot {
  id: test
  property bool failed: false
  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  component Net: QtObject {
    property string name
    property bool connected: false
    property bool known: false
    property bool stateChanging: false
    property real signalStrength: 0.5
    property int security: WifiSecurityType.Wpa2Psk
    property int calls: 0
    signal connectionFailed(int reason)
    function connect() { calls++ }
    function connectWithPsk(psk) { calls++ }
    function disconnect() { calls++ }
    function forget() { calls++ }
  }

  property Net cafe: Net { name: "Cafe"; signalStrength: 0.3 }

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

  function findDescendant(item, match) {
    if (!item) return null
    if (match(item)) return item
    var kids = item.children || []
    for (var i = 0; i < kids.length; i++) {
      var hit = findDescendant(kids[i], match)
      if (hit) return hit
    }
    return null
  }

  function cafeRow() {
    var delegate = panel.testNetworkList.itemAtIndex(panel.wifiIndexForSsid("Cafe"))
    return findDescendant(delegate, function(item) { return item.isPasswordOpen !== undefined })
  }
  function field() { return findDescendant(cafeRow(), function(item) { return item.password === true }) }
  function caption() {
    return findDescendant(cafeRow(), function(item) { return item.font && item.font.pixelSize === Style.font.caption && item.text !== undefined && item.elide === Text.ElideRight && item.leftPadding > 0 })
  }
  function submit() { return findDescendant(cafeRow(), function(item) { return item.iconText === String.fromCodePoint(0xF012C) }) }

  property var steps: [
    function() {
      NetworkMock.wifi.networks = { values: [cafe] }
      panel.testEnsureContent()
    },
    function() {
      panel.openPasswordPrompt("Cafe")
    },
    function() {
      // Reveal the text: a masked field with text trips an existing
      // font.letterSpacing binding-loop warning in Ui/TextField.qml, which
      // run_panel treats as a failure.
      panel.passwordRevealed = true
      panel.passwordText = "abc"
    },
    function() {
      check(field() && field().visible, "the passphrase field shows while the prompt is open")
      check(caption() && caption().text === Commons.I18n.t("network.passphraseTooShort"), "a passphrase under 8 characters gets the length hint")
      check(submit() && !submit().enabled, "a passphrase under 8 characters cannot be submitted")
      cafeRow().submitCredentials()
      check(panel.actionKind === "", "submitting a short passphrase does not start a connect")
      panel.passwordText = "hunter22"
    },
    function() {
      check(caption() && caption().text === "", "an 8-character passphrase clears the hint")
      check(submit() && submit().enabled, "an 8-character passphrase can be submitted")
      panel.connectWithPassphrase("Cafe", "hunter22")
      check(panel.actionKind === "connect", "a connect is in flight")
      panel.failNetworkAction(cafe, -1, "Error: Timeout expired (28 seconds)")
    },
    function() {
      check(panel.passwordSsid === "Cafe" && panel.failureReason === Commons.I18n.t("network.noResponse"), "a CLI timeout is reported as no response")
      check(field() && field().visible && field().text === "hunter22", "a failed connect keeps the typed passphrase in a visible field")
      check(caption() && caption().text === Commons.I18n.t("network.noResponse"), "the reason shows under the field")
      check(field() && field().selectedText === "hunter22", "the typed passphrase is selected after a failure")
    },
    function() {
      check(panel.failureReason === Commons.I18n.t("network.noResponse"), "the failure is not wiped on a timer")
      field().textEdited()
    },
    function() {
      check(panel.failureReason === "" && caption().text === "", "the next keystroke clears the reason")
      check(field().visible && field().text === "hunter22", "the field stays editable after the reason clears")
      // Mark the network known first so the next step can drop it back out of
      // known networks on failure and rebuild the delegate already in the failed state.
      cafe.known = true
    },
    function() {
      panel.connectWithPassphrase("Cafe", "hunter22")
      cafe.connectionFailed(ConnectionFailReason.WifiAuthTimeout)
      cafe.known = false
    },
    function() {
      check(panel.passwordSsid === "Cafe" && caption().text === Commons.I18n.t("network.wrongPassword"), "an authentication timeout on a secured network reads as a wrong password")
      check(field().visible, "the field stays for another try after a wrong password")
      check(field().selectedText === "hunter22", "a rebuilt failed row still selects the typed passphrase")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  ]
  property int step: 0

  Timer {
    interval: 100
    running: true
    repeat: true
    onTriggered: test.steps[test.step++]()
  }
}
