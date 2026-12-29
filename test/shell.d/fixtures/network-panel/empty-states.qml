import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// The Wi-Fi list area when it has no rows: radio off, a rescan under way, and
// nothing found, each with its one action (reachable by keyboard too); and the
// rescan once the radio is back on, which NetworkManager would otherwise lose.
ShellRoot {
  id: test
  property bool failed: false
  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  readonly property string lookingText: Commons.I18n.t("network.lookingForNetworks")
  readonly property string emptyText: Commons.I18n.t("network.noNetworksFound") + "|" + Commons.I18n.t("network.scanAgain")
  readonly property string offText: Commons.I18n.t("network.wifiIsOff") + "|" + Commons.I18n.t("network.turnOn").arg("W")
  readonly property string offMetaText: Commons.I18n.t("network.off")

  property QtObject net: QtObject {
    property string name: "Home"
    property bool connected: false
    property bool known: true
    property bool stateChanging: false
    property real signalStrength: 0.9
    property int security: WifiSecurityType.Wpa2Psk
    signal connectionFailed(int reason)
  }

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

  // The message, then the action's label when it shows one.
  function texts() {
    var action = panel.testWifiStateAction
    return panel.testWifiState.children[0].text + (action.visible ? "|" + action.text : "")
  }

  // Condition-based waiting with a generous timeout instead of tight fixed sleeps.
  property var waitPredicate: null
  property var waitNext: null
  property string waitDesc: ""
  property real waitDeadline: 0

  function waitUntil(predicate, desc, next, timeoutMs) {
    if (predicate()) {
      Qt.callLater(next)
      return
    }
    waitPredicate = predicate
    waitDesc = desc
    waitNext = next
    waitDeadline = Date.now() + (timeoutMs || 5000)
    pollTimer.restart()
  }

  Timer {
    id: pollTimer
    interval: 25
    repeat: true
    onTriggered: {
      if (!test.waitPredicate) {
        stop()
        return
      }
      if (test.waitPredicate()) {
        var next = test.waitNext
        test.waitPredicate = null
        test.waitNext = null
        stop()
        Qt.callLater(next)
      } else if (Date.now() >= test.waitDeadline) {
        test.check(false, "timed out waiting for: " + test.waitDesc)
        test.waitPredicate = null
        test.waitNext = null
        stop()
        Qt.quit()
      }
    }
  }

  Component.onCompleted: Qt.callLater(stepOpen)

  function stepOpen() {
    NetworkMock.wifi.connected = false
    NetworkMock.wifi.networks = { values: [] }
    panel.open()
    panel.testEnsureContent()
    waitUntil(
      function() { return panel.opened && panel.testScanDone.running },
      "panel opens and starts the scan fallback timer",
      stepVerifySearching
    )
  }

  function stepVerifySearching() {
    check(panel.wifiStationAvailable && panel.wifiNetworks.length === 0, "the fixture has a Wi-Fi device and no networks")
    check(panel.scanRequested, "opening asks for a scan")
    check(panel.testScanDone.interval >= 8000, "scan window outlasts a real NetworkManager rescan: " + panel.testScanDone.interval)
    check(texts() === lookingText, "a scan under way says it is looking, with no action: " + texts())
    check(!panel.testWifiStateAction.visible, "looking offers no action")

    // Networks arriving mid-scan clear the searching state immediately without
    // waiting for the full fallback timeout.
    NetworkMock.wifi.networks = { values: [net] }
    waitUntil(
      function() { return panel.wifiNetworks.length === 1 && !panel.scanRequested && !panel.testScanDone.running },
      "arriving networks clear scanRequested and stop scanDone",
      stepSettleEmpty
    )
  }

  function stepSettleEmpty() {
    check(!panel.testWifiState.visible, "the state line hides while rows are listed")
    NetworkMock.wifi.networks = { values: [] }
    panel.refresh(true)
    waitUntil(
      function() { return panel.scanRequested && panel.testScanDone.running },
      "rescan with empty list starts scanDone",
      stepVerifyEmptyAndKeyboard
    )
  }

  function stepVerifyEmptyAndKeyboard() {
    // Advance the fallback timer deterministically to verify the settled empty state.
    panel.testScanDone.stop()
    panel.testScanDone.triggered()
    check(!panel.scanRequested, "the scan request settles")
    check(texts() === emptyText, "an idle empty list says so and offers a scan: " + texts())

    // Keyboard navigation reaches Scan again from DNS, returns with up, and activates it.
    panel.cursorActive = true
    panel.focusSection = "dns"
    panel.testKeys.moveRequested(0, 1)
    check(panel.focusSection === "wifiState", "down from DNS focuses the empty-state action")
    check(panel.testWifiStateAction.hasCursor, "Scan again shows the keyboard cursor")
    panel.testKeys.moveRequested(0, -1)
    check(panel.focusSection === "dns", "up from the empty-state action returns to DNS")
    panel.testKeys.moveRequested(0, 1)
    check(panel.focusSection === "wifiState", "down returns to Scan again")

    NetworkMock.wifi.scannerEnabled = false
    panel.testKeys.activateRequested(Qt.NoModifier)
    check(panel.scanRequested, "activating Scan again by keyboard asks for a scan")
    check(texts() === lookingText, "the list says it is looking again: " + texts())
    check(panel.focusSection === "dns", "cursor leaves the hidden action when searching starts")

    waitUntil(
      function() { return NetworkMock.wifi.scannerEnabled && panel.testScanDone.running },
      "Scan again turns the scanner back on",
      stepVerifyRadioOff
    )
  }

  function stepVerifyRadioOff() {
    NetworkMock.wifiEnabled = false
    waitUntil(
      function() { return panel.wifiRadioOff && !panel.scanRequested && !panel.testScanDone.running },
      "radio off updates state and cancels any pending scan",
      stepCheckRadioOffAndActivate
    )
  }

  function stepCheckRadioOffAndActivate() {
    check(texts() === offText, "radio off says so and offers to turn it on: " + texts())
    check(panel.testTitle.text === "Wi-Fi", "the hero names Wi-Fi when the radio is off: " + panel.testTitle.text)
    check(panel.testMeta.text === offMetaText, "the hero says OFF when the radio is off: " + panel.testMeta.text)
    check(!panel.testRadioOnScan.running, "turning the radio off arms no rescan")

    // Keyboard navigation also reaches and activates Turn on (W).
    panel.cursorActive = true
    panel.focusSection = "dns"
    panel.testKeys.moveRequested(0, 1)
    check(panel.focusSection === "wifiState" && panel.testWifiStateAction.hasCursor, "down from DNS focuses Turn on")
    panel.testKeys.activateRequested(Qt.NoModifier)

    // Listed stale networks must not hide that the radio is off.
    NetworkMock.wifi.networks = { values: [net] }
    waitUntil(
      function() { return panel.wifiNetworks.length === 1 },
      "stale network appears while radio is off",
      stepTurnRadioBackOn
    )
  }

  function stepTurnRadioBackOn() {
    check(texts() === offText, "listed networks do not hide that the radio is off: " + texts())
    NetworkMock.wifi.networks = { values: [] }
    NetworkMock.wifi.scannerEnabled = false
    NetworkMock.wifiEnabled = true
    waitUntil(
      function() { return panel.wifiNetworks.length === 0 && panel.testRadioOnScan.running },
      "turning the radio on arms a rescan",
      stepVerifySearchingDuringRadioOnDelay
    )
  }

  function stepVerifySearchingDuringRadioOnDelay() {
    check(!panel.scanRequested, "the rescan waits for the device")
    check(texts() === lookingText, "the list already says it is looking while waiting to rescan: " + texts())
    check(!panel.testWifiStateAction.visible, "no premature Scan again during the radio-on delay")

    waitUntil(
      function() { return panel.scanRequested && !panel.testRadioOnScan.running },
      "radio-on rescan fires once the device is ready",
      stepVerifyRescanAndClose
    )
  }

  function stepVerifyRescanAndClose() {
    check(texts() === lookingText, "the list says it is looking during that rescan: " + texts())
    check(panel.testTitle.text !== "Wi-Fi" || panel.testMeta.text !== offMetaText, "the hero leaves the OFF state")

    panel.close()
    check(!panel.scanRequested && !panel.testScanDone.running && !panel.testRadioOnScan.running, "closing drops a pending scan request")

    NetworkMock.wifiEnabled = false
    NetworkMock.wifiEnabled = true
    check(!panel.testRadioOnScan.running && !panel.scanRequested, "a radio that comes on while the panel is closed scans nothing")

    NetworkMock.wifiEnabled = false
    panel.testEnsureContent()
    check(panel.wifiRadioOff, "an Ethernet-free radio-off state still reads off")

    NetworkMock.wifi.networks = { values: [net] }
    NetworkMock.wifiEnabled = true
    waitUntil(
      function() { return panel.wifiNetworks.length === 1 && !panel.testWifiState.visible },
      "the state line is gone once rows are listed",
      stepFinish
    )
  }

  function stepFinish() {
    if (!test.failed) console.log("RESULT pass")
    Qt.quit()
  }
}
