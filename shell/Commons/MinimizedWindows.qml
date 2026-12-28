pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Hyprland

// Minimized windows wait on a hidden workspace. A bar with a list of windows
// brings them back, and adds itself here with `bringsBack` saying whether it is
// in reach. Without one they need the dock, which comes out for them even when
// it is off.
Singleton {
  id: root
  property var lists: []
  readonly property bool waiting: Hyprland.toplevels.values.some(window => window.workspace && window.workspace.name === "special:minimized")
  readonly property bool needDock: waiting && !lists.some(list => list && list.bringsBack)

  function add(list) { lists = lists.concat([list]) }
  function remove(list) { lists = lists.filter(other => other !== list) }
}
