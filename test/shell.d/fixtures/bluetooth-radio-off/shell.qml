import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import "mocks"
import "bluetooth" as Bt

ShellRoot {
  id: test
  property bool failed: false
  property int hides: 0
  property var blockedCheck: null
  property var visibilityCheck: null
  property bool expectedVisible: false
  readonly property string turnedOffText: Quickshell.env("BT_TEST_TURNED_OFF")
  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  Loader {
    id: loader
    sourceComponent: Bt.Panel {
      onVisibleChanged: if (!visible) test.hides++
      bar: QtObject {
        property color foreground: Commons.Color.foreground
        property color barForeground: Commons.Color.foreground
        property color urgent: Commons.Color.urgent
        property string fontFamily: Commons.Style.font.family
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
  readonly property var panel: loader.item

  Connections {
    target: test.panel
    function onRadioSoftBlockedChanged() {
      if (!test.blockedCheck || !test.panel.radioSoftBlocked) return
      Qt.callLater(test.blockedCheck)
      test.blockedCheck = null
    }
    function onVisibleChanged() { test.checkVisibility() }
  }

  // The panel can process the event either side of the mock command exiting.
  function whenVisible(expected, then) {
    expectedVisible = expected
    visibilityCheck = then
    checkVisibility()
  }

  function checkVisibility() {
    if (!visibilityCheck || panel.visible !== expectedVisible) return
    Qt.callLater(visibilityCheck)
    visibilityCheck = null
  }

  // omarchy-bluetooth-power run the way a terminal or a keybinding would,
  // outside the panel, so toggleBluetooth() never sees it.
  Process {
    id: cli
    property var then: null
    onExited: then()
  }
  function runCli(direction, then) {
    cli.command = ["omarchy-bluetooth-power", direction]
    cli.then = then
    cli.running = true
  }

  Timer {
    interval: 250
    running: true
    onTriggered: {
      test.check(panel.visible && panel.radioEnabled && panel.icon === "󰂯", "powered adapter shows the on widget")
      test.runCli("off", test.adapterLeaves)
    }
  }

  // The block landed and the controller lost power, so BlueZ drops the adapter.
  function adapterLeaves() {
    blockedCheck = blockedChecks
    BluetoothMock.defaultAdapter = null
    check(panel.visible, "widget stays on the bar before rfkill has answered")
  }

  function panelProcess(command) {
    for (const child of panel.data) {
      if (child instanceof Process && child.command[0] === command) return child
    }
    throw new Error("Missing panel process: " + command)
  }

  function blockedChecks() {
    check(hides === 0, "turning off outside the panel never hides the widget (hid " + hides + " times)")
    check(panel.visible && panel.icon === "󰂲", "blocked radio shows the off icon")
    check(panel.heroStatusText === turnedOffText, "blocked radio reads as turned off, not as no adapter")
    // Keep the adapter absent until the panel has processed the unblock event.
    const events = panelProcess("rfkill").stdout
    events.read.connect(function unblocked() {
      events.read.disconnect(unblocked)
      Qt.callLater(test.adapterReturns)
    })
    panel.toggleBluetooth()
  }

  function adapterReturns() {
    const query = panelProcess("omarchy-bluetooth-power")
    if (query.running) {
      query.exited.connect(function settled() {
        query.exited.disconnect(settled)
        Qt.callLater(test.adapterReturns)
      })
      return
    }
    check(panel.visible && hides === 0, "turning on keeps the widget while the controller boots (hid " + hides + " times)")
    BluetoothMock.defaultAdapter = BluetoothMock.adapter
    check(panel.visible && panel.radioEnabled && panel.icon === "󰂯", "returning adapter shows the on widget")
    Qt.callLater(removeAdapter)
  }

  function startStaleQuery() {
    BluetoothMock.defaultAdapter = null
    runCli("wait-query", overlapQuery)
  }

  function overlapQuery() {
    BluetoothMock.defaultAdapter = BluetoothMock.adapter
    test.runCli("off", function() {
      BluetoothMock.defaultAdapter = null
      test.blockedCheck = test.staleQueryChecks
      test.runCli("release-query", function() {})
    })
  }

  function staleQueryChecks() {
    check(hides === 0, "an obsolete query never hides the widget before its queued refresh")
    startBlocked()
  }

  function removeAdapter() {
    // No block this time: bluetoothd stopped or the module unloaded.
    BluetoothMock.defaultAdapter = null
    whenVisible(false, noHardwareChecks)
  }

  function noHardwareChecks() {
    check(!panel.visible, "unblocked radio with no adapter hides the widget")
    BluetoothMock.defaultAdapter = BluetoothMock.adapter
    hides = 0
    runCli("delay-query", startStaleQuery)
  }

  // A shell started after a reboot with the block restored and no adapter.
  function startBlocked() {
    loader.active = false
    loader.active = true
    whenVisible(true, startupChecks)
  }

  function startupChecks() {
    check(panel.visible && panel.heroStatusText === turnedOffText, "radio already blocked at startup shows the off widget")
    test.runCli("stop-bluez", function() { test.whenVisible(false, test.stoppedServiceChecks) })
  }

  function stoppedServiceChecks() {
    check(!panel.visible, "a stopped BlueZ service hides the widget even when rfkill is blocked")
    panel.toggleBluetooth()
    test.runCli("start-bluez", function() { test.whenVisible(true, test.restartedServiceChecks) })
  }

  function restartedServiceChecks() {
    check(panel.visible && panel.heroStatusText === turnedOffText, "restarting BlueZ reveals the still-blocked radio")
    // A dongle unplugged while off: its rfkill switch goes with it, and the
    // adapter was already gone, so only the switch event says so.
    test.runCli("unplug", function() { test.whenVisible(false, test.unplugChecks) })
  }

  function unplugChecks() {
    check(!panel.visible, "a radio unplugged while off leaves the bar with its rfkill switch")
    if (!failed) console.log("RESULT pass")
    Qt.quit()
  }
}
