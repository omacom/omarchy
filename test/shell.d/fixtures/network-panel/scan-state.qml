import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Opens the panel against a stubbed nmcli whose `--rescan yes` takes about a
// second, like a real dual-band scan, and checks the "scanning" header shows
// for exactly that long, then clears, and that reopening right after a
// finished scan does not scan again.
ShellRoot {
  id: test
  property bool failed: false
  property real finishedAt: 0
  property string summonedPlugin: ""
  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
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

  function headerShown() {
    var label = Commons.I18n.t("network.scanningWifi")
    var hit = findDescendant(panel.testContent, function(item) { return item.text === label && item.visible })
    return hit !== null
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
        property QtObject shell: QtObject {
          function summon(plugin, payload) { test.summonedPlugin = plugin }
        }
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
      panel.testEnsureContent()
      test.check(!panel.scanning && !test.headerShown(), "no scan header before the panel opens")
      panel.open()
      pendingCheck.start()
    }
  }

  Timer { id: pendingCheck; interval: 150; onTriggered: test.pending() }

  function pending() {
    check(panel.scanning, "opening the panel starts a NetworkManager scan")
    check(headerShown(), "the scanning header shows while the scan is pending")
    check(panel.lastScanAt === 0, "a pending scan has not finished")
    midCheck.start()
  }

  // Still inside the stub's one-second scan: a row update must not clear it.
  Timer {
    id: midCheck
    interval: 400
    onTriggered: {
      NetworkMock.wifi.networks = { values: [NetworkMock.network] }
      Qt.callLater(function() {
        test.check(panel.scanning && test.headerShown(), "an access point update does not end the scan state")
      })
      afterScan.start()
    }
  }

  Timer {
    id: afterScan
    interval: 1100
    onTriggered: {
      test.check(!panel.scanning && !test.headerShown(), "the header clears once the scan finishes")
      test.check(panel.lastScanAt > 0, "a finished scan is timestamped")
      test.finishedAt = panel.lastScanAt
      panel.close()
      closed.start()
    }
  }

  Timer {
    id: closed
    interval: 200
    onTriggered: {
      panel.open()
      reopen.start()
    }
  }

  Timer {
    id: reopen
    interval: 300
    onTriggered: {
      test.check(!panel.scanning && panel.lastScanAt === test.finishedAt, "reopening right after a scan does not scan again")
      panel.refresh(true)
      speedTest.start()
    }
  }

  Timer {
    id: speedTest
    interval: 150
    onTriggered: {
      test.check(panel.scanning && test.headerShown(), "a scan is in progress before launching the speed test")
      panel.summonSpeedTest()
      scanStopped.start()
    }
  }

  Timer {
    id: scanStopped
    interval: 300
    onTriggered: {
      test.check(test.summonedPlugin === "omarchy.speedtest" && !panel.opened, "the speed test replaces the network panel")
      test.check(!panel.scanning && panel.lastScanAt === test.finishedAt, "closing cancels the scan without marking it complete")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  }
}
