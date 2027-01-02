import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import qs.Ui as Ui
import "plugins/agents" as Agents

ShellRoot {
  id: root

  readonly property string routerDir: Quickshell.env("OMARCHY_TEST_ROUTER_DIR")
  readonly property string snapshot: routerDir + "/agents/local.json"
  property FileView watcher
  property Loader picker
  property int loads: 0
  property int cycle: 0

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); blockWrites: true; printErrors: false }
  FloatingWindow {
    visible: true
    implicitWidth: 100
    implicitHeight: 40
    Agents.Panel {
      id: agents
      width: 32
      height: 32
      // The lazy content can already include setup when the column appears.
      // Observe it now, before the delayed router binding settles on the index.
      onColumnChanged: {
        if (!column) return
        root.picker = column.children.find(item => item instanceof Loader)
        if (!root.picker) return root.finish("Missing setup loader")
        if (root.picker.item) root.loads++
        root.picker.loaded.connect(function() { root.loads++ })
      }
    }
  }

  function finish(reason) {
    check.stop()
    result.setText(JSON.stringify({ ok: !reason, reason: reason }))
  }

  function watchingRouterDir(usage) {
    return usage.data.some(item => item instanceof FileView && item.watchChanges && item.path === root.routerDir)
  }

  // Change the publication only while closed. Reopening must read it afresh.
  Process {
    id: publish
    onExited: function(code) {
      if (code !== 0) return root.finish("Could not change the router snapshot")
      root.cycle++
      agents.open()
    }
  }

  Component.onCompleted: agents.open()

  Timer {
    id: check
    interval: 50
    repeat: true
    running: true
    property int ticks: 0
    onTriggered: {
      if (++ticks > 160) return root.finish("Popup did not settle on cycle " + root.cycle)
      if (publish.running) return
      const usage = agents.data.find(item => item instanceof Agents.Main)
      const popup = agents.data.find(item => item instanceof Ui.KeyboardPanel)
      if (!usage || !popup) return root.finish("Missing Agents usage or popup")
      if (usage.panelVisible !== popup.visible) return root.finish("Popup visibility did not reach Main")
      // Closing starts a fade. Only expect the watch to detach once the popup hides.
      if (popup.visible !== agents.opened || popup.backingWindowVisible !== agents.opened) return

      if (!agents.opened) {
        if (!root.watcher || !root.picker) return root.finish("Lost the retained panel on close")
        if (root.watcher.path || usage.routerDir || usage.routerStats)
          return root.finish("Closing left the router watch or sample attached")
        if (root.watchingRouterDir(usage))
          return root.finish("Closing left the router directory watched")
        if (root.cycle === 2) return root.finish("")
        if (!agents.indexShown || root.picker.active || root.loads)
          return root.finish("Closing the router index loaded setup")
        if (root.cycle === 0) publish.exec(["mv", root.snapshot + ".next", root.snapshot])
        else publish.exec(["mv", root.snapshot, root.snapshot + ".old"])
        return
      }

      if (!agents.column) return
      if (root.cycle === 2) {
        if (!agents.picking || !root.picker.item) return
        if (usage.routerStats || root.loads !== 1) return root.finish("Removing the snapshot must load setup once")
        // Close while the fallback watch is active, before a snapshot can replace it.
        if (!root.watchingRouterDir(usage)) return root.finish("Missing router directory watch")
        agents.close()
        return
      }
      if (!usage.routerStats || !agents.indexShown) return
      if (root.cycle === 0) {
        root.watcher = usage.data.find(item => item instanceof Commons.WatchedFile && item.path === root.snapshot)?.watcher
        if (!root.watcher || !root.picker) return root.finish("Missing router watch or setup loader")
      }
      if (usage.enabledProviders.length || root.picker.active || root.loads)
        return root.finish("Expected the router-only index without setup")
      if (!root.watcher.watchChanges || root.watcher.path !== root.snapshot)
        return root.finish("Opening did not attach the router watch")
      if (usage.routerStats.usageStatusText !== (root.cycle === 0 ? "first" : "second"))
        return root.finish("Opening did not read the current router snapshot")
      agents.close()
    }
  }
}
