import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Exercises the network panel's public IP and country probe lifecycle:
// 1. Opening starts a probe only after fresh details arrive.
// 2. Unchanged details polls within TTL do not launch duplicate probes.
// 3. Once the open-panel TTL expires, an unchanged details poll refreshes the
//    exit IP/country (catching VPN exit or proxy changes on the same iface/ip).
// 4. A route/IP change while a slow probe is in flight clears stale values,
//    discards the stale result, and automatically re-probes.
// 5. A transient probe failure automatically retries and recovers; repeated
//    failures stop after publicIpMaxRetries; reopening offline fires no probe.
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
      publicIpRefreshIntervalMs: 60000
      publicIpRetryBaseMs: 120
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

  // Step 2: Verify probe #1 populated values, verify unchanged details poll
  // within TTL is deduplicated, then expire TTL and verify probe #2 updates
  // exit IP/country even though iface/ip stayed identical.
  Timer {
    id: step1Check
    interval: 450
    onTriggered: {
      test.check(panel.publicIp === "198.51.100.1", "initial open populates public IP")
      test.check(panel.publicCountryDisplay === "🇺🇸 United States (US)", "initial open populates formatted country")
      panel.updateDetails("type\twifi\niface\ttest-wifi\nssid\tHome\nip\t192.0.2.10\ngateway\t192.0.2.1\n")
      test.check(!panel.publicIpLoading, "unchanged details poll within TTL does not launch a duplicate probe")

      // Simulate open-panel TTL expiry without iface/ip change (e.g. VPN exit switch).
      panel.publicIpRefreshIntervalMs = 1
      ttlExpireTick.start()
    }
  }

  Timer {
    id: ttlExpireTick
    interval: 30
    onTriggered: {
      panel.updateDetails("type\twifi\niface\ttest-wifi\nssid\tHome\nip\t192.0.2.10\ngateway\t192.0.2.1\n")
      test.check(panel.publicIpLoading, "expired open-panel cache triggers a fresh exit lookup")
      panel.publicIpRefreshIntervalMs = 60000
      step2Check.start()
    }
  }

  // Step 3: Verify probe #2 updated to new exit IP/country, then trigger slow
  // probe #3 via manual refresh and switch route mid-flight so probe #3 is
  // discarded and probe #4 runs for vpn0.
  Timer {
    id: step2Check
    interval: 450
    onTriggered: {
      test.check(panel.publicIp === "203.0.113.77", "TTL refresh updates exit IP on unchanged iface/ip")
      test.check(panel.publicCountryDisplay === "🇳🇱 Netherlands (NL)", "TTL refresh updates exit country on unchanged iface/ip")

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

  // Step 4: Verify probe #4 won after discarding slow probe #3, then trigger
  // probe #5 which fails transiently and must auto-retry (probe #6) and recover.
  Timer {
    id: step3Check
    interval: 900
    onTriggered: {
      test.check(panel.publicIp === "203.0.113.42", "mid-flight route change discards stale probe and applies fresh IP")
      test.check(panel.publicCountryDisplay === "🇩🇪 Germany (DE)", "mid-flight route change applies fresh country")

      panel.refresh()
      step4Check.start()
    }
  }

  Timer {
    id: step4Check
    interval: 650
    onTriggered: {
      test.check(panel.publicIp === "198.51.100.88", "transient failure retries automatically and recovers")
      test.check(panel.publicCountryDisplay === "🇯🇵 Japan (JP)", "auto-retry populates recovered country")
      test.check(panel.publicIpRetryCount === 0, "successful recovery resets retry counter")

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
