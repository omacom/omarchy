import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Ui
import "status"

BarIndicator {
  id: root

  readonly property bool granted: IndicatorStatus.sudo.ok

  active: granted
  activeText: "󰟵"
  activeTooltipText: I18n.t("bar.disablePasswordlessSudo")
  useActiveColor: true
  revealWhenInactive: false

  StatusWatch {
    target: root.indicatorHost
    probe: IndicatorStatus.sudo
  }

  Process {
    id: disableProc
    command: ["omarchy-sudo-passwordless", "--disable"]
    onExited: function(exitCode, exitStatus) {
      if ((exitCode !== 0 || exitStatus !== 0) && root.bar)
        Util.notify(I18n.t("bar.passwordlessSudoDisableFailed"), I18n.t("bar.passwordlessSudoDisableFailedBody"))
      if (root.indicatorHost) root.indicatorHost.refresh()
      else IndicatorStatus.sudo.refresh()
    }
  }

  onPressed: function() {
    if (!root.bar || disableProc.running || !root.granted) return
    disableProc.running = true
  }
}
