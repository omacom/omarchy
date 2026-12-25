import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Exercises real Panel.qml behavior for cellular and hotspot: no closed-panel
// periodic probes, modem-matched disconnects, IPC handlers, hotspot keyboard
// control selection (switch vs QR vs forward) and section navigation.
ShellRoot {
  id: test
  property bool failed: false
  property int summonCount: 0
  property string lastSummoned: ""

  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  component Net: QtObject {
    property string name
    property bool connected: false
    property bool known: false
    property bool stateChanging: false
    property real signalStrength: 0.8
    property int security: WifiSecurityType.Wpa2Psk
    signal connectionFailed(int reason)
    function connect() {}
    function connectWithPsk(p) {}
    function disconnect() {}
    function forget() {}
  }

  property Net ownAp: Net { name: "Host-AP"; signalStrength: 0.9 }
  property Net neighbor: Net { name: "Neighbor"; signalStrength: 0.6; known: true }

  // Writes the mock hotspot script's status file; on exit the panel's own
  // hotspot probe reads that same state (and updateHotspot sets it now).
  Process {
    id: stateWriter
    property string body: ""
    property int nextStep: -1
    onExited: {
      var next = nextStep
      nextStep = -1
      panel.updateHotspot(body)
      step = next
    }
  }

  function setHotspotState(body, nextStep) {
    stateWriter.body = body
    stateWriter.nextStep = nextStep
    stateWriter.command = ["bash", "-c", "printf '%s' \"$1\" > \"$NETWORK_TEST_HS_STATE\"", "bash", body]
    stateWriter.running = true
  }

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
        function summon(id, payload) {
          test.summonCount += 1
          test.lastSummoned = String(id)
          return true
        }
      }
      function requestPopout(owner) { activePopout = owner }
      function releasePopout(owner) { activePopout = null }
      function registerClickTarget(target) {}
      function unregisterClickTarget(target) {}
      function hideTooltip(target) {}
      function showTooltip(target, text) {}
    }
  }

  property int step: 0
  property int actionBudget: 0
  property bool probeTriggered: false

  Process { id: flagWriter }

  readonly property string hotspotOff: "state\tno\niface\twlan0\nap\tyes\nforward\tyes\ndhcp\tyes\ndns\tyes\nuplink\twwan1\nssid\tHost-AP\n"
  readonly property string hotspotOnBlocked: "state\tyes\niface\twlan0\nap\tyes\nforward\tno\ndhcp\tyes\ndns\tyes\nuplink\twwan1\naddress\t10.42.0.1\nssid\tHost-AP\nclients\t2\n"

  function cellularFixture() {
    return "wwan\tconnected\t61\tlte\tOpA\tenabled\tcdc-wdm0\twwan0\n" +
      "wwan\tconnected\t88\tnr5g\tOpB\tenabled\tcdc-wdm1\twwan1\n" +
      "profile\tSecond SIM\tuuid-b\tyes\tcdc-wdm1\n" +
      "profile\tFirst SIM\tuuid-a\tno\tcdc-wdm0\n"
  }

  Timer {
    interval: 80
    running: true
    repeat: true
    onTriggered: {
      actionBudget++
      if (actionBudget > 400) {
        check(false, "timed out waiting at step " + step)
        finish()
        return
      }

      if (step === 0) {
        panel.testEnsureContent()
        check(!panel.testOpenProbeTimer.running, "no periodic probe timer runs while panel is closed")
        step = 1
      } else if (step === 1) {
        panel.updateWwan(cellularFixture())
        check(panel.wwanAvailable && panel.wwan.modems.length === 2, "two modem headers parse into modems")
        check(panel.wwan.netdev === "cdc-wdm1", "primary modem follows active profile's modem")
        step = 2
      } else if (step === 2) {
        if (panel.testMmMonitor.running !== true) return
        panel.updateDetails("iface\twwan1\ntype\tethernet\nip\t10.1.2.3\ngateway\t10.1.2.1\n")
        check(panel.info.type === "wwan" && panel.info.wwan_signal === 88, "bearer netif on second modem relabels details to wwan with its signal")
        setHotspotState(hotspotOff, 3)
      } else if (step === 3) {
        check(panel.wwanProfiles[0].uuid === "uuid-b", "active profile sorts first")
        panel.wwanIndex = 0
        panel.activateWwanProfile(panel.wwanProfiles[0])
        check(panel.wwanAction !== "", "activating active profile via row handler starts a disconnect action")
        step = 31
      } else if (step === 31) {
        if (panel.wwanAction !== "") return
        panel.testIpc.toggleWwan()
        step = 32
      } else if (step === 32) {
        if (panel.wwanAction !== "") return
        check(panel.canToggleHotspot, "AP-capable mock radio enables hotspot switch")
        check(panel.hotspotEgress() === "5G", "hotspot egress reflects connected cellular tech on routed bearer, got " + panel.hotspotEgress())
        // Enter on hotspot switch while OFF must run the switch, not QR.
        panel.focusSection = "hotspot"
        panel.cursorActive = true
        panel.hotspotIndex = 0
        panel.testKeys.activateRequested(0)
        check(test.summonCount === 0, "Enter on hotspot switch while off does not summon wifiqr")
        step = 4
      } else if (step === 4) {
        if (panel.hotspotAction !== "") return
        panel.focusSection = "cellular"
        panel.wwanIndex = 1
        panel.testKeys.moveRequested(0, -1)
        check(panel.focusSection === "cellular" && panel.wwanIndex === 0, "k from cellular row 1 moves to row 0 without leaving section")
        panel.testKeys.moveRequested(0, -1)
        check(panel.focusSection === "hotspot", "k from cellular row 0 moves up to hotspot, got " + panel.focusSection)
        setHotspotState(hotspotOnBlocked, 5)
      } else if (step === 5) {
        check(panel.hotspotSlots().length === 3, "active blocked hotspot exposes toggle, qr and forward slots")
        check(panel.hotspotBlocked() === "forwarding", "missing forward named by hotspotBlocked")
        var qi = panel.hotspotSlotIndex("qr")
        check(qi === 1, "qr slot index is 1")
        panel.focusSection = "hotspot"
        panel.cursorActive = true
        panel.hotspotIndex = qi
        var beforeSummon = test.summonCount
        panel.testKeys.activateRequested(0)
        check(test.summonCount === beforeSummon + 1 && test.lastSummoned === "omarchy.wifiqr", "Enter on QR slot summons wifiqr and nothing else")
        check(panel.hotspotAction === "", "activating QR slot does not run hotspot switch")
        panel.hotspotIndex = panel.hotspotSlotIndex("forward")
        panel.testKeys.activateRequested(0)
        check(panel.forwardAction === "allow", "Enter on forward slot starts allowHotspotForwarding")
        step = 6
      } else if (step === 6) {
        if (panel.forwardAction !== "") return
        // Self-SSID filtering in Wi-Fi join list and UFW-off bypass.
        NetworkMock.wifi.connected = false
        NetworkMock.wifi.networks = { values: [ownAp, neighbor] }
        setHotspotState("state\tyes\niface\twlan0\nap\tyes\nforward\toff\ndhcp\tno\ndns\tno\nuplink\twwan1\nssid\tHost-AP\n", 7)
      } else if (step === 7) {
        panel.syncWifiNetworks()
        check(panel.wifiIndexForSsid("Host-AP") === -1, "hotspot SSID filtered out of nearby Wi-Fi join list")
        check(panel.hotspotBlocked() === "", "panel hotspotBlocked is empty when ufw is disabled")
        flagWriter.command = ["touch", Quickshell.env("NETWORK_TEST_NO_MODEM")]
        flagWriter.running = true
        step = 79
      } else if (step === 79) {
        if (flagWriter.running) return
        if (!probeTriggered) {
          probeTriggered = true
          panel.testWwanProbe.running = true
          return
        }
        if (panel.testWwanProbe.running || panel.wwanAvailable) return
        step = 8
      } else if (step === 8) {
        if (panel.testMmMonitor.running !== false) return
        check(panel.wifiNetworks.length === 1 && panel.wifiNetworks[0].ssid === "Neighbor", "only non-hotspot network in wifi rows")
        panel.focusSection = "wifi"
        panel.selectedIndex = 0
        panel.cursorActive = true
        panel.testKeys.moveRequested(0, -1)
        check(panel.focusSection === "hotspot", "k from top of wifi with hotspot and no cellular visits hotspot, got " + panel.focusSection)
        // UFW off unblocked through real model already asserted; also check
        // re-entering hotspot from cellular k when no hotspot capability is tested elsewhere.
        finish()
      }
    }
  }

  Timer {
    id: done
    interval: 150
    onTriggered: {
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  }
  Timer {
    interval: 25000
    running: true
    onTriggered: { console.log("RESULT fail fixture timeout at step " + test.step + " hsAction=" + panel.hotspotAction + " wwanAction=" + panel.wwanAction); Qt.quit() }
  }
  function finish() {
    if (failed) { Qt.quit(); return }
    done.start()
  }
}
