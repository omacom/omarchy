import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.system-update"

  readonly property var updateService: bar && bar.shell ? bar.shell.firstPartyServiceFor("omarchy.system-update") : null
  readonly property bool updateAvailable: !!(updateService && updateService.updateAvailable)
  readonly property string status: updateService && updateService.barStatus
    ? String(updateService.barStatus)
    : (updateAvailable ? "available" : "none")

  readonly property string glyph: {
    if (status === "reboot") return "\uf01e"
    if (status === "failed") return "\uf071"
    if (status === "warnings") return "\uf071"
    if (status === "attention") return "\uf06a"
    return "\uf021"
  }

  readonly property color tint: {
    if (status === "failed") return Commons.Color.urgent
    if (status === "warnings") return Commons.Color.warning
    if (status === "running" || status === "attention" || status === "reboot") return Commons.Color.accent
    return bar ? bar.barForeground : Commons.Color.foreground
  }

  readonly property string tooltip: {
    if (status === "running") return Commons.I18n.t("update.barRunning")
    if (status === "attention") return Commons.I18n.t("update.barAttention")
    if (status === "reboot") return Commons.I18n.t("update.barReboot")
    if (status === "warnings") return Commons.I18n.t("update.barWarnings")
    if (status === "failed") return Commons.I18n.t("update.barFailed")
    return Commons.I18n.t("bar.pendingUpdates")
  }

  function openUpdatePanel() {
    if (root.bar && root.bar.shell && typeof root.bar.shell.summon === "function") {
      root.bar.shell.summon("omarchy.system-update", "{}")
    } else if (root.bar) {
      root.bar.run("omarchy-update-ui")
    }
  }

  visible: status !== "none"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.glyph
    foreground: root.tint
    slotSize: Style.bar.statusSlot
    tooltipText: root.tooltip
    onPressed: root.openUpdatePanel()

    RotationAnimation on textRotation {
      from: 0
      to: 360
      duration: Style.duration(1800)
      loops: Animation.Infinite
      running: root.status === "running" && root.visible && !Style.reduceMotion
      onRunningChanged: if (!running) button.textRotation = 0
    }
  }
}
