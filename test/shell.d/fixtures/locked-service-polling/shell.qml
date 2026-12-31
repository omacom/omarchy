import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui
import "plugins/panels/vm" as Vm

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string updateCallsPath: Quickshell.env("OMARCHY_QML_TEST_UPDATE_CALLS")
  readonly property string updateGatePath: Quickshell.env("OMARCHY_QML_TEST_UPDATE_GATE")
  readonly property string hyprctlCallsPath: Quickshell.env("OMARCHY_QML_TEST_HYPRCTL_CALLS")
  readonly property string hyprctlModePath: Quickshell.env("OMARCHY_QML_TEST_HYPRCTL_MODE")
  readonly property string omamoxCallsPath: Quickshell.env("OMARCHY_QML_TEST_OMAMOX_CALLS")
  readonly property string omamoxModePath: Quickshell.env("OMARCHY_QML_TEST_OMAMOX_MODE")
  readonly property string omamoxGatePath: Quickshell.env("OMARCHY_QML_TEST_OMAMOX_GATE")
  readonly property string omamoxEventsPath: Quickshell.env("OMARCHY_QML_TEST_OMAMOX_EVENTS")
  readonly property string systemctlCallsPath: Quickshell.env("OMARCHY_QML_TEST_SYSTEMCTL_CALLS")

  property var failures: []
  property bool finished: false
  property int stage: 0
  property int ticks: 0
  property int inputDeviceChanges: 0

  property var updateSvc: null
  property var updateTimer: null
  property var notifSvc: null
  property var notifClock: null
  property var kbdWidget: null
  property var kbdRetryTimer: null
  property var kbdQueryProc: null

  property int hyprctlBefore: 0
  property int omamoxBefore: 0

  function fail(msg) { failures.push(String(msg)) }
  function assertTrue(ok, msg) { if (!ok) fail(msg) }
  function assertEqual(got, want, msg) {
    if (got !== want) fail(msg + " (expected " + want + ", got " + got + ")")
  }

  function findTimer(obj, intervalMs) {
    if (!obj || !obj.data) return null
    for (var i = 0; i < obj.data.length; i++) {
      var child = obj.data[i]
      if (child && ("interval" in child) && ("repeat" in child) && child.interval === intervalMs)
        return child
    }
    return null
  }

  function findProcess(obj, binary) {
    if (!obj || !obj.data) return null
    for (var i = 0; i < obj.data.length; i++) {
      var child = obj.data[i]
      if (child && ("command" in child) && ("running" in child) && child.command && child.command[0] === binary)
        return child
    }
    return null
  }

  function lineCount(fv) {
    fv.reload()
    var raw = String(fv.text() || "").trim()
    return raw === "" ? 0 : raw.split("\n").length
  }

  function makeCriticalNote(id, summary) {
    return Qt.createQmlObject('import QtQuick; QtObject { ' +
      'property int id: ' + id + '; property string appName: "LockTest"; ' +
      'property string appIcon: ""; property string desktopEntry: ""; property string image: ""; ' +
      'property string summary: ' + JSON.stringify(summary) + '; property string body: ""; ' +
      'property int urgency: 2; property real expireTimeout: 0; property var hints: ({}); ' +
      'property var actions: []; property bool tracked: false; signal closed(); ' +
      'function dismiss() { closed() } function expire() { closed() } }', root)
  }

  FileView { id: resultFile; path: root.resultPath; atomicWrites: true; blockWrites: true; printErrors: false }
  FileView { id: updateCallsFile; path: root.updateCallsPath; blockAllReads: true; printErrors: false }
  FileView { id: updateGateFile; path: root.updateGatePath; atomicWrites: true; blockWrites: true; printErrors: false }
  FileView { id: hyprctlCallsFile; path: root.hyprctlCallsPath; blockAllReads: true; printErrors: false }
  FileView { id: hyprctlModeFile; path: root.hyprctlModePath; atomicWrites: true; blockWrites: true; printErrors: false }
  FileView { id: omamoxCallsFile; path: root.omamoxCallsPath; blockAllReads: true; printErrors: false }
  FileView { id: omamoxModeFile; path: root.omamoxModePath; atomicWrites: true; blockWrites: true; printErrors: false }
  FileView { id: omamoxGateFile; path: root.omamoxGatePath; atomicWrites: true; blockWrites: true; printErrors: false }
  FileView { id: omamoxEventsFile; path: root.omamoxEventsPath; blockAllReads: true; printErrors: false }
  FileView { id: systemctlCallsFile; path: root.systemctlCallsPath; blockAllReads: true; printErrors: false }

  function finish() {
    if (finished) return
    finished = true
    driverTimer.stop()
    mockVmPanel.opened = false
    if (notifSvc) notifSvc.clearAll("dismissed", true)
    resultFile.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
    exitTimer.start()
  }

  Timer { id: exitTimer; interval: 50; onTriggered: Qt.quit() }
  Item { id: host }

  QtObject {
    id: mockPluginRegistry
    function inBar(id) { return id === "omarchy.system-update" }
  }

  QtObject {
    id: mockUpdateShell
    property bool sessionLocked: true
    property var pluginRegistry: mockPluginRegistry
    property string defaultBarId: "omarchy.bar"
    property string activeBarId: "omarchy.bar"
    property var shellConfig: ({ version: 1, rev: 0 })
  }

  QtObject {
    id: mockNotifShell
    property bool sessionLocked: false
    property var bar: null
    property var appLibrary: null
    property var bootIntro: QtObject { property bool startupPending: false }
  }

  QtObject {
    id: mockKbdBar
    property bool vertical: false
    property string position: "top"
    property bool barHidden: false
    property bool sessionLocked: true
    property int barSize: 28
    property string omarchyPath: root.rootPath
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color barForeground: "white"
    property color background: "black"
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    property var shell: null
    function barSizeFor() { return barSize }
    function run() {}
    function showTooltip() {}
    function hideTooltip() {}
    function requestPopout() {}
    function releasePopout() {}
    function registerClickTarget() {}
    function unregisterClickTarget() {}
  }

  QtObject {
    id: mockVmBar
    property bool sessionLocked: false
  }

  QtObject {
    id: mockVmPanel
    property bool opened: false
    property var bar: mockVmBar
    property var settings: ({})
  }

  Connections {
    target: InputDevices
    function onChanged() { root.inputDeviceChanges++ }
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

    // 1. system-update: pause on lock, defer retries, resume remaining interval
    if (stage === 0) {
      assertTrue(updateSvc !== null && updateTimer !== null, "system-update mounted")
      if (!updateSvc || !updateTimer) { finish(); return }

      assertEqual(updateTimer.running, false, "system-update timer stopped while locked")
      assertEqual(lineCount(updateCallsFile), 0, "system-update skips startup check while locked")
      updateSvc.refresh()
      assertEqual(updateSvc.refreshDeferred, true, "system-update defers refresh while locked")
      assertEqual(lineCount(updateCallsFile), 0, "system-update deferred refresh spawns nothing")

      mockUpdateShell.sessionLocked = false
      assertEqual(updateTimer.running, true, "system-update timer starts on unlock")
      advance(1)
      return
    }

    if (stage === 1) {
      if (lineCount(updateCallsFile) < 1 || updateSvc.lastCheckedMs === 0) return
      assertEqual(lineCount(updateCallsFile), 1, "system-update ran one catch-up check on unlock")
      assertEqual(updateSvc.updateAvailable, true, "system-update recorded exit 0")

      mockUpdateShell.sessionLocked = true
      assertEqual(updateTimer.running, false, "system-update timer stops on re-lock after restart()")

      updateSvc.lastCheckedMs = Date.now() - (updateSvc.checkIntervalMs - 5000)
      mockUpdateShell.sessionLocked = false
      assertEqual(updateTimer.running, true, "system-update timer resumes on fresh unlock")
      assertTrue(updateTimer.interval >= 1000 && updateTimer.interval <= 6000,
        "system-update fresh unlock arms remaining interval (got " + updateTimer.interval + ")")
      advance(2)
      return
    }

    if (stage === 2) {
      if (ticks < 4) return
      assertEqual(lineCount(updateCallsFile), 1, "system-update fresh unlock spawns no extra check")

      mockUpdateShell.sessionLocked = true
      assertEqual(updateTimer.interval, updateSvc.checkIntervalMs, "system-update lock restores checkIntervalMs")

      // Trigger call 1 (held on gate, exits 2), queue retryOnFailure, then lock.
      updateSvc.lastCheckedMs = Date.now() - updateSvc.checkIntervalMs
      mockUpdateShell.sessionLocked = false
      advance(3)
      return
    }

    if (stage === 3) {
      if (lineCount(updateCallsFile) < 2) return
      updateSvc.refresh()
      mockUpdateShell.sessionLocked = true
      updateGateFile.setText("1\n")
      advance(4)
      return
    }

    if (stage === 4) {
      if (!updateSvc.refreshDeferred) return
      if (ticks < 5) return
      assertEqual(lineCount(updateCallsFile), 2, "system-update does not retry failed check while locked")
      mockUpdateShell.sessionLocked = false
      advance(5)
      return
    }

    if (stage === 5) {
      if (lineCount(updateCallsFile) < 3 || updateSvc.updateAvailable) return
      assertEqual(lineCount(updateCallsFile), 3, "system-update runs one deferred retry on unlock")

      mockUpdateShell.sessionLocked = true
      updateSvc.clear()
      assertEqual(updateTimer.running, false, "system-update clear() while locked keeps timer stopped")
      mockUpdateShell.sessionLocked = false
      advance(6)
      return
    }

    if (stage === 6) {
      if (ticks < 4) return
      assertEqual(lineCount(updateCallsFile), 3, "system-update clear() while locked prevents stale unlock check")

      // 2. notifications: pause 20s ageClock while locked even with sticky toast
      assertTrue(notifSvc !== null && notifClock !== null, "notifications service mounted")
      if (!notifSvc || !notifClock) { finish(); return }
      assertEqual(notifClock.running, false, "notifications clock starts stopped")
      notifSvc.handleNotification(makeCriticalNote(1, "Sticky alert"))
      advance(7)
      return
    }

    if (stage === 7) {
      if (!notifClock.running) return
      mockNotifShell.sessionLocked = true
      assertEqual(notifClock.running, false, "notifications clock pauses while locked")
      notifSvc.nowTick = 1
      mockNotifShell.sessionLocked = false
      assertEqual(notifClock.running, true, "notifications clock resumes on unlock")
      advance(8)
      return
    }

    if (stage === 8) {
      if (notifSvc.nowTick <= 1000) return
      notifSvc.clearAll("dismissed", true)
      advance(9)
      return
    }

    if (stage === 9) {
      if (notifClock.running) return
      assertEqual(notifClock.running, false, "notifications clock stops when toasts clear")

      // 3. KeyboardLayout: pause before bar assignment and while locked or hidden
      assertTrue(kbdWidget !== null && kbdRetryTimer !== null, "KeyboardLayout mounted")
      if (!kbdWidget || !kbdRetryTimer) { finish(); return }
      assertEqual(kbdRetryTimer.running, false, "KeyboardLayout retryTimer stopped before bar assignment")
      assertEqual(lineCount(hyprctlCallsFile), 0, "KeyboardLayout skips startup hyprctl before bar assignment")

      kbdWidget.bar = mockKbdBar
      assertEqual(kbdRetryTimer.running, false, "KeyboardLayout retryTimer stays stopped on locked bar")
      assertEqual(lineCount(hyprctlCallsFile), 0, "KeyboardLayout skips hyprctl when attached to locked bar")

      hyprctlModeFile.setText("settled\n")
      mockKbdBar.sessionLocked = false
      advance(10)
      return
    }

    if (stage === 10) {
      if (kbdWidget.keyboardName === "" || inputDeviceChanges < 2 || (kbdQueryProc && kbdQueryProc.running)) return
      hyprctlBefore = lineCount(hyprctlCallsFile)
      mockKbdBar.sessionLocked = true
      assertEqual(kbdRetryTimer.running, false, "KeyboardLayout retryTimer stays stopped when locked")
      mockKbdBar.sessionLocked = false
      mockKbdBar.barHidden = true
      mockKbdBar.barHidden = false
      advance(11)
      return
    }

    if (stage === 11) {
      if (ticks < 4) return
      assertEqual(lineCount(hyprctlCallsFile), hyprctlBefore, "KeyboardLayout settled toggle spawns no hyprctl")

      // Event while barHidden defers one refresh until shown.
      mockKbdBar.barHidden = true
      kbdWidget.refresh()
      assertEqual(lineCount(hyprctlCallsFile), hyprctlBefore, "KeyboardLayout defers refresh while barHidden")
      mockKbdBar.barHidden = false
      advance(12)
      return
    }

    if (stage === 12) {
      if (lineCount(hyprctlCallsFile) <= hyprctlBefore) return
      assertEqual(lineCount(hyprctlCallsFile), hyprctlBefore + 1, "KeyboardLayout catches up once when shown")

      // 4. VM singleton: pause timers, fallback, auto-start, and queued refresh while locked
      Vm.Service.panel = mockVmPanel
      mockVmPanel.opened = true
      advance(13)
      return
    }

    if (stage === 13) {
      if (!Vm.Service.daemonRunning || lineCount(omamoxCallsFile) < 1) return
      assertEqual(Vm.Service.panelOpen, true, "vm panelOpen is true when open and unlocked")

      // Hold a failing status check, arm settle/delayed timers, queue a refresh, then lock.
      omamoxModeFile.setText("hold_fail\n")
      omamoxBefore = lineCount(omamoxCallsFile)
      Vm.Service.kickSettle()
      Vm.Service.refresh()
      advance(14)
      return
    }

    if (stage === 14) {
      if (lineCount(omamoxCallsFile) <= omamoxBefore) return
      assertEqual(Vm.Service.pollingTimersRunning, true, "vm polling timers active before lock")
      Vm.Service.refresh()
      mockVmBar.sessionLocked = true
      assertEqual(Vm.Service.panelOpen, false, "vm panelOpen turns false on lock")
      assertEqual(Vm.Service.pollingTimersRunning, false, "vm stops openRefreshTimer, delayedRefresh, and settleTimer on lock")
      omamoxGateFile.setText("hold_fail\n")
      advance(15)
      return
    }

    if (stage === 15) {
      if (lineCount(omamoxEventsFile) < 1) return
      if (ticks < 4) return
      assertEqual(Vm.Service.pollingTimersRunning, false, "vm timers stay stopped after locked failure")
      assertEqual(lineCount(omamoxCallsFile), omamoxBefore + 1, "vm locked failure spawns no fallback or queued refresh")

      // Unlock while open catches up once; hold an offline response until locked so
      // daemonRunning becomes false while locked, exercising the auto-start guard.
      omamoxModeFile.setText("hold_offline\n")
      omamoxBefore = lineCount(omamoxCallsFile)
      mockVmBar.sessionLocked = false
      advance(16)
      return
    }

    if (stage === 16) {
      if (lineCount(omamoxCallsFile) <= omamoxBefore) return
      assertEqual(lineCount(omamoxCallsFile), omamoxBefore + 1, "vm unlock catches up once while panel open")
      mockVmBar.sessionLocked = true
      omamoxGateFile.setText("hold_offline\n")
      advance(17)
      return
    }

    if (stage === 17) {
      if (lineCount(omamoxEventsFile) < 2 || Vm.Service.daemonRunning) return
      if (ticks < 4) return
      assertEqual(Vm.Service.daemonRunning, false, "vm recorded offline status while locked")
      assertEqual(lineCount(systemctlCallsFile), 0, "vm offline exit while locked does not auto-start omamox.service")

      // Closing while locked then unlocking spawns nothing.
      omamoxModeFile.setText("ok\n")
      mockVmPanel.opened = false
      omamoxBefore = lineCount(omamoxCallsFile)
      mockVmBar.sessionLocked = false
      advance(18)
      return
    }

    if (stage === 18) {
      if (ticks < 4) return
      assertEqual(lineCount(omamoxCallsFile), omamoxBefore, "vm closed while locked spawns nothing on unlock")

      // Opening while locked spawns nothing until unlock, then catches up once.
      mockVmBar.sessionLocked = true
      mockVmPanel.opened = true
      assertEqual(Vm.Service.panelOpen, false, "vm opened while locked keeps panelOpen false")
      advance(19)
      return
    }

    if (stage === 19) {
      if (ticks < 4) return
      assertEqual(lineCount(omamoxCallsFile), omamoxBefore, "vm opened while locked spawns nothing")
      mockVmBar.sessionLocked = false
      advance(20)
      return
    }

    if (stage === 20) {
      if (lineCount(omamoxCallsFile) <= omamoxBefore) return
      assertEqual(lineCount(omamoxCallsFile), omamoxBefore + 1, "vm opened while locked catches up once on unlock")
      assertEqual(Vm.Service.panelOpen, true, "vm panelOpen turns true after unlocking opened panel")
      finish()
    }
  }

  Component.onCompleted: {
    Style.reduceMotionOverride = true

    var updateComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/system-update/Service.qml", Component.PreferSynchronous)
    assertEqual(updateComp.status, Component.Ready, "system-update compiles: " + updateComp.errorString())
    if (updateComp.status === Component.Ready) {
      updateSvc = updateComp.createObject(host, { shell: mockUpdateShell })
      updateTimer = findTimer(updateSvc, updateSvc.checkIntervalMs)
    }

    var notifComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/notifications/Service.qml", Component.PreferSynchronous)
    assertEqual(notifComp.status, Component.Ready, "notifications compiles: " + notifComp.errorString())
    if (notifComp.status === Component.Ready) {
      notifSvc = notifComp.createObject(host, { shell: mockNotifShell })
      notifClock = findTimer(notifSvc, 20000)
    }

    var kbdComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/KeyboardLayout.qml", Component.PreferSynchronous)
    assertEqual(kbdComp.status, Component.Ready, "KeyboardLayout compiles: " + kbdComp.errorString())
    if (kbdComp.status === Component.Ready) {
      // Mount without bar first (as Bar.qml does) to verify no pre-bar hyprctl runs.
      kbdWidget = kbdComp.createObject(host)
      kbdRetryTimer = findTimer(kbdWidget, 10000)
      kbdQueryProc = findProcess(kbdWidget, "hyprctl")
    }

    driverTimer.start()
  }
}
