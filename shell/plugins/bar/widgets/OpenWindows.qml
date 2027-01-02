import QtQuick
import Quickshell.Hyprland
import qs.Commons

// The windows a taskbar or a window menu lists: those on the workspace of the
// screen its bar is on, and the minimized ones, which belong to no workspace
// while they wait.
QtObject {
  id: root

  // Whether the user can get at the list, set by the widget showing it.
  property bool bringsBack: false
  Component.onCompleted: MinimizedWindows.add(root)
  Component.onDestruction: MinimizedWindows.remove(root)

  // The bar's own window.
  property var window: null
  readonly property var monitor: window && window.screen ? Hyprland.monitorFor(window.screen) : Hyprland.focusedMonitor
  readonly property int workspaceId: monitor && monitor.activeWorkspace ? monitor.activeWorkspace.id : -1

  readonly property var windows: {
    var out = []
    var toplevels = Hyprland.toplevels.values
    for (var i = 0; i < toplevels.length; i++) {
      var toplevel = toplevels[i].wayland
      var workspace = toplevels[i].workspace
      if (!toplevel || !workspace) continue
      var minimized = String(workspace.name) === "special:minimized"
      if (toplevel.parent && !minimized) continue
      // One in the scratchpad is over the workspace while it has the focus.
      var overlaid = toplevel.activated && workspace.id < 0 && workspace.monitor === root.monitor
      if (!minimized && !overlaid && workspace.id !== root.workspaceId) continue
      out.push({
        address: "0x" + String(toplevels[i].address || "").replace(/^0x/, ""),
        appId: String(toplevel.appId || ""),
        workspaceId: workspace.id,
        pinned: !!toplevels[i].lastIpcObject?.pinned,
        minimized: minimized,
        toplevel: toplevel
      })
    }
    // Oldest first, so a button keeps its place as others come and go.
    return out
  }

  // Not kept in the list, which would be made anew with every title.
  function title(window) {
    return String(window.toplevel.title || window.appId)
  }

  function target(window) {
    return /^0x[0-9a-f]+$/i.test(window.address) ? "window = \"address:" + window.address + "\"" : ""
  }

  // A minimized window comes back to the workspace in front of the user.
  function bringForward(window) {
    var at = target(window)
    if (!at) return
    if (window.minimized) {
      if (root.workspaceId < 1) return
      Hyprland.dispatch("hl.dsp.window.move({ workspace = \"" + root.workspaceId + "\", " + at + " })")
    }
    Hyprland.dispatch("hl.dsp.focus({ " + at + " })")
    // Raising a tiled window also changes the order cycle_next walks.
    Hyprland.dispatch(`function()
      local window = hl.get_window("address:${window.address}")
      if window and window.floating then
        hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = window }))
      end
    end`)
  }
}
