import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import "mocks"
import qs.Commons
import qs.Ui

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string callsPath: Quickshell.env("OMARCHY_QML_TEST_CALLS")

  property var failures: []
  property bool finished: false
  property var screenTitle: null
  property var weatherLockedAtStart: null
  property var buttonItem: null
  property var multiSelectItem: null
  property int stage: 0
  property int ticks: 0
  property int callsBeforeLock: 0
  property int curlStarts: 0

  function reconnect() {
    NetworkMock.connectivity = NetworkConnectivity.Limited
    assertEqual(weatherLockedAtStart.online, false, "limited connectivity marks weather offline")
    NetworkMock.connectivity = NetworkConnectivity.Full
    assertEqual(weatherLockedAtStart.online, true, "full connectivity reaches weather")
  }

  // A process can start long before its curl stub gets scheduled to log the call.
  function watchProcess(proc) {
    function countStart() {
      if (proc.running && proc.command[0] === "curl") root.curlStarts++
    }
    countStart()
    proc.runningChanged.connect(countStart)
  }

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
    if (node.children) lists.push(node.children)
    if (node.resources) lists.push(node.resources)
    if (node.data) lists.push(node.data)
    if (node.contentItem && node.contentItem.length !== undefined) lists.push(node.contentItem)
    else if (node.contentItem) lists.push([node.contentItem])
    for (var i = 0; i < lists.length; i++) {
      for (var j = 0; j < lists[i].length; j++) {
        var hit = findDescendant(lists[i][j], predicate, seen)
        if (hit) return hit
      }
    }
    return null
  }

  function curlCallCount() {
    callsFile.reload()
    var raw = (callsFile.text() || "").trim()
    return raw ? raw.split(/\r?\n/).length : 0
  }

  function finish() {
    if (finished) return
    finished = true
    driverTimer.stop()
    testWindow.visible = false
    Style.reduceMotionOverride = false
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
    id: callsFile
    path: root.callsPath
    blockAllReads: true
    printErrors: false
  }

  QtObject {
    id: mockShell
    property bool sessionLocked: false
    function firstPartyServiceFor(id) { return null }
  }

  component TestBar: QtObject {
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
    function run(command) {}
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function requestPopout(owner) {}
    function releasePopout(owner) {}
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
    function switchPanelFrom(owner, dir) { return false }
  }

  TestBar { id: mockBar }
  TestBar { id: lockedStartBar; sessionLocked: true }

  PanelWindow {
    id: testWindow
    visible: false
    implicitWidth: 400
    implicitHeight: 300
    color: "black"

    Item {
      id: windowHost
      anchors.fill: parent
    }
  }

  Item { id: anchorStub; width: 20; height: 20 }

  Timer {
    id: driverTimer
    interval: 100
    repeat: true
    onTriggered: root.step()
  }

  function timerOf(item, intervalMs) {
    return findDescendant(item, function(n) {
      return ("interval" in n) && ("repeat" in n) && ("running" in n)
        && (intervalMs === undefined || n.interval === intervalMs)
    })
  }

  function step() {
    ticks++
    if (ticks > 120) {
      fail("timed out at stage " + stage
        + " calls=" + curlCallCount()
        + " settled=" + (weatherLockedAtStart ? weatherLockedAtStart.startupSettled : "null")
        + " locked=" + (weatherLockedAtStart ? weatherLockedAtStart.sessionLocked : "null")
        + " det=" + (weatherLockedAtStart ? weatherLockedAtStart.detectingLocation : "null")
        + " rep=" + (weatherLockedAtStart ? !!weatherLockedAtStart.report : "null")
        + " daily=" + (weatherLockedAtStart ? !!weatherLockedAtStart.dailyForecastReport : "null")
        + " locQ=" + (weatherLockedAtStart ? weatherLockedAtStart.locationQuery : "null"))
      finish()
      return
    }

    if (stage === 0) {
      // Wait for ScreenTitle's omarchy-version process to make it visible.
      if (!screenTitle || !screenTitle.visible) return
      var stTimer = timerOf(screenTitle, 5000)
      assertTrue(stTimer !== null, "ScreenTitle exposes its 5s meminfo Timer")
      if (stTimer) {
        assertEqual(stTimer.running, true, "ScreenTitle timer runs while unlocked and visible")
        mockBar.sessionLocked = true
        assertEqual(stTimer.running, false, "ScreenTitle timer pauses when sessionLocked is true")
        mockBar.sessionLocked = false
        assertEqual(stTimer.running, true, "ScreenTitle timer resumes on unlock")
        mockBar.barHidden = true
        assertEqual(stTimer.running, false, "ScreenTitle timer pauses when barHidden is true")
        mockBar.barHidden = false
        assertEqual(stTimer.running, true, "ScreenTitle timer resumes when bar is shown")
      }

      // Verify Button RotationAnimation respects item and window visibility.
      assertTrue("iconSpinRunning" in buttonItem, "Button exposes iconSpinRunning")
      testWindow.visible = false
      buttonItem.visible = true
      buttonItem.iconSpinning = true
      assertEqual(buttonItem.iconSpinRunning, false, "Button spinner stays stopped while its window is hidden")
      testWindow.visible = true
      assertEqual(buttonItem.iconSpinRunning, true, "Button spinner runs while its window and item are visible")
      buttonItem.visible = false
      assertEqual(buttonItem.iconSpinRunning, false, "Button spinner pauses when the button item is hidden")
      buttonItem.visible = true
      assertEqual(buttonItem.iconSpinRunning, true, "Button spinner resumes when visible again")
      testWindow.visible = false
      assertEqual(buttonItem.iconSpinRunning, false, "Button spinner pauses when its window hides again")
      buttonItem.iconSpinning = false

      // Verify MultiSelect RotationAnimator respects popup and window visibility.
      var msPopup = findDescendant(multiSelectItem, function(n) {
        return ("closePolicy" in n) && ("opened" in n) && ("open" in n)
      })
      assertTrue(msPopup !== null && ("loadingSpinnerRunning" in multiSelectItem), "MultiSelect exposes its popup and loadingSpinnerRunning")
      if (msPopup) {
        testWindow.visible = true
        multiSelectItem.loadingOptions = true
        assertEqual(multiSelectItem.loadingSpinnerRunning, false, "MultiSelect spinner stays stopped while popup is closed")
        msPopup.open()
        assertEqual(multiSelectItem.loadingSpinnerRunning, true, "MultiSelect spinner runs while popup is open in a visible window")
        testWindow.visible = false
        assertEqual(multiSelectItem.loadingSpinnerRunning, false, "MultiSelect spinner pauses when parent window hides")
        testWindow.visible = true
        assertEqual(multiSelectItem.loadingSpinnerRunning, true, "MultiSelect spinner resumes when parent window returns")
        msPopup.close()
        assertEqual(multiSelectItem.loadingSpinnerRunning, false, "MultiSelect spinner pauses when popup closes mid-load")
        multiSelectItem.loadingOptions = false
        testWindow.visible = false
      }

      stage = 1
      ticks = 0
      return
    }

    if (stage === 1) {
      assertEqual(curlStarts, 0, "locked startup starts no curl process")
      assertEqual(curlCallCount(), 0, "weather panel started while locked spawns zero curl calls")
      var lockedTimer = findDescendant(weatherLockedAtStart, function(n) {
        return ("repeat" in n) && n.repeat === true && ("running" in n) && ("interval" in n) && n.interval >= 60000
      })
      assertTrue(lockedTimer !== null, "weather panel exposes its scheduled refreshTimer")
      if (lockedTimer) {
        assertEqual(lockedTimer.running, false, "weather refreshTimer is stopped while locked at startup")
      }
      // Verify explicit refresh/retry attempts while locked are deferred without spawning curl.
      weatherLockedAtStart.refresh()
      weatherLockedAtStart.detectLocation()
      weatherLockedAtStart.scheduleForecastRetry()
      weatherLockedAtStart.scheduleDailyForecastRetry()
      var retryRunning = findDescendant(weatherLockedAtStart, function(n) {
        return ("interval" in n) && n.interval === 2500 && ("running" in n) && n.running === true
      })
      assertEqual(retryRunning, null, "weather retry timers stay stopped while locked")
      assertEqual(weatherLockedAtStart.refreshDeferredWhileLocked, true, "weather marks refresh deferred while locked")

      stage = 2
      ticks = 0
      return
    }

    if (stage === 2) {
      assertEqual(curlStarts, 0, "locked refresh attempts start no curl process")
      assertEqual(curlCallCount(), 0, "manual refresh and location lookup stay deferred while locked")
      // Unlock: deferred startup refresh should now run curl.
      lockedStartBar.sessionLocked = false
      stage = 3
      ticks = 0
      return
    }

    if (stage === 3) {
      // Wait for the full unlock fetch chain (geo lookup + wttr + open-meteo)
      // to settle before recording the baseline for the short lock/unlock check.
      if (curlCallCount() === 0 || weatherLockedAtStart.refreshInFlight() || weatherLockedAtStart.detectingLocation
          || !weatherLockedAtStart.report || !weatherLockedAtStart.dailyForecastReport) return
      assertTrue(curlCallCount() > 0, "weather panel fetches on unlock after starting locked")
      assertEqual(weatherLockedAtStart.refreshDeferredWhileLocked, false, "weather clears deferred flag after unlock fetch")
      // Reconnecting while forecasts are fresh must neither refetch nor mark deferred.
      callsBeforeLock = curlCallCount()
      assertEqual(curlStarts, callsBeforeLock, "each started request reached the stub")
      var refreshBeforeReconnect = weatherLockedAtStart.lastScheduledRefreshMs
      reconnect()
      assertEqual(curlCallCount(), callsBeforeLock, "reconnecting with fresh forecasts does not spawn extra curl")
      assertEqual(weatherLockedAtStart.lastScheduledRefreshMs, refreshBeforeReconnect, "reconnecting with fresh forecasts preserves lastScheduledRefreshMs")

      // Lock again briefly, reconnect with fresh forecasts while locked, then
      // unlock well before refreshIntervalMs elapses.
      lockedStartBar.sessionLocked = true
      reconnect()
      assertEqual(weatherLockedAtStart.refreshDeferredWhileLocked, false, "reconnecting with fresh forecasts while locked does not defer a refresh")
      var wTimer = findDescendant(weatherLockedAtStart, function(n) {
        return ("repeat" in n) && n.repeat === true && ("running" in n) && ("interval" in n) && n.interval >= 1000
      })
      assertTrue(wTimer !== null && wTimer.running === false, "weather refreshTimer pauses when locked")
      lockedStartBar.sessionLocked = false
      assertTrue(weatherLockedAtStart.resumeIntervalMs > 0, "short unlock schedules remaining refresh interval instead of immediate refetch")
      stage = 4
      ticks = 0
      return
    }

    if (stage === 4) {
      assertEqual(curlStarts, callsBeforeLock, "short unlock starts no curl process")
      assertEqual(curlCallCount(), callsBeforeLock, "short lock/unlock within refresh interval does not spawn extra curl")

      // Reconnecting while locked with a missing/failed forecast must defer until unlock.
      lockedStartBar.sessionLocked = true
      weatherLockedAtStart.dailyForecastReport = null
      reconnect()
      assertEqual(weatherLockedAtStart.refreshDeferredWhileLocked, true, "reconnecting while locked with a missing forecast defers until unlock")
      assertEqual(curlStarts, callsBeforeLock, "deferred reconnect starts no curl process")
      assertEqual(curlCallCount(), callsBeforeLock, "deferred reconnect refresh does not spawn curl while locked")
      lockedStartBar.sessionLocked = false

      // Reconnect again before the in-flight requests finish under lock.
      lockedStartBar.sessionLocked = true
      reconnect()
      assertTrue(weatherLockedAtStart.connectivityRefreshPending, "reconnect waits for the active requests")
      stage = 5
      ticks = 0
      return
    }

    if (stage === 5) {
      if (weatherLockedAtStart.connectivityRefreshPending || curlCallCount() <= callsBeforeLock || weatherLockedAtStart.detectingLocation
          || !weatherLockedAtStart.report || !weatherLockedAtStart.dailyForecastReport) return
      assertTrue(curlCallCount() > callsBeforeLock, "unlocking after a deferred reconnect refreshes immediately")
      assertEqual(weatherLockedAtStart.refreshDeferredWhileLocked, false, "successful requests leave no reconnect work for unlock")
      lockedStartBar.sessionLocked = false
      assertTrue(weatherLockedAtStart.resumeIntervalMs > 0, "unlock keeps the fresh forecasts")

      // Simulate an overdue lock (longer than refreshIntervalMs), then unlock.
      lockedStartBar.sessionLocked = true
      if (!("lastScheduledRefreshMs" in weatherLockedAtStart)) {
        fail("weather cannot simulate an overdue refresh")
        finish()
        return
      }
      weatherLockedAtStart.lastScheduledRefreshMs = Date.now() - weatherLockedAtStart.refreshIntervalMs - 5000
      callsBeforeLock = curlCallCount()
      lockedStartBar.sessionLocked = false
      // If the clock changes mid-fetch, the pending reconnect must actually recheck.
      weatherLockedAtStart.lastScheduledRefreshMs = Date.now() + weatherLockedAtStart.refreshIntervalMs
      lockedStartBar.sessionLocked = true
      reconnect()
      assertTrue(weatherLockedAtStart.connectivityRefreshPending, "overdue refresh is still in flight")
      assertEqual(weatherLockedAtStart.refreshDeferredWhileLocked, false, "recheck waits for completion")
      stage = 6
      ticks = 0
      return
    }

    if (stage === 6) {
      if (weatherLockedAtStart.connectivityRefreshPending || curlCallCount() <= callsBeforeLock) return
      assertTrue(weatherLockedAtStart.refreshDeferredWhileLocked, "pending reconnect rechecks freshness after completion")
      assertTrue(curlCallCount() > callsBeforeLock, "overdue unlock triggers weather refresh immediately")
      assertEqual(weatherLockedAtStart.resumeIntervalMs, 0, "overdue unlock resets resumeIntervalMs")

      // Verify weather savingLocation spinner stays stopped when panel is closed.
      var kPanel = findDescendant(weatherLockedAtStart, function(n) {
        return ("ensureContent" in n) && ("loadedContent" in n)
      })
      assertTrue(kPanel !== null, "weather panel exposes its KeyboardPanel")
      if (kPanel) {
        kPanel.ensureContent()
        assertTrue("savingSpinnerRunning" in weatherLockedAtStart, "weather panel exposes savingSpinnerRunning")
        weatherLockedAtStart.savingLocation = true
        assertEqual(weatherLockedAtStart.savingSpinnerRunning, false, "weather savingLocation spinner stays stopped while panel is closed")
        weatherLockedAtStart.savingLocation = false
      }

      finish()
    }
  }

  Component.onCompleted: {
    Style.reduceMotionOverride = false

    var stComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/ScreenTitle.qml", Component.PreferSynchronous)
    assertEqual(stComp.status, Component.Ready, "ScreenTitle.qml compiles")
    if (stComp.status === Component.Ready) {
      screenTitle = stComp.createObject(windowHost, { bar: mockBar })
    }

    var btnComp = Qt.createComponent("file://" + rootPath + "/shell/Ui/Button.qml", Component.PreferSynchronous)
    assertEqual(btnComp.status, Component.Ready, "Button.qml compiles")
    if (btnComp.status === Component.Ready) {
      buttonItem = btnComp.createObject(windowHost, { iconText: "󰑐", text: "Sync" })
    }

    var msComp = Qt.createComponent("file://" + rootPath + "/shell/Ui/MultiSelect.qml", Component.PreferSynchronous)
    assertEqual(msComp.status, Component.Ready, "MultiSelect.qml compiles")
    if (msComp.status === Component.Ready) {
      multiSelectItem = msComp.createObject(windowHost, {
        width: 200,
        optionsCommand: ["true"],
        options: ["a", "b"]
      })
    }

    var wpComp = Qt.createComponent(Qt.resolvedUrl("weather/Panel.qml"), Component.PreferSynchronous)
    assertEqual(wpComp.status, Component.Ready, "weather/Panel.qml compiles")
    if (wpComp.status === Component.Ready) {
      // Match BarWidget.qml Loader ordering: create Panel before bar is
      // injected, verify pre-injection refresh calls stay paused, then assign
      // a locked bar synchronously as Loader.onLoaded does.
      weatherLockedAtStart = wpComp.createObject(windowHost, {
        anchorItem: anchorStub,
        settings: ({ refreshMinutes: 15 })
      })
      for (var proc of weatherLockedAtStart.resources) {
        if (proc instanceof Process) watchProcess(proc)
      }
      weatherLockedAtStart.connectivityRefreshPendingChanged.connect(function() {
        if (!weatherLockedAtStart.connectivityRefreshPending)
          assertTrue(!weatherLockedAtStart.refreshInFlight(), "reconnect waits for the last weather request")
      })
      assertEqual(weatherLockedAtStart.refreshPaused, true, "weather stays paused before bar is injected")
      weatherLockedAtStart.refresh()
      if (weatherLockedAtStart.runScheduledRefresh) weatherLockedAtStart.runScheduledRefresh()
      weatherLockedAtStart.bar = lockedStartBar
    }

    driverTimer.start()
  }
}
