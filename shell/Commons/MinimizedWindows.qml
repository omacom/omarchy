pragma Singleton
import QtQuick
import Quickshell

// Minimized windows wait on a hidden workspace, so something has to be there to
// bring them back: the dock, or a bar with a list of windows. Each of those,
// clones too, adds itself here, with `bringsBack` saying whether it is in
// reach. When the last one goes, the windows return to where they were.
Singleton {
  id: root
  property var ways: []
  readonly property bool canReturn: ways.some(way => way && way.bringsBack)

  function add(way) { ways = ways.concat([way]) }
  function remove(way) { ways = ways.filter(other => other !== way) }

  onCanReturnChanged: canReturn ? gone.stop() : gone.restart()

  // A bar that is laid out anew is gone for a moment, and every bar is while no
  // screen is on.
  Timer {
    id: gone
    interval: 1500
    onTriggered: if (Quickshell.screens.length > 0) Util.execDetached("omarchy-hyprland-window-unminimize")
  }

  ShellIpc {
    target: "omarchy.minimized"
    function canReturn(): string { return root.canReturn ? "yes" : "no" }
  }
}
