import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import qs.Commons
import "UpdateModel.js" as UpdateModel

Item {
  id: root

  property var shell: null
  readonly property bool sessionLocked: !!(shell && shell.sessionLocked)

  property bool updateAvailable: false
  property double lastCheckedMs: 0
  // Set if connectivity turns Full or refresh() is called while a check is in
  // flight; triggers one follow-up if that check fails or clear() invalidates it.
  property bool retryOnFailure: false
  property bool checkInvalidated: false
  property bool refreshDeferred: false
  readonly property int checkIntervalMs: 21600000
  // First-party services stay loaded when the widget is removed from the bar;
  // stop background polling unless the widget is placed in the default bar, a
  // replacement bar is active, or this service is a local clone.
  readonly property bool widgetActive: !!shell && (!shell.pluginRegistry
    || shell.activeBarId !== shell.defaultBarId
    || (!!shell.shellConfig && shell.pluginRegistry.inBar("omarchy.system-update")))
  readonly property bool pollingActive: widgetActive && !sessionLocked

  // Runtime state published by omarchy-update-session under XDG_RUNTIME_DIR.
  readonly property string runtimeDir: {
    var base = Quickshell.env("XDG_RUNTIME_DIR") || ""
    return base ? (base + "/omarchy-update") : ""
  }
  readonly property string currentStatePath: runtimeDir ? (runtimeDir + "/current.json") : ""
  readonly property string uiStatePath: runtimeDir ? (runtimeDir + "/ui-state.json") : ""
  readonly property string stateDir: {
    var stateHome = Quickshell.env("XDG_STATE_HOME") || ""
    if (!stateHome) {
      var home = Quickshell.env("HOME") || ""
      stateHome = home ? (home + "/.local/state") : ""
    }
    return stateHome ? (stateHome + "/omarchy") : ""
  }
  readonly property string systemStateDir: Quickshell.env("OMARCHY_SYSTEM_STATE_DIR") || "/var/lib/omarchy"

  property var runState: null
  property var savedUiState: null
  property bool restoredAfterRestart: false
  property bool startupRestoreAllowed: true
  property bool reopenAfterAuth: false
  property bool sawAuthAttention: false

  readonly property string barStatus: UpdateModel.deriveBarStatus(updateAvailable, runState)
  readonly property bool runActive: UpdateModel.isRunActive(runState)
  readonly property bool externalCliActive: !!(runState && runState.externalCli === true)

  function needsRefresh() {
    if (lastCheckedMs === 0) return true
    var elapsed = Date.now() - lastCheckedMs
    return elapsed < 0 || elapsed >= checkIntervalMs
  }

  function remainingRefreshMs() {
    return needsRefresh() ? checkIntervalMs : Math.max(1000, checkIntervalMs - (Date.now() - lastCheckedMs))
  }

  function armTimer(ms) {
    refreshTimer.interval = ms === undefined ? checkIntervalMs : ms
    if (pollingActive) refreshTimer.restart()
  }

  function refresh() {
    if (sessionLocked) {
      if (widgetActive) refreshDeferred = true
      return
    }
    refreshDeferred = false
    if (updateProc.running) {
      retryOnFailure = true
      return
    }
    retryOnFailure = false
    updateProc.running = true
  }

  function clear() {
    checkInvalidated = updateProc.running
    retryOnFailure = false
    refreshDeferred = false
    updateAvailable = false
    lastCheckedMs = Date.now()
    armTimer()
  }

  // Forget a finished run. The session keeps an unresolved initramfs warning.
  function acknowledge() {
    if (!clearProc.running) clearProc.running = true
    runState = null
  }

  // Quickshell queues one more run by itself when the process is already up.
  function checkStatus() {
    statusProc.running = true
  }

  function parseRunState(raw) {
    // The file still holds the acknowledged run until clearProc has exited.
    if (clearProc.running) return
    var text = String(raw || "").trim()
    if (!text) {
      root.runState = null
      return
    }
    try {
      var parsed = JSON.parse(text)
      if (parsed && typeof parsed === "object" && parsed.status) {
        root.runState = parsed
        if (root.runActive && !root.externalCliActive && root.currentStatePath !== "") {
          var now = Date.now()
          if (UpdateModel.isRunStale(root.runState, now / 1000) && Math.abs(now - root.lastStaleCheckMs) >= 10000) {
            root.lastStaleCheckMs = now
            root.checkStatus()
          }
          staleWatchdogTimer.restart()
        }
        maybeRestoreOpenPanel()
        maybeReopenAfterAuth()
      } else {
        root.runState = null
      }
    } catch (e) {
      // Partial read during atomic swap is ignored; watcher reloads cleanly.
    }
  }

  function parseUiState(raw) {
    var text = String(raw || "").trim()
    if (!text) {
      root.savedUiState = null
      return
    }
    try {
      var parsed = JSON.parse(text)
      if (parsed && typeof parsed === "object") {
        root.savedUiState = parsed
        maybeRestoreOpenPanel()
      }
    } catch (e) {}
  }

  // Restore an open update card across omarchy-restart-shell so restart-cover
  // fades straight back into the live update UI with zero flicker. Only runs
  // during initial startup window so normal mid-run opens never double-trigger.
  function maybeRestoreOpenPanel() {
    if (restoredAfterRestart || !startupRestoreAllowed) return
    if (!shell || typeof shell.summon !== "function") return
    if (typeof shell.isPluginOpen === "function" && shell.isPluginOpen("omarchy.system-update")) {
      restoredAfterRestart = true
      return
    }
    if (!runActive || !savedUiState || savedUiState.shown !== true) return
    // A terminal update always counts as attached, but its log card can come back.
    if (runState.attached === true && !externalCliActive) return
    var payload = JSON.stringify({
      restored: true,
      view: savedUiState.view || "progress",
      followTail: savedUiState.followTail !== false
    })
    Qt.callLater(function() {
      if (root.restoredAfterRestart || !root.runActive || !root.shell || typeof root.shell.summon !== "function") return
      if (typeof root.shell.isPluginOpen === "function" && root.shell.isPluginOpen("omarchy.system-update")) {
        root.restoredAfterRestart = true
        return
      }
      if (root.shell.summon("omarchy.system-update", payload) === true) {
        root.restoredAfterRestart = true
      }
    })
  }

  // Re-summon the update card automatically after sudo terminal auth finishes
  // and detaches, returning the user seamlessly to the GUI Progress view.
  function maybeReopenAfterAuth() {
    if (!reopenAfterAuth || !runState) return
    var att = String(runState.attention || "none")
    if (att === "auth") {
      sawAuthAttention = true
      return
    }
    if (sawAuthAttention && runState.attached !== true && runActive) {
      reopenAfterAuth = false
      sawAuthAttention = false
      if (shell && typeof shell.summon === "function") {
        Qt.callLater(function() {
          if (root.shell && typeof root.shell.summon === "function")
            root.shell.summon("omarchy.system-update", "{}")
        })
      }
    } else if (!runActive) {
      reopenAfterAuth = false
      sawAuthAttention = false
    }
  }

  onShellChanged: maybeRestoreOpenPanel()

  Component.onCompleted: {
    reloadSessionFiles()
    startupRestoreWindow.start()
    syncExternalWait()
  }

  Timer {
    id: startupRestoreWindow
    interval: 3000
    repeat: false
    onTriggered: root.startupRestoreAllowed = false
  }

  function reloadSessionFiles() {
    if (currentStatePath !== "") currentStateFile.reload()
    if (uiStatePath !== "") uiStateFile.reload()
  }

  onWidgetActiveChanged: if (!widgetActive) refreshDeferred = false

  onPollingActiveChanged: {
    if (!pollingActive) {
      armTimer()
    } else if (refreshDeferred || needsRefresh()) {
      armTimer()
      refresh()
    } else {
      armTimer(remainingRefreshMs())
    }
  }

  ShellIpc {
    target: "omarchy.system-update"

    function refresh(): void {
      root.refresh()
    }

    function clear(): void {
      root.clear()
    }
  }

  // Keep updateProc as the first Process child for system-update-service-test.sh.
  Process {
    id: updateProc
    command: ["omarchy-update-available"]
    onExited: function(exitCode) {
      var current = !root.checkInvalidated
      root.checkInvalidated = false
      if (current && (exitCode === 0 || exitCode === 1)) {
        root.updateAvailable = exitCode === 0
        root.lastCheckedMs = Date.now()
        root.retryOnFailure = false
        root.refreshDeferred = false
        root.armTimer()
      } else if (root.retryOnFailure) {
        root.retryOnFailure = false
        if (root.sessionLocked) root.refreshDeferred = true
        else Qt.callLater(root.refresh)
      }
    }
  }

  FileView {
    id: currentStateFile
    path: root.currentStatePath
    watchChanges: root.currentStatePath !== ""
    printErrors: false
    onLoaded: root.parseRunState(text())
    onFileChanged: reload()
    onLoadFailed: root.runState = null
  }

  FileView {
    id: uiStateFile
    path: root.uiStatePath
    watchChanges: root.uiStatePath !== ""
    printErrors: false
    onLoaded: root.parseUiState(text())
    onFileChanged: reload()
  }

  Process {
    id: clearProc
    command: ["omarchy-update-session", "clear"]
    onExited: currentStateFile.reload()
  }

  // Watchdog for a crashed controller (whose death emits no file-change signal).
  // Restarted on every FileView update, so a healthy run emitting heartbeats
  // never triggers this timer; it fires only after 10 s of total silence.
  property double lastStaleCheckMs: 0
  Timer {
    id: staleWatchdogTimer
    interval: 10000
    repeat: true
    running: root.runActive && !root.externalCliActive && root.currentStatePath !== ""
    onTriggered: {
      currentStateFile.reload()
      var now = Date.now()
      if (UpdateModel.isRunStale(root.runState, now / 1000) && Math.abs(now - root.lastStaleCheckMs) >= 10000) {
        root.lastStaleCheckMs = now
        root.checkStatus()
      }
    }
  }

  // Has the session reconcile and publish what is really running.
  Process {
    id: statusProc
    command: ["omarchy-update-session", "status"]
    onExited: currentStateFile.reload()
  }

  // An update started in a terminal shows up here: omarchy-update-lock writes
  // its PID on every acquire. The settle time folds create and write events
  // into one check; on startup, an existing lock only reconciles when no active
  // run was loaded from current.json, so an already-running terminal update is
  // detected without re-running status during a managed-run shell restart.
  FileView {
    path: root.runtimeDir ? (root.runtimeDir + ".lock") : ""
    watchChanges: root.runtimeDir !== ""
    printErrors: false
    onLoaded: startupLockTimer.restart()
    onFileChanged: {
      startupLockTimer.stop()
      lockSettleTimer.restart()
    }
  }

  Timer {
    id: startupLockTimer
    interval: 100
    repeat: false
    onTriggered: {
      if (!root.runActive && !clearProc.running) root.checkStatus()
    }
  }

  Timer {
    id: lockSettleTimer
    interval: 100
    repeat: false
    onTriggered: root.checkStatus()
  }

  // Persistent boot-warning markers survive logout/login (when XDG_RUNTIME_DIR
  // is wiped) and terminal-only updates. Watching them via FileView spawns no
  // process on normal logins; if either marker exists with no runtime state,
  // reconcile once so the bar and panel surface Do Not Reboot Yet immediately.
  FileView {
    path: root.stateDir ? (root.stateDir + "/boot-unverified") : ""
    watchChanges: root.stateDir !== ""
    printErrors: false
    onLoaded: unsafeMarkerTimer.restart()
    onFileChanged: unsafeMarkerTimer.restart()
  }

  FileView {
    path: root.stateDir ? (root.stateDir + "/initramfs-warning") : ""
    watchChanges: root.stateDir !== ""
    printErrors: false
    onLoaded: unsafeMarkerTimer.restart()
    onFileChanged: unsafeMarkerTimer.restart()
  }

  FileView {
    path: root.systemStateDir ? (root.systemStateDir + "/boot-unverified") : ""
    watchChanges: root.systemStateDir !== ""
    printErrors: false
    onLoaded: unsafeMarkerTimer.restart()
    onFileChanged: unsafeMarkerTimer.restart()
  }

  FileView {
    path: root.systemStateDir ? (root.systemStateDir + "/initramfs-warning") : ""
    watchChanges: root.systemStateDir !== ""
    printErrors: false
    onLoaded: unsafeMarkerTimer.restart()
    onFileChanged: unsafeMarkerTimer.restart()
  }

  Timer {
    id: unsafeMarkerTimer
    interval: 100
    repeat: false
    onTriggered: {
      if (!root.runActive && !clearProc.running) root.checkStatus()
    }
  }

  // A second terminal update can acquire the lock before wait-lock exits.
  // In that case externalCliActive stays true and a binding would never restart it.
  function syncExternalWait() {
    if (root.externalCliActive) {
      externalWaitRestartTimer.stop()
      if (!externalWaitProc.running) externalWaitProc.running = true
    } else {
      externalWaitRestartTimer.stop()
      if (externalWaitProc.running) externalWaitProc.running = false
    }
  }

  onExternalCliActiveChanged: syncExternalWait()

  Process {
    id: externalWaitProc
    command: ["omarchy-update-session", "wait-lock"]
    onExited: function(exitCode) {
      currentStateFile.reload()
      if (root.externalCliActive) {
        externalWaitRestartTimer.interval = exitCode === 0 ? 250 : 2000
        externalWaitRestartTimer.needsStatus = exitCode !== 0
        externalWaitRestartTimer.restart()
      }
    }
  }

  Timer {
    id: externalWaitRestartTimer
    property bool needsStatus: false
    interval: 250
    repeat: false
    onTriggered: {
      if (!root.externalCliActive) return
      if (needsStatus) {
        needsStatus = false
        root.checkStatus()
      }
      if (!externalWaitProc.running) externalWaitProc.running = true
    }
  }

  // Recheck when NetworkManager reports full connectivity only if no check has
  // succeeded yet (slow Wi-Fi at boot) or the interval elapsed while asleep.
  readonly property bool online: Networking.connectivity === NetworkConnectivity.Full
  onOnlineChanged: {
    if (!online || !pollingActive || !needsRefresh()) return
    root.refresh()
  }

  Timer {
    id: refreshTimer
    interval: root.checkIntervalMs
    running: root.pollingActive
    repeat: true
    triggeredOnStart: false
    onTriggered: {
      interval = root.checkIntervalMs
      root.refresh()
    }
  }
}
