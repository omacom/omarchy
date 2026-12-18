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

  // Not visible in the normal test run. The optional preview maps the real
  // KeyboardPanel for a screenshot, without ever altering the host network.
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
    interval: 100
    running: true
    onTriggered: panel.open()
  }

  Timer {
    interval: 1500
    running: true
    onTriggered: {
      test.check(panel.opened && panel.hotspotStatus.active === true, "open panel reads the active hotspot")
      // As nmcli would, without going through the panel.
      Quickshell.execDetached(["touch", Quickshell.env("HOME") + "/hotspot-stopped"])
      change.start()
    }
  }
  Timer {
    id: change
    interval: 500
    onTriggered: {
      NetworkMock.wifi.state = ConnectionState.Disconnecting
      verify.start()
      secondChange.start()
    }
  }
  // Lands while the first status read is still running.
  Timer {
    id: secondChange
    interval: 100
    onTriggered: NetworkMock.wifi.state = ConnectionState.Disconnected
  }
  Timer {
    id: verify
    interval: 2000
    onTriggered: {
      test.check(panel.hotspotStatus.active === false, "external stop turns the switch off")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  }
}
