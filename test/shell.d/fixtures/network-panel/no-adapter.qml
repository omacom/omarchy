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

  // Runs with NETWORK_TEST_NO_ADAPTER=1 (and optionally
  // NETWORK_TEST_WIRED_DISCONNECTED=1). When NETWORK_TEST_EXPECT_NOT_CONNECTED=1,
  // rollcall skips (wired desktop without Wi-Fi) so the panel must keep NOT CONNECTED.
  property bool expectNotConnected: Quickshell.env("NETWORK_TEST_EXPECT_NOT_CONNECTED") === "1"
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

  Connections {
    target: panel.testWifiHardware.stdout
    function onStreamFinished() { Qt.callLater(test.verify) }
  }

  function verify() {
    test.check(panel.testEnsureContent() !== null && panel.testContent !== null, "panel content builds without a Wi-Fi device")
    test.check(panel.kind === "disconnected", "no adapter reads as disconnected")
    test.check(!panel.wifiStationAvailable, "no Wi-Fi list without a bound device")
    test.check(!panel.testNetworkList.visible, "network rows stay hidden")
    if (test.expectNotConnected) {
      test.check(panel.testMeta.visible && panel.testMeta.text === Commons.I18n.t("network.notConnected"), "wired desktop without Wi-Fi keeps NOT CONNECTED when cable is unplugged")
      test.check(!panel.testNoAdapterHint.visible, "wired desktop hides missing-Wi-Fi hint")
    } else {
      test.check(panel.testMeta.visible && panel.testMeta.text === Commons.I18n.t("network.noWifiAdapter"), "hero names the missing adapter instead of NOT CONNECTED")
      test.check(panel.testNoAdapterHint.visible && panel.testNoAdapterHint.text === Commons.I18n.t("network.noWifiAdapterHint"), "hint points at omarchy rollcall wifi")
    }
    if (failed) { Qt.quit(); return }
    console.log("RESULT pass")
    Qt.quit()
  }
}
