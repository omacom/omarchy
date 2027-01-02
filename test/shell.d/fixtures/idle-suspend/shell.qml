import QtQuick
import Quickshell

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var failures: []
  property int checks: 0
  property var steps: []
  property var service: null
  property var deadline: null

  Item { id: host }

  function check(condition, message) {
    checks += 1
    if (!condition) failures.push(message)
  }

  function suspendTimer(service, interval) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (objects[i].running && objects[i].interval === interval) return objects[i]
    }
    return null
  }

  // Each service starts its first idle deadline after 10 minutes, so whoever
  // is at the desktop during the run can't start or end a cycle.
  function createService(idle) {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/idle/Service.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    var created = component.createObject(host, { shell: { shellConfig: { idle: idle } } })
    if (!created) throw new Error(component.errorString())
    return created
  }

  // Starts a cycle and brings its suspend deadline forward, so the real timer fires.
  function fireSuspendDeadlineSoon(pendingInterval) {
    service.startIdleCycle()
    deadline = suspendTimer(service, pendingInterval)
    check(deadline !== null, "the cycle sets a suspend deadline of " + pendingInterval + "ms")
    if (!deadline) return
    deadline.interval = 10
    deadline.restart()
  }

  function lockFirst() {
    service = createService({ screensaver: 0, lock: 600, suspend: 1800 })
    service.startIdleCycle()
    check(!service.idledThisCycle, "the lock ends the idle cycle")
    check(suspendTimer(service, 1200000) !== null, "the suspend deadline outlives the lock")

    service.handleActiveSignal()
    check(!suspendTimer(service, 1200000), "activity at the lock screen clears the suspend deadline")
    next()
  }

  function setSessionLocked(locked) {
    service.shell = { shellConfig: service.shell.shellConfig, sessionLocked: locked }
  }

  // The first deadline is 20 minutes away here and the full timeout 30, so the
  // interval tells a restarted countdown from the pending one.
  function sleepAndUnlockRestartCountdown() {
    service.handleHelperLine('{"sleeping": true}')
    check(!suspendTimer(service, 1800000), "a sleep sets no suspend deadline while the user is active")

    service.startIdleCycle()
    service.handleHelperLine('{"sleeping": true}')
    check(suspendTimer(service, 1800000) !== null, "a sleep restarts the pending suspend deadline with the full timeout")
    service.handleActiveSignal()

    service.startIdleCycle()
    setSessionLocked(true)
    check(suspendTimer(service, 1200000) !== null, "locking leaves the suspend deadline alone")
    setSessionLocked(false)
    check(suspendTimer(service, 1800000) !== null, "unlocking restarts the pending suspend deadline with the full timeout")
    service.handleActiveSignal()
    next()
  }

  // Runs the next step once the condition holds, or after 5 seconds, when that
  // step's own checks report what is missing.
  function waitUntil(condition) {
    waiter.condition = condition
    waiter.tries = 0
    waiter.restart()
  }

  // The stay-awake state loads asynchronously, and until it does the service is disabled.
  function waitForIdleEnabled() {
    waitUntil(function() { return service.stayAwakeStateLoaded })
  }

  function returnDuringScreensaverGrace() {
    // The screensaver comes first, so its launch grace is running when the deadline fires.
    service.destroy()
    service = createService({ screensaver: 600, lock: 1200, suspend: 1800 })
    next()
  }

  function fireDuringGrace() {
    check(service.idleEnabled, "the idle service is enabled before its deadline fires")
    fireSuspendDeadlineSoon(1200000)
    settle.restart()
  }

  // The screensaver is still running, so only the deadline firing can end the
  // cycle. Whether it also suspended shows in the stubbed systemctl's log, which
  // idle-test.sh checks.
  function startLockFirstService() {
    check(!service.idledThisCycle, "a deadline inside the screensaver launch grace fires and ends the cycle for the returned user")
    service.destroy()
    service = createService({ screensaver: 0, lock: 600, suspend: 1800 })
    next()
  }

  function fireAfterLock() {
    check(service.idleEnabled, "the idle service is enabled before its deadline fires")
    fireSuspendDeadlineSoon(1200000)
    next()
  }

  // idle-test.sh reads the stubbed systemctl's log as soon as this fixture ends,
  // and the log is only complete once that process has exited.
  function waitForSuspendCommand() {
    waitUntil(function() {
      return deadline && deadline.interval === 1800000 && !JSON.parse(service.statusJson()).processes.suspend
    })
  }

  function checkSuspendedAndRearmed() {
    check(deadline && deadline.running && deadline.interval === 1800000, "the fired deadline suspends and re-arms with the full timeout")
    next()
  }

  function next() {
    var step = steps.shift()
    if (!step) return finish()
    try {
      step()
    } catch (error) {
      failures.push(String(error))
      finish()
    }
  }

  function finish() {
    steps = []
    var payload = JSON.stringify({ ok: root.failures.length === 0, checks: root.checks, failures: root.failures })
    var quoted = "'" + payload.replace(/'/g, "'\\''") + "'"
    Quickshell.execDetached(["bash", "-c", "printf '%s' " + quoted + " > \"$1\"", "_", root.resultPath])
  }

  Timer {
    id: waiter
    interval: 50
    repeat: true
    property int tries: 0
    property var condition: null
    onTriggered: {
      tries += 1
      if (condition() || tries >= 100) {
        stop()
        root.next()
      }
    }
  }

  // Long enough for the shortened deadline to fire.
  Timer {
    id: settle
    interval: 300
    onTriggered: root.next()
  }

  Timer {
    interval: 1
    running: true
    onTriggered: {
      root.steps = [
        root.lockFirst, root.sleepAndUnlockRestartCountdown,
        root.returnDuringScreensaverGrace, root.waitForIdleEnabled, root.fireDuringGrace,
        root.startLockFirstService, root.waitForIdleEnabled, root.fireAfterLock,
        root.waitForSuspendCommand, root.checkSuspendedAndRearmed
      ]
      root.next()
    }
  }
}
