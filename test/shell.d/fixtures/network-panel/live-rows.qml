import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Changes listed networks' state the way NetworkManager does on its own --
// autoconnect, a drop, a profile saved or deleted elsewhere -- without the
// list itself changing. The first checks run before any row delegate exists.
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

  property Net home: Net { name: "Home"; known: true; signalStrength: 0.9 }
  property Net cafe: Net { name: "Cafe"; signalStrength: 0.3 }
  property Net guest: Net { name: "Guest"; security: WifiSecurityType.Open; signalStrength: 0.4 }
  property var nearby: []
  property Item previousCafeDelegate: null

  readonly property string output: Quickshell.env("NETWORK_TEST_OUTPUT") || ""
  PanelWindow {
    visible: test.output !== ""
    screen: Quickshell.screens.find(s => s.name === test.output) ?? null
    anchors { top: true; left: true; right: true }
    implicitHeight: 24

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

  function viewport() { return panel.testContent.parent.parent.parent }

  function itemVisible(item) {
    if (!item || !item.visible) return false
    const top = item.mapToItem(viewport(), 0, 0).y
    return top >= 0 && top + item.height <= viewport().height
  }

  function cafeDelegate() {
    return panel.testNetworkList.itemAtIndex(panel.wifiIndexForSsid("Cafe"))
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
  // deferred rebuild has run. A step that returns true runs again: the panel
  // scrolls after the rebuild, which a slow machine may not have reached yet.
  property int tries: 0
  function waitFor(done) { return !done && tries < 20 }

  function checkCursor(section) {
    const cursor = findDescendant(panel.testContent, item => item.visible && item.hasCursor === true)
    check(panel.focusSection === section && itemVisible(cursor), section + " cursor is in view")
  }

  property var steps: output ? shortScreen : liveRows
  property var shortScreen: [
    function() {
      for (let i = 0; i < 20; i++)
        nearby.push(netFixture.createObject(test, {name: "Net" + i}))
      // Keep the connection details visible and supply the signal without polling nmcli.
      nearby[0].connected = true
      NetworkMock.wifi.networks = { values: nearby }
      panel.open()
    },
    function() {
      if (waitFor(panel.wifiNetworks.length === 20 && panel.testPopup.visible)) return true
      check(panel.testPopup.screen.name === output, "panel opens on the scaled output")
      check(Style.font.baseSize === Number(Quickshell.env("NETWORK_TEST_SIZE")), "panel uses the requested text size")
      const view = viewport()
      check(view.mapToItem(null, 0, view.height).y <= panel.testPopup.screenH, "viewport fits on screen")
      panel.focusSection = "wifi"
      panel.cursorActive = true
      panel.selectedIndex = 0
      for (let i = 1; i < 20; i++) panel.testKeys.moveRequested(0, 1)
    },
    function() {
      check(panel.selectedIndex === 19, "Down reaches the last network")
      checkCursor("wifi")
      for (let i = 1; i < 20; i++) panel.testKeys.moveRequested(0, -1)
    },
    function() {
      check(panel.selectedIndex === 0, "Up reaches the first network")
      checkCursor("wifi")
      panel.testKeys.moveRequested(0, -1)
    },
    function() {
      checkCursor("dns")
      panel.testKeys.moveRequested(0, -1)
    },
    function() {
      checkCursor("header")
      for (let i = 0; i < 21; i++) panel.testKeys.moveRequested(0, 1)
    },
    function() {
      checkCursor("wifi")
      check(viewport().contentY > 0, "panel was scrolled before closing")
      panel.close()
    },
    function() {
      check(!panel.opened, "panel closed")
      panel.open()
    },
    function() {
      check(panel.opened && viewport().contentY === 0 && itemVisible(panel.testTitle), "panel reopens at the top")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  ]

  property var liveRows: [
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
      // The failure above would show in place of the password field.
      panel.failureSsid = ""
      panel.open()
      panel.testPopup.gap = Math.max(0, panel.testPopup.screenH - 220)
      for (let i = 0; i < 10; i++)
        nearby.push(netFixture.createObject(test, {name: "Nearby " + i}))
      cafe.known = true
      cafe.connected = false
      NetworkMock.wifi.networks = { values: [cafe].concat(nearby) }
    },
    function() {
      panel.focusSection = "wifi"
      panel.cursorActive = true
      panel.selectedIndex = panel.wifiIndexForSsid("Cafe")
      panel.testKeys.moveRequested(1, 0)
    },
    function() {
      if (waitFor(itemVisible(cafeDelegate()))) return true
      check(!panel.testNetworkList.interactive && panel.testNetworkList.height > panel.testPopup.contentHeight, "short display scrolls the panel rather than the Wi-Fi list")
      check(itemVisible(cafeDelegate()), "keyboard navigation brings the selected Wi-Fi row into view")
      cafe.known = false
    },
    function() {
      if (waitFor(panel.wifiIndexForSsid("Cafe") === nearby.length && itemVisible(cafeDelegate()))) return true
      check(panel.wifiIndexForSsid("Cafe") === nearby.length, "scan moves the selected network to the end")
      check(itemVisible(cafeDelegate()), "selected Wi-Fi row stays in view when a scan moves it")
      panel.testPopup.scrollToTop()
      nearby[1].known = true
    },
    function() { return waitFor(row("Nearby 1").known) },
    function() {
      check(row("Nearby 1").known && viewport().contentY === 0, "a scan respects a manual scroll away from the selection")
      panel.openPasswordPrompt("Cafe")
    },
    function() {
      const field = findDescendant(cafeDelegate(), item => item.password === true)
      if (waitFor(itemVisible(field))) return true
      check(itemVisible(field), "opening the password prompt brings the field into view before a scan")
      previousCafeDelegate = cafeDelegate()
      nearby[0].known = true
    },
    function() { return waitFor(row("Nearby 0").known) },
    function() {
      const field = findDescendant(cafeDelegate(), item => item.password === true)
      if (waitFor(itemVisible(field))) return true
      check(cafeDelegate() === previousCafeDelegate, "a scan keeps the open prompt's row")
      check(itemVisible(field), "the password field stays in view after a scan")
      panel.testPopup.scrollToTop()
      nearby[2].known = true
      NetworkMock.wifi.networks = { values: [cafe].concat(nearby, guest) }
    },
    function() { return waitFor(row("Guest") && row("Nearby 2").known) },
    function() {
      check(row("Guest") && row("Nearby 2").known && viewport().contentY === 0, "a scan adding a network respects a manual scroll away from the prompt")
      panel.cancelPasswordPrompt()
      panel.close()
      NetworkMock.wifi.networks = { values: [home, cafe, guest] }
    },
    function() {
      panel.bandAvailable = ["2.4", "5"]
      panel.bandSelected = "5"
      panel.bandAutoFocused = true
      panel.focusSection = "band"
      panel.cursorActive = true
      panel.testEnsureContent()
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
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  ]
  property int step: 0

  Component { id: netFixture; Net {} }

  Timer {
    interval: test.output ? 350 : 100
    running: true
    onTriggered: {
      if (panel.testRowsUpdate.running) {
        // The list hasn't caught up with the last step yet.
      } else if (test.steps[test.step]()) {
        test.tries++
      } else {
        test.tries = 0
        test.step++
      }
      // Started again by hand so a late step still leaves the next one its time.
      if (test.step < test.steps.length) start()
    }
  }
}
