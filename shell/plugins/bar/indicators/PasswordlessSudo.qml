import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarIndicator {
  id: root

  property bool granted: false
  property bool refreshPending: false

  active: granted
  activeText: "󰟵"
  activeTooltipText: I18n.t("bar.disablePasswordlessSudo")
  useActiveColor: true
  activeColor: Commons.Color.urgent
  revealWhenInactive: false

  function refresh() {
    if (!root.bar) return
    if (statusProc.running) {
      root.refreshPending = true
      return
    }
    root.refreshPending = false
    statusProc.running = true
  }

  onBarChanged: refresh()
  Component.onCompleted: refresh()

  // No polling: each probe is a hardened script plus sudo calls that can log.
  // omarchy-sudo-passwordless refreshes omarchy.indicators on enable, disable
  // and expiry instead.
  Connections {
    target: root.indicatorHost
    ignoreUnknownSignals: true
    function onRefreshRequested() { root.refresh() }
  }

  Process {
    id: statusProc
    command: ["omarchy-sudo-passwordless", "--active"]
    onExited: function(exitCode, exitStatus) {
      root.granted = exitCode === 0 && exitStatus === 0
      if (root.refreshPending) Qt.callLater(root.refresh)
    }
  }

  Process {
    id: disableProc
    command: ["omarchy-sudo-passwordless", "--disable"]
    onExited: function(exitCode, exitStatus) {
      if ((exitCode !== 0 || exitStatus !== 0) && root.bar)
        Util.execArgv(["omarchy-notification-send", I18n.t("bar.passwordlessSudoDisableFailed"), I18n.t("bar.passwordlessSudoDisableFailedBody")])
      // Every screen, not just this one. When the grant had already ended (an
      // expiry refresh that never arrived), the script finds nothing to revoke
      // and so pushes no refresh of its own, and the other screens stayed red
      // until each was clicked in turn.
      if (root.indicatorHost) root.indicatorHost.broadcast("refresh")
      else root.refresh()
    }
  }

  onPressed: function() {
    if (!root.bar || disableProc.running || !root.granted) return
    disableProc.running = true
  }
}
