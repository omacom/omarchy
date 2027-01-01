import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import "./mocks"

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string callsPath: Quickshell.env("OMARCHY_QML_TEST_CALLS")
  readonly property string gatePath: Quickshell.env("OMARCHY_QML_TEST_HOLD_GATE")

  property var failures: []
  property var service: null
  property var updateProc: null
  property var retryTimer: null
  property var widgetA: null
  property var widgetB: null
  property int stage: 0
  property double prevCheckedMs: 0
  property int ticks: 0
  property int waitTicks: 0
  property int observedCalls: 0
  property bool finished: false

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function setStage(nextStage) {
    stage = nextStage
    ticks = 0
    waitTicks = 0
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
    property bool sessionLocked: false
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

      setStage(2)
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
      setStage(3)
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
      setStage(4)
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
      setStage(5)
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
      setStage(6)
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
      setStage(7)
      return
    }

    if (stage === 7) {
      if (observedCalls < 6) {
        callsFile.reload()
        return
      }
      assertTrue(!service.updateAvailable, "a pre-update result cannot restore the cleared indicator")
      gateFile.setText("5\n")
      setStage(8)
      return
    }

    if (stage === 8) {
      if (updateProc.running) return
      assertTrue(service.updateAvailable && widgetA.visible && widgetB.visible, "the refresh queued after clear updates both widgets")

      // Stage 9: failed startup check recovers via bounded retry (call 6 exits 2, call 7 exits 0).
      service.lastCheckedMs = 0
      service.updateAvailable = false
      service.retryDelaysMs = [40, 60]
      service.refresh()
      setStage(9)
      return
    }

    if (stage === 9) {
      if (updateProc.running || observedCalls < 8) {
        callsFile.reload()
        return
      }
      assertTrue(service.updateAvailable === true, "bounded retry recovers updateAvailable after exit 2")
      assertTrue(service.lastCheckedMs > 0, "bounded retry stamps lastCheckedMs after recovery")
      assertTrue(service.retryAttempt === 0, "successful retry resets retryAttempt")
      assertTrue(!retryTimer.running, "successful retry stops retryTimer")

      // Stage 10: persistent exit 2 stops strictly after retryDelaysMs.length retries.
      service.refresh()
      setStage(10)
      return
    }

    if (stage === 10) {
      callsFile.reload()
      if (updateProc.running || observedCalls < 11) return
      waitTicks++
      if (waitTicks < 8) return
      assertTrue(observedCalls === 11, "persistent exit 2 stops after retryDelaysMs.length retries (got " + observedCalls + ")")
      assertTrue(service.retryAttempt === 2, "exhausted retries record retryDelaysMs.length attempts")
      assertTrue(retryTimer.interval === 60, "final backoff step armed retryTimer with the last delay (got " + retryTimer.interval + ")")
      assertTrue(!retryTimer.running, "retryTimer stops once retries are exhausted")

      // Stage 11: clear() cancels a pending retryTimer.
      service.retryDelaysMs = [5000, 5000]
      service.refresh()
      setStage(11)
      return
    }

    if (stage === 11) {
      if (updateProc.running || observedCalls < 12) {
        callsFile.reload()
        return
      }
      assertTrue(retryTimer.running, "exit 2 arms retryTimer")
      assertTrue(retryTimer.interval === 5000, "exit 2 arms retryTimer with first delay (got " + retryTimer.interval + ")")
      assertTrue(service.retryAttempt === 1, "exit 2 advances retryAttempt to 1")
      service.clear()
      assertTrue(!retryTimer.running, "clear() stops pending retryTimer")
      assertTrue(service.retryAttempt === 0, "clear() resets retryAttempt")
      assertTrue(!service.refreshDeferred, "clear() keeps refreshDeferred false")
      assertTrue(!service.retryDeferred, "clear() keeps retryDeferred false")

      // Stage 12: locking while retryTimer is armed pauses retryTimer, sets retryDeferred,
      // and runs one catch-up check on unlock (call 12 exits 2, call 13 exits 0).
      service.refresh()
      setStage(12)
      return
    }

    if (stage === 12) {
      if (updateProc.running || observedCalls < 13) {
        callsFile.reload()
        return
      }
      assertTrue(retryTimer.running, "exit 2 arms retryTimer before lock")
      assertTrue(service.retryAttempt === 1, "retryAttempt is 1 before lock")
      mockShell.sessionLocked = true
      assertTrue(!service.pollingActive, "session lock deactivates pollingActive")
      assertTrue(!retryTimer.running, "session lock stops pending retryTimer")
      assertTrue(service.retryDeferred === true, "session lock defers pending retry into retryDeferred")
      assertTrue(!service.refreshDeferred, "session lock of retryTimer does not set refreshDeferred")

      mockShell.sessionLocked = false
      setStage(13)
      return
    }

    if (stage === 13) {
      if (updateProc.running || observedCalls < 14) {
        callsFile.reload()
        return
      }
      assertTrue(observedCalls === 14, "unlock runs one catch-up check for deferred retry (got " + observedCalls + ")")
      assertTrue(service.updateAvailable === true, "unlock catch-up check updates updateAvailable")
      assertTrue(!service.retryDeferred, "unlock catch-up clears retryDeferred")
      assertTrue(!service.refreshDeferred, "unlock catch-up keeps refreshDeferred false")
      assertTrue(service.retryAttempt === 0, "unlock catch-up resets retryAttempt")
      assertTrue(!retryTimer.running, "unlock catch-up leaves retryTimer stopped")

      // Stage 14-16: an in-flight check failing (exit 2) while locked without retryOnFailure
      // defers to unlock via retryDeferred without arming retryTimer (call 14 held/exits 2, call 15 exits 1).
      service.retryDelaysMs = [40, 60]
      service.refresh()
      setStage(14)
      return
    }

    if (stage === 14) {
      if (observedCalls < 15) {
        callsFile.reload()
        return
      }
      assertTrue(updateProc.running, "call 14 is in flight before lock")
      assertTrue(!service.retryOnFailure, "call 14 has no retryOnFailure queued")
      mockShell.sessionLocked = true
      gateFile.setText("14\n")
      setStage(15)
      return
    }

    if (stage === 15) {
      callsFile.reload()
      if (updateProc.running) return
      waitTicks++
      if (waitTicks < 6) return
      assertTrue(!retryTimer.running, "in-flight exit 2 while locked does not arm retryTimer")
      assertTrue(service.retryDeferred === true, "in-flight exit 2 while locked sets retryDeferred")
      assertTrue(!service.refreshDeferred, "in-flight exit 2 while locked does not set refreshDeferred")
      assertTrue(observedCalls === 15, "no retry spawns while session remains locked (got " + observedCalls + ")")

      mockShell.sessionLocked = false
      setStage(16)
      return
    }

    if (stage === 16) {
      if (updateProc.running || observedCalls < 16) {
        callsFile.reload()
        return
      }
      assertTrue(observedCalls === 16, "unlock runs one deferred check after in-flight locked exit 2 (got " + observedCalls + ")")
      assertTrue(service.updateAvailable === false, "unlock deferred check records exit 1")
      assertTrue(!service.retryDeferred, "unlock deferred check clears retryDeferred")
      assertTrue(!service.refreshDeferred, "unlock deferred check keeps refreshDeferred false")
      assertTrue(service.retryAttempt === 0, "unlock deferred check resets retryAttempt")
      assertTrue(!retryTimer.running, "unlock deferred check leaves retryTimer stopped")

      // Stage 17-19: an exhausted final retry failing (exit 2) while locked must NOT set
      // retryDeferred or refreshDeferred or spawn a spurious check on unlock (call 16 exits 2, call 17 held/exits 2).
      service.retryDelaysMs = [40]
      service.refresh()
      setStage(17)
      return
    }

    if (stage === 17) {
      if (observedCalls < 18) {
        callsFile.reload()
        return
      }
      assertTrue(updateProc.running, "final retry call 17 is in flight before lock")
      assertTrue(service.retryAttempt === 1, "final retry exhausted retryDelaysMs before lock")
      mockShell.sessionLocked = true
      gateFile.setText("17\n")
      setStage(18)
      return
    }

    if (stage === 18) {
      if (updateProc.running) return
      assertTrue(!retryTimer.running, "exhausted retry exiting while locked does not arm retryTimer")
      assertTrue(!service.retryDeferred, "exhausted retry exiting while locked does not set retryDeferred")
      assertTrue(!service.refreshDeferred, "exhausted retry exiting while locked does not set refreshDeferred")
      mockShell.sessionLocked = false
      setStage(19)
      return
    }

    if (stage === 19) {
      callsFile.reload()
      waitTicks++
      if (waitTicks < 6) return
      assertTrue(observedCalls === 18, "unlock after exhausted retry spawns no extra check (got " + observedCalls + ")")
      assertTrue(!retryTimer.running, "retryTimer stays stopped after unlock following exhausted retry")

      // Stage 20-21: armed retry -> lock -> drop offline -> unlock while offline spawns nothing
      // while lastCheckedMs is still fresh (call 18 exits 2).
      assertTrue(!service.needsRefresh(), "service is fresh before locked-offline retry test")
      NetworkMock.connectivity = NetworkConnectivity.Full
      service.retryDelaysMs = [5000, 5000]
      service.refresh()
      setStage(20)
      return
    }

    if (stage === 20) {
      if (updateProc.running || observedCalls < 19) {
        callsFile.reload()
        return
      }
      assertTrue(retryTimer.running, "call 18 exit 2 arms retryTimer")
      mockShell.sessionLocked = true
      assertTrue(!retryTimer.running, "lock stops retryTimer before offline transition")
      assertTrue(service.retryDeferred === true, "lock sets retryDeferred before offline transition")
      NetworkMock.connectivity = NetworkConnectivity.None
      assertTrue(service.offline === true, "NetworkConnectivity.None marks service offline")
      assertTrue(!service.retryDeferred, "going offline while locked cancels retryDeferred")
      mockShell.sessionLocked = false
      setStage(21)
      return
    }

    if (stage === 21) {
      callsFile.reload()
      waitTicks++
      if (waitTicks < 6) return
      assertTrue(observedCalls === 19, "unlocking offline after deferred retry spawns no check (got " + observedCalls + ")")
      assertTrue(!retryTimer.running, "retryTimer remains stopped after offline unlock")

      // Stage 22-24: in-flight exit 2 while locked -> drop offline -> unlock while offline
      // spawns nothing while fresh (call 19 held/exits 2).
      NetworkMock.connectivity = NetworkConnectivity.Full
      assertTrue(!service.needsRefresh(), "service stays fresh before in-flight locked-offline test")
      service.retryDelaysMs = [40, 60]
      service.refresh()
      setStage(22)
      return
    }

    if (stage === 22) {
      if (observedCalls < 20) {
        callsFile.reload()
        return
      }
      assertTrue(updateProc.running, "call 19 is in flight before lock")
      mockShell.sessionLocked = true
      gateFile.setText("19\n")
      setStage(23)
      return
    }

    if (stage === 23) {
      if (updateProc.running) return
      assertTrue(service.retryDeferred === true, "in-flight exit 2 while locked sets retryDeferred before offline")
      NetworkMock.connectivity = NetworkConnectivity.Limited
      assertTrue(service.offline === true, "NetworkConnectivity.Limited marks service offline")
      assertTrue(!service.retryDeferred, "Limited connectivity while locked cancels retryDeferred")
      mockShell.sessionLocked = false
      setStage(24)
      return
    }

    if (stage === 24) {
      callsFile.reload()
      waitTicks++
      if (waitTicks < 6) return
      assertTrue(observedCalls === 20, "unlocking offline after in-flight locked failure spawns no check (got " + observedCalls + ")")
      assertTrue(!retryTimer.running, "retryTimer stays stopped after Limited unlock")

      // Stage 25: explicit refresh() while locked survives a transient offline blip and runs on unlock (call 20 exits 0).
      mockShell.sessionLocked = true
      service.refresh()
      assertTrue(service.refreshDeferred === true, "explicit refresh() while locked sets refreshDeferred")
      assertTrue(!service.retryDeferred, "explicit refresh() while locked does not set retryDeferred")
      NetworkMock.connectivity = NetworkConnectivity.None
      assertTrue(service.refreshDeferred === true, "offline blip while locked preserves explicit refreshDeferred")
      NetworkMock.connectivity = NetworkConnectivity.Full
      mockShell.sessionLocked = false
      setStage(25)
      return
    }

    if (stage === 25) {
      if (updateProc.running || observedCalls < 21) {
        callsFile.reload()
        return
      }
      assertTrue(observedCalls === 21, "unlock after explicit refresh + offline blip runs one check (got " + observedCalls + ")")
      assertTrue(service.updateAvailable === true, "explicit unlock check records exit 0")
      assertTrue(!service.refreshDeferred && !service.retryDeferred, "explicit unlock check clears deferred flags")

      // Stage 26-27: unlocked Portal connectivity cancels armed retryTimer and suppresses new retries (calls 21 & 22 exit 2).
      service.retryDelaysMs = [5000, 5000]
      service.refresh()
      setStage(26)
      return
    }

    if (stage === 26) {
      if (updateProc.running || observedCalls < 22) {
        callsFile.reload()
        return
      }
      assertTrue(retryTimer.running, "call 21 exit 2 arms retryTimer while Full")
      NetworkMock.connectivity = NetworkConnectivity.Portal
      assertTrue(service.offline === true, "NetworkConnectivity.Portal marks service offline")
      assertTrue(!retryTimer.running, "Portal connectivity cancels armed retryTimer")
      assertTrue(service.retryAttempt === 0, "Portal connectivity resets retryAttempt")

      service.retryDelaysMs = [40, 60]
      service.refresh()
      setStage(27)
      return
    }

    if (stage === 27) {
      callsFile.reload()
      if (updateProc.running || observedCalls < 23) return
      waitTicks++
      if (waitTicks < 6) return
      assertTrue(observedCalls === 23, "exit 2 while Portal schedules no retries (got " + observedCalls + ")")
      assertTrue(!retryTimer.running, "retryTimer stays stopped while Portal")
      assertTrue(service.retryAttempt === 0, "retryAttempt stays 0 while Portal")

      // Stage 28: widgetActive = false cancels a pending retryTimer and resets retry state (call 23 exits 2).
      NetworkMock.connectivity = NetworkConnectivity.Unknown
      service.retryDelaysMs = [5000, 5000]
      service.refresh()
      setStage(28)
      return
    }

    if (stage === 28) {
      if (updateProc.running || observedCalls < 24) {
        callsFile.reload()
        return
      }
      assertTrue(retryTimer.running, "exit 2 arms retryTimer before widget removal")
      mockShell.activeBarId = "omarchy.bar"
      mockPluginRegistry.inBarState = false
      mockShell.shellConfig = ({ version: 1, rev: 3 })
      assertTrue(!service.widgetActive, "widgetActive becomes false when removed from bar")
      assertTrue(!retryTimer.running, "widgetActive=false stops pending retryTimer")
      assertTrue(service.retryAttempt === 0, "widgetActive=false resets retryAttempt")
      assertTrue(!service.retryDeferred, "widgetActive=false keeps retryDeferred false")
      assertTrue(!service.refreshDeferred, "widgetActive=false keeps refreshDeferred false")
      finish()
    }
  }

  Component.onCompleted: {
    // Mirror detached-DBus Unknown connectivity initially so stages 1-19 stay unchanged.
    NetworkMock.connectivity = NetworkConnectivity.Unknown

    var prodComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/system-update/Service.qml", Component.PreferSynchronous)
    assertTrue(prodComp.status === Component.Ready, "production Service.qml compiles: " + prodComp.errorString())

    var serviceComp = Qt.createComponent("ServiceUnderTest.qml", Component.PreferSynchronous)
    assertTrue(serviceComp.status === Component.Ready, "ServiceUnderTest.qml loads: " + serviceComp.errorString())
    if (serviceComp.status !== Component.Ready) {
      finish()
      return
    }

    service = serviceComp.createObject(host)
    assertTrue(service !== null, "Service.qml instantiates before shell injection")
    var children = Array.from(service.data)
    updateProc = children.find(child => child instanceof Process)
    retryTimer = children.find(child => child instanceof Timer && !child.repeat)
    assertTrue(!!updateProc, "Service.qml owns a Process child")
    assertTrue(!!retryTimer, "Service.qml owns a non-repeating retry Timer")
    if (!updateProc || !retryTimer) {
      finish()
      return
    }
    assertTrue(!service.widgetActive, "widgetActive is false while shell is null")
    assertTrue(!updateProc.running, "no process starts while shell is null")
    assertTrue(service.lastCheckedMs === 0 && service.needsRefresh(), "service starts unchecked")
    assertTrue(service.retryDelaysMs.length === 3
      && service.retryDelaysMs[0] === 60000
      && service.retryDelaysMs[1] === 120000
      && service.retryDelaysMs[2] === 300000,
      "default retry backoff schedule is 1m, 2m, 5m")

    service.shell = mockShell
    setStage(1)
    pollTimer.start()
  }
}
