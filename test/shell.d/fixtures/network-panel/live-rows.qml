import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Changes listed networks' state the way NetworkManager does on its own --
// autoconnect, a drop, a profile saved or deleted elsewhere -- without the
// list itself changing, and checks the rows keep up. The panel stays closed,
// so no row delegate exists to notice anything.
ShellRoot {
  id: test
  property bool failed: false
  property Item dnsCursor: null
  property int wifiIndexBeforeScan: -1
  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  function scrollViewport(item) {
    var viewport = item ? item.parent : null
    while (viewport && viewport.objectName !== "keyboard-panel-content-viewport")
      viewport = viewport.parent
    return viewport
  }

  function visibleInScrollViewport(item) {
    var viewport = scrollViewport(item)
    if (!viewport || !viewport.interactive) return false
    var y = item.mapToItem(viewport, 0, 0).y
    return y >= -1 && y + item.height <= viewport.height + 1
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

  property Net home: Net { name: "Home"; known: true; signalStrength: 0.9 }
  property Net cafe: Net { name: "Cafe"; signalStrength: 0.3 }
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

  function row(ssid) {
    for (var i = 0; i < panel.wifiNetworks.length; i++) {
      if (panel.wifiNetworks[i].ssid === ssid) return panel.wifiNetworks[i]
    }
    return null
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

  // Each step changes something, then the next one checks it after the
  // deferred rebuild has run.
  property var steps: [
    function() {
      NetworkMock.wifi.connected = false
      NetworkMock.wifi.networks = { values: [home, cafe, guest] }
    },
    function() {
      check(row("Home") && row("Home").known && !row("Home").connected, "rows start from the listed networks")
      home.connected = true
      NetworkMock.wifi.connected = true
    },
    function() {
      check(row("Home").connected, "a network that connects on its own is marked connected")
      panel.selectedIndex = panel.wifiIndexForSsid("Cafe")
      cafe.known = true
    },
    function() {
      check(row("Cafe").known, "a profile saved elsewhere marks the row known")
      check(panel.wifiNetworks[panel.selectedIndex].ssid === "Cafe", "the cursor follows its network through the re-sort")
      home.connected = false
      NetworkMock.wifi.connected = false
    },
    function() {
      check(!row("Home").connected, "a network that drops loses its connected mark")
      cafe.known = false
    },
    function() {
      check(!row("Cafe").known, "a profile deleted elsewhere marks the row unknown")
      home.connected = true
      NetworkMock.wifi.connected = true
    },
    function() {
      panel.openPasswordPrompt("Cafe")
      panel.connectDirectly("Home")
      check(panel.actionKind === "" && home.calls === 0, "connecting a network that is already connected settles without asking again")
      check(panel.passwordSsid === "Cafe", "settling it leaves another network's prompt open")
      panel.cancelPasswordPrompt()
      panel.connectDirectly("Guest")
      check(panel.actionKind === "connect" && panel.actionSsid === "Guest", "a connect is tracked while it is in flight")
      home.connected = false
      guest.connected = true
    },
    function() {
      check(panel.actionKind === "" && panel.failureReason === "", "a connect completes with no row delegate to notice it")
      panel.disconnect(panel.networkForSsid("Guest"))
      guest.connected = false
      guest.stateChanging = true
    },
    function() {
      check(panel.actionKind === "disconnect", "a disconnect waits while NetworkManager is still tearing down")
      guest.stateChanging = false
    },
    function() {
      check(panel.actionKind === "", "a disconnect completes once NetworkManager settles")
      panel.connectDirectly("Cafe")
      panel.failNetworkAction(cafe, ConnectionFailReason.WifiNetworkLost)
      check(panel.failureSsid === "Cafe" && panel.failureReason !== "", "a failed connect leaves its reason on the row")
      panel.openPasswordPrompt("Cafe")
      cafe.connected = true
      cafe.stateChanging = true
    },
    function() {
      check(panel.failureReason !== "", "the failure stays while that network is still settling")
      cafe.stateChanging = false
    },
    function() {
      check(panel.failureReason === "", "the failure clears once NetworkManager connects that network on its own")
      check(panel.passwordSsid === "", "the reprompt for that network closes with it")
      // The row's failureTimer clears the error two seconds into a reprompt.
      panel.openPasswordPrompt("Home")
      home.connected = true
    },
    function() {
      check(panel.passwordSsid === "", "a prompt closes once its network connects, with no error left behind it")
      // Start a panel connect on a known WPA3/SAE network before instantiating
      // the row delegates so onConnectionFailed(WifiNetworkLost) runs on the
      // real delegate handler (keeping Cafe at index 0 via higher signal).
      home.connected = false
      cafe.connected = false
      cafe.known = true
      cafe.signalStrength = 0.99
      cafe.security = WifiSecurityType.Sae
    },
    function() {
      panel.connectDirectly("Cafe")
      panel.testEnsureContent()
    },
    function() {
      cafe.connectionFailed(ConnectionFailReason.WifiNetworkLost)
      check(panel.passwordSsid === "Cafe", "panel-started WifiNetworkLost on SAE network opens passphrase prompt")
      check(panel.failureReason === Commons.I18n.t("network.networkLost"), "WifiNetworkLost keeps Network lost failure reason")
      var cafeDelegate = panel.testNetworkList.itemAtIndex(panel.wifiIndexForSsid("Cafe"))
      var cafeRow = findDescendant(cafeDelegate, function(item) { return item.isPasswordOpen !== undefined })
      var statusText = findDescendant(cafeRow, function(item) {
        return item.text === Commons.I18n.t("network.networkLost") && item.horizontalAlignment === Text.AlignHCenter
      })
      check(statusText !== null, "reopened passphrase prompt shows the actual Network lost reason")

      // Background auto-connect failure must not reopen the prompt once dismissed.
      panel.cancelPasswordPrompt()
      cafe.connectionFailed(ConnectionFailReason.WifiNetworkLost)
      check(panel.passwordSsid === "", "background WifiNetworkLost does not open passphrase prompt")

      // Restore Home to top for the existing band-pill and open-password-row checks.
      cafe.signalStrength = 0.3
      home.connected = true
    },
    function() {
      panel.bandAvailable = ["2.4", "5"]
      panel.bandSelected = "5"
      panel.bandAutoFocused = true
      panel.focusSection = "band"
      panel.cursorActive = true
      panel.openPasswordPrompt("Home")
    },
    function() {
      var pill = findDescendant(panel.testBandRow, function(item) { return item.band === "5" })
      check(pill !== null, "band pill delegate is instantiated")
      if (pill) {
        pill.hovered(true)
        check(!panel.bandAutoFocused && panel.bandIndex === pill.slot && pill.hasCursor, "hovering a band pill clears bandAutoFocused")
      }
      var homeDelegate = panel.testNetworkList.itemAtIndex(panel.wifiIndexForSsid("Home"))
      var homeRow = findDescendant(homeDelegate, function(item) { return item.isPasswordOpen !== undefined })
      var rowMouse = homeRow ? findDescendant(homeRow, function(item) { return item.acceptedButtons === Qt.LeftButton }) : null
      var cancelBtn = homeRow ? findDescendant(homeRow, function(item) { return item.iconText === "✕" }) : null
      check(homeRow !== null && rowMouse !== null && cancelBtn !== null, "open password row exposes header click area and cancel button")
      if (homeRow && rowMouse && cancelBtn) {
        check(rowMouse.cursorShape === Qt.ArrowCursor, "open password row header shows arrow cursor")
        rowMouse.clicked(null)
        check(panel.passwordSsid === "Home" && panel.actionKind === "" && home.calls === 0, "clicking an open password row header does not drop or reconnect")
        cancelBtn.clicked()
        check(panel.passwordSsid === "" && rowMouse.cursorShape === Qt.PointingHandCursor, "clicking Cancel closes the password prompt cleanly")
      }
      panel.testPopup.contentHeight = Style.space(120)
      panel.testPopup.open = true
      home.connected = false
      cafe.connected = false
      cafe.known = false
      guest.known = false
    },
    function() {
      panel.selectedIndex = panel.wifiIndexForSsid("Cafe")
      panel.focusSection = "wifi"
      panel.cursorActive = true
    },
    function() {
      panel.focusSection = "dns"
    },
    function() {
      test.wifiIndexBeforeScan = panel.selectedIndex
      test.dnsCursor = panel.testPopup.scrollCursorItem
      check(test.dnsCursor && test.dnsCursor.hasCursor && test.visibleInScrollViewport(test.dnsCursor),
        "the selected DNS control is visible in the constrained viewport before the scan")
      cafe.known = true
    },
    function() {
      check(panel.selectedIndex !== test.wifiIndexBeforeScan && panel.wifiNetworks[panel.selectedIndex].ssid === "Cafe",
        "the scan moved the existing Wi-Fi selection to a new row")
      check(panel.focusSection === "dns" && test.dnsCursor && test.dnsCursor.hasCursor
        && panel.testPopup.scrollCursorItem === test.dnsCursor && test.visibleInScrollViewport(test.dnsCursor),
        "the scan keeps the selected DNS control visible")
      panel.testKeys.moveRequested(0, 1)
    },
    function() {
      var cursor = panel.testPopup.scrollCursorItem
      check(panel.focusSection === "wifi" && cursor && cursor.hasCursor && test.visibleInScrollViewport(cursor),
        "moving into the Wi-Fi list reveals its selected control")
      test.wifiIndexBeforeScan = panel.selectedIndex
      cafe.known = false
    },
    function() {
      var list = panel.testNetworkList
      check(panel.selectedIndex !== test.wifiIndexBeforeScan && panel.wifiNetworks[panel.selectedIndex].ssid === "Cafe",
        "a scan moves the active Wi-Fi selection to a new row")
      var row = list.itemAtIndex(panel.selectedIndex)
      check(row && test.visibleInScrollViewport(row),
        "the active Wi-Fi row stays in view after the move")
      test.wifiIndexBeforeScan = panel.selectedIndex
      guest.signalStrength = 0.45
    },
    function() {
      var list = panel.testNetworkList
      var row = list.itemAtIndex(panel.selectedIndex)
      check(panel.selectedIndex === test.wifiIndexBeforeScan && row
        && test.visibleInScrollViewport(row), "a scan with unchanged ordering keeps the active Wi-Fi row in view")
      var viewport = test.scrollViewport(list)
      viewport.flick(0, 1000)
      viewport.cancelFlick()
      viewport.contentY = 0
      NetworkMock.wifi.networks = { values: [home, cafe] }
    },
    function() {
      var list = panel.testNetworkList
      check(list.count === 2 && test.scrollViewport(list).contentY === 0,
        "a scan that removes a row respects a manual scroll away from the cursor")
      NetworkMock.wifi.networks = { values: [home, cafe, guest] }
    },
    function() {
      var list = panel.testNetworkList
      check(list.count === 3 && test.scrollViewport(list).contentY === 0,
        "a scan that adds a row respects the manual scroll")
      panel.cursorActive = false
      test.wifiIndexBeforeScan = panel.selectedIndex
      test.scrollViewport(list).contentY = 0
      cafe.known = true
    },
    function() {
      check(panel.selectedIndex !== test.wifiIndexBeforeScan && panel.wifiNetworks[panel.selectedIndex].ssid === "Cafe",
        "a scan can move the Wi-Fi selection while the cursor is inactive")
      check(test.scrollViewport(panel.testNetworkList).contentY === 0,
        "a scan leaves the viewport at the top while the cursor is inactive")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  ]
  property int step: 0

  Timer {
    interval: 100
    running: true
    repeat: true
    onTriggered: if (!panel.testRowsUpdate.running) test.steps[test.step++]()
  }
}
