import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "CapsLockModel.js" as CapsLockModel

BarIndicator {
  id: root

  property bool capsLockOn: false
  property bool refreshPending: false

  active: capsLockOn
  activeText: "󰌎"
  activeTooltipText: Commons.I18n.t("bar.capsLockOn")
  revealWhenInactive: false
  pressable: false

  function refresh() {
    if (!root.bar) return
    if (queryProc.running) {
      root.refreshPending = true
      return
    }
    root.refreshPending = false
    queryProc.running = true
  }

  onBarChanged: refresh()
  Component.onCompleted: refresh()

  // No polling: omarchy-capslock-notify refreshes omarchy.indicators on
  // Caps_Lock release, and InputDevices covers keyboard hotplug.
  Connections {
    target: root.indicatorHost
    ignoreUnknownSignals: true
    function onRefreshRequested() { root.refresh() }
  }

  Connections {
    target: InputDevices
    function onChanged() { root.refresh() }
  }

  Process {
    id: queryProc
    command: ["hyprctl", "-j", "devices"]
    onRunningChanged: {
      if (!running && root.refreshPending) Qt.callLater(root.refresh)
    }
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var result = CapsLockModel.parseCapsLockState(text)
        if (result.ok) root.capsLockOn = result.active
      }
    }
  }
}
