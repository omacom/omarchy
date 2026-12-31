import QtQuick

import qs.Commons

// Owns capability-scoped plugin facades, their caches, detached snapshots,
// revocation on capability drift, and pruning on plugin disable/removal.
QtObject {
  id: manager

  property var host: null

  property var _pluginShellApis: ({})
  property var _pluginShellApiDescriptors: ({})
  property var _pluginBarEntryShellApis: ({})
  property var _pluginRegistryApis: ({})
  property var _pluginBarWidgetRegistryApis: ({})
  property var _pluginAppLibraryApis: ({})
  property var _pluginBarStateApis: ({})
  property var _pluginFirstPartyServiceApis: ({})

  readonly property Component pluginShellApiComponent: Component {
    PluginShellApi { }
  }

  readonly property Component pluginRegistryApiComponent: Component {
    PluginRegistryApi { }
  }

  readonly property Component pluginBarWidgetRegistryApiComponent: Component {
    PluginBarWidgetRegistryApi { }
  }

  readonly property Component pluginAppLibraryApiComponent: Component {
    PluginAppLibraryApi { }
  }

  readonly property Component pluginBarStateApiComponent: Component {
    PluginBarStateApi { }
  }

  readonly property Component pluginFirstPartyServiceApiComponent: Component {
    PluginFirstPartyServiceApi { }
  }

  readonly property Connections _appLibraryConnections: Connections {
    target: manager.host ? manager.host.appLibrary : null
    function onAppsChanged() {
      for (var id in manager._pluginAppLibraryApis)
        manager._pluginAppLibraryApis[id].appsChanged()
    }
    function onRemovalNeedsTerminal() {
      for (var id in manager._pluginAppLibraryApis)
        manager._pluginAppLibraryApis[id].removalNeedsTerminal()
    }
  }

  function publicPluginManifest(manifest) {
    if (!manifest) return null
    if (manifest.__isFirstParty) return manifest
    var copy = JSON.parse(JSON.stringify(manifest))
    // Keep __sourceDir: third-party plugins find their bundled scripts through it.
    // Only the host trust markers are withheld.
    delete copy.__isFirstParty
    delete copy.__hostCapabilities
    return copy
  }

  function publicBarConfig() {
    return JSON.parse(JSON.stringify(host.barConfig || {}))
  }

  function barConfigFor(manifest) {
    return !manifest || manifest.__isFirstParty
      ? host.barConfig : manager.publicBarConfig()
  }

  function publicBarWidgetSnapshot() {
    var source = host.barWidgetRegistry.widgets || {}
    var snapshot = {}
    for (var id in source) {
      var entry = source[id]
      if (!entry) continue
      snapshot[id] = {
        component: entry.component,
        metadata: JSON.parse(JSON.stringify(entry.metadata || {}))
      }
    }
    return snapshot
  }

  function manifestHasKind(manifest, kind) {
    return !!manifest && Array.isArray(manifest.kinds)
      && manifest.kinds.indexOf(kind) !== -1
  }

  function pluginHasBarCapabilities(manifest) {
    return manager.manifestHasKind(manifest, "bar")
  }

  // A clone of the idle or lock plugin sees that plugin's own settings.
  function publicConfigFor(manifest, name) {
    var metadata = manifest && Util.isPlainObject(manifest.omarchy) ? manifest.omarchy : null
    if (!metadata || String(metadata.clonedFrom || "") !== "omarchy." + name) return ({})
    var config = host.shellConfig && Util.isPlainObject(host.shellConfig[name])
      ? host.shellConfig[name] : ({})
    return JSON.parse(JSON.stringify(config))
  }

  function pluginCloneMaySummon(manifest, requestedId) {
    var metadata = manifest && Util.isPlainObject(manifest.omarchy) ? manifest.omarchy : null
    var sourceId = metadata ? String(metadata.clonedFrom || "") : ""
    var allowed = {
      "omarchy.audio": ["omarchy.osd"],
      "omarchy.media": ["omarchy.osd"],
      "omarchy.monitor": ["omarchy.osd"],
      "omarchy.network": ["omarchy.speedtest", "omarchy.wifiqr"]
    }
    var targets = allowed[sourceId] || []
    return targets.indexOf(String(requestedId || "")) !== -1
  }

  function pluginOwnsTarget(pluginId, requestedId) {
    var caller = String(pluginId || "")
    if (!caller) return false
    return host.pluginRegistry.resolveEnabledId(String(requestedId || "")) === caller
  }

  function pluginServiceFor(pluginId, requestedId) {
    if (!manager.pluginOwnsTarget(pluginId, requestedId)) return null
    return host.serviceFor(host.pluginRegistry.resolveEnabledId(requestedId))
  }

  function barEntryConfigured(pluginId) {
    var location = host.pluginRegistry.findEntryLocation(host.shellConfig, pluginId)
    return location && location.kind === "bar"
  }

  function barPluginMayControl(manifest, requestedId) {
    if (!manager.pluginHasBarCapabilities(manifest)) return false
    var id = host.pluginRegistry.resolveEnabledId(String(requestedId || ""))
    var target = host.pluginRegistry.installedPlugins[id]
    if (!target || host.isAuthenticationService(target, id)) return false
    if (manager.barEntryConfigured(id)) return true
    var uiKinds = ["bar-widget", "panel", "overlay", "menu"]
    for (var i = 0; i < uiKinds.length; i++)
      if (manager.manifestHasKind(target, uiKinds[i])) return true
    return false
  }

  function mutatePluginBarConfig(mutator) {
    if (typeof mutator !== "function") return false
    host.mutateShellConfig(function(config) {
      var scoped = { bar: JSON.parse(JSON.stringify(config.bar || {})) }
      mutator(scoped)
      if (Util.isPlainObject(scoped.bar)) config.bar = JSON.parse(JSON.stringify(scoped.bar))
    })
    return true
  }

  function pluginAppLibraryFor(cacheKey, pluginId) {
    if (_pluginAppLibraryApis[cacheKey]) return _pluginAppLibraryApis[cacheKey]
    var api = pluginAppLibraryApiComponent.createObject(null, {
      ownerPluginId: pluginId,
      _entryName: function(entry) { return host.appLibrary.entryName(entry) },
      _entrySubtext: function(entry) { return host.appLibrary.entrySubtext(entry) },
      _sortedEntries: function(query) { return host.appLibrary.sortedEntries(query) },
      _iconSource: function(icon) { return host.appLibrary.iconSource(icon) },
      _refreshIcons: function() { host.appLibrary.refreshIcons() },
      _launch: function(desktopId, name) { host.appLibrary.launch(desktopId, name) },
      _remove: function(desktopId, name) { host.appLibrary.remove(desktopId, name) }
    })
    if (!api) {
      console.warn("[PluginFacadeManager] failed to create PluginAppLibraryApi for:", pluginId)
      return null
    }
    var next = ({})
    for (var id in _pluginAppLibraryApis) next[id] = _pluginAppLibraryApis[id]
    next[cacheKey] = api
    _pluginAppLibraryApis = next
    return api
  }

  // A copy of the active bar's per-screen thickness (screen name -> number),
  // so a plugin holds no reference into the bar. A bar that reports none
  // gives an empty map.
  function detachedBarSizes(sizes) {
    var copy = ({})
    if (!Util.isPlainObject(sizes)) return copy
    for (var name in sizes) {
      var size = Number(sizes[name])
      if (size > 0) copy[name] = size
    }
    return copy
  }

  function pluginBarStateFor(cacheKey, pluginId) {
    if (_pluginBarStateApis[cacheKey]) return _pluginBarStateApis[cacheKey]
    var api = pluginBarStateApiComponent.createObject(null, { ownerPluginId: pluginId })
    if (!api) {
      console.warn("[PluginFacadeManager] failed to create PluginBarStateApi for:", pluginId)
      return null
    }
    api.barHidden = Qt.binding(function() { return host.bar ? host.bar.barHidden === true : false })
    api.barSize = Qt.binding(function() { return host.bar ? Math.max(0, host.bar.barSize || 0) : 0 })
    api.barSizes = Qt.binding(function() { return host.bar ? manager.detachedBarSizes(host.bar.screenBarSizes) : ({}) })
    api.fontFamily = Qt.binding(function() { return host.bar ? String(host.bar.fontFamily || "") : "" })
    api.position = Qt.binding(function() { return host.bar ? String(host.bar.position || "top") : "top" })
    var next = ({})
    for (var id in _pluginBarStateApis) next[id] = _pluginBarStateApis[id]
    next[cacheKey] = api
    _pluginBarStateApis = next
    return api
  }

  function pluginFirstPartyServiceFor(cacheKey, pluginId, requestedId) {
    var id = String(requestedId || "")
    var allowed = ["omarchy.idle", "omarchy.media", "omarchy.nightlight", "omarchy.notifications", "omarchy.remote-session", "omarchy.system-update"]
    if (allowed.indexOf(id) === -1) return null
    var proxyKey = cacheKey + "::" + id
    if (_pluginFirstPartyServiceApis[proxyKey]) return _pluginFirstPartyServiceApis[proxyKey]

    function service() {
      return host.serviceFor(host.pluginRegistry.resolveEnabledId(id))
    }
    var api = pluginFirstPartyServiceApiComponent.createObject(null, {
      ownerPluginId: pluginId,
      serviceId: id,
      _setIdleEnabled: function(value) {
        var target = service()
        if (target && typeof target.setIdleEnabled === "function") target.setIdleEnabled(value)
      },
      _setNightlight: function(value) {
        var target = service()
        if (target && typeof target.setNightlight === "function") target.setNightlight(value)
      },
      _setDoNotDisturb: function(value) {
        var target = service()
        if (target && typeof target.setDoNotDisturb === "function") target.setDoNotDisturb(value)
      },
      _runAction: function(action, showFeedback, targetKey) {
        var target = service()
        if (target && typeof target.runAction === "function") target.runAction(action, showFeedback, targetKey)
      },
      _playerKey: function(player) {
        var target = service()
        return target && typeof target.playerKey === "function" ? target.playerKey(player) : ""
      },
      _selectPlayer: function(playerKey) {
        var target = service()
        if (target && typeof target.selectPlayer === "function") target.selectPlayer(playerKey)
      },
      _refresh: function() {
        var target = service()
        if (target && typeof target.refresh === "function") target.refresh()
      }
    })
    if (!api) {
      console.warn("[PluginFacadeManager] failed to create PluginFirstPartyServiceApi for:", pluginId, "service:", id)
      return null
    }
    api.stayAwake = Qt.binding(function() {
      var target = service()
      return target ? target.stayAwake === true : false
    })
    api.enabled = Qt.binding(function() {
      var target = service()
      return target ? target.enabled === true : false
    })
    api.doNotDisturb = Qt.binding(function() {
      var target = service()
      return target ? target.doNotDisturb === true : false
    })
    api.activePlayer = Qt.binding(function() {
      var target = service()
      return target ? target.activePlayer : null
    })
    api.sourcePlayers = Qt.binding(function() {
      var target = service()
      return target && Array.isArray(target.sourcePlayers) ? target.sourcePlayers : []
    })
    api.active = Qt.binding(function() {
      var target = service()
      return target ? target.active === true : false
    })
    api.peers = Qt.binding(function() {
      var target = service()
      return target && Array.isArray(target.peers) ? target.peers : []
    })
    api.updateAvailable = Qt.binding(function() {
      var target = service()
      return target ? target.updateAvailable === true : false
    })
    var next = ({})
    for (var existing in _pluginFirstPartyServiceApis) next[existing] = _pluginFirstPartyServiceApis[existing]
    next[proxyKey] = api
    _pluginFirstPartyServiceApis = next
    return api
  }

  function pluginShellCapabilityProfile(manifest, allowOwnService, barCapabilities) {
    return [
      allowOwnService ? "own-service" : "no-own-service",
      barCapabilities ? "bar" : "no-bar",
      manager.manifestHasKind(manifest, "menu") ? "menu" : "no-menu"
    ].join("|")
  }

  function cacheWithoutKey(cache, key, destroyValue) {
    var next = ({})
    for (var existing in cache) {
      if (existing === key) {
        var value = cache[existing]
        if (destroyValue && value && typeof value.destroy === "function") value.destroy()
      } else {
        next[existing] = cache[existing]
      }
    }
    return next
  }

  function cacheWithoutPrefix(cache, prefix) {
    var next = ({})
    for (var existing in cache) {
      if (existing.indexOf(prefix) === 0) {
        var value = cache[existing]
        if (value && typeof value.destroy === "function") value.destroy()
      } else {
        next[existing] = cache[existing]
      }
    }
    return next
  }

  function revokePluginShellApi(cacheKey, reason) {
    var key = String(cacheKey || "")
    if (!key) return
    if (_pluginShellApis[key] || _pluginShellApiDescriptors[key])
      console.info("[PluginFacadeManager] revoking plugin shell facade:", key, reason ? "(" + reason + ")" : "")
    _pluginAppLibraryApis = manager.cacheWithoutKey(_pluginAppLibraryApis, key, true)
    _pluginFirstPartyServiceApis = manager.cacheWithoutPrefix(_pluginFirstPartyServiceApis, key + "::")
    _pluginBarEntryShellApis = manager.cacheWithoutPrefix(_pluginBarEntryShellApis, key + ":")
    _pluginShellApis = manager.cacheWithoutKey(_pluginShellApis, key, true)
    _pluginShellApiDescriptors = manager.cacheWithoutKey(_pluginShellApiDescriptors, key, false)
  }

  function createScopedPluginShell(manifest, cacheKey, allowOwnService, barCapabilities) {
    var key = String(manifest && manifest.id || "")
    if (!key) return null
    var profile = manager.pluginShellCapabilityProfile(manifest, allowOwnService, barCapabilities)
    var cached = _pluginShellApis[cacheKey]
    var descriptor = _pluginShellApiDescriptors[cacheKey]
    if (cached && descriptor && descriptor.pluginId === key
        && descriptor.profile === profile) return cached
    if (cached || descriptor) manager.revokePluginShellApi(cacheKey, "profile-changed")

    function currentManifest() {
      return host.pluginRegistry.installedPlugins[key] || null
    }

    function hasCurrentBarCapabilities() {
      return barCapabilities && manager.pluginHasBarCapabilities(currentManifest())
    }

    // Construct the narrow service proxies before any plugin binding can call
    // firstPartyServiceFor(). Creating a QObject while evaluating that binding
    // makes QML re-enter the binding and report a loop on the caller's service
    // property, even though the resulting proxy is otherwise acyclic.
    var firstPartyServices = ({})
    if (barCapabilities) {
      var serviceIds = ["omarchy.idle", "omarchy.media", "omarchy.nightlight", "omarchy.notifications", "omarchy.remote-session", "omarchy.system-update"]
      for (var i = 0; i < serviceIds.length; i++) {
        var serviceId = serviceIds[i]
        firstPartyServices[serviceId] = manager.pluginFirstPartyServiceFor(cacheKey, key, serviceId)
      }
    }

    var api = pluginShellApiComponent.createObject(null, {
      pluginId: key,
      appLibrary: manager.manifestHasKind(manifest, "menu")
        ? manager.pluginAppLibraryFor(cacheKey, key) : null,
      bar: manager.pluginBarStateFor(cacheKey, key),
      barConfig: manager.publicBarConfig(),
      idleConfig: manager.publicConfigFor(manifest, "idle"),
      lockConfig: manager.publicConfigFor(manifest, "lock"),
      _serviceLookup: function(requestedId) {
        return allowOwnService ? manager.pluginServiceFor(key, requestedId) : null
      },
      _firstPartyServiceLookup: function(requestedId) {
        if (allowOwnService && manager.pluginOwnsTarget(key, requestedId))
          return manager.pluginServiceFor(key, requestedId)
        return hasCurrentBarCapabilities() ? (firstPartyServices[requestedId] || null) : null
      },
      _barEntryShellLookup: function(ownerId, moduleName) {
        return hasCurrentBarCapabilities()
          ? manager.pluginShellForBarEntry(cacheKey + ":" + ownerId, moduleName) : null
      },
      _summon: function(requestedId, payloadJson) {
        if (!manager.pluginOwnsTarget(key, requestedId)
            && !manager.barPluginMayControl(currentManifest(), requestedId)
            && !manager.pluginCloneMaySummon(currentManifest(), requestedId)) return false
        return host.summon(host.pluginRegistry.resolveEnabledId(requestedId), payloadJson)
      },
      _hide: function(requestedId) {
        var dockHidingMenu = requestedId === "omarchy.menu" && manager.pluginOwnsTarget(key, "omarchy.dock")
        if (!dockHidingMenu && !manager.pluginOwnsTarget(key, requestedId)
            && !manager.barPluginMayControl(currentManifest(), requestedId)) return false
        return host.hide(host.pluginRegistry.resolveEnabledId(requestedId))
      },
      _toggle: function(requestedId, payloadJson) {
        if (!manager.pluginOwnsTarget(key, requestedId)
            && !manager.barPluginMayControl(currentManifest(), requestedId)) return false
        return host.toggle(host.pluginRegistry.resolveEnabledId(requestedId), payloadJson)
      },
      _isOpen: function(requestedId) {
        if (!manager.pluginOwnsTarget(key, requestedId)
            && !manager.barPluginMayControl(currentManifest(), requestedId)) return false
        return host.isPluginOpen(host.pluginRegistry.resolveEnabledId(requestedId))
      },
      _updateSettings: function(requestedId, settings) {
        if (manager.pluginOwnsTarget(key, requestedId)) return host.updateEntryInline(key, settings)
        if (hasCurrentBarCapabilities() && manager.barEntryConfigured(requestedId))
          return host.updateEntryInline(requestedId, settings)
        return false
      },
      _mutateBarConfig: function(mutator) {
        return hasCurrentBarCapabilities() ? manager.mutatePluginBarConfig(mutator) : false
      }
    })
    if (!api) {
      console.warn("[PluginFacadeManager] failed to create PluginShellApi for:", key)
      return null
    }
    if (barCapabilities)
      api.sessionLocked = Qt.binding(function() { return host.sessionLocked })

    var next = ({})
    for (var id in _pluginShellApis) next[id] = _pluginShellApis[id]
    next[cacheKey] = api
    _pluginShellApis = next
    var descriptorNext = ({})
    for (var descriptorKey in _pluginShellApiDescriptors)
      descriptorNext[descriptorKey] = _pluginShellApiDescriptors[descriptorKey]
    descriptorNext[cacheKey] = {
      pluginId: key,
      allowOwnService: allowOwnService === true,
      profile: profile
    }
    _pluginShellApiDescriptors = descriptorNext
    return api
  }

  function scopedPluginShellForId(pluginId) {
    var key = String(pluginId || "")
    var manifest = host.pluginRegistry.installedPlugins[key]
    if (!manifest) return null
    if (!manifest.__isFirstParty) return manager.pluginShellFor(manifest)
    return manager.createScopedPluginShell(manifest, "hosted:" + key, false, false)
  }

  function pluginShellForId(pluginId) {
    return manager.scopedPluginShellForId(pluginId)
  }

  function pluginShellForBarEntry(ownerId, moduleName) {
    var owner = String(ownerId || "")
    var target = String(moduleName || "")
    if (!owner || !target) return null
    if (!manager.barEntryConfigured(target)) return null
    var cacheKey = owner + "::" + target
    if (_pluginBarEntryShellApis[cacheKey]) return _pluginBarEntryShellApis[cacheKey]

    function owns(requestedId) {
      return host.pluginRegistry.resolveEnabledId(String(requestedId || ""))
        === host.pluginRegistry.resolveEnabledId(target)
    }

    function currentManifest() {
      var id = host.pluginRegistry.resolveEnabledId(target)
      return host.pluginRegistry.installedPlugins[id] || null
    }

    var api = pluginShellApiComponent.createObject(null, {
      pluginId: target,
      barConfig: manager.publicBarConfig(),
      _summon: function(requestedId, payloadJson) {
        if (!owns(requestedId)
            && !manager.pluginCloneMaySummon(currentManifest(), requestedId)) return false
        return host.summon(host.pluginRegistry.resolveEnabledId(requestedId), payloadJson)
      },
      _hide: function(requestedId) {
        return owns(requestedId)
          ? host.hide(host.pluginRegistry.resolveEnabledId(target)) : false
      },
      _toggle: function(requestedId, payloadJson) {
        return owns(requestedId)
          ? host.toggle(host.pluginRegistry.resolveEnabledId(target), payloadJson) : false
      },
      _isOpen: function(requestedId) {
        return owns(requestedId)
          ? host.isPluginOpen(host.pluginRegistry.resolveEnabledId(target)) : false
      },
      _updateSettings: function(requestedId, settings) {
        return String(requestedId || "") === target
          ? host.updateEntryInline(target, settings) : false
      }
    })
    if (!api) {
      console.warn("[PluginFacadeManager] failed to create bar-entry PluginShellApi for:", target)
      return null
    }
    var next = ({})
    for (var id in _pluginBarEntryShellApis) next[id] = _pluginBarEntryShellApis[id]
    next[cacheKey] = api
    _pluginBarEntryShellApis = next
    return api
  }

  function pluginShellFor(manifest) {
    if (!manifest || manifest.__isFirstParty) return host
    var key = String(manifest.id || "")
    if (!key) return null
    return manager.createScopedPluginShell(manifest, key, true, manager.pluginHasBarCapabilities(manifest))
  }

  function pluginRegistryFor(manifest) {
    if (!manifest || manifest.__isFirstParty) return host.pluginRegistry
    var key = String(manifest.id || "")
    if (!key) return null
    if (_pluginRegistryApis[key]) return _pluginRegistryApis[key]

    var api = pluginRegistryApiComponent.createObject(null, {
      pluginId: key,
      manifest: manager.publicPluginManifest(manifest),
      enabled: host.pluginRegistry.isEnabled(key),
      _entryPointUrl: function(kind) {
        var current = host.pluginRegistry.installedPlugins[key]
        return current ? host.pluginRegistry.entryPointUrl(current, kind) : ""
      }
    })
    if (!api) {
      console.warn("[PluginFacadeManager] failed to create PluginRegistryApi for:", key)
      return null
    }

    var next = ({})
    for (var id in _pluginRegistryApis) next[id] = _pluginRegistryApis[id]
    next[key] = api
    _pluginRegistryApis = next
    return api
  }

  function pluginBarWidgetRegistryFor(manifest) {
    if (!manifest || manifest.__isFirstParty) return host.barWidgetRegistry
    var key = String(manifest.id || "")
    if (!key) return null
    if (_pluginBarWidgetRegistryApis[key]) return _pluginBarWidgetRegistryApis[key]

    var api = pluginBarWidgetRegistryApiComponent.createObject(null, {
      widgets: manager.publicBarWidgetSnapshot(),
      revision: host.barWidgetRegistry.revision
    })
    if (!api) {
      console.warn("[PluginFacadeManager] failed to create PluginBarWidgetRegistryApi for:", key)
      return null
    }

    var next = ({})
    for (var id in _pluginBarWidgetRegistryApis) next[id] = _pluginBarWidgetRegistryApis[id]
    next[key] = api
    _pluginBarWidgetRegistryApis = next
    return api
  }

  function pluginApiActive(api, plugins) {
    var id = api ? String(api.pluginId || api.ownerPluginId || "") : ""
    var manifest = id ? plugins[id] : null
    return !!manifest && host.pluginRegistry.isEnabled(id)
  }

  function prunePluginApis() {
    var plugins = host.pluginRegistry.installedPlugins
    var shellKeys = Object.keys(_pluginShellApis)
    for (var si = 0; si < shellKeys.length; si++) {
      var shellKey = shellKeys[si]
      var descriptor = _pluginShellApiDescriptors[shellKey]
      var manifest = descriptor ? plugins[descriptor.pluginId] : null
      var barCapabilities = descriptor && descriptor.allowOwnService
        && manager.pluginHasBarCapabilities(manifest)
      var expectedProfile = descriptor
        ? manager.pluginShellCapabilityProfile(manifest, descriptor.allowOwnService, barCapabilities) : ""
      var active = descriptor && manifest && host.pluginRegistry.isEnabled(descriptor.pluginId)
      if (!active || descriptor.profile !== expectedProfile)
        manager.revokePluginShellApi(shellKey, !active ? "plugin-inactive" : "capability-profile-changed")
    }

    var registryNext = ({})
    for (var registryKey in _pluginRegistryApis) {
      var registryApi = _pluginRegistryApis[registryKey]
      if (manager.pluginApiActive(registryApi, plugins)) registryNext[registryKey] = registryApi
      else if (registryApi && typeof registryApi.destroy === "function") registryApi.destroy()
    }
    _pluginRegistryApis = registryNext

    var widgetNext = ({})
    for (var widgetKey in _pluginBarWidgetRegistryApis) {
      var widgetApi = _pluginBarWidgetRegistryApis[widgetKey]
      if (plugins[widgetKey] && host.pluginRegistry.isEnabled(widgetKey)) widgetNext[widgetKey] = widgetApi
      else if (widgetApi && typeof widgetApi.destroy === "function") widgetApi.destroy()
    }
    _pluginBarWidgetRegistryApis = widgetNext

    var appNext = ({})
    for (var appKey in _pluginAppLibraryApis) {
      var appApi = _pluginAppLibraryApis[appKey]
      if (manager.pluginApiActive(appApi, plugins)) appNext[appKey] = appApi
      else if (appApi && typeof appApi.destroy === "function") appApi.destroy()
    }
    _pluginAppLibraryApis = appNext

    var barStateNext = ({})
    for (var barStateKey in _pluginBarStateApis) {
      var barStateApi = _pluginBarStateApis[barStateKey]
      if (manager.pluginApiActive(barStateApi, plugins)) barStateNext[barStateKey] = barStateApi
      else if (barStateApi && typeof barStateApi.destroy === "function") barStateApi.destroy()
    }
    _pluginBarStateApis = barStateNext

    var serviceNext = ({})
    for (var serviceKey in _pluginFirstPartyServiceApis) {
      var serviceApi = _pluginFirstPartyServiceApis[serviceKey]
      if (manager.pluginApiActive(serviceApi, plugins)) serviceNext[serviceKey] = serviceApi
      else if (serviceApi && typeof serviceApi.destroy === "function") serviceApi.destroy()
    }
    _pluginFirstPartyServiceApis = serviceNext

    var entryNext = ({})
    for (var entryKey in _pluginBarEntryShellApis) {
      var entryApi = _pluginBarEntryShellApis[entryKey]
      if (entryApi && manager.barEntryConfigured(entryApi.pluginId)) entryNext[entryKey] = entryApi
      else if (entryApi && typeof entryApi.destroy === "function") entryApi.destroy()
    }
    _pluginBarEntryShellApis = entryNext
  }

  function syncPluginApis() {
    manager.prunePluginApis()
    var plugins = host.pluginRegistry.installedPlugins
    for (var id in _pluginRegistryApis) {
      var registryApi = _pluginRegistryApis[id]
      var manifest = plugins[id]
      registryApi.manifest = manager.publicPluginManifest(manifest)
      registryApi.enabled = !!manifest && host.pluginRegistry.isEnabled(id)
    }
    for (var widgetId in _pluginBarWidgetRegistryApis) {
      var widgetApi = _pluginBarWidgetRegistryApis[widgetId]
      widgetApi.widgets = manager.publicBarWidgetSnapshot()
      widgetApi.revision = host.barWidgetRegistry.revision
    }
    for (var shellKey in _pluginShellApis) {
      var shellApi = _pluginShellApis[shellKey]
      var descriptor = _pluginShellApiDescriptors[shellKey]
      var shellManifest = descriptor ? plugins[descriptor.pluginId] : null
      shellApi.barConfig = manager.publicBarConfig()
      shellApi.idleConfig = manager.publicConfigFor(shellManifest, "idle")
      shellApi.lockConfig = manager.publicConfigFor(shellManifest, "lock")
    }
    for (var entryKey in _pluginBarEntryShellApis)
      _pluginBarEntryShellApis[entryKey].barConfig = manager.publicBarConfig()
  }
}
