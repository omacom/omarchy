import QtQuick
import qs.Commons
import qs.Ui
import "status"

BarIndicator {
  id: root

  readonly property bool granted: IndicatorStatus.login.ok

  active: granted
  activeText: ""
  activeTooltipText: I18n.t("bar.disablePasswordlessLogin")
  useActiveColor: true
  revealWhenInactive: false

  StatusWatch {
    target: root.indicatorHost
    probe: IndicatorStatus.login
  }

  onPressed: function() {
    if (!root.bar || !root.granted) return
    root.bar.run("omarchy-launch-floating-terminal-with-presentation omarchy-security-passwordless-login --disable")
  }
}
