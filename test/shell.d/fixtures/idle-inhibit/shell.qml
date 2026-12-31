import QtQuick
import Quickshell
import qs.Commons

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var failures: []
  property int checks: 0

  Item { id: host }

  function check(condition, message) {
    checks += 1
    if (!condition) failures.push(message)
  }

  function findChild(service, predicate, label) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (predicate(objects[i])) return objects[i]
    }
    throw new Error("Missing child: " + label)
  }

  function run() {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/idle/Service.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    var service = component.createObject(host, {
      shell: { idleConfig: { screensaver: 150, lock: 300 } }
    })
    if (!service) throw new Error(component.errorString())

    var idleMonitor = findChild(service, function(o) { return o.respectInhibitors !== undefined }, "IdleMonitor")
    var graceTimer = findChild(service, function(o) { return o.interval === service.appInhibitGraceMs && o.repeat === false }, "appInhibitGraceTimer")
    var launchGraceTimer = findChild(service, function(o) { return o.interval === 3000 && o.repeat === false }, "screensaverLaunchGraceTimer")
    // Collect both default-interval (1000ms) cycle timers in declaration order:
    // screensaverTimer, then lockTimer.
    var cycleTimers = []
    var processes = []
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      var o = objects[i]
      if (o.repeat === false && o.interval === 1000 && o.triggered !== undefined) cycleTimers.push(o)
      if (o.stdinEnabled !== undefined && o.signal !== undefined) processes.push(o)
    }
    if (cycleTimers.length < 2) throw new Error("Missing cycle timers")
    var screensaverTimer = cycleTimers[0]
    var lockTimer = cycleTimers[1]

    // Keep background helpers from spawning real desktop actions during the test.
    var screensaverProcess = processes[0]
    var screensaverStopProcess = processes[1]
    var lockProcess = processes[2]
    var wakeProcess = processes[3]
    var inhibitService = processes[4]
    if (inhibitService) inhibitService.running = false

    try {
      service.stayAwakeStateLoaded = true
      service.stayAwake = false

      check(service.monitorEnabled && service.idleEnabled, "idle starts enabled with no inhibits")
      check(idleMonitor.enabled, "IdleMonitor starts enabled")

      // 1. Brief inhibit (< appInhibitGraceMs) suppresses actions immediately
      // without disabling IdleMonitor or resetting elapsed idle time.
      service.applyAppInhibitors('{"inhibitors":[{"app":"chromium","reason":"Capturing"}]}')
      check(service.appInhibited && !service.idleEnabled, "brief inhibit immediately marks idleEnabled false")
      check(!service.sustainedAppInhibit && service.monitorEnabled && idleMonitor.enabled, "brief inhibit keeps IdleMonitor enabled so elapsed idle time is preserved")
      check(graceTimer.running, "brief inhibit arms the sustained-inhibit grace timer")

      // Clearing before the grace expires never disables IdleMonitor.
      service.applyAppInhibitors('{"inhibitors":[]}')
      check(!service.appInhibited && !service.sustainedAppInhibit && service.idleEnabled, "releasing a brief inhibit restores idleEnabled cleanly")
      check(!graceTimer.running && idleMonitor.enabled, "releasing a brief inhibit stops the grace timer and keeps IdleMonitor enabled")

      // 2. A lock deadline arriving during a brief inhibit is deferred rather
      // than firing during the inhibit or being dropped permanently.
      lockProcess.command = ["sleep", "10"]
      lockProcess.running = true
      wakeProcess.command = ["sleep", "10"]
      wakeProcess.running = true
      screensaverProcess.command = ["sleep", "10"]
      screensaverProcess.running = true
      screensaverStopProcess.command = ["sleep", "10"]
      screensaverStopProcess.running = true

      service.idledThisCycle = true
      service.applyAppInhibitors('{"inhibitors":[{"app":"chromium","reason":"Capturing"}]}')
      lockTimer.triggered()
      check(service.deferredLock && service.idledThisCycle, "lock deadline during a brief inhibit is deferred without firing")

      // User returning during a brief inhibit cancels the cycle and clears deferredLock.
      service.handleIdleChanged()
      check(!service.idledThisCycle && !service.deferredLock, "user activity during a brief inhibit cancels the cycle and clears deferred lock")
      service.applyAppInhibitors('{"inhibitors":[]}')
      service.resumeAfterBriefInhibit()
      check(!service.idledThisCycle && !service.deferredLock, "ending the brief inhibit after user return does not fire a stale lock")

      // 2b. If the user returned during screensaver launch grace while a brief
      // inhibit spanned the lock deadline, ending the inhibit wakes rather than locking.
      service.idledThisCycle = true
      service.screensaverStartedThisCycle = true
      launchGraceTimer.restart()
      service.applyAppInhibitors('{"inhibitors":[{"app":"chromium","reason":"Capturing"}]}')
      lockTimer.triggered()
      service.handleIdleChanged()
      check(service.idledThisCycle && service.deferredLock && launchGraceTimer.running, "activity during launch grace keeps cycle armed until the inhibit ends")
      service.applyAppInhibitors('{"inhibitors":[]}')
      service.resumeAfterBriefInhibit()
      check(!service.idledThisCycle && !service.screensaverStartedThisCycle && !service.deferredLock, "ending a brief inhibit with an active user during launch grace clears the cycle")
      check(service.lastEvent === "process-skip: wake already running", "ending a brief inhibit with an active user during launch grace wakes instead of locking (got: " + service.lastEvent + ")")

      service.idledThisCycle = true
      service.applyAppInhibitors('{"inhibitors":[{"app":"chromium","reason":"Capturing"}]}')
      screensaverTimer.triggered()
      lockTimer.triggered()
      check(service.deferredScreensaver && service.deferredLock, "both deadlines defer while the brief inhibit is active")
      service.shell = { idleConfig: { screensaver: 150, lock: 0 } }
      check(service.deferredScreensaver && !service.deferredLock, "disabling lock drops its deferred deadline")
      service.shell = { idleConfig: { screensaver: 150, lock: 150 } }
      service.shell = { idleConfig: { screensaver: 0, lock: 150 } }
      check(!service.deferredScreensaver && !service.deferredLock, "disabling the screensaver drops its deferred deadline without restoring lock")
      service.shell = { idleConfig: { screensaver: 150, lock: 300 } }
      service.applyAppInhibitors('{"inhibitors":[]}')
      service.resumeAfterBriefInhibit()

      // 3. A sustained inhibit (>= appInhibitGraceMs, e.g. video or presentation)
      // cancels any active cycle and disables IdleMonitor so the user gets a
      // full fresh timeout once the inhibit ends.
      service.idledThisCycle = true
      service.deferredLock = true
      service.applyAppInhibitors('{"inhibitors":[{"app":"firefox","reason":"Playing video"}]}')
      graceTimer.stop()
      graceTimer.triggered()
      check(service.sustainedAppInhibit && !service.monitorEnabled && !idleMonitor.enabled, "sustained inhibit disables IdleMonitor")
      check(!service.idledThisCycle && !service.deferredLock, "sustained inhibit cancels the active idle cycle and deferred deadlines")

      service.applyAppInhibitors('{"inhibitors":[]}')
      check(!service.sustainedAppInhibit && service.monitorEnabled && idleMonitor.enabled, "releasing a sustained inhibit re-enables IdleMonitor for a fresh countdown")

      // 4. Explicit Stay Awake still disables IdleMonitor immediately with no grace delay.
      service.applyStayAwake(true, false, "test")
      check(!service.monitorEnabled && !idleMonitor.enabled, "Stay Awake disables IdleMonitor immediately")
      service.applyStayAwake(false, false, "test")
      check(service.monitorEnabled && idleMonitor.enabled, "Allow Sleep re-enables IdleMonitor")
    } finally {
      for (var p = 0; p < processes.length; p++) {
        if (processes[p]) processes[p].running = false
      }
      graceTimer.stop()
      launchGraceTimer.stop()
      service.destroy()
    }
  }

  Timer {
    interval: 1
    running: true
    onTriggered: {
      try {
        root.run()
      } catch (error) {
        root.failures.push(String(error))
      }
      var payload = JSON.stringify({ ok: root.failures.length === 0, checks: root.checks, failures: root.failures })
      var quoted = "'" + payload.replace(/'/g, "'\\''") + "'"
      Quickshell.execDetached(["bash", "-c", "printf '%s' " + quoted + " > \"$1\"", "_", root.resultPath])
    }
  }
}
