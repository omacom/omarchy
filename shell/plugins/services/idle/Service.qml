import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import Quickshell.Wayland
import "IdleModel.js" as IdleModel
import qs.Commons

Item {
  id: root

  // Injected by omarchy-shell (the first-party service loader).
  property var shell: null

  readonly property string home: Quickshell.env("HOME")
  readonly property string stayAwakeStateDir: home + "/.local/state/omarchy/indicators"
  readonly property string stayAwakeStatePath: stayAwakeStateDir + "/stay-awake"
  readonly property int defaultScreensaverSeconds: 150
  readonly property int defaultLockSeconds: 300
  readonly property int blankedExitCode: 75
  readonly property var idleConfig: shell && shell.shellConfig && shell.shellConfig.idle
    ? shell.shellConfig.idle : (shell && shell.idleConfig ? shell.idleConfig : ({}))
  // Read shell.services first so this binding re-evaluates if omarchy.battery
  // registers after omarchy.idle.
  readonly property var batteryService: shell && shell.services && typeof shell.firstPartyServiceFor === "function"
    ? shell.firstPartyServiceFor("omarchy.battery") : null
  // UPower.onBattery stays false on an underpowered charger/dock even while the
  // battery is draining; check the display battery's discharging state as well.
  readonly property bool onBattery: UPower.onBattery === true
    || (!!UPower.displayDevice && UPower.displayDevice.isPresent
      && UPower.displayDevice.state === UPowerDeviceState.Discharging)
  readonly property string activePowerProfile: batteryService ? String(batteryService.activePowerProfile || "") : ""
  readonly property bool screensaverSuppressed: IdleModel.shouldSuppressScreensaver(onBattery, activePowerProfile)
  readonly property int configuredScreensaverSeconds: secondsFromConfig(idleConfig.screensaver, defaultScreensaverSeconds)
  readonly property int screensaverTimeoutSeconds: IdleModel.effectiveScreensaverTimeout(configuredScreensaverSeconds, screensaverSuppressed)
  readonly property int lockTimeoutSeconds: secondsFromConfig(idleConfig.lock, defaultLockSeconds)
  readonly property bool screensaverEnabled: screensaverTimeoutSeconds > 0
  readonly property bool lockEnabled: lockTimeoutSeconds > 0
  readonly property bool idleTimersEnabled: screensaverEnabled || lockEnabled
  // Keep IdleMonitor's timeout anchored to the configured timings so power
  // transitions do not recreate the Wayland notification and reset the elapsed
  // idle countdown toward lock.
  readonly property int firstIdleTimeoutSeconds: IdleModel.firstIdleTimeout(configuredScreensaverSeconds, lockTimeoutSeconds)
  readonly property int screensaverDelaySeconds: IdleModel.delayAfterFirstIdle(screensaverTimeoutSeconds, firstIdleTimeoutSeconds)
  readonly property int lockDelaySeconds: IdleModel.delayAfterFirstIdle(lockTimeoutSeconds, firstIdleTimeoutSeconds)
  readonly property bool idleEnabled: stayAwakeStateLoaded && !stayAwake && !appInhibited

  // A retimed IdleMonitor can reuse its notification's address and never rebind isIdle; pulsing it off sends the pointer through null.
  // While idle that pulse would read as the user coming back, so retiming waits until they have.
  function retimeIdleMonitor() {
    var timeout = Math.max(1, root.firstIdleTimeoutSeconds)
    if (idleMonitor.isIdle || idleMonitor.timeout === timeout) return

    idleMonitor.timeout = timeout
    if (root.idleEnabled && root.idleTimersEnabled) {
      root.logEvent("idle-monitor-rearm", "timeout=" + timeout)
      idleMonitorRearmTimer.restart()
    }
  }

  onFirstIdleTimeoutSecondsChanged: retimeIdleMonitor()

  property bool stayAwake: false
  property bool stayAwakeStateLoaded: false
  property bool hasPendingStayAwakePersist: false
  property bool pendingStayAwakePersist: false
  property bool idledThisCycle: false
  property bool screensaverStartedThisCycle: false
  property bool blanked: false
  property string lastEvent: "starting"
  property string lastEventAt: ""
  // Apps holding org.freedesktop.ScreenSaver inhibits. They suppress idle like
  // stay-awake without writing the user's stay-awake toggle.
  property var appInhibitors: []
  readonly property bool appInhibited: appInhibitors.length > 0

  function secondsFromConfig(value, fallback) {
    return IdleModel.secondsFromConfig(value, fallback)
  }

  function nowIso() {
    return new Date().toISOString()
  }

  function logEvent(event, details) {
    var suffix = details === undefined || details === null || details === "" ? "" : ": " + String(details)
    root.lastEventAt = nowIso()
    root.lastEvent = event + suffix
    console.log("omarchy idle " + root.lastEventAt + " " + root.lastEvent)
  }

  function runProcess(process, label, command) {
    if (process.running) {
      logEvent("process-skip", label + " already running")
      return false
    }
    logEvent("process-start", label + " " + command)
    process.command = ["bash", "-lc", command]
    process.running = true
    return true
  }

  function launchScreensaver() {
    root.screensaverStartedThisCycle = true
    screensaverLaunchGraceTimer.restart()
    runProcess(screensaverProcess, "screensaver", "[[ $(omarchy-shell lock isLocked 2>/dev/null) == \"true\" ]] || omarchy-launch-screensaver")
  }

  function lockSystem(reason) {
    logEvent("lock-system", reason || "requested")
    screensaverTimer.stop()
    lockTimer.stop()
    screensaverLaunchGraceTimer.stop()
    // screensaverStartedThisCycle is kept: when this only blanks, the wake must still stop the saver.
    root.idledThisCycle = false
    // With passwordless login the disk opens without a password anyway, so
    // only blank the displays and let the next input wake straight up. Not
    // with several people, or anyone at the keyboard would get this desktop.
    runProcess(lockProcess, "lock", "if [[ ! -e /etc/omarchy/people ]] && omarchy-security-passwordless-login --active; then omarchy-brightness-keyboard off; omarchy-brightness-display off; exit " + root.blankedExitCode + "; else omarchy-system-lock; fi")
  }

  // Nothing locked, so reopen the cycle: the next input runs the wake.
  function handleBlanked() {
    root.idledThisCycle = true
    root.blanked = true
    if (!idleMonitor.isIdle) userReturned()
  }

  function startIdleCycle() {
    if (root.idledThisCycle) {
      logEvent("idle-cycle-already-running")
      return
    }

    logEvent("idle-cycle-start", "screensaver=" + root.screensaverTimeoutSeconds + " lock=" + root.lockTimeoutSeconds)
    root.idledThisCycle = true
    root.screensaverStartedThisCycle = false

    // Set this cycle's deadlines once: a bound interval would restart a pending
    // timer from the moment shell.json changes, locking early or late.
    if (root.screensaverEnabled) {
      if (root.screensaverDelaySeconds === 0) launchScreensaver()
      else {
        screensaverTimer.interval = root.screensaverDelaySeconds * 1000
        screensaverTimer.restart()
      }
    }

    if (root.lockEnabled) {
      if (root.lockDelaySeconds === 0) lockSystem("lock-timeout-immediate")
      else {
        lockTimer.interval = root.lockDelaySeconds * 1000
        lockTimer.restart()
      }
    }
  }

  function cancelIdleCycle(reason) {
    logEvent("idle-cycle-cancel", reason || "requested")
    screensaverTimer.stop()
    lockTimer.stop()
    screensaverLaunchGraceTimer.stop()

    if (root.idledThisCycle) runProcess(wakeProcess, "wake", "omarchy-system-wake")

    root.idledThisCycle = false
    root.screensaverStartedThisCycle = false
    root.blanked = false
  }

  // Opening the lid lights the displays without counting as input, so restart
  // the idle timeout or they would stay lit until someone touches the machine.
  // A blank still in flight finds the monitor active and wakes by itself.
  function wakeBlanked() {
    if (!root.blanked && !lockProcess.running) return "active"

    var wasBlanked = root.blanked
    if (wasBlanked) userReturned()
    idleMonitorRearmTimer.restart()
    return wasBlanked ? "ok" : "active"
  }

  function handleActiveSignal() {
    if (!root.idledThisCycle) return

    // Starting the screensaver can make the compositor report activity, so the
    // launch grace ignores it.
    if (root.screensaverStartedThisCycle && screensaverLaunchGraceTimer.running) {
      logEvent("idle-monitor-active", "screensaver cycle remains armed")
      return
    }

    userReturned()
  }

  function userReturned() {
    // Input the screensaver never sees (a bound media key, a touchscreen) still means the user is back.
    if (root.screensaverStartedThisCycle) screensaverStopProcess.running = true
    cancelIdleCycle("activity")
  }

  function stopActiveScreensaver() {
    screensaverTimer.stop()
    screensaverLaunchGraceTimer.stop()
    if (root.screensaverStartedThisCycle || screensaverProcess.running) {
      root.screensaverStartedThisCycle = false
      if (screensaverProcess.running) screensaverProcess.running = false
      screensaverStopProcess.running = true
    }
  }

  function handleScreensaverExited() {
    // Closing while the user is active is a dismissal, even inside the launch grace.
    if (root.idleEnabled && root.idledThisCycle && root.screensaverStartedThisCycle && !idleMonitor.isIdle) {
      cancelIdleCycle("screensaver-dismissed")
    }
  }

  function handleIdleChanged() {
    logEvent("idle-monitor", idleMonitor.isIdle ? "idle" : "active")
    if (!root.idleEnabled || !root.idleTimersEnabled) return

    if (idleMonitor.isIdle) startIdleCycle()
    else handleActiveSignal()
  }

  function statusJson() {
    return JSON.stringify({
      enabled: root.idleEnabled,
      stayAwake: root.stayAwake,
      stayAwakeStateLoaded: root.stayAwakeStateLoaded,
      stayAwakeStatePath: root.stayAwakeStatePath,
      appInhibitors: root.appInhibitors,
      idle: idleMonitor.isIdle,
      inIdleCycle: root.idledThisCycle,
      screensaverStarted: root.screensaverStartedThisCycle,
      screensaver: root.screensaverTimeoutSeconds,
      screensaverConfigured: root.configuredScreensaverSeconds,
      screensaverSuppressed: root.screensaverSuppressed,
      onBattery: root.onBattery,
      powerProfile: root.activePowerProfile,
      lock: root.lockTimeoutSeconds,
      screensaverDelay: root.screensaverDelaySeconds,
      lockDelay: root.lockDelaySeconds,
      timers: {
        idleMonitorRearm: idleMonitorRearmTimer.running,
        screensaver: screensaverTimer.running,
        lock: lockTimer.running,
        screensaverLaunchGrace: screensaverLaunchGraceTimer.running
      },
      processes: {
        screensaver: screensaverProcess.running,
        lock: lockProcess.running,
        wake: wakeProcess.running
      },
      lastEvent: root.lastEvent,
      lastEventAt: root.lastEventAt
    })
  }

  function persistStayAwake(value) {
    var command = value
      ? "mkdir -p \"$HOME/.local/state/omarchy/indicators\" && touch \"$HOME/.local/state/omarchy/indicators/stay-awake\""
      : "rm -f \"$HOME/.local/state/omarchy/indicators/stay-awake\""

    if (stayAwakeStateWriter.running) {
      root.pendingStayAwakePersist = !!value
      root.hasPendingStayAwakePersist = true
      return
    }

    stayAwakeStateWriter.command = ["bash", "-lc", command]
    stayAwakeStateWriter.running = true
  }

  function refreshStayAwakeState() {
    if (!stayAwakeStateProbe.running) stayAwakeStateProbe.running = true
  }

  function applyStayAwake(value, persist, reason) {
    var enabled = !!value
    var changed = !root.stayAwakeStateLoaded || root.stayAwake !== enabled

    if (persist) persistStayAwake(enabled)

    root.stayAwake = enabled
    root.stayAwakeStateLoaded = true

    if (!changed) return enabled ? "disabled" : "enabled"

    logEvent("stay-awake", (enabled ? "enabled" : "disabled") + (reason ? " " + reason : ""))
    if (enabled) cancelIdleCycle("stay-awake")
    else Qt.callLater(root.handleIdleChanged)

    return enabled ? "disabled" : "enabled"
  }

  function setIdleEnabled(value) {
    return applyStayAwake(!value, true, "ipc")
  }

  function applyAppInhibitors(line) {
    var inhibitors
    try {
      inhibitors = JSON.parse(line).inhibitors
    } catch (error) {
      return
    }
    if (!Array.isArray(inhibitors)) return

    logEvent("app-inhibitors", inhibitors.map(function(inhibitor) { return inhibitor.app }).join(", ") || "none")
    root.appInhibitors = inhibitors
  }

  onAppInhibitedChanged: {
    if (appInhibited) {
      stopActiveScreensaver()
      cancelIdleCycle("app-inhibit")
    } else {
      Qt.callLater(root.handleIdleChanged)
    }
  }

  // Stop an active idle screensaver immediately if power drops to battery or
  // power-saver mid-cycle, while keeping the pending lock deadline intact.
  onScreensaverSuppressedChanged: {
    if (!screensaverSuppressed) return
    if (root.screensaverStartedThisCycle || screensaverProcess.running || screensaverTimer.running) {
      logEvent("screensaver-suppressed", root.onBattery ? "battery" : "power-saver")
    }
    stopActiveScreensaver()
    if (root.idledThisCycle && !idleMonitor.isIdle) {
      cancelIdleCycle("screensaver-suppressed")
    }
  }

  // With both timeouts at 0 the monitor stops reporting, so nothing else would end a running cycle.
  onIdleTimersEnabledChanged: if (!idleTimersEnabled) {
    stopActiveScreensaver()
    cancelIdleCycle("idle-timers-disabled")
  }

  IdleMonitor {
    id: idleMonitor
    enabled: root.idleEnabled && root.idleTimersEnabled && !idleMonitorRearmTimer.running
    respectInhibitors: true
    onIsIdleChanged: {
      root.handleIdleChanged()
      if (!isIdle) root.retimeIdleMonitor()
    }
  }

  Timer {
    id: idleMonitorRearmTimer
    interval: 150
    repeat: false
  }

  Timer {
    id: screensaverTimer
    repeat: false
    onTriggered: if (root.screensaverEnabled) root.launchScreensaver()
  }

  Timer {
    id: lockTimer
    repeat: false
    onTriggered: {
      if (!root.idleEnabled || !root.idledThisCycle || !root.lockEnabled) return
      // A deadline inside the launch grace must not lock a user who is already back.
      if (root.screensaverStartedThisCycle && screensaverLaunchGraceTimer.running && !idleMonitor.isIdle) root.userReturned()
      else root.lockSystem("lock-timeout")
    }
  }

  Timer {
    id: screensaverLaunchGraceTimer
    interval: 3000
    repeat: false
    onTriggered: {
      if (root.idleEnabled && root.idledThisCycle && root.screensaverStartedThisCycle && !idleMonitor.isIdle) root.userReturned()
    }
  }

  Process {
    id: screensaverProcess
    onExited: function(exitCode, exitStatus) {
      root.logEvent("process-exit", "screensaver exitCode=" + exitCode + " status=" + exitStatus)
      root.handleScreensaverExited()
    }
  }
  Process {
    id: screensaverStopProcess
    command: ["pkill", "-f", "[/]usr/lib/omarchy-screensaver/omarchy-screensaver|^(/bin/bash|quickshell -p) [^ ]*/omarchy-screensaver-run"]
  }
  Process {
    id: lockProcess
    onExited: function(exitCode, exitStatus) {
      root.logEvent("process-exit", "lock exitCode=" + exitCode + " status=" + exitStatus)
      if (exitCode === root.blankedExitCode) root.handleBlanked()
    }
  }
  Process {
    id: wakeProcess
    onExited: function(exitCode, exitStatus) { root.logEvent("process-exit", "wake exitCode=" + exitCode + " status=" + exitStatus) }
  }

  Process {
    id: screensaverInhibitService
    command: ["/usr/bin/python3", Quickshell.env("OMARCHY_PATH") + "/shell/plugins/services/idle/screensaver.py"]
    // The helper exits when this pipe closes, so it cannot outlive the shell.
    stdinEnabled: true
    running: true
    stdout: SplitParser {
      onRead: function(line) { root.applyAppInhibitors(line) }
    }
    onExited: function(exitCode, exitStatus) {
      root.logEvent("process-exit", "screensaver-inhibit exitCode=" + exitCode + " status=" + exitStatus)
      root.appInhibitors = []
      if (exitCode !== 78) screensaverInhibitRestart.restart()
    }
  }

  Timer {
    id: screensaverInhibitRestart
    interval: 5000
    repeat: false
    onTriggered: screensaverInhibitService.running = true
  }

  Process {
    id: stayAwakeStateProbe
    command: ["bash", "-c", "mkdir -p \"$HOME/.local/state/omarchy/indicators\"; if [[ -f $HOME/.local/state/omarchy/indicators/stay-awake ]]; then echo yes; else echo no; fi"]
    stdout: SplitParser {
      onRead: function(line) { root.applyStayAwake(String(line).trim() === "yes", false, "state-file") }
    }
    onExited: function() { stayAwakeStateDirWatcher.reload() }
  }

  Process {
    id: stayAwakeStateWriter
    onExited: function() {
      if (root.hasPendingStayAwakePersist) {
        var pending = root.pendingStayAwakePersist
        root.hasPendingStayAwakePersist = false
        root.persistStayAwake(pending)
        return
      }

      root.refreshStayAwakeState()
    }
  }

  FileView {
    id: stayAwakeStateDirWatcher
    path: root.stayAwakeStateDir
    watchChanges: true
    printErrors: false
    onFileChanged: root.refreshStayAwakeState()
  }

  Component.onCompleted: {
    logEvent("service-ready")
    retimeIdleMonitor()
    refreshStayAwakeState()
  }

  ShellIpc {
    target: "idle"

    function status(): string {
      return root.statusJson()
    }

    function debug(): string {
      return root.statusJson()
    }

    function wake(): string {
      return root.wakeBlanked()
    }

    function enable(): string {
      return root.setIdleEnabled(true)
    }

    function disable(): string {
      return root.setIdleEnabled(false)
    }

    function toggle(): string {
      return root.setIdleEnabled(root.stayAwake)
    }
  }
}
