import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Exercises the network panel's public IP and country probe lifecycle:
// 1. Opening starts a probe only after fresh details arrive.
// 2. Unchanged details polls do not launch duplicate probes.
// 3. A route/IP change while a slow probe is in flight clears stale values,
//    discards the stale result, and automatically re-probes.
// 4. Probe failure clears values; closing and reopening offline fires no probe.
ShellRoot {
  id: test
  property bool failed: false
  property string routeModePath: Quickshell.env("NETWORK_TEST_ROUTE_MODE")

  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  function setRouteMode(mode) {
    modeWriter.command = ["bash", "-c", "printf '%s\\n' \"$1\" > \"$2\"", "set-mode", mode, routeModePath]
    modeWriter.running = true
  }

  Process { id: modeWriter }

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
        function moduleWidgets(name) { return [panel] }
      }
    }
  }

  // Step 1: Open the panel while connected1 is active (probe #1).
  Timer {
    interval: 200
    running: true
    onTriggered: {
      test.check(panel.publicIp === "", "closed panel starts with no public IP")
      panel.open()
      step1Check.start()
    }
  }

  // Step 2: Verify probe #1 populated values, then send an unchanged details
  // update and verify no duplicate probe runs.
  Timer {
    id: step1Check
    interval: 450
    onTriggered: {
      test.check(panel.publicIp === "198.51.100.1", "initial open populates public IP")
      test.check(panel.publicCountryDisplay === "🇺🇸 United States (US)", "initial open populates formatted country")
      // Unchanged details poll must be deduplicated.
      panel.updateDetails("type\twifi\niface\ttest-wifi\nssid\tHome\nip\t192.0.2.10\ngateway\t192.0.2.1\n")
      test.check(!panel.publicIpLoading, "unchanged details poll does not launch a duplicate probe")

      // Trigger probe #2 (slow, 0.4s) via manual refresh, then switch route
      // mid-flight so probe #2 is discarded and probe #3 runs for vpn0.
      panel.refresh()
      midFlightSwitch.start()
    }
  }

  Timer {
    id: midFlightSwitch
    interval: 150
    onTriggered: {
      test.setRouteMode("connected2")
      panel.updateDetails("type\tethernet\niface\tvpn0\nip\t10.10.0.2\ngateway\t\n")
      test.check(panel.publicIp === "", "route change clears stale public IP immediately")
      test.check(panel.publicCountryDisplay === "", "route change clears stale country immediately")
      step3Check.start()
    }
  }

  // Step 3: After slow probe #2 finishes and is discarded, probe #3 succeeds.
  Timer {
    id: step3Check
    interval: 900
    onTriggered: {
      test.check(panel.publicIp === "203.0.113.42", "mid-flight route change discards stale probe and applies fresh IP")
      test.check(panel.publicCountryDisplay === "🇩🇪 Germany (DE)", "mid-flight route change applies fresh country")

      // Step 4: Trigger probe #4 which exits 1 (failure) and must clear values.
      panel.refresh()
      step4Check.start()
    }
  }

  Timer {
    id: step4Check
    interval: 450
    onTriggered: {
      test.check(panel.publicIp === "", "failed probe clears public IP")
      test.check(panel.publicCountryDisplay === "", "failed probe clears country")
      test.check(!panel.publicIpLoading, "failed probe clears loading state")

      // Step 5: Close panel, switch to offline, reopen — must fire zero probes.
      panel.close()
      test.setRouteMode("offline")
      reopenOffline.start()
    }
  }

  Timer {
    id: reopenOffline
    interval: 150
    onTriggered: {
      panel.open()
      finish.start()
    }
  }

  Timer {
    id: finish
    interval: 400
    onTriggered: {
      test.check(panel.publicIp === "", "reopening offline leaves public IP empty")
      test.check(!panel.publicIpLoading, "reopening offline leaves loading false")
      console.log(test.failed ? "RESULT fail" : "RESULT pass")
      Qt.quit()
    }
  }
}
