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
  // Stay Awake can end on its own: the end time sits in stay-awake-until
  // beside the flag, in Unix seconds, and a transient systemd timer ends it on
  // time, through a shell restart or sleep.
  readonly property string stayAwakeTimerUnit: "omarchy-stay-awake-end"
  readonly property int defaultScreensaverSeconds: 150
  readonly property int defaultLockSeconds: 300
  readonly property var idleConfig: shell && shell.shellConfig && shell.shellConfig.idle
    ? shell.shellConfig.idle : (shell && shell.idleConfig ? shell.idleConfig : ({}))
  readonly property int screensaverTimeoutSeconds: secondsFromConfig(idleConfig.screensaver, defaultScreensaverSeconds)
  readonly property int lockTimeoutSeconds: secondsFromConfig(idleConfig.lock, defaultLockSeconds)
  readonly property bool screensaverEnabled: screensaverTimeoutSeconds > 0
  readonly property bool lockEnabled: lockTimeoutSeconds > 0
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
  property real pendingStayAwakeUntil: 0
  // 0 while Stay Awake is off or holds until turned off.
  property real stayAwakeUntil: 0
  property bool stayAwakeTimerChecked: false
  property bool idledThisCycle: false
  property bool screensaverStartedThisCycle: false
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
      stayAwakeUntil: root.stayAwakeUntil,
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
      processes: {
        screensaver: screensaverProcess.running,
        lock: lockProcess.running,
        wake: wakeProcess.running
      },
      lastEvent: root.lastEvent,
      lastEventAt: root.lastEventAt
    })
  }

  // The flag is written before the end time and removed after it, so the
  // directory watch never reads an end time without Stay Awake on. Every
  // writer holds the lock omarchy-toggle-idle takes, so a timer ending Stay
  // Awake can't land in the middle of a new choice.
  function persistStayAwake(value, until) {
    var end = value ? IdleModel.parseStayAwakeUntil(until) : 0
    var dir = "\"$HOME/.local/state/omarchy/indicators\""
    var command = "systemctl --user stop " + root.stayAwakeTimerUnit + ".timer >/dev/null 2>&1; "
      + "mkdir -p " + dir + " && exec 9>" + dir + "/.stay-awake.lock && flock 9 && "
    if (!value) {
      command += "rm -f " + dir + "/stay-awake-until " + dir + "/stay-awake"
    } else if (end > 0) {
      command += "touch " + dir + "/stay-awake && echo " + end + " > " + dir + "/stay-awake-until"
        // This shell's OMARCHY_PATH, which a login shell would reset, so the
        // timer's IPC call reaches this shell.
        + " && systemd-run --user --quiet --collect --unit=" + root.stayAwakeTimerUnit
        + " --on-calendar=@" + end + " --timer-property=AccuracySec=1s"
        + " --setenv=OMARCHY_PATH=" + Util.shellQuote(Quickshell.env("OMARCHY_PATH"))
        + " omarchy-shell -q idle expireStayAwake " + end
    } else {
      command += "touch " + dir + "/stay-awake && rm -f " + dir + "/stay-awake-until"
    }

    if (stayAwakeStateWriter.running) {
      root.pendingStayAwakePersist = !!value
      root.pendingStayAwakeUntil = end
      root.hasPendingStayAwakePersist = true
      return
    }

    stayAwakeStateWriter.command = ["bash", "-lc", command]
    stayAwakeStateWriter.running = true
  }

  function refreshStayAwakeState() {
    if (!stayAwakeStateProbe.running) stayAwakeStateProbe.running = true
  }

  function applyStayAwake(value, persist, reason, until) {
    var enabled = !!value
    var end = enabled ? IdleModel.parseStayAwakeUntil(until) : 0
    var changed = !root.stayAwakeStateLoaded || root.stayAwake !== enabled

    if (persist) persistStayAwake(enabled, end)

    root.stayAwake = enabled
    root.stayAwakeUntil = end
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

  function stayAwakeFor(minutes) {
    var end = IdleModel.stayAwakeUntilFor(minutes, Date.now())
    if (end <= 0) return root.stayAwake ? "disabled" : "enabled"
    return applyStayAwake(true, true, "for " + Math.floor(minutes) + "m", end)
  }

  function stayAwakeUntilTime(untilSeconds) {
    var end = IdleModel.parseStayAwakeUntil(untilSeconds)
    if (end <= 0 || IdleModel.stayAwakeExpired(end, Date.now())) return root.stayAwake ? "disabled" : "enabled"
    return applyStayAwake(true, true, "until " + end, end)
  }

  // Called by the end-time timer. The state in memory can trail the files by
  // a watch event, and a choice made just now (omarchy toggle idle) may have
  // replaced the end time already, so the files decide: Stay Awake ends only
  // while they still hold this end time, checked and removed in one step.
  function expireStayAwake(untilSeconds) {
    var end = IdleModel.parseStayAwakeUntil(untilSeconds)
    if (!IdleModel.stayAwakeTimerCurrent(root.stayAwake, root.stayAwakeUntil, end) || stayAwakeExpirer.running)
      return root.stayAwake ? "disabled" : "enabled"

    logEvent("stay-awake", "end time " + end + " reached")
    endStayAwakeAt(end)
    return "pending"
  }

  // Ends Stay Awake only if the saved end time is still `end`, checked under
  // the writers' lock, so a choice made since then is left alone. The state
  // is read again once it's done.
  function endStayAwakeAt(end) {
    if (stayAwakeExpirer.running) return
    stayAwakeExpirer.command = ["bash", "-c",
      "dir=\"$HOME/.local/state/omarchy/indicators\"; mkdir -p \"$dir\" && exec 9>\"$dir/.stay-awake.lock\" && flock 9"
        + " && [[ $(cat \"$dir/stay-awake-until\" 2>/dev/null) == " + end + " ]] && rm -f \"$dir/stay-awake-until\" \"$dir/stay-awake\"; true"]
    stayAwakeExpirer.running = true
  }

  // A transient timer doesn't survive a reboot, so the first read of a
  // pending end time sets it again.
  function applyStayAwakeState(line) {
    var parts = String(line).trim().split(/\s+/)
    var enabled = parts[0] === "yes"
    var end = IdleModel.parseStayAwakeUntil(parts[1])
    var firstRead = !root.stayAwakeTimerChecked
    root.stayAwakeTimerChecked = true

    var action = IdleModel.stayAwakeStateAction(enabled, end, Date.now())
    if (action === "end") {
      logEvent("stay-awake", "end time " + end + " passed")
      endStayAwakeAt(end)
    } else if (action === "clear") {
      endStayAwakeAt(end)
    } else {
      applyStayAwake(enabled, firstRead && end > 0, "state-file", end)
    }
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
    // Read under the writers' lock so the flag and end time come from the
    // same choice. Opened without truncating, so a read changes nothing.
    command: ["bash", "-c", "dir=\"$HOME/.local/state/omarchy/indicators\"; mkdir -p \"$dir\"; exec 9<>\"$dir/.stay-awake.lock\" && flock -s 9; if [[ -f $dir/stay-awake ]]; then state=yes; else state=no; fi; echo \"$state $(cat \"$dir/stay-awake-until\" 2>/dev/null)\""]
    stdout: SplitParser {
      onRead: function(line) { root.applyStayAwakeState(line) }
    }
    onExited: function() { stayAwakeStateDirWatcher.reload() }
  }

  Process {
    id: stayAwakeStateWriter
    onExited: function() {
      if (root.hasPendingStayAwakePersist) {
        var pending = root.pendingStayAwakePersist
        root.hasPendingStayAwakePersist = false
        root.persistStayAwake(pending, root.pendingStayAwakeUntil)
        return
      }

      root.refreshStayAwakeState()
    }
  }

  Process {
    id: stayAwakeExpirer
    onExited: function() { root.refreshStayAwakeState() }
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

    function enable(): string {
      return root.setIdleEnabled(true)
    }

    function disable(): string {
      return root.setIdleEnabled(false)
    }

    function toggle(): string {
      return root.setIdleEnabled(root.stayAwake)
    }

    function stayAwakeFor(minutes: int): string {
      return root.stayAwakeFor(minutes)
    }

    function stayAwakeUntil(untilSeconds: string): string {
      return root.stayAwakeUntilTime(untilSeconds)
    }

    function expireStayAwake(untilSeconds: string): string {
      return root.expireStayAwake(untilSeconds)
    }
  }
}
