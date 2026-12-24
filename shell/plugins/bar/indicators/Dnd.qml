import QtQuick
import qs.Commons
import qs.Ui

// The bell. A click brings back the last few notifications, as
// Super + Shift + Alt + comma does, and a second click while they are up puts
// them away. A right-click silences notifications, or lets them through again.
BarIndicator {
  id: root

  readonly property var notificationService: bar?.shell?.firstPartyServiceFor("omarchy.notifications")
  readonly property bool dnd: notificationService ? notificationService.doNotDisturb : false

  active: dnd
  activeText: "󰂛"     // bell crossed out: silenced
  inactiveText: "󰂚"   // bell
  activeTooltipText: I18n.t("bar.notificationsSilenced")
  inactiveTooltipText: I18n.t("bar.recentNotifications")

  onPressed: function(button) {
    var service = root.notificationService
    if (!service) return
    if (button === Qt.RightButton) service.setDoNotDisturb(!service.doNotDisturb)
    else if (button === Qt.LeftButton) service.toggleRecent()
  }
}
