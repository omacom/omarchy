import QtQuick
import Quickshell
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
        property string fontFamily: "DejaVu Sans Mono"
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
      test.check(panel.testEnsureContent() !== null, "panel content builds on demand")
      Style.fontBaseSize = 12
      panel.info = {
        type: "ethernet",
        iface: "eth0",
        ip: "192.168.100.174",
        gateway: "192.168.100.1",
        speed: "2500",
        duplex: "full",
        rx_bytes: "1234567890",
        tx_bytes: "987654321"
      }
      panel.downloadRate = 12500000
      panel.uploadRate = 4200000
      panel.internetPingSamples = [12, 14, 13]
      panel.internetPingLatency = 13
      panel.internetPingPacketLoss = 0
      layoutWait.start()
    }
  }

  Timer {
    id: layoutWait
    interval: 100
    onTriggered: {
      var grid = panel.testDetailsGrid
      test.check(grid !== null && grid.width > 0, "details grid laid out with width=" + (grid ? grid.width : 0))
      if (grid) {
        var items = []
        for (var i = 0; i < grid.children.length; i++) {
          var child = grid.children[i]
          if (child && child.visible && child.text !== undefined) items.push(child)
        }
        test.check(items.length >= 16 && items.length % 2 === 0, "details grid contains complete label/value pairs (found " + items.length + ")")
        var minGap = Style.space(8)
        for (var p = 0; p + 1 < items.length; p += 2) {
          var label = items[p]
          var value = items[p + 1]
          var sameRow = Math.abs(label.y - value.y) < 4
          test.check(sameRow, "pair " + label.text + " sits on one row")
          var labelRight = label.x + label.width
          // For right-aligned Text, painted glyphs start at (x + width - paintedWidth).
          var valuePaintedLeft = value.x + value.width - value.paintedWidth
          test.check(value.x >= labelRight + minGap - 0.5,
            label.text + " cell gap >= " + minGap + " (labelRight=" + labelRight + ", value.x=" + value.x + ")")
          test.check(valuePaintedLeft >= labelRight + minGap - 0.5,
            label.text + " value '" + value.text + "' does not crowd label (labelRight=" + labelRight + ", paintedLeft=" + valuePaintedLeft + ")")
          test.check(value.x + value.width <= grid.width + 0.5,
            label.text + " value stays within grid width (" + (value.x + value.width) + " <= " + grid.width + ")")
        }
        // IP Address (pair 6) and Gateway (pair 7) must display in full without truncation.
        var ipValue = items[13]
        var gwValue = items[15]
        test.check(ipValue && !ipValue.truncated && ipValue.paintedWidth <= ipValue.width + 0.5,
          "IP address renders in full (width=" + (ipValue ? ipValue.width : 0) + ", painted=" + (ipValue ? ipValue.paintedWidth : 0) + ")")
        test.check(gwValue && !gwValue.truncated && gwValue.paintedWidth <= gwValue.width + 0.5,
          "Gateway renders in full (width=" + (gwValue ? gwValue.width : 0) + ", painted=" + (gwValue ? gwValue.paintedWidth : 0) + ")")
      }
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  }
}
