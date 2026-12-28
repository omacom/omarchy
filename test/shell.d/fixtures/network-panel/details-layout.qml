import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import "network" as Network

ShellRoot {
  id: test
  property bool failed: false
  readonly property string layout: Quickshell.env("NETWORK_TEST_LAYOUT")
  readonly property string address: "192.168.100.174"
  readonly property string gateway: "192.168.100.254"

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

  Timer {
    interval: 250
    running: true
    onTriggered: {
      Style.spacingScaleWithFont = false
      Style.fontBaseSize = test.layout === "large-font" ? 20 : 12
      panel.testCardWidth = test.layout === "narrow" ? 206 : 380
      panel.testEnsureContent()
      panel.info = { type: "ethernet", iface: "eth0", ip: test.address, gateway: test.gateway,
                     rx_bytes: "1234567890", tx_bytes: "987654321" }
      panel.downloadRate = 12500000
      panel.uploadRate = 4200000
      settle.start()
    }
  }

  Timer {
    id: settle
    interval: 100
    onTriggered: {
      test.checkLayout()
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  }

  function checkLayout() {
    const grid = panel.testDetailsGrid
    check(grid && grid.width > 0 && grid.visible, "details grid is visible and has width")
    if (!grid) return
    const fields = grid.children.filter(child => child.visible && child.text !== undefined)
    const addresses = fields.filter(field => field.text === address || field.text === gateway)
    check(addresses.length === 2, "both IPv4 values are present")
    check((grid.columns === 4) === (layout === "stock"),
      "status rows share a line only at stock width and font size (" + grid.columns + " columns in " + grid.width + " px, sample width " + grid.pairedWidth + ")")
    for (const field of fields) {
      check(!field.truncated && field.paintedWidth <= field.width + 0.5 && field.x + field.width <= grid.width + 0.5,
        field.text + " fits its cell and the grid at " + panel.testCardWidth + " px")
    }
    for (const field of addresses) {
      const label = fields[fields.indexOf(field) - 1]
      check(label && Math.abs(field.y - label.y) < 4 && field.x >= label.x + label.width - 0.5,
        field.text + " sits to the right of its label")
    }
  }
}
