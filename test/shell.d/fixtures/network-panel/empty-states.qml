import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// The Wi-Fi list area when it has no rows: radio off, a rescan under way, and
// nothing found, each with its one action; and the rescan once the radio is
// back on, which NetworkManager would otherwise lose.
ShellRoot {
  id: test
  property bool failed: false
  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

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

  // The message, then the action's label when it shows one.
  function texts() {
    var action = panel.testWifiStateAction
    return panel.testWifiState.children[0].text + (action.visible ? "|" + action.text : "")
  }

  // Each step runs after its own delay, so the 1.2 s radio-on rescan fits.
  property var steps: [
    { wait: 100, run: function() {
      NetworkMock.wifi.connected = false
      NetworkMock.wifi.networks = { values: [] }
      panel.open()
      panel.testEnsureContent()
    } },
    { wait: 200, run: function() {
      check(panel.opened, "the panel opens")
      check(panel.wifiStationAvailable && panel.wifiNetworks.length === 0, "the fixture has a Wi-Fi device and no networks")
      check(panel.scanRequested, "opening asks for a scan")
      check(texts() === "Looking for networks…", "a scan under way says it is looking, with no action: " + texts())
      check(!panel.testWifiStateAction.visible, "looking offers no action")
    } },
    { wait: 1900, run: function() {
      check(!panel.scanRequested, "the scan request settles")
      check(texts() === "No networks found|Scan again", "an idle empty list says so and offers a scan: " + texts())
      NetworkMock.wifi.scannerEnabled = false
      panel.testWifiStateAction.clicked()
      check(panel.scanRequested, "Scan again asks for a scan")
    } },
    { wait: 200, run: function() {
      check(texts() === "Looking for networks…", "the list says it is looking again")
      check(NetworkMock.wifi.scannerEnabled, "Scan again turns the scanner back on")
    } },
    { wait: 1900, run: function() {
      NetworkMock.wifiEnabled = false
    } },
    { wait: 100, run: function() {
      check(panel.wifiRadioOff, "the radio is off with nothing wired")
      check(texts() === "Wi-Fi is off|Turn on (W)", "radio off says so and offers to turn it on: " + texts())
      check(panel.testTitle.text === "Wi-Fi", "the hero names Wi-Fi when the radio is off: " + panel.testTitle.text)
      check(panel.testMeta.text === "OFF", "the hero says OFF when the radio is off: " + panel.testMeta.text)
      check(!panel.testRadioOnScan.running, "turning the radio off arms no rescan")
      panel.testWifiStateAction.clicked()
      NetworkMock.wifi.networks = { values: [net] }
    } },
    { wait: 100, run: function() {
      check(texts() === "Wi-Fi is off|Turn on (W)", "listed networks do not hide that the radio is off: " + texts())
      NetworkMock.wifi.networks = { values: [] }
      NetworkMock.wifi.scannerEnabled = false
      NetworkMock.wifiEnabled = true
    } },
    { wait: 100, run: function() {
      check(panel.testRadioOnScan.running, "turning the radio on arms a rescan")
      check(!panel.scanRequested, "the rescan waits for the device")
      check(texts() === "No networks found|Scan again", "the list is idle until the rescan fires: " + texts())
    } },
    { wait: 1300, run: function() {
      check(panel.scanRequested, "the rescan runs once the radio is back")
      check(texts() === "Looking for networks…", "the list says it is looking during that rescan: " + texts())
      check(panel.testTitle.text !== "Wi-Fi" || panel.testMeta.text !== "OFF", "the hero leaves the OFF state")
      panel.close()
      check(!panel.scanRequested, "closing drops a pending scan request")
      NetworkMock.wifiEnabled = false
      NetworkMock.wifiEnabled = true
    } },
    { wait: 1500, run: function() {
      check(!panel.scanRequested, "a radio that comes on while the panel is closed scans nothing")
      NetworkMock.wifiEnabled = false
      panel.testEnsureContent()
      check(panel.wifiRadioOff, "an Ethernet-free radio-off state still reads off")
      NetworkMock.wifi.networks = { values: [net] }
      NetworkMock.wifiEnabled = true
    } },
    { wait: 100, run: function() {
      check(!panel.testWifiState.visible, "the state line is gone once rows are listed")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    } }
  ]
  property int step: 0

  Component.onCompleted: advance()
  function advance() {
    if (step >= steps.length) return
    stepTimer.interval = steps[step].wait
    stepTimer.restart()
  }

  Timer {
    id: stepTimer
    onTriggered: {
      test.steps[test.step++].run()
      test.advance()
    }
  }
}
