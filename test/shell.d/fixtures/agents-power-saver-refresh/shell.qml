import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string updateCallsPath: Quickshell.env("OMARCHY_QML_TEST_UPDATE_CALLS")
  readonly property string busctlGatePath: Quickshell.env("OMARCHY_QML_TEST_BUSCTL_GATE")

  property var failures: []
  property bool finished: false
  property var agentsPanel: null
  property var usageItem: null
  property var refreshTimer: null
  property var limitsRetryTimer: null
  property var updateProc: null
  property var batterySvc: null
  property int stage: 0
  property int ticks: 0

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " (expected " + expected + ", got " + actual + ")")
  }

  function findDescendant(node, predicate, seen) {
    if (!node) return null
    if (!seen) seen = []
    if (seen.indexOf(node) !== -1) return null
    seen.push(node)
    if (predicate(node)) return node
    var lists = []
    if (node.data) lists.push(node.data)
    if (node.children) lists.push(node.children)
    if (node.resources) lists.push(node.resources)
    for (var i = 0; i < lists.length; i++) {
      for (var j = 0; j < lists[i].length; j++) {
        var hit = findDescendant(lists[i][j], predicate, seen)
        if (hit) return hit
      }
    }
    return null
  }

  function readCalls() {
    updateCallsFile.reload()
    var raw = String(updateCallsFile.text() || "").trim()
    return raw === "" ? [] : raw.split(/\r?\n/)
  }

  function lineCount() {
    return readCalls().length
  }

  function finish() {
    if (finished) return
    finished = true
    driverTimer.stop()
    resultFile.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
    exitTimer.start()
  }

  FileView { id: resultFile; path: root.resultPath; atomicWrites: true; blockWrites: true; printErrors: false }
  FileView { id: updateCallsFile; path: root.updateCallsPath; blockAllReads: true; printErrors: false }
  FileView { id: busctlGateFile; path: root.busctlGatePath; atomicWrites: true; blockWrites: true; printErrors: false }

  Timer { id: exitTimer; interval: 50; onTriggered: Qt.quit() }
  Item { id: host }

  QtObject {
    id: mockPluginRegistry
    property var installedPlugins: ({ "omarchy.battery": { id: "omarchy.battery" } })
    function resolveEnabledId(id) { return String(id || "") }
    function isEnabled(id) { return String(id || "") === "omarchy.battery" }
  }

  QtObject {
    id: mockShell
    property var services: ({})
    property var pluginRegistry: mockPluginRegistry
    property bool sessionLocked: false
    property string defaultBarId: "omarchy.bar"
    property string activeBarId: "omarchy.bar"
    property var shellConfig: ({ version: 1, rev: 0 })
    function firstPartyServiceFor(id) { return services[String(id)] || null }
    function updateEntryInline() {}
  }

  QtObject {
    id: mockBar
    property bool vertical: false
    property string position: "top"
    property bool barHidden: false
    property bool sessionLocked: false
    property int barSize: 28
    property string omarchyPath: root.rootPath
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color barForeground: "white"
    property color background: "black"
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    property var shell: mockShell
    function barSizeFor() { return barSize }
    function run() {}
    function showTooltip() {}
    function hideTooltip() {}
    function requestPopout() {}
    function releasePopout() {}
    function registerClickTarget() {}
    function unregisterClickTarget() {}
    function switchPanelFrom() { return false }
    function notePopoutCard() {}
    function popoutCardFor() { return null }
  }

  Timer {
    id: driverTimer
    interval: 50
    repeat: true
    onTriggered: root.step()
  }

  function advance(nextStage) {
    stage = nextStage
    ticks = 0
  }

  function step() {
    ticks++
    if (ticks > 200) {
      fail("timed out at stage " + stage)
      finish()
      return
    }

    // Stage 0: mounted without bar (as Bar.qml registryLoader does initially).
    if (stage === 0) {
      if (ticks < 4) return
      assertTrue(agentsPanel !== null && usageItem !== null && refreshTimer !== null && limitsRetryTimer !== null,
        "agents panel, usage Main, refreshTimer, and limitsRetry mounted")
      if (!agentsPanel || !usageItem || !refreshTimer || !limitsRetryTimer) { finish(); return }
      assertEqual(agentsPanel.awaitingBatteryService, true, "awaits battery service while bar is null")
      assertEqual(usageItem.backgroundRefreshPaused, true, "background refresh paused while bar is null")
      assertEqual(refreshTimer.running, false, "refreshTimer stopped while bar is null")
      assertEqual(lineCount(), 0, "no update spawned while bar is null")

      agentsPanel.bar = mockBar
      advance(1)
      return
    }

    // Stage 1: bar attached, omarchy.battery enabled but not yet registered.
    if (stage === 1) {
      if (ticks < 4) return
      assertEqual(agentsPanel.batteryService, null, "batteryService still null before registration")
      assertEqual(agentsPanel.awaitingBatteryService, true, "awaits enabled battery service before registration")
      assertEqual(usageItem.backgroundRefreshPaused, true, "background refresh paused before battery registers")
      assertEqual(refreshTimer.running, false, "refreshTimer stopped before battery registers")
      assertEqual(lineCount(), 0, "no update spawned before battery registers")

      var batteryComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/battery/Service.qml", Component.PreferSynchronous)
      assertEqual(batteryComp.status, Component.Ready, "battery Service.qml compiles: " + batteryComp.errorString())
      if (batteryComp.status !== Component.Ready) { finish(); return }
      batterySvc = batteryComp.createObject(host, { shell: mockShell })
      mockShell.services = ({ "omarchy.battery": batterySvc })
      advance(2)
      return
    }

    // Stage 2: omarchy.battery registered, initial busctl read still blocked on gate.
    if (stage === 2) {
      if (ticks < 4) return
      assertEqual(agentsPanel.batteryService, batterySvc, "agents panel receives registered batteryService")
      assertEqual(agentsPanel.awaitingBatteryService, false, "stops awaiting once batteryService registers")
      assertEqual(batterySvc.powerProfileResolved, false, "battery powerProfileResolved false while busctl is in flight")
      assertEqual(usageItem.backgroundRefreshPaused, true, "background refresh paused while initial busctl read is in flight")
      assertEqual(refreshTimer.running, false, "refreshTimer stopped while initial busctl read is in flight")
      assertEqual(lineCount(), 0, "no update spawned while initial busctl read is in flight")

      busctlGateFile.setText("go\n")
      advance(3)
      return
    }

    // Stage 3: wait for stubbed busctl to resolve power-saver.
    if (stage === 3) {
      if (!batterySvc.powerProfileResolved) return
      assertEqual(batterySvc.activePowerProfile, "power-saver", "startup read resolved power-saver")
      assertEqual(usageItem.backgroundRefreshPaused, true, "background refresh stays paused in power-saver")
      assertEqual(refreshTimer.running, false, "refreshTimer stays stopped in power-saver")
      advance(4)
      return
    }

    // Stage 4: confirm zero startup update in power-saver, wait for advising claude.json, then trigger on-demand refreshLimits().
    if (stage === 4) {
      if (ticks < 4) return
      if (usageItem.retryAgentIds.indexOf("claude") === -1) return
      assertEqual(lineCount(), 0, "zero startup updates spawned in power-saver")
      assertEqual(limitsRetryTimer.running, false, "limitsRetry stays stopped in power-saver even when claude advises retry")
      usageItem.refreshLimits()
      advance(5)
      return
    }

    // Stage 5: verify on-demand refreshLimits() ran with --limits-only and finished exiting.
    if (stage === 5) {
      if (!updateProc) {
        updateProc = findDescendant(usageItem, function(obj) {
          return obj && ("command" in obj) && ("running" in obj) && obj.command && obj.command[0] === "omarchy-agent-usage-update"
        })
      }
      var calls = readCalls()
      if (calls.length < 1) return
      if (updateProc && updateProc.running) return
      assertEqual(calls.length, 1, "on-demand refreshLimits spawned one update")
      assertEqual(calls[0], "call:--limits-only", "on-demand refreshLimits passed --limits-only")
      advance(6)
      return
    }

    // Stage 6: confirm limitsRetry stays stopped after reload in power-saver, then switch to balanced.
    if (stage === 6) {
      if (updateProc && updateProc.running) return
      if (ticks < 4) return
      assertEqual(limitsRetryTimer.running, false, "limitsRetry stays stopped after refresh in power-saver")
      assertEqual(lineCount(), 1, "no extra periodic refresh fired in power-saver")
      batterySvc.activePowerProfile = "balanced"
      assertEqual(usageItem.backgroundRefreshPaused, false, "background refresh resumes in balanced")
      assertEqual(refreshTimer.running, true, "refreshTimer starts in balanced")
      advance(7)
      return
    }

    // Stage 7: wait for catch-up background refresh in balanced, then switch back to power-saver.
    if (stage === 7) {
      if (lineCount() < 2) return
      assertEqual(readCalls()[1], "call:", "leaving power-saver runs a catch-up normal refresh")
      batterySvc.activePowerProfile = "power-saver"
      assertEqual(usageItem.backgroundRefreshPaused, true, "background refresh pauses again in power-saver")
      assertEqual(refreshTimer.running, false, "refreshTimer stops again in power-saver")
      assertEqual(limitsRetryTimer.running, false, "limitsRetry stops again in power-saver")
      finish()
    }
  }

  Component.onCompleted: {
    Style.reduceMotionOverride = true
    var panelComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/agents/Panel.qml", Component.PreferSynchronous)
    assertEqual(panelComp.status, Component.Ready, "agents Panel.qml compiles: " + panelComp.errorString())
    if (panelComp.status === Component.Ready) {
      // Mount without bar first, matching Bar.qml's registryLoader lifecycle.
      agentsPanel = panelComp.createObject(host)
      usageItem = findDescendant(agentsPanel, function(obj) {
        return obj && ("backgroundRefreshPaused" in obj) && ("refreshLimits" in obj)
      })
      if (usageItem) {
        refreshTimer = findDescendant(usageItem, function(obj) {
          return obj && ("triggeredOnStart" in obj) && obj.interval === 900000 && obj.repeat === true && obj.triggeredOnStart === true
        })
        limitsRetryTimer = findDescendant(usageItem, function(obj) {
          return obj && ("triggeredOnStart" in obj) && obj.interval === 30000 && obj.repeat === false
        })
      }
    }
    driverTimer.start()
  }
}
