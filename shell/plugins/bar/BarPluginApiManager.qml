import QtQuick
import qs.Ui

// Manages cached PluginBarApi facades, host-stamped object ownership, and
// coalesced synchronization for third-party bar widgets.
Item {
  id: manager

  required property var bar
  property var pluginBarApis: ({})
  // target -> { target, pluginId, clickTarget, popout }. Keyed by object so a
  // registration edits one entry in place instead of copying and rescanning an
  // array in QML; Qt's Map still finds a key by a native linear scan.
  readonly property var pluginObjectOwners: new Map()
  property bool pluginBarApiSyncQueued: false

  visible: false

  Component {
    id: pluginBarApiComponent
    PluginBarApi { }
  }

  function publicLayoutConfig() {
    return JSON.parse(JSON.stringify(manager.bar.layoutConfig || {}))
  }

  function bindPluginBarApi(api) {
    if (!api) return
    api.foreground = Qt.binding(function() { return manager.bar.foreground })
    api.barForeground = Qt.binding(function() { return manager.bar.barForeground })
    api.background = Qt.binding(function() { return manager.bar.background })
    api.urgent = Qt.binding(function() { return manager.bar.urgent })
    api.fontFamily = Qt.binding(function() { return manager.bar.fontFamily })
    api.position = Qt.binding(function() { return manager.bar.position })
    api.vertical = Qt.binding(function() { return manager.bar.vertical })
    api.barHidden = Qt.binding(function() { return manager.bar.barHidden })
    api.sessionLocked = Qt.binding(function() { return manager.bar.sessionLocked })
    api.barSize = Qt.binding(function() { return manager.bar.barSize })
    api.transparent = Qt.binding(function() { return manager.bar.transparent })
    api.foregroundAnimationEnabled = Qt.binding(function() { return manager.bar.foregroundAnimationEnabled })
    api.traySectionDragActive = Qt.binding(function() { return manager.bar.traySectionDragActive })
    api.traySectionPopoutOpen = Qt.binding(function() { return manager.bar.traySectionPopoutOpen })
    manager.syncPluginBarApiObjects(api)
  }

  // Each api keeps its own detached copy of the layout. A flush serialises
  // the layout once and passes the string in so it is not re-serialised for
  // every plugin.
  function syncPluginBarApiObjects(api, layoutSnapshot) {
    if (!api) return
    api.activePopout = manager.pluginOwnsBarObject(api.pluginId, manager.bar.activePopout)
      ? manager.bar.activePopout : (manager.bar.activePopout ? api.foreignPopoutMarker : null)
    api.clickTargets = manager.pluginClickTargets(api.pluginId)
    api.layoutConfig = layoutSnapshot !== undefined
      ? JSON.parse(layoutSnapshot) : manager.publicLayoutConfig()
  }

  function pluginObjectRecord(target) {
    return target ? (pluginObjectOwners.get(target) || null) : null
  }

  function markPluginObject(pluginId, target, role) {
    var key = String(pluginId || "")
    if (!key || !target) return false
    var record = manager.pluginObjectRecord(target)
    if (record && record.pluginId !== key) return false
    if (!record) {
      record = { target: target, pluginId: key, clickTarget: false, popout: false }
      pluginObjectOwners.set(target, record)
    }
    record[role] = true
    return true
  }

  function unmarkPluginObject(pluginId, target, role) {
    var key = String(pluginId || "")
    var record = manager.pluginObjectRecord(target)
    if (!record || record.pluginId !== key) return
    record[role] = false
    if (!record.clickTarget && !record.popout) pluginObjectOwners.delete(target)
  }

  function pluginOwnsBarObject(pluginId, target) {
    var record = target ? manager.pluginObjectRecord(target) : null
    return !!record && record.pluginId === String(pluginId || "")
  }

  function pluginClickTargets(pluginId) {
    var out = []
    var targets = manager.bar.clickTargets
    for (var i = 0; i < targets.length; i++) {
      var target = targets[i]
      if (manager.pluginOwnsBarObject(pluginId, target)) out.push(target)
    }
    return out
  }

  // Every click target registration, popout change and layout change used to
  // resync every plugin api synchronously. Startup alone is hundreds of
  // registrations, each walking every api and every target, so coalesce them
  // into one resync per event-loop turn (as onWidgetHostsChanged already does
  // for prunePluginBarApis). bindPluginBarApi still syncs a brand-new api
  // directly so a widget never sees an empty api on its first read.
  function schedulePluginBarApiSync() {
    if (pluginBarApiSyncQueued) return
    pluginBarApiSyncQueued = true
    Qt.callLater(manager.syncAllPluginBarApiObjects)
  }

  function syncAllPluginBarApiObjects() {
    pluginBarApiSyncQueued = false
    var layoutSnapshot = JSON.stringify(manager.bar.layoutConfig || {})
    for (var id in pluginBarApis) {
      var api = pluginBarApis[id]
      if (api) manager.syncPluginBarApiObjects(api, layoutSnapshot)
    }
  }

  function registerPluginClickTarget(pluginId, target) {
    if (!manager.markPluginObject(pluginId, target, "clickTarget")) return
    manager.bar.registerClickTarget(target)
  }

  function unregisterPluginClickTarget(pluginId, target) {
    if (!manager.pluginOwnsBarObject(pluginId, target)) return
    manager.bar.unregisterClickTarget(target)
    manager.unmarkPluginObject(pluginId, target, "clickTarget")
  }

  // A plugin may read api.activePopout right after asking for its popout, so
  // its own api is brought up to date inline; everyone else waits for the
  // coalesced resync.
  function requestPluginPopout(pluginId, owner) {
    if (!manager.markPluginObject(pluginId, owner, "popout")) return
    manager.bar.requestPopout(owner)
    manager.syncPluginBarApiObjects(pluginBarApis[String(pluginId || "")])
  }

  function releasePluginPopout(pluginId, owner) {
    if (!manager.pluginOwnsBarObject(pluginId, owner)) return
    manager.bar.releasePopout(owner)
    manager.unmarkPluginObject(pluginId, owner, "popout")
    manager.syncPluginBarApiObjects(pluginBarApis[String(pluginId || "")])
  }

  function pluginBarApiFor(pluginId, moduleName, registered) {
    var key = String(pluginId || "")
    if (!key) return null

    var pluginShell = null
    if (registered && manager.bar.shell && typeof manager.bar.shell.pluginShellForId === "function") {
      // Only the trusted built-in bar receives ShellRoot and can request a
      // service-capable facade for the widget it is instantiating.
      pluginShell = manager.bar.shell.pluginShellForId(moduleName)
    } else if (manager.bar.shell && typeof manager.bar.shell.pluginShellForBarEntry === "function") {
      // Replacement bars receive a service-less entry facade. Giving an
      // untrusted bar a generic facade factory would let it retrieve another
      // third-party plugin's live service object.
      pluginShell = manager.bar.shell.pluginShellForBarEntry(key, moduleName)
    }

    if (pluginBarApis[key]) {
      pluginBarApis[key].shell = pluginShell
      return pluginBarApis[key]
    }

    var api = pluginBarApiComponent.createObject(null, {
      pluginId: key,
      moduleName: String(moduleName || ""),
      shell: pluginShell,
      _showTooltip: function(target, text) { manager.bar.showTooltip(target, text) },
      _hideTooltip: function(target) { manager.bar.hideTooltip(target) },
      _registerClickTarget: function(target) { manager.registerPluginClickTarget(key, target) },
      _unregisterClickTarget: function(target) { manager.unregisterPluginClickTarget(key, target) },
      _requestPopout: function(owner) { manager.requestPluginPopout(key, owner) },
      _releasePopout: function(owner) { manager.releasePluginPopout(key, owner) },
      _switchPanelFrom: function(owner, direction) { return manager.bar.switchPanelFrom(owner, direction) },
      _notePopoutCard: function(card) { manager.bar.notePopoutCard(card) },
      _popoutCardFor: function(owner) { return manager.bar.popoutCardFor(owner) },
      _popoutAlignOf: function(owner) { return manager.bar.popoutAlignOf(owner) },
      _targetBelongsToWindow: function(target, window) { return manager.bar.targetBelongsToWindow(target, window) },
      _moduleWidgets: function(requestedId) {
        return String(requestedId || "") === String(moduleName || "")
          ? manager.bar.moduleWidgets(moduleName) : []
      },
      _run: function(command) { manager.bar.run(command) }
    })
    if (!api) return null
    manager.bindPluginBarApi(api)

    var next = ({})
    for (var id in pluginBarApis) next[id] = pluginBarApis[id]
    next[key] = api
    pluginBarApis = next
    return api
  }

  function pluginBarApiUsed(pluginId) {
    var hosts = manager.bar.widgetHosts
    for (var i = 0; i < hosts.length; i++) {
      var host = hosts[i]
      if (host && host.pluginApiId === pluginId) return true
    }
    return false
  }

  function releasePluginObjects(pluginId) {
    var owned = Array.from(pluginObjectOwners.values())
    for (var i = 0; i < owned.length; i++) {
      var record = owned[i]
      if (!record || record.pluginId !== pluginId) continue
      if (record.clickTarget) manager.bar.unregisterClickTarget(record.target)
      if (record.popout && manager.bar.activePopout === record.target) manager.bar.releasePopout(record.target)
      pluginObjectOwners.delete(record.target)
    }
  }

  function prunePluginBarApis() {
    var next = ({})
    for (var id in pluginBarApis) {
      var api = pluginBarApis[id]
      if (manager.pluginBarApiUsed(id)) {
        next[id] = api
        continue
      }
      manager.releasePluginObjects(id)
      if (api && typeof api.destroy === "function") api.destroy()
    }
    pluginBarApis = next
  }

  Connections {
    target: manager.bar
    function onActivePopoutChanged() { manager.schedulePluginBarApiSync() }
    function onClickTargetsChanged() { manager.schedulePluginBarApiSync() }
    function onLayoutConfigChanged() { manager.schedulePluginBarApiSync() }
    function onWidgetHostsChanged() { Qt.callLater(manager.prunePluginBarApis) }
  }

  Component.onDestruction: {
    for (var id in pluginBarApis) {
      manager.releasePluginObjects(id)
      if (pluginBarApis[id] && typeof pluginBarApis[id].destroy === "function")
        pluginBarApis[id].destroy()
    }
    pluginBarApis = ({})
  }
}
