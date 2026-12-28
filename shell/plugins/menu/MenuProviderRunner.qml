import Quickshell.Io
import QtQuick
import "MenuModel.js" as MenuModel
import "MenuLayout.js" as MenuLayout

// Runs bash-backed and QML-native (AppLibrary) menu providers, queuing
// concurrent requests and merging fresh item maps back to Menu.qml.
Item {
  id: runner
  visible: false

  property var providers: ({})
  property var appLibrary: null
  property var items: ({})
  property var itemOrder: []
  property var providersLoaded: ({})
  property var providerQueue: []
  property int providerRevision: 0

  signal itemsMerged(var items, var itemOrder)
  signal providerCompleted()

  function reset() {
    runner.providerRevision += 1
    runner.providersLoaded = ({})
    runner.providerQueue = []
  }

  function item(id) {
    return runner.items[id] || null
  }

  // The apps provider is QML-native: rows come from the shared AppLibrary
  // (DesktopEntries) instead of a bash enumeration, so they carry image
  // icons, launch feedback, and uninstall support like the launcher.
  function mergeAppRows() {
    if (!runner.appLibrary) return

    var rows = runner.appLibrary.sortedEntries("")
    var appRows = []
    for (var j = 0; j < rows.length; j++) {
      var entry = rows[j].entry
      var appId = String(entry.id || "")
      if (!appId) continue
      var subtext = runner.appLibrary.entrySubtext(entry)
      var aliases = subtext ? [subtext] : []
      try {
        if (entry.keywords && typeof entry.keywords.join === "function") aliases = aliases.concat(entry.keywords)
      } catch (e) { }
      appRows.push({
        id: "apps." + appId,
        parent: "apps",
        kind: "app",
        icon: "",
        appIcon: String(entry.icon || ""),
        appId: appId,
        label: runner.appLibrary.entryName(entry),
        title: "",
        target: "",
        description: subtext,
        action: "",
        provider: "",
        aliases: aliases,
        searchTerms: [],
        when: "",
        checked: "",
        disabled: "",
        order: 0
      })
    }

    var merged = MenuModel.mergeAppRows(runner.items, runner.itemOrder, appRows)
    runner.itemsMerged(merged.items, merged.itemOrder)
  }

  function startForMenu(id) {
    var entry = runner.item(id)
    if (!entry || !entry.provider || runner.providersLoaded[id]) return
    if (entry.provider === "apps") {
      runner.providersLoaded[id] = true
      runner.mergeAppRows()
      return
    }
    var spec = runner.providers[entry.provider]
    if (!spec) return

    runner.providersLoaded[id] = true
    providerProc.menuId = id
    providerProc.providerKey = entry.provider
    providerProc.revision = runner.providerRevision
    providerProc.collected = ""
    providerProc.command = ["bash", "-lc", spec.script]
    providerProc.running = true
  }

  function mergeProviderRows(rows, menuId, providerKey) {
    var spec = runner.providers[providerKey]
    if (!spec) return
    var providerRows = MenuLayout.buildProviderRows(rows, menuId, providerKey, spec, MenuModel)
    var merged = MenuModel.swapProviderRows(runner.items, runner.itemOrder, menuId, providerRows)
    runner.itemsMerged(merged.items, merged.itemOrder)
  }

  function startNext() {
    if (providerProc.running) return

    while (runner.providerQueue.length > 0) {
      var id = runner.providerQueue.shift()
      var entry = runner.item(id)
      if (!entry || !entry.provider || runner.providersLoaded[id]) continue

      runner.startForMenu(id)
      return
    }
  }

  // Entering a submenu is the one moment a volatile list is worth paying for
  // again: it may have been reshaped by the last pick from it. Search doesn't
  // invalidate, or every keystroke would restart the same enumeration.
  function invalidateVolatile(id) {
    var entry = runner.item(id)
    var spec = entry && entry.provider ? runner.providers[entry.provider] : null
    if (spec && spec.volatile) runner.providersLoaded[id] = false
  }

  function loadForMenu(id) {
    var entry = runner.item(id)
    if (!entry || !entry.provider || runner.providersLoaded[id]) return

    // Native providers don't touch providerProc, so they never need to queue.
    if (entry.provider === "apps") {
      runner.startForMenu(id)
      return
    }

    if (providerProc.running) {
      if (runner.providerQueue.indexOf(id) < 0) runner.providerQueue = runner.providerQueue.concat([id])
      return
    }

    runner.startForMenu(id)
  }

  function loadForSearch(activeMenu, whenResults) {
    var active = runner.item(activeMenu) ? activeMenu : "root"

    for (var i = 0; i < runner.itemOrder.length; i++) {
      var entry = runner.item(runner.itemOrder[i])
      if (!entry || !entry.provider || runner.providersLoaded[entry.id]) continue
      if (active !== "root" && entry.id !== active && !MenuModel.isDescendantOf(runner.items, entry.id, active)) continue
      // A submenu its guard hides has no rows to search.
      if (!MenuModel.isVisible(runner.items, runner.itemOrder, whenResults, entry)) continue

      runner.loadForMenu(entry.id)
    }
  }

  Process {
    id: providerProc
    property string menuId: ""
    property string providerKey: ""
    property string collected: ""
    property int revision: 0
    stdout: SplitParser {
      onRead: function(data) { providerProc.collected += data + "\n" }
    }
    onExited: {
      if (providerProc.revision === runner.providerRevision) {
        runner.mergeProviderRows(providerProc.collected, providerProc.menuId, providerProc.providerKey)
        runner.providerCompleted()
      }
      runner.startNext()
    }
  }
}
