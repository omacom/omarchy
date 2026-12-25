import QtQuick
import Quickshell.Io
import Quickshell.Networking
import qs.Commons

Item {
  id: root

  property var shell: null

  property bool updateAvailable: false
  property double lastCheckedMs: 0
  // Set if connectivity turns Full or refresh() is called while a check is in
  // flight; triggers one follow-up if that check fails or clear() invalidates it.
  property bool retryOnFailure: false
  property bool checkInvalidated: false
  readonly property int checkIntervalMs: 21600000
  // First-party services stay loaded when the widget is removed from the bar;
  // stop background polling unless the widget is placed in the default bar, a
  // replacement bar is active, or this service is a local clone.
  readonly property bool widgetActive: !!shell && (!shell.pluginRegistry
    || shell.activeBarId !== shell.defaultBarId
    || (!!shell.shellConfig && shell.pluginRegistry.inBar("omarchy.system-update")))

  function needsRefresh() {
    if (lastCheckedMs === 0) return true
    var elapsed = Date.now() - lastCheckedMs
    return elapsed < 0 || elapsed >= checkIntervalMs
  }

  function refresh() {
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
    updateAvailable = false
    lastCheckedMs = Date.now()
    if (widgetActive) refreshTimer.restart()
  }

  onWidgetActiveChanged: {
    if (widgetActive && needsRefresh()) refresh()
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
        root.retryOnFailure = false
        if (root.widgetActive) refreshTimer.restart()
      } else if (root.retryOnFailure) {
        root.retryOnFailure = false
        Qt.callLater(root.refresh)
      }
    }
  }

  // Recheck when NetworkManager reports full connectivity only if no check has
  // succeeded yet (slow Wi-Fi at boot) or the interval elapsed while asleep.
  readonly property bool online: Networking.connectivity === NetworkConnectivity.Full
  onOnlineChanged: {
    if (!online || !widgetActive || !needsRefresh()) return
    root.refresh()
  }

  Timer {
    id: refreshTimer
    interval: root.checkIntervalMs
    running: root.widgetActive
    repeat: true
    triggeredOnStart: false
    onTriggered: root.refresh()
  }
}
