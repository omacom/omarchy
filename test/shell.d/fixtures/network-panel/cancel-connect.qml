import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// A connect in flight can be cancelled (Esc or the row's cancel button), and
// picking another network meanwhile cancels it and joins that one, with the
// rows staying clickable throughout. omarchy-network-wifi is a stub that holds
// each connect until SIGTERM, like the real CLI waiting on NetworkManager.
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
    signal connectionFailed(int reason)
    function connect() {}
    function connectWithPsk(psk) {}
    function disconnect() {}
    function forget() {}
  }

  property Net secret: Net { name: "Secret"; known: false; security: WifiSecurityType.Wpa2Psk; signalStrength: 0.6 }
  property Net cafe: Net { name: "Cafe"; known: true; signalStrength: 0.3 }
  property Net guest: Net { name: "Guest"; security: WifiSecurityType.Open; signalStrength: 0.4 }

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

  function rowItem(ssid) {
    var delegate = panel.testNetworkList.itemAtIndex(panel.wifiIndexForSsid(ssid))
    return findDescendant(delegate, function(item) { return item.isPasswordOpen !== undefined })
  }
  function rowClick(ssid) {
    var row = rowItem(ssid)
    return row ? findDescendant(row, function(item) { return item.acceptedButtons === Qt.LeftButton }) : null
  }
  function cancelButton(ssid) {
    var row = rowItem(ssid)
    return row ? findDescendant(row, function(item) { return item.iconText === "✕" && item.tooltipText !== "" }) : null
  }
  function forgetClick(ssid) {
    var cancel = cancelButton(ssid)
    if (!cancel || !cancel.parent) return null
    var kids = cancel.parent.children || []
    for (var i = 0; i < kids.length; i++) {
      if (kids[i] !== cancel && kids[i].acceptedButtons === Qt.LeftButton) return kids[i]
    }
    return null
  }

  readonly property string cancelledText: Commons.I18n.t("network.cancelled")
  function connecting(ssid) { return panel.actionKind === "connect" && panel.actionSsid === ssid }
  function idle() { return panel.actionKind === "" && !panel.testWifiAction.running }

  property int settle: 0
  // Gives the stub CLI time to install its SIGTERM trap before it is signalled.
  function settled() {
    if (++settle <= 3) return false
    settle = 0
    return true
  }

  // A step returns false to be tried again on the next tick.
  property var steps: [
    function() {
      NetworkMock.wifi.connected = false
      NetworkMock.wifi.networks = { values: [secret, cafe, guest] }
    },
    function() {
      panel.testEnsureContent()
      panel.connectDirectly("Guest")
      check(connecting("Guest"), "a connect is in flight")
    },
    function() {
      if (!settled()) return false
      var other = rowClick("Cafe")
      check(other !== null && other.enabled, "other rows stay clickable during a connect")
      check(panel.testWifiAction.running, "the connect CLI is running")
      var cancel = cancelButton("Guest")
      check(cancel !== null && cancel.visible, "the connecting row shows a cancel button")
      check(cancelButton("Cafe") === null || !cancelButton("Cafe").visible, "only the connecting row shows a cancel button")
      panel.testKeys.closeRequested()
      check(panel.testCloseCalls === 0, "Esc during a connect does not close the panel")
      check(panel.cancelRequested, "Esc during a connect cancels it")
    },
    function() {
      if (!idle()) return false
      check(panel.failureSsid === "Guest" && panel.failureReason === cancelledText, "a cancelled connect ends as Cancelled on its row")
      panel.testKeys.closeRequested()
      check(panel.testCloseCalls === 1, "Esc with nothing to cancel closes the panel")
      panel.connectDirectly("Guest")
    },
    function() {
      if (!settled()) return false
      var cancel = cancelButton("Guest")
      check(cancel !== null && cancel.visible, "the cancel button returns for the next connect")
      if (cancel) cancel.clicked()
      check(panel.cancelRequested, "the cancel button cancels the connect")
    },
    function() {
      if (!idle()) return false
      check(panel.failureSsid === "Guest" && panel.failureReason === cancelledText, "the cancel button ends the connect as Cancelled")
      panel.connectDirectly("Guest")
    },
    function() {
      if (!settled()) return false
      var other = rowClick("Cafe")
      if (other) other.clicked(null)
      check(panel.queuedSsid === "Cafe" && panel.cancelRequested, "clicking another row cancels the connect and queues the switch")
    },
    function() {
      if (!connecting("Cafe")) return false
      check(panel.queuedSsid === "" && !panel.cancelRequested, "the queued connect starts once the first has stopped")
      check(panel.failureReason === "", "the switch leaves no failure on the row")
    },
    function() {
      if (!settled()) return false
      panel.testKeys.closeRequested()
    },
    function() {
      if (!idle()) return false
      panel.connectDirectly("Guest")
    },
    function() {
      if (!settled()) return false
      panel.selectedIndex = panel.wifiIndexForSsid("Cafe")
      panel.activateSelected()
      check(panel.queuedSsid === "Cafe" && panel.cancelRequested, "Enter on another row cancels the connect and queues the switch")
    },
    function() {
      if (!connecting("Cafe")) return false
      check(panel.queuedSsid === "", "Enter's queued connect starts once the first has stopped")
    },
    function() {
      if (!settled()) return false
      var cancel = cancelButton("Cafe")
      check(cancel !== null && cancel.visible, "saved network shows a cancel button while connecting")
      if (cancel) cancel.clicked()
    },
    function() {
      if (!idle()) return false
      check(panel.failureSsid === "Cafe" && panel.failureReason === cancelledText, "cancelling a saved network ends as Cancelled")
      var cafeRow = rowItem("Cafe")
      var forgetMouse = forgetClick("Cafe")
      check(cafeRow !== null && !cafeRow.canForget, "Forget is suppressed right after cancelling a saved network")
      check(forgetMouse !== null && !forgetMouse.enabled, "the Forget click target is disabled right after cancelling")
      if (forgetMouse) forgetMouse.clicked(null)
      check(idle(), "a quick second click in the cancel/forget slot does not forget the saved network")

      panel.openPasswordPrompt("Secret")
      check(panel.testKeys.blocked, "key catcher stays blocked while typing a passphrase")
      panel.connectWithPassphrase("Secret", "hunter22")
      check(connecting("Secret"), "password-prompt connect is in flight")
    },
    function() {
      if (!settled()) return false
      check(!panel.testKeys.blocked, "key catcher unblocks Esc once the passphrase is submitted")
      panel.testKeys.closeRequested()
      check(panel.testCloseCalls === 1, "Esc during a password connect does not close the panel")
      check(panel.cancelRequested, "Esc cancels a password-prompt connect")
      check(panel.passwordSsid === "", "Esc cancel closes the password prompt")
      secret.connectionFailed(ConnectionFailReason.WifiAuthTimeout)
    },
    function() {
      if (!idle()) return false
      check(panel.passwordSsid === "", "cancelled password connect does not reopen the password prompt")
      check(panel.failureSsid === "Secret" && panel.failureReason === cancelledText, "cancelled password connect shows Cancelled, not Wrong password")
      var secretRow = rowItem("Secret")
      check(secretRow !== null && secretRow.statusText === cancelledText, "cancelled password row displays Cancelled status")

      panel.openPasswordPrompt("Secret")
      panel.connectWithPassphrase("Secret", "hunter22")
    },
    function() {
      if (!settled()) return false
      var cancel = cancelButton("Secret")
      check(cancel !== null && cancel.visible, "password-prompt connect shows the cancel button")
      if (cancel) cancel.clicked()
      check(panel.cancelRequested && panel.passwordSsid === "", "cancel button cancels the password connect and closes the prompt")
      secret.connectionFailed(ConnectionFailReason.WifiAuthTimeout)
    },
    function() {
      if (!idle()) return false
      check(panel.passwordSsid === "", "cancel button does not reopen the password prompt")
      check(panel.failureSsid === "Secret" && panel.failureReason === cancelledText, "cancel button on password connect shows Cancelled")

      panel.openPasswordPrompt("Secret")
      panel.connectWithPassphrase("Secret", "hunter22")
    },
    function() {
      if (!settled()) return false
      var other = rowClick("Cafe")
      if (other) other.clicked(null)
      check(panel.queuedSsid === "Cafe" && panel.cancelRequested, "switching away from a password connect queues the new network")
      check(panel.passwordSsid === "", "switching away closes the old password prompt")
      // Simulate the first network briefly reporting connected during teardown.
      secret.connected = true
      panel.checkActionCompletion(secret)
      check(panel.queuedSsid === "Cafe" && panel.cancelRequested && connecting("Secret"), "a late connected report during cancel does not drop the queued switch")
      secret.connected = false
    },
    function() {
      if (!connecting("Cafe")) return false
      check(panel.queuedSsid === "" && !panel.cancelRequested, "the queued switch starts after the cancelled CLI exits")
      check(panel.passwordSsid === "", "old password prompt stays closed under the new network")
      check(panel.failureReason === "", "the switch leaves no failure on the row")
    },
    function() {
      if (!settled()) return false
      panel.testKeys.closeRequested()
    },
    function() {
      if (!idle()) return false
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  ]
  property int step: 0
  property int ticks: 0

  Timer {
    interval: 100
    running: true
    repeat: true
    onTriggered: {
      if (test.step >= test.steps.length) return
      if (++test.ticks > 80) {
        console.log("RESULT fail step " + test.step + " never settled")
        Qt.quit()
        return
      }
      if (test.steps[test.step]() !== false) {
        test.step++
        test.ticks = 0
      }
    }
  }
}
