import QtQuick
import Quickshell.Services.Pipewire
import qs.Commons
import qs.Ui

BarIndicator {
  // Omi names the stream it listens for "Hey Omi" through, so its presence is the state.
  active: Pipewire.nodes.values.some(node => node.isStream && !node.isSink && node.name === "hey-omi")
  activeText: "󰟅"
  activeTooltipText: I18n.t("bar.stopWakeWord")
  revealWhenInactive: false

  onPressed: if (bar) bar.run("omarchy-voice wake off")
}
