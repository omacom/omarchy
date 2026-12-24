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
  property bool sawPortal: false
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
    function onHasCaptivePortalChanged() {
      if (test.sawPortal || !panel.hasCaptivePortal) return
      test.sawPortal = true
      Qt.callLater(portalVisibleChecks)
    }
  }

  function portalVisibleChecks() {
    check(panel.connectivity === "portal" && panel.restricted, "per-link portal promotes Limited global state")
    check(panel.testButton.visible && panel.testBarButton.active, "multi-NIC portal shows sign-in button and active bar state")
    check(panel.testMeta.text === "" && !panel.testMeta.visible, "multi-NIC portal hides limited outage text")
    panel.openCaptivePortal()
    NetworkMock.connectivity = NetworkConnectivity.Full
    Qt.callLater(afterFull)
  }

  function afterFull() {
    check(!panel.hasCaptivePortal && !panel.restricted, "Full global connectivity clears per-link portal")
    check(!panel.testButton.visible && !panel.testBarButton.active, "Full clears sign-in button and bar warning")
    NetworkMock.connectivity = NetworkConnectivity.Limited
    Qt.callLater(afterRelapse)
  }

  function afterRelapse() {
    check(!panel.hasCaptivePortal && panel.connectivity === "unknown" && panel.testLimitedSettle.running,
      "subsequent Limited spell is not mislabelled from stale portal_iface")
    if (failed) { Qt.quit(); return }
    console.log("RESULT pass")
    done.start()
  }

  Timer {
    interval: 250
    running: true
    onTriggered: {
      test.check(panel.testEnsureContent() !== null, "panel content builds on demand")
      test.check(!panel.hasCaptivePortal && panel.connectivity === "full", "Full global connectivity ignores portal_iface")
      NetworkMock.connectivity = NetworkConnectivity.Limited
      panel.refresh()
    }
  }

  Timer { id: done; interval: 300; onTriggered: Qt.quit() }
  Timer {
    interval: 10000
    running: true
    onTriggered: {
      test.check(false, "timed out waiting for multi-NIC portal promotion")
      Qt.quit()
    }
  }
}
