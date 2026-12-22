import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Ui

// Dimmed while the scratchpad is empty, and filled while it is open on this
// bar's monitor.
BarWidget {
  id: root
  moduleName: "omarchy.scratchpad"

  readonly property string workspaceName: "special:scratchpad"

  readonly property var monitor: {
    var window = root.QsWindow.window
    var screen = window ? window.screen : null
    return screen ? Hyprland.monitorFor(screen) : Hyprland.focusedMonitor
  }

  // Hyprland drops the workspace once it is empty and closed.
  readonly property int count: {
    var values = Hyprland.workspaces.values
    for (var i = 0; i < values.length; i++) {
      if (values[i].name === root.workspaceName) return values[i].toplevels.values.length
    }
    return 0
  }

  // Bar.qml refreshes the monitors whenever a special workspace opens or closes.
  readonly property bool shown: {
    var ipc = root.monitor ? root.monitor.lastIpcObject : null
    var special = ipc ? ipc.specialWorkspace : null
    return special ? special.name === root.workspaceName : false
  }

  // The scratchpad opens on the focused monitor, so a click on another
  // monitor's bar focuses that monitor first.
  function toggle() {
    if (root.monitor && !root.monitor.focused)
      Hyprland.dispatch("hl.dsp.focus({ monitor = \"" + root.monitor.name + "\" })")
    Hyprland.dispatch("hl.dsp.workspace.toggle_special(\"scratchpad\")")
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.shown ? "\u{F17F1}" : "\u{F17F2}"
    dimmed: root.count === 0 && !root.shown
    tooltipText: root.count > 0
      ? I18n.tn("bar.scratchpadWindows", root.count).arg(I18n.formatNumber(root.count))
      : I18n.t("bar.scratchpadEmpty")
    onPressed: root.toggle()
  }
}
