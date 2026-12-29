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
  property Net office: Net { name: "Office"; known: true; signalStrength: 0.99 }
  property Net beacon: Net { name: "Beacon"; signalStrength: 0.98 }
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
  function fieldY(field) {
    return field ? field.mapToItem(panel.testContent, 0, 0).y : -1
  }
  function fieldState(field) {
    return "text=" + JSON.stringify(field.text) + " cursor=" + field.cursorPosition + " focus=" + field.activeFocus
  }

  property var cafeDelegate: null
  property var cafeField: null
  property real promptY: -1
  property int rebuilds: 0
  property real scrolled: 0
  Connections { target: panel; function onWifiNetworksChanged() { test.rebuilds++ } }

  property var steps: [
    function() {
      NetworkMock.wifi.connected = false
      scan([home, cafe, guest])
      panel.open()
      // The order settles when the test says so, not after 4 seconds, and
      // open()'s scanRestart timer must not inject a scanDone rebuild mid-test.
      panel.testOrderSettle.stop()
      panel.testScanRestart.stop()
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
      check(rebuilds === 0, "a settled list ignores a signal change too small to show: rebuilds=" + rebuilds)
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
      promptY = fieldY(cafeField)
      check(promptY > 0, "the prompt has a screen Y inside the panel: " + promptY)
      // Shown, since TextField logs a binding loop as its masked dots space out.
      cafeField.revealed = true
      cafeField.insert(0, "secret")
      cafeField.cursorPosition = 3
      check(panel.passwordText === "secret" && cafeField.activeFocus, "typing reaches the panel: " + fieldState(cafeField))
      panel.hoverWifiRow(panel.wifiIndexForSsid("Guest"), false)
      check(panel.selectedIndex === panel.wifiIndexForSsid("Cafe"), "hovering another network keeps the cursor on the prompt")
      panel.hoverWifiRow(panel.wifiIndexForSsid("Home"), true)
      check(panel.selectedIndex === panel.wifiIndexForSsid("Cafe") && !panel.wifiActionFocused, "hovering Forget keeps the cursor on the prompt")
      home.signalStrength = 0.25
      cafe.signalStrength = 0.85
      scan([home, guest, cafe, passing, office, beacon])
    },
    function() {
      check(fieldY(cafeField) === promptY, "new higher-signal networks leave the open prompt at the same Y: " + promptY + " -> " + fieldY(cafeField))
      check(panel.wifiIndexForSsid("Office") > panel.wifiIndexForSsid("Cafe") && panel.wifiIndexForSsid("Beacon") > panel.wifiIndexForSsid("Cafe"), "newly discovered networks land below the active prompt row: " + order())
      check(delegateFor("Home").modelData.signal === 25 && cafeDelegate.modelData.signal === 85, "signal bars keep updating live while the prompt is open")
      check(delegateFor("Beacon").sectionTitle === "", "a deferred known row below the prompt does not duplicate the Other Networks header")
      check(delegateFor("Cafe") === cafeDelegate && fieldFor("Cafe") === cafeField, "new networks do not rebuild the prompt")
      check(cafeField.text === "secret" && cafeField.cursorPosition === 3 && cafeField.activeFocus, "the passphrase, its cursor and focus survive new networks arriving: " + fieldState(cafeField))
      scan([cafe, home])
    },
    function() {
      check(order() === "Home Guest Cafe", "rows above the prompt stay until it closes while rows below leave: " + order())
      check(fieldY(cafeField) === promptY, "dropping a row above the open prompt leaves the editor at the same Y: " + promptY + " -> " + fieldY(cafeField))
      check(delegateFor("Cafe") === cafeDelegate && fieldFor("Cafe") === cafeField, "networks leaving do not rebuild the prompt")
      check(cafeField.text === "secret" && cafeField.cursorPosition === 3 && cafeField.activeFocus, "the passphrase, its cursor and focus survive networks leaving: " + fieldState(cafeField))
      guest.signalStrength = 0.95
      scan([home, guest, passing])
    },
    function() {
      check(delegateFor("Guest").modelData.signal === 95, "rows above the prompt keep live signal updates when returning")
      check(fieldY(cafeField) === promptY, "missing its own scan leaves the open prompt at the same Y: " + promptY + " -> " + fieldY(cafeField))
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
      ready = function() { return fieldFor("Cafe") && fieldFor("Cafe").activeFocus }
    },
    function() {
      check(fieldFor("Cafe").text === "", "a prompt reopened on a kept row starts empty")
      promptY = fieldY(fieldFor("Cafe"))
      scan([guest, passing, office])
    },
    function() {
      check(panel.wifiIndexForSsid("Home") === 0 && panel.wifiIndexForSsid("Cafe") === 1, "deferred rows above and at the prompt stay pinned while typing: " + order())
      check(fieldY(fieldFor("Cafe")) === promptY, "dropping the known section above the prompt leaves the editor at the same Y: " + promptY + " -> " + fieldY(fieldFor("Cafe")))
      check(panel.wifiIndexForSsid("Office") > 1, "a new known network stays below the open prompt: " + order())
      panel.cancelPasswordPrompt()
    },
    function() {
      check(panel.wifiIndexForSsid("Home") < 0 && panel.wifiIndexForSsid("Cafe") < 0, "cancelling the prompt drops rows kept only for it: " + order())
      check(panel.wifiIndexForSsid("Office") === 0, "cancelling the prompt reconciles deferred known networks into Known Networks: " + order())
      home.signalStrength = 0.9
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
