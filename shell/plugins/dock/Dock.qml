import QtQuick
import "Interactions.js" as Actions
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import "DockModel.js" as DockModel

// An app dock: pinned apps, running apps, and a grid of every app. A floating
// workspace has no tiles to hand the apps out, so the dock is a place to find
// them there. Tiled workspaces get it too, unless turned off. It stays out
// on an empty workspace by default. Minimized windows wait here too.
Item {
  id: root

  property var shell: null
  property var manifest: null

  readonly property var appLibrary: shell ? shell.appLibrary : null
  readonly property var dockConfig: shell && shell.shellConfig && shell.shellConfig.dock ? shell.shellConfig.dock : ({})
  readonly property var defaultDockConfig: shell && shell.defaultsConfig && shell.defaultsConfig.dock ? shell.defaultsConfig.dock : ({})
  readonly property var prefs: Actions.preferences(dockConfig)

  function changeOption(key, value) {
    if (!shell || !Object.prototype.hasOwnProperty.call(Actions.defaults, key)) return
    shell.mutateShellConfig(function(config) {
      config.dock = Object.assign({}, config.dock || {})
      config.dock[key] = value
    })
  }

  readonly property string helper: decodeURIComponent(String(Qt.resolvedUrl("dock_bridge.py")).replace(/^file:\/\//, ""))
  property var status: ({ apps: {}, partial: [] })
  readonly property var indicators: visibility === "off" ? [] :
    (prefs.badges ? ["badges"] : []).concat(prefs.progress ? ["progress"] : [])
      .concat(prefs.progress && prefs.estimates ? ["estimates"] : [])
  readonly property string watchMode: indicators.join(" ")
  onWatchModeChanged: Qt.callLater(startBridge)
  function startBridge() {
    if (bridge.running) {
      if (bridge.mode !== watchMode) bridge.running = false
      return
    }
    root.status = { apps: {}, partial: [] }
    if (!watchMode) return
    bridge.mode = watchMode
    bridge.command = ["/usr/bin/python3", "-I", root.helper, "watch"].concat(indicators)
    bridge.running = true
  }
  Process {
    id: bridge
    property string mode: ""
    stdinEnabled: true
    stdout: SplitParser {
      onRead: function(line) {
        if (line.length > 65536) return
        try {
          var data = JSON.parse(line)
          if (data && data.apps && Array.isArray(data.partial)) root.status = data
        } catch (error) { console.warn("Invalid dock indicator update") }
      }
    }
    onExited: function(code) {
      root.status = { apps: {}, partial: [] }
      if (mode !== root.watchMode) Qt.callLater(root.startBridge)
      else if (code) console.warn("Dock indicator helper stopped", code)
    }
  }

  function openFiles(key, urls) {
    var files = Actions.localFiles(urls)
    if (!prefs.fileDrop || !files.length || !root.itemFor(key) || fileOpener.running) return false
    fileOpener.command = ["/usr/bin/python3", "-I", root.helper, "open", key].concat(files)
    fileOpener.running = true
    return true
  }

  Process {
    id: fileOpener
    onExited: function(code) {
      if (code) Quickshell.execDetached(["omarchy-notification-send", Commons.I18n.t("dock.name"), Commons.I18n.t("dock.dropError")])
    }
  }

  function toggleDivider(key) {
    var keys = prefs.dividers.filter(function(id) { return id !== key })
    if (keys.length === prefs.dividers.length) keys.push(key)
    changeOption("dividers", keys)
  }

  // A floating window can move without a workspace or focus event. Refresh
  // only when there is a visible floating client and smart hiding needs it.
  readonly property bool smartMode: root.visibility === "smart"
  Timer {
    id: geometryPoll
    // Poll only for silent moves. Back off after three unchanged samples.
    property int stable: 0
    property string previous: ""
    interval: stable < 3 ? 500 : 1500
    onRunningChanged: if (!running) { stable = 0; previous = "" }
    repeat: true
    running: root.smartMode && Hyprland.toplevels.values.some(function(t) {
      var info = t.lastIpcObject
      return !!info && info.floating && !info.hidden && info.mapped !== false && !info.fullscreen && !!t.workspace &&
        (info.pinned || (t.monitor && t.monitor.activeWorkspace === t.workspace))
    })
    onTriggered: {
      var geometry = Hyprland.toplevels.values.map(function(t) {
        var c = t.lastIpcObject
        return c && c.floating && !c.hidden ? [t.address, c.at, c.size].join(",") : ""
      }).join("|")
      stable = previous === geometry ? Math.min(3, stable + 1) : 0
      previous = geometry
      Hyprland.refreshToplevels()
    }
  }
  Timer {
    id: checkBounds
    interval: 140
    onTriggered: if (root.smartMode) {
      geometryPoll.stable = 0
      Hyprland.refreshToplevels()
    }
  }

  function cycle(item, direction) {
    if (!item) return
    var live = item.windows.filter(function(c) { return c && c.toplevel })
    var index = Actions.cycleIndex(live, direction)
    if (index >= 0) bringForward(live[index])
  }

  readonly property string position: DockModel.normalizePosition(dockConfig.position)
  readonly property bool vertical: DockModel.isVertical(position)
  readonly property string visibility: DockModel.normalizeVisibility(dockConfig.visibility, dockConfig.autohide)
  // Auto unless set to glassy or none, or turned on or off as the
  // backdrop it used to be.
  readonly property string background: dockConfig.background || (dockConfig.backdrop === false ? "none" : dockConfig.backdrop === true ? "glassy" : "auto")
  // Hyprland blurs behind the dock only while its toggle follows a dock that is
  // turned on and may show its shelf, so whatever wrote shell.json, the shell
  // brings it along, from its first start onwards.
  readonly property bool blurred: background !== "none" && visibility !== "off"
  onBlurredChanged: Util.execDetached("omarchy-dock sync-glass")

  // A dock being dragged by its apps button: the screen it is on, the edge it
  // would land on, and its size, for the outline that previews the move.
  property var moveScreen: null
  property string moveEdge: ""
  property real moveLength: 0
  property real moveThickness: 0

  // The dock's order for the session, as desktop ids, set when the user moves
  // an app: a drag moves it, and keeping it in the dock puts it at the end. An
  // app the order does not know yet goes at the end. Pins are saved in this
  // order.
  property var order: []

  // A reorder shows at once rather than when the saved config comes back.
  // Pins saved from outside the dock in another order, such as a reset to the
  // defaults, take over from the session's order.
  property var pendingPins: null
  onDockConfigChanged: {
    if (!pendingPins && !DockModel.orderKeepsPins(order, DockModel.pinnedIds(dockConfig, defaultDockConfig))) order = []
    pendingPins = null
  }

  // Entries that can claim a terminal app's window: those run in a terminal,
  // and those that hand the terminal an app id of their own.
  readonly property var terminalEntries: {
    var values = DesktopEntries.applications.values
    var out = []
    for (var i = 0; i < values.length; i++) {
      var entry = values[i]
      if (entry.runInTerminal || String(entry.execString || "").indexOf("--app-id=") >= 0)
        out.push({ id: entry.id, execString: entry.execString, command: entry.command, runInTerminal: entry.runInTerminal })
    }
    return out
  }

  // Entries that name a web app's window, which can claim that app's other
  // windows.
  readonly property var webAppEntries: {
    var values = DesktopEntries.applications.values
    var out = []
    for (var i = 0; i < values.length; i++) {
      var entry = values[i]
      if (String(entry.startupClass || "").indexOf("chrome-") === 0)
        out.push({ id: entry.id, startupClass: entry.startupClass })
    }
    return out
  }

  function entryForAppId(appId) {
    var entry = DesktopEntries.heuristicLookup(appId)
    if (entry) return entry
    var id = DockModel.claimingEntryId(appId, root.terminalEntries) || DockModel.webAppEntryId(appId, root.webAppEntries)
    return id ? DesktopEntries.byId(id) : null
  }

  // A pinned app that is not installed has nothing to launch, so it is left
  // out until it is. Windows are matched to the desktop entry that claims them.
  readonly property var items: {
    var appsRevision = DesktopEntries.applications.values.length
    var pinned = (root.pendingPins || DockModel.pinnedIds(dockConfig, defaultDockConfig)).filter(function(id) {
      return !!DesktopEntries.byId(id)
    })

    var windows = []
    var toplevels = Hyprland.toplevels.values
    for (var i = 0; i < toplevels.length; i++) {
      var toplevel = toplevels[i].wayland
      if (!toplevel || !toplevel.appId) continue
      var workspace = toplevels[i].workspace
      var minimized = !!workspace && DockModel.isMinimizedWorkspace(workspace.name)
      // A dialog belongs to its parent's window and has no place of its own,
      // unless it is minimized: the dock is then the only way back to it.
      if (toplevel.parent && !minimized) continue
      var entry = root.entryForAppId(toplevel.appId)
      windows.push({
        desktopId: entry ? entry.id : toplevel.appId,
        key: entry ? DockModel.standInKey(entry.id, entry.categories, pinned) : toplevel.appId,
        hasEntry: !!entry && !entry.noDisplay,
        workspaceId: workspace ? workspace.id : -1,
        minimized: minimized,
        handle: toplevels[i],
        address: toplevels[i].address,
        toplevel: toplevel
      })
    }

    return DockModel.orderItems(DockModel.buildItems(pinned, windows), root.order)
  }

  readonly property var itemsByKey: {
    var byKey = {}
    for (var i = 0; i < root.items.length; i++) byKey[root.items[i].key] = root.items[i]
    return byKey
  }

  function itemFor(key) {
    return root.itemsByKey[key] || null
  }

  // The dock's slots follow this model rather than the items list itself, so
  // a slot survives a window opening or closing instead of being rebuilt
  // under the pointer, and a reorder moves slots rather than replacing them.
  property alias itemModel: itemModel

  ListModel { id: itemModel }

  onItemsChanged: syncItemModel()

  function shownKeys() {
    return root.items.map(function(item) { return item.key })
  }

  function syncItemModel() {
    var keys = root.items.map(function(item) { return item.key })
    for (var i = 0; i < keys.length; i++) {
      if (i < itemModel.count && itemModel.get(i).key === keys[i]) continue
      var found = -1
      for (var j = i + 1; j < itemModel.count; j++) {
        if (itemModel.get(j).key === keys[i]) { found = j; break }
      }
      if (found >= 0) itemModel.move(found, i, 1)
      else itemModel.insert(i, { key: keys[i] })
    }
    if (itemModel.count > keys.length) itemModel.remove(keys.length, itemModel.count - keys.length)
    root.settleLaunches()
    for (var key in lastMinimized) {
      var current = itemFor(key)
      if (!current || !current.windows.some(function(c) { return c.toplevel && Actions.addressOf(c) === lastMinimized[key] }))
        delete lastMinimized[key]
    }
  }

  // An app launched from the dock pulses its dot until a new window of it
  // shows up, a bar panel opens, or ten seconds pass.
  property var launches: ({})
  readonly property int launchTimeout: 10000

  function isLaunching(key) {
    return root.launches[key] !== undefined
  }

  function settleLaunches() {
    var next = {}
    var changed = false
    var now = Date.now()
    for (var key in root.launches) {
      var launch = root.launches[key]
      var item = root.itemsByKey[key]
      var windows = item ? item.windows.length : 0
      if (windows > launch.windows || now - launch.at > root.launchTimeout) changed = true
      else next[key] = launch
    }
    if (changed) root.launches = next
  }

  Timer {
    interval: 1000
    repeat: true
    running: Object.keys(root.launches).length > 0
    onTriggered: root.settleLaunches()
  }

  Connections {
    target: root.shell ? root.shell.bar : null
    ignoreUnknownSignals: true
    function onActivePopoutChanged() {
      if (root.shell.bar.activePopout && Object.keys(root.launches).length > 0) root.launches = ({})
    }
  }

  function entryFor(item) {
    return item ? DesktopEntries.byId(item.key) : null
  }

  function iconFor(item) {
    var entry = entryFor(item)
    var candidates = DockModel.iconCandidates(entry ? entry.icon : "", item ? item.key : "")
    if (root.appLibrary) return root.appLibrary.iconSource(candidates)
    for (var i = 0; i < candidates.length; i++) {
      var themed = Quickshell.iconPath(candidates[i], true)
      if (themed.length > 0) return themed
    }
    return Quickshell.iconPath("application-x-executable", true)
  }

  function launch(item) {
    var entry = entryFor(item)
    if (!entry) return
    var next = Object.assign({}, root.launches)
    next[item.key] = { at: Date.now(), windows: item.windows.length }
    root.launches = next
    root.launchEntry(entry)
  }

  function launchEntry(entry) {
    if (entry && root.appLibrary) root.appLibrary.launch(entry.id, entry.name)
  }

  // Session-only addresses, discarded when the window leaves the model.
  property var lastMinimized: Object.create(null)

  function activate(item) {
    if (!item) return
    var live = item.windows.filter(function(c) { return c && c.toplevel })
    if (!live.length) {
      if (!item.windows.length && !root.isLaunching(item.key)) root.launch(item)
      return
    }
    var monitor = Hyprland.focusedMonitor
    var workspaceId = monitor && monitor.activeWorkspace ? monitor.activeWorkspace.id : -1
    var mode = root.appLibrary ? root.appLibrary.dockClickMode(item.key) : ""
    if (Actions.agentKey(item.key) || live.some(function(c) { return Actions.agentKey(c.toplevel.appId) }))
      mode = ""
    if (prefs.minimize && mode !== "new") {
      var focused = live.find(function(c) {
        return c.workspaceId === workspaceId && !c.minimized && c.toplevel.activated
      })
      var address = Actions.addressOf(focused)
      if (address) {
        lastMinimized[item.key] = address
        Quickshell.execDetached(["omarchy-hyprland-window-minimize", address])
        return
      }
      var previous = lastMinimized[item.key]
      if (previous) {
        delete lastMinimized[item.key]
        var parked = live.find(function(c) { return c.minimized && Actions.addressOf(c) === previous })
        if (parked) {
          root.bringForward(parked)
          return
        }
      }
    }
    var index = DockModel.pickClickWindow(mode, live.map(function(c) {
      return { workspaceId: c.workspaceId, minimized: c.minimized, activated: c.toplevel.activated }
    }), workspaceId)
    if (index < 0) root.launch(item)
    else root.bringForward(live[index])
  }

  property var pendingNoAnimUnsets: []

  function scheduleNoAnimUnset(address) {
    if (pendingNoAnimUnsets.indexOf(address) < 0)
      pendingNoAnimUnsets = pendingNoAnimUnsets.concat([address])
    noAnimUnsetTimer.restart()
  }

  function flushNoAnimUnsets() {
    noAnimUnsetTimer.stop()
    var addresses = pendingNoAnimUnsets
    pendingNoAnimUnsets = []
    for (var i = 0; i < addresses.length; i++)
      Hyprland.dispatch("hl.dsp.window.set_prop({ prop = \"no_anim\", value = \"unset\", window = \"address:" + addresses[i] + "\" })")
  }

  // If the dock is disabled or reloaded within 400ms of restoring a minimized
  // window, flush pending resets immediately so no_anim isn't left stuck on.
  Component.onDestruction: flushNoAnimUnsets()

  Timer {
    id: noAnimUnsetTimer
    interval: 400
    repeat: false
    onTriggered: root.flushNoAnimUnsets()
  }

  // A minimized window first comes back to the workspace in front of the user.
  function bringForward(window) {
    if (!window || !window.toplevel) return
    var address = Actions.addressOf(window)
    if (!address) {
      window.toplevel.activate()
      return
    }
    var target = "window = \"address:" + address + "\""
    if (window.minimized) {
      var monitor = Hyprland.focusedMonitor
      var workspace = monitor && monitor.activeWorkspace ? monitor.activeWorkspace.id : -1
      if (!(workspace >= 1)) return
      // A restored window is simply there again, without animating in.
      Hyprland.dispatch("hl.dsp.window.set_prop({ prop = \"no_anim\", value = \"1\", " + target + " })")
      Hyprland.dispatch("hl.dsp.window.move({ workspace = \"" + workspace + "\", " + target + " })")
      scheduleNoAnimUnset(address)
    }
    Hyprland.dispatch("hl.dsp.focus({ " + target + " })")
    // Raising a tiled window also changes the order cycle_next walks.
    Hyprland.dispatch(`function()
      local window = hl.get_window("address:${address}")
      if window and window.floating then
        hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = window }))
      end
    end`)
  }

  function quit(item) {
    if (!item) return
    var current = root.itemFor(item.key)
    if (!current) return
    var windows = current.windows.slice()
    for (var i = 0; i < windows.length; i++) {
      if (windows[i] && windows[i].toplevel) windows[i].toplevel.close()
    }
  }

  function openApps() {
    if (root.shell) root.shell.hide("omarchy.menu")
    appGrid.open()
  }

  function closeApps() {
    if (appGrid.opened) appGrid.close()
  }

  readonly property var pinnedKeys: root.pendingPins || DockModel.pinnedIds(root.dockConfig, root.defaultDockConfig)

  function isPinned(key) {
    return root.pinnedKeys.indexOf(key) >= 0
  }

  // Moves an app to a slot in the dock's order, pinning it there; the pins are
  // saved in the new order. The index counts the slots once the app has left
  // its own.
  function placeAt(key, index) {
    if (!key) return
    root.order = DockModel.orderWithKeyAt(root.shownKeys(), key, index)
    var pinned = {}
    root.pinnedKeys.forEach(function(other) { pinned[other] = true })
    pinned[key] = true
    root.savePins(DockModel.pinsInOrder(root.order, pinned, root.pinnedKeys))
  }

  // A reorder shows at once; the saved config catches up after.
  function savePins(pins) {
    root.pendingPins = pins
    Util.execDetached("omarchy-dock pinned " + pins.map(function(id) { return Util.shellQuote(id) }).join(" "))
  }

  function moveItem(fromIndex, toIndex) {
    if (fromIndex !== toIndex) root.placeAt(root.shownKeys()[fromIndex], toIndex)
  }

  // An app dropped before the slot at index, counted as the slots stand.
  function pinAt(key, index) {
    var from = root.shownKeys().indexOf(key)
    root.placeAt(key, from >= 0 && from < index ? index - 1 : index)
  }

  // Keeping an app in the dock puts it at the end; taking one out leaves it in
  // its slot while it still runs.
  function setPinned(key, pinned) {
    if (!key) return
    if (pinned) {
      root.placeAt(key, root.shownKeys().length)
    } else {
      root.pendingPins = root.pinnedKeys.filter(function(other) { return other !== key })
      Util.execDetached("omarchy-dock unpin " + Util.shellQuote(key))
    }
  }

  // Each workspace's layout is read once and cached. It only changes through
  // the layout commands, which ask the dock to refresh, or a config reload.
  // A refresh reads every layout again but keeps the old ones until the new
  // ones arrive: a theme switch reloads the config, and clearing them would
  // hide the dock in the middle of the switch.
  property var modes: ({})
  property var readModes: ({})
  property var pendingModes: []
  property int modeGeneration: 0
  property int modeProcWorkspace: -1
  property int modeProcGeneration: 0

  function isFloating(workspaceId) {
    return root.modes[workspaceId] === "floating"
  }

  function readMode(workspaceId) {
    if (!(workspaceId >= 1) || root.readModes[workspaceId]) return
    root.readModes[workspaceId] = true
    root.pendingModes.push(workspaceId)
    root.readNextMode()
  }

  function readNextMode() {
    if (modeProc.running || root.pendingModes.length === 0) return
    root.modeProcWorkspace = root.pendingModes.shift()
    root.modeProcGeneration = root.modeGeneration
    modeProc.command = ["omarchy-hyprland-workspace-layout-current", String(root.modeProcWorkspace)]
    modeProc.running = true
  }

  function refresh() {
    root.readModes = ({})
    root.pendingModes = []
    root.modeGeneration++
    var monitors = Hyprland.monitors.values
    for (var i = 0; i < monitors.length; i++) {
      if (monitors[i].activeWorkspace) root.readMode(monitors[i].activeWorkspace.id)
    }
    // Read the rest ahead of time, so the dock shows or hides the moment the
    // user switches to one.
    var workspaces = Hyprland.workspaces.values
    for (var j = 0; j < workspaces.length; j++) root.readMode(workspaces[j].id)
  }

  Component.onCompleted: {
    refresh()
    Qt.callLater(startBridge)
    syncItemModel()
    Util.execDetached("omarchy-dock sync-glass")
  }

  Process {
    id: modeProc
    stdout: StdioCollector {
      onStreamFinished: {
        var mode = text.trim()
        // A read that started before a refresh may predate the change.
        if (root.modeProcGeneration !== root.modeGeneration) return
        // A failed read is tried again the next time it is asked for.
        if (!mode) {
          delete root.readModes[root.modeProcWorkspace]
          return
        }
        var next = Object.assign({}, root.modes)
        next[root.modeProcWorkspace] = mode
        root.modes = next
      }
    }
    // Deferred: the process still reports running while it signals exit.
    onExited: Qt.callLater(root.readNextMode)
  }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      var name = event ? String(event.name) : ""
      if (root.smartMode && ["activewindowv2","openwindow","closewindow","changefloatingmode","movewindowv2","workspacev2",
          "activespecial","moveworkspacev2","monitoraddedv2","monitorremoved","configreloaded"].indexOf(name) >= 0) checkBounds.restart()
      if (name === "configreloaded") root.refresh()
      // Hyprland's window and workspace lists do not follow fullscreen on
      // their own.
      else if (name === "fullscreen") {
        Hyprland.refreshWorkspaces()
        Hyprland.refreshToplevels()
      }
    }
  }

  ShellIpc {
    target: "omarchy.dock"

    // The layout commands call this after changing a workspace's mode.
    function refresh(): void { root.refresh() }
    function apps(): void { appGrid.opened ? appGrid.close() : root.openApps() }
  }

  // An app dragged out of the app grid: the grid holds the pointer and
  // reports where it is, and the dock on that screen shows where it would land.
  function dockOn(screen) {
    var windows = docks.instances
    for (var i = 0; i < windows.length; i++) {
      if (windows[i].screen === screen) return windows[i]
    }
    return null
  }

  function moveExternalDrag(screen, x, y) {
    var windows = docks.instances
    for (var i = 0; i < windows.length; i++) {
      if (windows[i].screen === screen) windows[i].moveExternalDrag(x, y)
      else windows[i].endExternalDrag()
    }
  }

  function dropExternalDrag(screen, x, y, key) {
    var target = root.dockOn(screen)
    if (target) target.dropExternalDrag(x, y, key)
    root.endExternalDrag()
  }

  function endExternalDrag() {
    var windows = docks.instances
    for (var i = 0; i < windows.length; i++) windows[i].endExternalDrag()
  }

  Variants {
    id: docks
    model: Quickshell.screens

    delegate: Component {
      DockWindow {
        required property var modelData

        screen: modelData
        dock: root
      }
    }
  }

  Variants {
    model: Quickshell.screens

    delegate: Component {
      DockMovePreview {
        required property var modelData

        screen: modelData
        showOn: modelData
        dock: root
      }
    }
  }

  AppGrid {
    id: appGrid
    appLibrary: root.appLibrary
    dock: root
  }
}
