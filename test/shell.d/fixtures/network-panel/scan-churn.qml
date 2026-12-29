import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Scans keep changing signals and adding and dropping networks while the list
// is on screen. Its rows must be updated, never rebuilt, so a passphrase
// prompt keeps its field, focus and cursor position.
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
  }

  property Net home: Net { name: "Home"; known: true; signalStrength: 0.9 }
  property Net cafe: Net { name: "Cafe"; signalStrength: 0.6 }
  property Net guest: Net { name: "Guest"; signalStrength: 0.4 }
  property Net passing: Net { name: "Passing"; signalStrength: 0.95 }
  property var filler: []
  Component { id: netComponent; Net {} }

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

  function scan(networks) {
    NetworkMock.wifi.networks = { values: networks }
  }
  function order() {
    return panel.wifiNetworks.map(function(row) { return row.ssid }).join(" ")
  }
  function delegateFor(ssid) {
    return panel.testNetworkList.itemAtIndex(panel.wifiIndexForSsid(ssid))
  }
  function find(item, match) {
    if (!item) return null
    if (match(item)) return item
    var kids = item.children || []
    for (var i = 0; i < kids.length; i++) {
      var hit = find(kids[i], match)
      if (hit) return hit
    }
    return null
  }
  function fieldFor(ssid) {
    return find(delegateFor(ssid), function(item) { return item.password === true && item.cursorPosition !== undefined })
  }

  property var cafeDelegate: null
  property var cafeField: null
  property int rebuilds: 0
  property real scrolled: 0
  Connections { target: panel; function onWifiNetworksChanged() { test.rebuilds++ } }

  property var steps: [
    function() {
      NetworkMock.wifi.connected = false
      scan([home, cafe, guest])
      panel.open()
      // The order settles when the test says so, not after 4 seconds.
      panel.testOrderSettle.stop()
    },
    function() {
      check(order() === "Home Cafe Guest", "the list opens sorted by signal: " + order())
      cafeDelegate = delegateFor("Cafe")
      check(cafeDelegate !== null, "rows are instantiated")
      guest.signalStrength = 0.8
    },
    function() {
      check(order() === "Home Guest Cafe", "a signal change alone sorts the list while it is opening: " + order())
      // Known networks lead the list.
      scan([home, cafe, guest])
      cafe.known = true
    },
    function() {
      check(order() === "Home Cafe Guest" && delegateFor("Cafe") === cafeDelegate, "saving a network keeps its row: " + order())
      check(cafeDelegate.sectionTitle === "" && delegateFor("Guest").sectionTitle !== "", "section headers follow the rows they lead")
      cafe.known = false
    },
    function() {
      check(order() === "Home Guest Cafe", "the opening scan still sorts by signal: " + order())
      check(delegateFor("Cafe") === cafeDelegate, "a row that moves is not rebuilt")
      panel.wifiOrderSettled = true
      cafe.signalStrength = 0.85
      rebuilds = 0
      scan([home, cafe])
      scan([home, cafe, guest])
      scan([home, cafe, guest, passing])
    },
    function() {
      check(rebuilds === 1, "a burst of scan results updates the list once, not " + rebuilds + " times")
      check(order() === "Home Guest Cafe Passing", "a settled list keeps its order and adds new networks after it: " + order())
      check(delegateFor("Cafe") === cafeDelegate, "a signal change does not rebuild the row")
      check(cafeDelegate.modelData.signal === 85, "a kept row shows its new signal")
      rebuilds = 0
      cafe.signalStrength = 0.84
    },
    function() {
      check(rebuilds === 0, "a settled list ignores a signal change too small to show")
      cafe.signalStrength = 0.2
    },
    function() {
      check(cafeDelegate.modelData.signal === 20, "a signal change alone reaches a settled row")
      check(order() === "Home Guest Cafe Passing" && delegateFor("Cafe") === cafeDelegate, "without moving or rebuilding it: " + order())
      panel.hoverWifiRow(panel.wifiIndexForSsid("Cafe"), false)
      panel.activateSelected()
      ready = function() { return fieldFor("Cafe") && fieldFor("Cafe").activeFocus }
    },
    function() {
      cafeField = fieldFor("Cafe")
      check(cafeField !== null, "the prompt has a passphrase field")
      // Shown, since TextField logs a binding loop as its masked dots space out.
      cafeField.revealed = true
      cafeField.insert(0, "secret")
      cafeField.cursorPosition = 3
      check(panel.passwordText === "secret" && cafeField.activeFocus, "typing reaches the panel")
      panel.hoverWifiRow(panel.wifiIndexForSsid("Guest"), false)
      check(panel.selectedIndex === panel.wifiIndexForSsid("Cafe"), "hovering another network keeps the cursor on the prompt")
      panel.hoverWifiRow(panel.wifiIndexForSsid("Home"), true)
      check(panel.selectedIndex === panel.wifiIndexForSsid("Cafe") && !panel.wifiActionFocused, "hovering Forget keeps the cursor on the prompt")
      scan([cafe, home])
    },
    function() {
      check(order() === "Home Cafe", "networks out of range leave the list: " + order())
      check(delegateFor("Cafe") === cafeDelegate && fieldFor("Cafe") === cafeField, "networks leaving do not rebuild the prompt")
      check(cafeField.text === "secret" && cafeField.cursorPosition === 3 && cafeField.activeFocus, "the passphrase, its cursor and focus survive networks leaving")
      scan([home, guest, passing])
    },
    function() {
      check(delegateFor("Cafe") === cafeDelegate, "a network missing from a scan keeps its row while its prompt is open")
      check(cafeField.text === "secret" && cafeField.cursorPosition === 3, "the passphrase survives its own network missing a scan")
      panel.connectWithPassphrase("Cafe", panel.passwordText)
      check(panel.actionKind === "connect" && panel.actionSsid === "Cafe", "a passphrase can still be submitted for it")
      cafe.connected = true
      scan([home, guest, passing, cafe])
    },
    function() {
      check(panel.actionKind === "" && panel.passwordSsid === "", "the connect settles once the network is back")
      cafe.connected = false
    },
    function() {
      panel.openPasswordPrompt("Cafe")
    },
    function() {
      check(fieldFor("Cafe").text === "", "a prompt reopened on a kept row starts empty")
      scan([home, guest, passing])
    },
    function() {
      check(panel.wifiIndexForSsid("Cafe") >= 0, "the prompt keeps the row again")
      panel.cancelPasswordPrompt()
    },
    function() {
      check(panel.wifiIndexForSsid("Cafe") < 0, "cancelling the prompt drops a row kept only for it")
      for (var i = 0; i < 40; i++) filler.push(netComponent.createObject(test, { name: "Net" + i, signalStrength: 0.3 - i / 1000 }))
      scan([home, guest, passing].concat(filler))
    },
    function() {
      panel.focusSection = "wifi"
      panel.selectedIndex = panel.wifiIndexForSsid("Net20")
    },
    function() {
      scrolled = panel.testNetworkList.contentY
      check(scrolled > 0, "the cursor scrolls the list")
      cafe.known = true
      scan([home, guest, passing, cafe].concat(filler))
    },
    function() {
      check(panel.wifiNetworks[panel.selectedIndex].ssid === "Net20", "the cursor stays on its network")
      var y = delegateFor("Net20") ? delegateFor("Net20").mapToItem(panel.testNetworkList, 0, 0).y : -1
      check(y >= 0 && y < panel.testNetworkList.height, "the cursor's row stays in view: " + y)
      // Wheel away from the cursor; a scan must not pull the view back to it.
      panel.testNetworkList.contentY = 0
      cafe.known = false
      scan([home, guest, passing].concat(filler))
    },
    function() {
      check(panel.testNetworkList.contentY === 0, "a scan leaves the scroll position alone: " + panel.testNetworkList.contentY)
      panel.openPasswordPrompt("Net30")
      ready = function() { return fieldFor("Net30") && fieldFor("Net30").activeFocus }
    },
    function() {
      scan([])
    },
    function() {
      check(panel.wifiIndexForSsid("Net30") >= 0, "an empty scan keeps the prompt while Wi-Fi is on")
      panel.connectWithPassphrase("Net30", "test-only")
      ready = function() { return panel.actionKind === "" }
    },
    function() {
      check(panel.failureReason === Commons.I18n.t("network.passphraseRequired"), "a missing network's prompt still reports a passphrase failure")
      NetworkMock.wifiEnabled = false
    },
    function() {
      check(panel.wifiNetworks.length === 0, "turning Wi-Fi off drops the row kept for a prompt")
      check(!panel.testKeys.blocked, "turning Wi-Fi off releases the keyboard")
      NetworkMock.wifiEnabled = true
      guest.connected = true
      scan([guest])
    },
    function() {
      panel.disconnect(guest)
      guest.connected = false
      Qt.callLater(Qt.callLater, function() { guest.stateChanging = true })
    },
    function() {
      check(panel.actionKind === "", "a disconnect settles even if the network starts reconnecting right away")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  ]
  property int step: 0
  // What the next step waits for. One that never comes runs into the test's
  // timeout.
  property var ready: null

  Timer {
    interval: 150
    running: true
    repeat: true
    onTriggered: {
      if (panel.testRowsUpdate.running || (test.ready && !test.ready())) return
      test.ready = null
      test.steps[test.step++]()
    }
  }
}
