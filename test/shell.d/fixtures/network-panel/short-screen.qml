import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Opens the panel with a long list on the output NETWORK_TEST_OUTPUT names, too
// short for all of it, and moves the cursor through its sections. Whatever it
// is on has to be in view.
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
  Component { id: netComponent; Net {} }

  PanelWindow {
    id: window
    screen: Quickshell.screens.find(function(screen) { return screen.name === Quickshell.env("NETWORK_TEST_OUTPUT") }) ?? null
    anchors { top: true; left: true; right: true }
    implicitHeight: 26

    Network.Panel {
      id: panel
      x: 300
      width: 26
      height: 26
      bar: QtObject {
        property color foreground: Commons.Color.foreground
        property color barForeground: Commons.Color.foreground
        property color urgent: Commons.Color.urgent
        property string fontFamily: Style.font.family
        property string position: "top"
        property int barSize: 26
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

  function withCursor(item) {
    if (!item || !item.visible) return null
    if (item.hasCursor === true) return item
    for (var i = 0; i < item.children.length; i++) {
      var found = withCursor(item.children[i])
      if (found) return found
    }
    return null
  }

  function checkInView(where) {
    var content = panel.testContent
    var item = withCursor(content)
    check(!!item, where + " has the cursor")
    if (!item) return
    var top = item.mapToItem(content, 0, 0).y
    check(top >= -1 && top + item.height <= content.height + 1,
      where + " is in view: " + top + " to " + (top + item.height) + " of " + content.height)
    var bottom = content.mapToItem(null, 0, content.height).y
    check(bottom <= window.screen.height, where + " is on a panel that fits: " + bottom + " of " + window.screen.height)
  }

  function select(section, index) {
    panel.cursorActive = true
    panel.selectedIndex = index
    panel.focusSection = section
  }

  property var steps: [
    function() {
      check(window.screen && window.screen.name === Quickshell.env("NETWORK_TEST_OUTPUT"), "the panel opens on the test output")
      var networks = []
      for (var i = 0; i < 20; i++) networks.push(netComponent.createObject(test, { name: "Net" + i, signalStrength: 0.9 - i / 100 }))
      NetworkMock.wifi.networks = { values: networks }
      panel.open()
    },
    function() { select("wifi", panel.wifiNetworks.length - 1) },
    function() { checkInView("the last network"); select("wifi", 0) },
    function() { checkInView("the first network"); select("dns", 0) },
    function() { checkInView("DNS"); select("header", 0) },
    function() { checkInView("the header"); select("dns", 0) },
    function() { panel.close() },
    function() { panel.open() },
    function() {
      var top = panel.testTitle.mapToItem(panel.testContent, 0, 0).y
      check(top >= 0, "the panel opens at its top again: " + top)
    }
  ]
  property int step: 0

  Timer {
    interval: 500
    repeat: true
    running: true
    onTriggered: {
      test.steps[test.step]()
      if (++test.step < test.steps.length) return
      running = false
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  }
}
