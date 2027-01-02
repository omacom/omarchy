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
    target: panel
    function onInfoChanged() {
      if (panel.info && panel.info.iface) Qt.callLater(test.verify)
    }
  }

  function verify() {
    test.check(!panel.networkManagerAvailable, "backend is not NetworkManager")
    test.check(panel.kind === "ethernet", "networkd ethernet route maps to ethernet kind")
    test.check(panel.icon === "󰈀", "bar icon renders connected ethernet instead of disconnected Wi-Fi")
    test.check(!panel.needsWifiHardwareCheck, "networkd ethernet does not probe for missing Wi-Fi hardware")
    test.check(panel.testEnsureContent() !== null && panel.testContent !== null, "panel content builds without NetworkManager")
    test.check(panel.testTitle.title === Commons.I18n.t("network.ethernet"), "hero title reads Ethernet")
    if (failed) { Qt.quit(); return }
    console.log("RESULT pass")
    Qt.quit()
  }
}
