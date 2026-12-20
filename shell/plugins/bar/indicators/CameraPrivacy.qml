import QtQuick
import qs.Commons as Commons
import qs.Ui

BarIndicator {
  id: root

  readonly property var privacyService: bar?.shell?.firstPartyServiceFor("omarchy.privacy")
  readonly property bool cameraActive: privacyService ? privacyService.cameraActive === true : false
  readonly property bool cameraBlocked: privacyService ? privacyService.cameraBlocked === true : false
  readonly property var users: privacyService && Array.isArray(privacyService.cameraUsers) ? privacyService.cameraUsers : []

  active: cameraActive || cameraBlocked
  activeText: cameraBlocked ? "󰗟" : "󰄀"
  inactiveText: "󰄀"
  activeTooltipText: cameraBlocked
    ? Commons.I18n.t("bar.allowCamera")
    : (users.length > 0 ? Commons.I18n.t("bar.cameraInUseBy").arg(users.join(", ")) : Commons.I18n.t("bar.cameraInUse"))
  inactiveTooltipText: Commons.I18n.t("bar.blockCamera")
  useActiveColor: true
  activeColor: cameraBlocked ? Commons.Color.urgent : Commons.Color.warning

  Connections {
    target: root.indicatorHost
    ignoreUnknownSignals: true
    function onRefreshRequested() {
      if (root.privacyService) root.privacyService.refresh()
    }
  }

  onPressed: function() {
    if (root.privacyService) root.privacyService.toggleCameraBlock()
  }
}
