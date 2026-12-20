import QtQuick
import qs.Commons as Commons
import qs.Ui

BarIndicator {
  id: root

  readonly property var privacyService: bar?.shell?.firstPartyServiceFor("omarchy.privacy")
  readonly property bool gpsActive: privacyService ? privacyService.gpsActive === true : false
  readonly property var users: privacyService && Array.isArray(privacyService.gpsUsers) ? privacyService.gpsUsers : []

  active: gpsActive
  activeText: "󰆤"
  activeTooltipText: users.length > 0 ? Commons.I18n.t("bar.locationInUseBy").arg(users.join(", ")) : Commons.I18n.t("bar.locationInUse")
  useActiveColor: true
  activeColor: Commons.Color.accent
  revealWhenInactive: false
  pressable: false

  Connections {
    target: root.indicatorHost
    ignoreUnknownSignals: true
    function onRefreshRequested() {
      if (root.privacyService) root.privacyService.refresh()
    }
  }
}
