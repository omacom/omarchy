import QtQuick
import qs.Commons as Commons
import qs.Ui

BarIndicator {
  id: root

  readonly property var privacyService: bar?.shell?.firstPartyServiceFor("omarchy.privacy")
  readonly property bool micActive: privacyService ? privacyService.micActive === true : false
  readonly property bool micBlocked: privacyService ? privacyService.micBlocked === true : false
  readonly property var users: privacyService && Array.isArray(privacyService.micUsers) ? privacyService.micUsers : []

  active: micActive || micBlocked
  activeText: micBlocked ? "󰍭" : "󰍬"
  inactiveText: "󰍬"
  activeTooltipText: micBlocked
    ? Commons.I18n.t("bar.allowMicrophone")
    : (users.length > 0 ? Commons.I18n.t("bar.microphoneInUseBy").arg(users.join(", ")) : Commons.I18n.t("bar.microphoneInUse"))
  inactiveTooltipText: Commons.I18n.t("bar.blockMicrophone")
  useActiveColor: true
  activeColor: Commons.Color.urgent

  Connections {
    target: root.indicatorHost
    ignoreUnknownSignals: true
    function onRefreshRequested() {
      if (root.privacyService) root.privacyService.refresh()
    }
  }

  onPressed: function() {
    if (root.privacyService) root.privacyService.toggleMicBlock()
  }
}
