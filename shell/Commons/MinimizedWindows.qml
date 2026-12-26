pragma Singleton
import QtQuick
import Quickshell

// Minimized windows wait on a hidden workspace, so something has to be there to
// bring them back: the dock, which the shell sets here, or a bar with a list of
// windows, each of which adds itself with `bringsBack` saying whether it is in
// reach. When the last one goes, the windows return to where they were.
Singleton {
  id: root
  property var dock: null
  property var ways: []
  readonly property bool canReturn: (dock && dock.visibility !== "off") || ways.some(way => way && way.bringsBack)

  function add(way) { ways = ways.concat([way]) }
  function remove(way) { ways = ways.filter(other => other !== way) }

  // A bar that is laid out anew is gone for a moment, a shell that starts takes
  // longer to have one, and there is none while no screen is on.
  property bool started: false
  onCanReturnChanged: {
    if (!canReturn) return
    // The dock syncs as the shell starts.
    if (started) syncButton()
    started = true
  }

  // Titlebars have a minimize button only while a window can come back.
  function syncButton() { Util.execDetached("omarchy-dock sync-glass") }

  Timer {
    interval: root.started ? 1500 : 10000
    running: !root.canReturn && Quickshell.screens.length > 0
    onTriggered: {
      root.started = true
      Util.execDetached("omarchy-hyprland-window-unminimize")
      root.syncButton()
    }
  }

  ShellIpc {
    target: "omarchy.minimized"
    function canReturn(): string { return root.canReturn ? "yes" : "no" }
  }
}
