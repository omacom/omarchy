import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string callsPath: Quickshell.env("OMARCHY_QML_TEST_CALLS")
  readonly property string gatePath: Quickshell.env("OMARCHY_QML_TEST_HOLD_GATE")

  property var failures: []
  property var service: null
  property var updateProc: null
  property var widgetA: null
  property var widgetB: null
  property int stage: 0
  property double prevCheckedMs: 0
  property int ticks: 0
  property int observedCalls: 0
  property bool finished: false

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function processOf(item) {
    for (var i = 0; i < item.data.length; i++) {
      var child = item.data[i]
      if (child && ("command" in child) && ("running" in child)) return child
    }
    return null
  }

  function syncCallCount() {
    var text = (callsFile.text() || "").trim()
    observedCalls = text ? text.split(/\r?\n/).length : 0
  }

  function finish() {
    if (finished) return
    finished = true
    pollTimer.stop()
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    })
    if (resultPath) resultFile.setText(payload)
  }

  FileView {
    id: resultFile
    path: root.resultPath
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: gateFile
    path: root.gatePath
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: callsFile
    path: root.callsPath
    blockLoading: true
    watchChanges: true
    printErrors: false
    onLoaded: root.syncCallCount()
    onFileChanged: reload()
  }

  Item { id: host }

  QtObject {
    id: mockPluginRegistry
    property bool inBarState: false
    function inBar(id) {
      return id === "omarchy.system-update" && inBarState
    }
  }

  QtObject {
    id: mockShell
    property var pluginRegistry: mockPluginRegistry
    property string defaultBarId: "omarchy.bar"
    property string activeBarId: "omarchy.bar"
    property var shellConfig: ({ version: 1, rev: 0 })
    function firstPartyServiceFor(id) {
      return id === "omarchy.system-update" ? root.service : null
    }
  }

  QtObject {
    id: mockBar
    property bool vertical: false
    property int barSize: 26
    property string omarchyPath: root.rootPath
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color barForeground: "white"
    property color background: "black"
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    property var shell: mockShell
    function run(command) {}
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function requestPopout(owner) {}
    function releasePopout(owner) {}
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
  }

  Timer {
    id: pollTimer
    interval: 25
    repeat: true
    running: false
    onTriggered: root.advance()
  }

  function advance() {
    ticks++
    if (ticks > 200) {
      fail("timed out in stage " + stage + " (observedCalls=" + observedCalls + ", running=" + (updateProc ? updateProc.running : "null") + ")")
      finish()
      return
    }

    if (stage === 1) {
      assertTrue(!service.widgetActive, "widgetActive stays false when removed from bar")
      assertTrue(!updateProc.running, "no process starts while widget is removed from bar")
      assertTrue(service.lastCheckedMs === 0, "no update check completes while widget is removed from bar")

      // Place widget in default bar and mount two BarWidget instances (2 monitors).
      mockPluginRegistry.inBarState = true
      mockShell.shellConfig = ({ version: 1, rev: 1 })
      assertTrue(service.widgetActive, "widgetActive becomes true when added to bar")

      var widgetComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/system-update/BarWidget.qml", Component.PreferSynchronous)
      assertTrue(widgetComp.status === Component.Ready, "BarWidget.qml loads: " + widgetComp.errorString())
      widgetA = widgetComp.createObject(host, { bar: mockBar })
      widgetB = widgetComp.createObject(host, { bar: mockBar })
      assertTrue(widgetA !== null && widgetB !== null, "two BarWidget instances mount")

      stage = 2
      return
    }

    if (stage === 2) {
      if (updateProc.running || service.lastCheckedMs === 0 || observedCalls < 1) {
        callsFile.reload()
        return
      }
      assertTrue(service.updateAvailable === true, "exit 0 sets updateAvailable true")
      assertTrue(!service.needsRefresh(), "needsRefresh is false right after successful check")
      assertTrue(widgetA.visible === true && widgetB.visible === true, "both monitor widgets become visible together")
      assertTrue(observedCalls === 1, "two BarWidgets share one startup check (got " + observedCalls + ")")

      // Trigger call 1 (exit 2 failure): must keep indicator visible and not advance lastCheckedMs.
      prevCheckedMs = service.lastCheckedMs
      service.refresh()
      stage = 3
      return
    }

    if (stage === 3) {
      if (updateProc.running || observedCalls < 2) {
        callsFile.reload()
        return
      }
      assertTrue(service.updateAvailable === true, "exit 2 preserves updateAvailable true")
      assertTrue(widgetA.visible === true && widgetB.visible === true, "exit 2 keeps both monitor widgets visible")
      assertTrue(service.lastCheckedMs === prevCheckedMs, "exit 2 does not advance lastCheckedMs")

      // Simulate an offline boot (lastCheckedMs === 0) before clear() so the assertion
      // proves clear() itself stamps freshness rather than inheriting call 0's timestamp.
      service.lastCheckedMs = 0
      assertTrue(service.needsRefresh(), "unchecked service needs refresh before clear()")
      service.clear()
      assertTrue(service.updateAvailable === false, "clear() sets updateAvailable false")
      assertTrue(widgetA.visible === false && widgetB.visible === false, "clear() hides both monitor widgets")
      assertTrue(service.lastCheckedMs > 0 && !service.needsRefresh(), "clear() stamps freshness and clears needsRefresh")

      // Stale and backward-clock timestamps require refresh.
      service.lastCheckedMs = Date.now() - service.checkIntervalMs
      assertTrue(service.needsRefresh(), "stale timestamp triggers needsRefresh")
      service.lastCheckedMs = Date.now() + 60000
      assertTrue(service.needsRefresh(), "backward clock jump triggers needsRefresh")

      // Trigger call 2 (held on gate, exits 2): call refresh() while in-flight to exercise retryOnFailure.
      service.refresh()
      stage = 4
      return
    }

    if (stage === 4) {
      if (observedCalls < 3) {
        callsFile.reload()
        return
      }
      assertTrue(updateProc.running, "call 2 is still in flight before gate release")
      service.refresh()
      assertTrue(service.retryOnFailure === true, "in-flight refresh() sets retryOnFailure")
      gateFile.setText("2\n")
      stage = 5
      return
    }

    if (stage === 5) {
      if (updateProc.running || service.needsRefresh() || observedCalls < 4) {
        callsFile.reload()
        return
      }
      assertTrue(service.updateAvailable === false, "retry call 3 (exit 1) completes and keeps updateAvailable false")
      assertTrue(service.retryOnFailure === false, "retryOnFailure clears after retry completes")
      assertTrue(observedCalls === 4, "expected 4 calls before bar toggle (got " + observedCalls + ")")

      // Removing from bar deactivates polling; switching to a replacement bar keeps it active
      // without triggering an extra check while fresh.
      mockPluginRegistry.inBarState = false
      mockShell.shellConfig = ({ version: 1, rev: 2 })
      assertTrue(!service.widgetActive, "removing from bar sets widgetActive false")

      mockShell.activeBarId = "acme.bar"
      assertTrue(service.widgetActive, "replacement bar sets widgetActive true")
      assertTrue(!updateProc.running, "replacement bar does not re-poll while fresh")

      service.refresh()
      stage = 6
      return
    }

    if (stage === 6) {
      if (observedCalls < 5) {
        callsFile.reload()
        return
      }
      assertTrue(updateProc.running, "the pre-update result is still in flight")
      service.clear()
      service.refresh()
      gateFile.setText("4\n")
      stage = 7
      return
    }

    if (stage === 7) {
      if (observedCalls < 6) {
        callsFile.reload()
        return
      }
      assertTrue(!service.updateAvailable, "a pre-update result cannot restore the cleared indicator")
      gateFile.setText("5\n")
      stage = 8
      return
    }

    if (stage === 8 && !updateProc.running) {
      assertTrue(service.updateAvailable && widgetA.visible && widgetB.visible, "the refresh queued after clear updates both widgets")
      finish()
    }
  }

  Component.onCompleted: {
    var serviceComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/system-update/Service.qml", Component.PreferSynchronous)
    assertTrue(serviceComp.status === Component.Ready, "Service.qml loads: " + serviceComp.errorString())
    if (serviceComp.status !== Component.Ready) {
      finish()
      return
    }

    service = serviceComp.createObject(host)
    assertTrue(service !== null, "Service.qml instantiates before shell injection")
    updateProc = processOf(service)
    assertTrue(updateProc !== null, "Service.qml owns a Process child")
    if (!updateProc) {
      finish()
      return
    }
    assertTrue(!service.widgetActive, "widgetActive is false while shell is null")
    assertTrue(!updateProc.running, "no process starts while shell is null")
    assertTrue(service.lastCheckedMs === 0 && service.needsRefresh(), "service starts unchecked")

    service.shell = mockShell
    stage = 1
    pollTimer.start()
  }
}
