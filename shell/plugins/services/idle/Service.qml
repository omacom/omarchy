import QtQuick
import Quickshell
import Quickshell.Io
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
  readonly property var idleConfig: shell && shell.shellConfig && shell.shellConfig.idle
    ? shell.shellConfig.idle : (shell && shell.idleConfig ? shell.idleConfig : ({}))
  readonly property int screensaverTimeoutSeconds: secondsFromConfig(idleConfig.screensaver, defaultScreensaverSeconds)
  readonly property int lockTimeoutSeconds: secondsFromConfig(idleConfig.lock, defaultLockSeconds)
  readonly property bool screensaverEnabled: screensaverTimeoutSeconds > 0
  readonly property bool lockEnabled: lockTimeoutSeconds > 0
  readonly property string presenceStateDir: "/run/omarchy-presence"
  readonly property string presenceStatePath: presenceStateDir + "/state"
  readonly property int defaultPresenceLockSeconds: 15
  readonly property int defaultPresenceDimSeconds: 10
  readonly property int presenceLockSeconds: secondsFromConfig(idleConfig.presenceLock, defaultPresenceLockSeconds)
  readonly property int presenceDimSeconds: secondsFromConfig(idleConfig.presenceDim, defaultPresenceDimSeconds)
  readonly property int presenceDimDelaySeconds: IdleModel.presenceDimDelay(presenceDimSeconds, presenceLockSeconds)
  readonly property bool presenceWalkAwayEnabled: presenceLockSeconds > 0
  readonly property bool presenceWakeEnabled: idleConfig.presenceWake !== false
  readonly property bool idleTimersEnabled: screensaverEnabled || lockEnabled
  readonly property int firstIdleTimeoutSeconds: IdleModel.firstIdleTimeout(screensaverTimeoutSeconds, lockTimeoutSeconds)
  readonly property int screensaverDelaySeconds: IdleModel.delayAfterFirstIdle(screensaverTimeoutSeconds, firstIdleTimeoutSeconds)
  readonly property int lockDelaySeconds: IdleModel.delayAfterFirstIdle(lockTimeoutSeconds, firstIdleTimeoutSeconds)
  readonly property bool idleEnabled: stayAwakeStateLoaded && !stayAwake && !appInhibited

  // A retimed IdleMonitor can reuse its notification's address and never rebind isIdle; pulsing it off sends the pointer through null.
  // While idle that pulse would read as the user coming back, so retiming waits until they have.
  function retimeIdleMonitor() {
    var timeout = Math.max(1, root.firstIdleTimeoutSeconds)
    if (idleMonitor.isIdle || idleMonitor.timeout === timeout) return

    idleMonitor.timeout = timeout
    if (root.idleEnabled) {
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
  property string lastEvent: "starting"
  property string lastEventAt: ""
  // Apps holding org.freedesktop.ScreenSaver inhibits. They suppress idle like
  // stay-awake without writing the user's stay-awake toggle.
  property var appInhibitors: []
  readonly property bool appInhibited: appInhibitors.length > 0
  property string presenceState: ""
  property bool presenceSeen: false
  property bool presenceDimmed: false
  property bool presenceDimCancelled: false
  readonly property bool presenceAbsent: presenceState === "absent" && presenceSeen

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
    root.idledThisCycle = false
    root.screensaverStartedThisCycle = false
    runProcess(lockProcess, "lock", "omarchy-system-lock")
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
      lock: root.lockTimeoutSeconds,
      screensaverDelay: root.screensaverDelaySeconds,
      lockDelay: root.lockDelaySeconds,
      timers: {
        idleMonitorRearm: idleMonitorRearmTimer.running,
        screensaver: screensaverTimer.running,
        lock: lockTimer.running,
        screensaverLaunchGrace: screensaverLaunchGraceTimer.running
      },
      presence: {
        state: root.presenceState || "inactive",
        seenPresent: root.presenceSeen,
        dimmed: root.presenceDimmed,
        lockSeconds: root.presenceLockSeconds,
        dimSeconds: root.presenceDimDelaySeconds,
        wakeEnabled: root.presenceWakeEnabled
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

  function restorePresenceDim(reason) {
    if (!root.presenceDimmed) return
    root.presenceDimmed = false
    logEvent("presence-dim-restore", reason || "requested")
    runProcess(presenceRestoreProcess, "presence-restore", "dev=$(omarchy-hw-display 2>/dev/null) && [[ -n $dev ]] && brightnessctl -d \"$dev\" -q r || true")
  }

  function startPresenceCycle(reason) {
    if (!IdleModel.shouldPresenceLock(root.presenceState, root.presenceSeen, root.presenceWalkAwayEnabled, root.idleEnabled, root.lockEnabled, presenceInhibitMonitor.isIdle)) return
    root.presenceDimCancelled = false
    if (root.presenceDimDelaySeconds > 0) {
      presenceDimTimer.interval = root.presenceDimDelaySeconds * 1000
      presenceDimTimer.restart()
    } else {
      presenceDimTimer.stop()
    }
    presenceLockTimer.interval = root.presenceLockSeconds * 1000
    presenceLockTimer.restart()
    logEvent("presence-cycle-start", (reason || "absent") + " dim=" + root.presenceDimDelaySeconds + "s lock=" + root.presenceLockSeconds + "s")
  }

  function cancelPresenceCycle(reason) {
    presenceDimTimer.stop()
    presenceLockTimer.stop()
    if (presenceDimProcess.running) root.presenceDimCancelled = true
    if (root.presenceDimmed) restorePresenceDim(reason)
  }

  function dimForPresenceAbsence() {
    if (!IdleModel.shouldPresenceLock(root.presenceState, root.presenceSeen, root.presenceWalkAwayEnabled, root.idleEnabled, root.lockEnabled, presenceInhibitMonitor.isIdle)) return
    if (root.presenceDimmed || presenceDimProcess.running) return
    root.presenceDimCancelled = false
    logEvent("presence-dim", "absence=" + root.presenceDimDelaySeconds + "s")
    presenceDimProcess.command = [
      "bash", "-lc",
      "[[ -n ${XDG_SESSION_ID:-} && $(loginctl show-session \"$XDG_SESSION_ID\" -p Active --value 2>/dev/null) == \"yes\" ]] && ! omarchy-hw-laptop-closed && [[ $(omarchy-shell lock isLocked 2>/dev/null) != \"true\" ]] && dev=$(omarchy-hw-display 2>/dev/null) && [[ -n $dev ]] && brightnessctl -d \"$dev\" -q s && brightnessctl -d \"$dev\" -q set 20%"
    ]
    presenceDimProcess.running = true
  }

  function attemptPresenceLock() {
    if (!IdleModel.shouldPresenceLock(root.presenceState, root.presenceSeen, root.presenceWalkAwayEnabled, root.idleEnabled, root.lockEnabled, presenceInhibitMonitor.isIdle)) {
      cancelPresenceCycle("inhibited-or-active")
      return
    }
    presenceDimTimer.stop()
    presenceLockTimer.stop()
    logEvent("presence-lock", "absence=" + root.presenceLockSeconds + "s")
    var restorePrefix = ""
    if (root.presenceDimmed) {
      root.presenceDimmed = false
      restorePrefix = "(dev=$(omarchy-hw-display 2>/dev/null) && [[ -n $dev ]] && brightnessctl -d \"$dev\" -q r || true); "
    }
    runProcess(
      lockProcess,
      "presence-lock",
      "[[ -n ${XDG_SESSION_ID:-} && $(loginctl show-session \"$XDG_SESSION_ID\" -p Active --value 2>/dev/null) == \"yes\" ]] && ! omarchy-hw-laptop-closed && [[ $(omarchy-shell lock isLocked 2>/dev/null) != \"true\" ]] && { " + restorePrefix + "omarchy-system-lock; }"
    )
  }

  function applyPresenceState(rawText) {
    var next = IdleModel.parsePresenceState(rawText)
    var prev = root.presenceState
    if (next === prev) return

    root.presenceState = next
    if (next === "") {
      root.presenceSeen = false
      cancelPresenceCycle("sensor-inactive")
      return
    }

    logEvent("presence", next)
    if (next === "present") {
      var wasAbsent = prev === "absent" && root.presenceSeen
      root.presenceSeen = true
      cancelPresenceCycle("present")
      if (wasAbsent && root.presenceWakeEnabled) {
        runProcess(
          wakeProcess,
          "presence-wake",
          "[[ -n ${XDG_SESSION_ID:-} && $(loginctl show-session \"$XDG_SESSION_ID\" -p Active --value 2>/dev/null) == \"yes\" ]] && ! omarchy-hw-laptop-closed && omarchy-system-wake"
        )
      }
      return
    }

    if (next === "absent" && root.presenceSeen) {
      startPresenceCycle("absent")
    }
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
      if (screensaverProcess.running) screensaverProcess.running = false
      if (root.screensaverStartedThisCycle) screensaverStopProcess.running = true
      cancelIdleCycle("app-inhibit")
    } else {
      Qt.callLater(root.handleIdleChanged)
    }
  }

  // With both timeouts at 0 the monitor stops reporting, so nothing else would end a running cycle.
  onIdleTimersEnabledChanged: if (!idleTimersEnabled) cancelIdleCycle("idle-timers-disabled")
  onIdleEnabledChanged: {
    if (!idleEnabled) cancelPresenceCycle("idle-disabled")
    else if (presenceAbsent) startPresenceCycle("idle-enabled")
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
    command: ["pkill", "-f", "[/]usr/lib/omarchy-screensaver/omarchy-screensaver"]
  }
  Process {
    id: lockProcess
    onExited: function(exitCode, exitStatus) { root.logEvent("process-exit", "lock exitCode=" + exitCode + " status=" + exitStatus) }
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

  // Gates walk-away dim/lock on both native Wayland idle-inhibit-v1 inhibitors
  // and real user inactivity (typing/mousing resets the countdown rather than
  // locking on the next brief pause).
  IdleMonitor {
    id: presenceInhibitMonitor
    enabled: root.presenceAbsent && root.presenceWalkAwayEnabled && root.idleEnabled && root.lockEnabled
    timeout: 1
    respectInhibitors: true
    onIsIdleChanged: {
      if (isIdle) root.startPresenceCycle("compositor-idle")
      else root.cancelPresenceCycle("activity-or-inhibit")
    }
  }

  Timer {
    id: presenceDimTimer
    repeat: false
    onTriggered: root.dimForPresenceAbsence()
  }

  Timer {
    id: presenceLockTimer
    repeat: false
    onTriggered: root.attemptPresenceLock()
  }

  Process {
    id: presenceDimProcess
    onExited: function(exitCode, exitStatus) {
      root.logEvent("process-exit", "presence-dim exitCode=" + exitCode + " status=" + exitStatus)
      var cancelled = root.presenceDimCancelled
      root.presenceDimCancelled = false
      if (exitCode !== 0) return
      root.presenceDimmed = true
      if (cancelled || !IdleModel.shouldPresenceLock(root.presenceState, root.presenceSeen, root.presenceWalkAwayEnabled, root.idleEnabled, root.lockEnabled, presenceInhibitMonitor.isIdle)) {
        root.restorePresenceDim("dim-completed-after-cancel")
      }
    }
  }

  Process {
    id: presenceRestoreProcess
    onExited: function(exitCode, exitStatus) {
      root.logEvent("process-exit", "presence-restore exitCode=" + exitCode + " status=" + exitStatus)
    }
  }

  FileView {
    id: presenceStateFile
    path: root.presenceStatePath
    watchChanges: true
    printErrors: false
    onLoaded: root.applyPresenceState(text())
    onLoadFailed: root.applyPresenceState("")
    onFileChanged: reload()
  }

  FileView {
    id: presenceStateDirWatcher
    path: root.presenceStateDir
    watchChanges: true
    printErrors: false
    onFileChanged: presenceStateFile.reload()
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
