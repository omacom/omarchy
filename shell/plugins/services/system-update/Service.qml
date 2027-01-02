import QtQuick
import Quickshell.Io
import Quickshell.Networking
import qs.Commons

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
  property bool retryDeferred: false
  readonly property int checkIntervalMs: 21600000
  property var retryDelaysMs: [60000, 120000, 300000]
  property int retryAttempt: 0
  // First-party services stay loaded when the widget is removed from the bar;
  // stop background polling unless the widget is placed in the default bar, a
  // replacement bar is active, or this service is a local clone.
  readonly property bool widgetActive: !!shell && (!shell.pluginRegistry
    || shell.activeBarId !== shell.defaultBarId
    || (!!shell.shellConfig && shell.pluginRegistry.inBar("omarchy.system-update")))
  readonly property bool pollingActive: widgetActive && !sessionLocked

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

  function cancelRetry() {
    retryTimer.stop()
    retryAttempt = 0
    retryDeferred = false
  }

  function resetRetry() {
    cancelRetry()
    retryOnFailure = false
  }

  function scheduleRetry() {
    if (!widgetActive || offline || retryAttempt >= retryDelaysMs.length) return
    if (sessionLocked) {
      retryDeferred = true
      return
    }
    retryTimer.interval = retryDelaysMs[retryAttempt++]
    retryTimer.restart()
  }

  function refresh() {
    if (sessionLocked) {
      if (widgetActive) refreshDeferred = true
      return
    }
    refreshDeferred = false
    resetRetry()
    if (updateProc.running) {
      retryOnFailure = true
      return
    }
    updateProc.running = true
  }

  function clear() {
    checkInvalidated = updateProc.running
    resetRetry()
    refreshDeferred = false
    updateAvailable = false
    lastCheckedMs = Date.now()
    armTimer()
  }

  onWidgetActiveChanged: {
    if (!widgetActive) {
      resetRetry()
      refreshDeferred = false
    }
  }

  onPollingActiveChanged: {
    if (!pollingActive) {
      if (retryTimer.running) {
        cancelRetry()
        if (sessionLocked && widgetActive && !offline) retryDeferred = true
      }
      armTimer()
    } else if (refreshDeferred || (retryDeferred && !offline) || needsRefresh()) {
      armTimer()
      refresh()
    } else {
      if (retryDeferred) cancelRetry()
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

  Process {
    id: updateProc
    command: ["omarchy-update-available"]
    onExited: function(exitCode) {
      var current = !root.checkInvalidated
      root.checkInvalidated = false
      if (current && (exitCode === 0 || exitCode === 1)) {
        root.updateAvailable = exitCode === 0
        root.lastCheckedMs = Date.now()
        root.resetRetry()
        root.refreshDeferred = false
        root.armTimer()
      } else if (root.retryOnFailure) {
        root.retryOnFailure = false
        if (root.sessionLocked) {
          if (root.widgetActive) root.refreshDeferred = true
        } else {
          Qt.callLater(root.refresh)
        }
      } else if (current) {
        root.scheduleRetry()
      }
    }
  }

  // Recheck when NetworkManager reports full connectivity only if no check has
  // succeeded yet (slow Wi-Fi at boot) or the interval elapsed while asleep.
  readonly property bool online: Networking.connectivity === NetworkConnectivity.Full
  // NetworkManager reports None/Portal/Limited when known offline; Unknown
  // covers non-NetworkManager setups and early startup before D-Bus answers.
  readonly property bool offline: Networking.connectivity === NetworkConnectivity.None
    || Networking.connectivity === NetworkConnectivity.Portal
    || Networking.connectivity === NetworkConnectivity.Limited
  onOnlineChanged: {
    if (!online || !pollingActive || !needsRefresh()) return
    root.refresh()
  }
  onOfflineChanged: if (offline) cancelRetry()

  Timer {
    id: retryTimer
    repeat: false
    onTriggered: if (root.pollingActive && !root.offline) updateProc.running = true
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
