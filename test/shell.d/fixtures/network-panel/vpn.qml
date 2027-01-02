import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Turns VPN profiles on and off from the keyboard against a stub
// omarchy-network-vpn, and changes them behind the panel's back.
ShellRoot {
  id: test
  property bool failed: false
  property int step: 0
  function check(ok, message) {
    if (ok) return
    failed = true
    console.log("RESULT fail " + message + " " + JSON.stringify(vpn ? vpn.profiles : null))
  }

  readonly property var vpn: panel.testVpn
  readonly property var keys: panel.testContent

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

  function names() { return vpn.profiles.map(function(p) { return (p.active ? "+" : "-") + p.name }).join(" ") }

  function texts(item) {
    if (!item || !item.visible) return []
    var found = item.text !== undefined ? [item.text] : []
    for (var i = 0; i < item.children.length; i++) found = found.concat(texts(item.children[i]))
    return found
  }
  function shows(text) { return texts(vpn.cursorItem()).indexOf(text) >= 0 }

  Process { id: outside }
  function changeOutside(script) {
    outside.command = ["bash", "-c", script + '; echo changed >> "$VPN_TEST/events"']
    outside.running = true
  }

  // Each step waits for `until`, then runs `then`.
  readonly property var steps: [
    { until: function() { return vpn && vpn.profiles.length === 3 }, then: function() {
      check(names() === "-a-home -b-full -c-bad", "profiles sort by name")
      check(vpn.visible, "the section shows once there are profiles")
      panel.focusSection = "dns"
      panel.cursorActive = true
      keys.moveRequested(0, 1)
      check(panel.focusSection === "vpn" && vpn.cursor === 0, "down from DNS enters the VPN list")
      keys.moveRequested(0, 1)
      keys.activateRequested(0)
      check(vpn.actionUuid === "uuid-b" && shows(Commons.I18n.t("network.connecting")), "the row says it is connecting")
      keys.moveRequested(0, -1)
      keys.activateRequested(0)
      check(vpn.actionUuid === "uuid-b", "a second change waits for the first")
      keys.moveRequested(0, 1)
    } },
    { until: function() { return vpn.actionUuid === "" }, then: function() {
      check(names() === "-a-home +b-full -c-bad", "a profile keeps its place when turned on")
      check(shows(Commons.I18n.t("network.vpnNoTraffic")), "exit 75 reads as connected without traffic")
      keys.moveRequested(0, -1)
      keys.moveRequested(0, -1)
      check(panel.focusSection === "dns", "up from the first profile goes to DNS")
      keys.moveRequested(0, 1)
      keys.moveRequested(0, 1)
      changeOutside('cd "$VPN_TEST"; printf "uuid-d\\ta-first\\n" >> profiles; sed -i /uuid-b/d on; touch change-during-read')
    } },
    // a-home goes on while the list is being read, so this takes a second read.
    { until: function() { return names() === "-a-first +a-home -b-full -c-bad" }, then: function() {
      check(vpn.cursorUuid === "uuid-b" && vpn.cursor === 2, "the cursor stays on its profile when another joins above")
      check(!shows(Commons.I18n.t("network.vpnNoTraffic")), "the warning goes once the profile is off")
      changeOutside('echo uuid-b >> "$VPN_TEST/on"')
    } },
    { until: function() { return names() === "-a-first +a-home +b-full -c-bad" }, then: function() {
      check(shows(Commons.I18n.t("network.connected")), "the warning stays away when the profile is turned on again elsewhere")
      keys.moveRequested(0, 1)
      keys.activateRequested(0)
    } },
    { until: function() { return vpn.actionUuid === "" }, then: function() {
      check(names() === "-a-first +a-home +b-full -c-bad" && shows("No valid secrets"), "a failed profile shows nmcli's reason")
      keys.moveRequested(0, 1)
      check(panel.focusSection === "wifi", "down from the last profile goes to Wi-Fi")
      keys.moveRequested(0, -1)
      check(panel.focusSection === "vpn" && vpn.cursor === 3, "up from Wi-Fi goes to the last profile")
      keys.flick.contentY = 5000
      keys.moveRequested(0, -1)
    } },
    { until: function() { return keys.flick.contentY < 5000 }, then: function() {
      var top = vpn.cursorItem().mapToItem(keys.flick, 0, 0).y
      check(top >= 0 && top < keys.flick.height, "the panel scrolls to the cursor")
      changeOutside(': > "$VPN_TEST/profiles"')
    } },
    { until: function() { return vpn.profiles.length === 0 }, then: function() {
      check(!vpn.visible && panel.focusSection === "dns", "without profiles the section goes and the cursor with it")
      panel.close()
    } }
  ]

  Component.onCompleted: panel.open()

  Timer {
    interval: 50
    repeat: true
    running: true
    property int waited: 0
    onTriggered: {
      if (test.step === test.steps.length || test.failed) {
        if (!test.failed) console.log("RESULT pass")
        Qt.quit()
      } else if (test.steps[test.step].until()) {
        waited = 0
        test.steps[test.step++].then()
      } else if (++waited > 100) {
        test.check(false, "step " + test.step + " timed out")
      }
    }
  }
}
