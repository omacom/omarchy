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
  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  // Runs with NETWORK_TEST_NO_ADAPTER=1, so the mock hands the panel no
  // devices: the iwlwifi probe-failure state from issue #22322, where the
  // popover showed the same hero as a dead connection.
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

  Timer {
    interval: 250
    running: true
    onTriggered: {
      test.check(panel.testEnsureContent() !== null && panel.testContent !== null, "panel content builds without a Wi-Fi device")
      test.check(panel.kind === "disconnected", "no adapter reads as disconnected")
      test.check(!panel.wifiStationAvailable, "no Wi-Fi list without a bound device")
      test.check(!panel.testNetworkList.visible, "network rows stay hidden")
      test.check(panel.testMeta.visible && panel.testMeta.text === "NO WI-FI ADAPTER DETECTED", "hero names the missing adapter instead of NOT CONNECTED")
      test.check(panel.testNoAdapterHint.visible && panel.testNoAdapterHint.text === "Run omarchy rollcall wifi to diagnose the card", "hint points at omarchy rollcall wifi")
      if (failed) { Qt.quit(); return }
      console.log("RESULT pass")
      Qt.quit()
    }
  }
}
