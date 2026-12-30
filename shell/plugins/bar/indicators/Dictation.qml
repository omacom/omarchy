import QtQuick
import Quickshell.Services.Pipewire
import qs.Commons
import qs.Ui

BarIndicator {
  // Dictate names the stream it records through, so its presence is the state.
  active: Pipewire.nodes.values.some(node => node.isStream && !node.isSink && node.name === "dictate")
  activeText: "󰍬"
  activeTooltipText: I18n.t("bar.stopDictation")
  revealWhenInactive: false

  onPressed: if (bar) bar.run("omarchy-dictation-dictate stop")
}
