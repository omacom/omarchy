import QtQuick
import qs.Commons
import qs.Ui
import "status"

BarIndicator {
  id: root

  readonly property var reminder: IndicatorStatus.reminder
  readonly property int reminderCount: reminder.ok ? Number(reminder.data.count || 0) : 0
  readonly property string tooltip: reminder.ok ? String(reminder.data.tooltip || "") : ""

  active: reminderCount > 0
  activeText: "󰢌"
  inactiveText: "󰢌"
  activeTooltipText: tooltip
  inactiveTooltipText: tooltip

  StatusWatch {
    target: root.indicatorHost
    probe: IndicatorStatus.reminder
  }

  function openReminderFlow() {
    Util.execArgv(["omarchy-reminder", "-i"])
  }

  onPressed: function() {
    if (root.reminderCount > 0) Util.execArgv(["omarchy-reminder", "show"])
    else root.openReminderFlow()
  }
}
