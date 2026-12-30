//@ pragma OmarchyLoadPatch
import QtQuick
import QtQml.Models
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io

import qs.Commons
import qs.Commons as Commons

import "plugins/bar"
import "services"
import "services/AuthServiceStore.js" as AuthServiceStore
import "services/ThemeLayout.js" as ThemeLayout

ShellRoot {
  id: shell

  // Shared service instances. Plugins receive these via property injection
  // rather than re-importing them as singletons — relative-path imports do
  // not share singleton state, which silently leaves consumers with their
  // own empty copies.
  // bootIntro is declared first so startupDeferring is already true when
  // pluginRegistry and appLibrary run Component.onCompleted.
  property BackgroundIntro bootIntro: BackgroundIntro { host: shell }
  readonly property bool startupDeferring: !!bootIntro && bootIntro.startupPending
  property PluginRegistry pluginRegistry: PluginRegistry {
    firstPartyDir: shell.firstPartyPluginsDir
    deferWatcher: shell.startupDeferring
  }
  property BarWidgetRegistry barWidgetRegistry: BarWidgetRegistry { }
  property AppLibrary appLibrary: AppLibrary { shell: shell; deferStartupScans: shell.startupDeferring }
  property BrightnessKeys brightnessKeys: BrightnessKeys { host: shell }
  property BackgroundSwitch backgroundSwitch: BackgroundSwitch { intro: shell.bootIntro }
  property ShutdownCover shutdownCover: ShutdownCover { }
  AgentActionOverlay { }
  AgentNote { }

  // Defer post-reveal service/panel/watcher startup by one tick after
  // startupPending clears so the reveal frame commits to Wayland before
  // heavier deferred services (dock, idle, overlays) compile on the main thread.
  Timer {
    id: deferredStartupTimer
    interval: 50
    repeat: false
    onTriggered: shell.flushDeferredStartup()
  }

  function flushDeferredStartup() {
    deferredStartupTimer.stop()
    if (Object.keys(_pendingWidgetRegistrations).length > 0) flushWidgetRegistrations()
    if (pluginRegistry) pluginRegistry.startWatcher()
    if (appLibrary) appLibrary.startDeferredScans()
    if (!pluginReloading) {
      _syncServices()
      syncPanelEntries()
    }
  }

  onStartupDeferringChanged: {
    if (!startupDeferring) deferredStartupTimer.restart()
  }

  property string home: Quickshell.env("HOME")

  // The omarchy-shell host is the long-running entry point. Plugins live in
  // sibling directories under plugins/. OMARCHY_PATH is provided by the uwsm
  // session environment and is the single source of truth for this checkout.
  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  readonly property string shellPath: omarchyPath + "/shell"
  readonly property string firstPartyPluginsDir: shellPath + "/plugins"
  readonly property string defaultsPath: omarchyPath + "/config/omarchy/shell.json"
  readonly property string userConfigPath: home + "/.config/omarchy/shell.json"
  readonly property string statePath: home + "/.local/state/omarchy"

  // Bundled fallback so the shell can start even when the default shell.json is
  // missing or unreadable. The bar config here mirrors the on-disk defaults
  // closely enough to render a usable bar; not authoritative.
  readonly property var builtinShellConfig: ({
    version: 1,
    idle: {
      screensaver: 150,
      lock: 300
    },
    bar: {
      position: "top",
      background: "none",
      layout: {
        left: [{ id: "omarchy.menu" }, { id: "omarchy.workspaces" }],
        centerBegin: [],
        center: [{ id: "omarchy.clock", format: "dddd HH:mm" }],
        centerEnd: [],
        right: [{ id: "omarchy.audio" }]
      }
    },
    plugins: []
  })

  property var defaultsConfig: builtinShellConfig
  // What is shown: ownShellConfig, under what the theme in use sets, under the
  // user's changes to that theme.
  property var shellConfig: builtinShellConfig
  property var ownShellConfig: builtinShellConfig
  property var themeLayout: ({})
  property var themeEdits: ({})
  // A migration changes the user's own.
  property bool themeAside: false
  // shell.json has text the shell could not use; persisting would replace it with defaults.
  property bool userConfigUnreadable: false
  property bool pluginReloading: false
  property bool pluginReloadPending: false
  property bool localPluginNeedsReload: false
  property bool sessionLocked: false
  property string _sessionLockPublisherId: ""

  // Form-factor awareness derived from Style (auto < 600px min screen dimension,
  // overridable via top-level `formFactor: "desktop" | "compact"` in shell.json).
  readonly property string formFactor: Style.formFactor
  readonly property bool isCompact: Style.isCompact

  function syncFormFactorOverride() {
    var raw = shellConfig && typeof shellConfig.formFactor === "string" ? shellConfig.formFactor : ""
    var normalized = raw.trim().toLowerCase()
    Style.formFactorOverride = (normalized === "compact" || normalized === "desktop") ? normalized : ""
  }

  Timer {
    id: localPluginReloadTimer
    interval: 150
    onTriggered: {
      if (shell.localPluginNeedsReload) {
        shell.localPluginNeedsReload = false
        shell.reloadPlugins()
      } else {
        shell.rescanPlugins()
      }
    }
  }

  onShellConfigChanged: {
    if (failedBarId !== "") failedBarId = ""
    syncFormFactorOverride()
    syncPanelSettings()
    pluginRegistry.registryRevision++
    pluginRegistry.pluginsChanged()
  }

  function applyShellConfig() {
    // Decide which source is canonical: a valid user shell.json overrides
    // defaults entirely; otherwise fall back to defaults. We do not deep-merge.
    // What the theme sets then goes over it.
    var defaults = Util.isPlainObject(defaultsConfig) ? defaultsConfig : builtinShellConfig
    var user = null
    var userText = userConfigFile.text() || ""
    if (userText.trim()) {
      try {
        var parsed = JSON.parse(userText)
        if (Util.isPlainObject(parsed) && parsed.version === 1) user = parsed
        else if (Util.isPlainObject(parsed)) console.warn("shell.json missing version: 1, using defaults")
      } catch (e) {
        console.warn("shell.json parse failed, using defaults:", e)
      }
    }
    userConfigUnreadable = !!userText.trim() && !user
    ownShellConfig = user || defaults
    themeLayout = themeAside ? {} : parsedObject(themeLayoutFile.text())
    themeEdits = parsedObject(themeEditsFile.text())
    // A user's file without a bar shows the bundled one.
    if (themeLayout.bar && !ownShellConfig.bar) ownShellConfig = Object.assign({ bar: builtinShellConfig.bar }, ownShellConfig)
    showShellConfig()
  }

  function showShellConfig() {
    shellConfig = ThemeLayout.lay(ownShellConfig, themeLayout, themeEdits[themeNameFile.text().trim()])
  }

  function parsedObject(text) {
    try {
      var value = JSON.parse(text)
      return Util.isPlainObject(value) ? value : {}
    } catch (e) {
      return {}
    }
  }

  function loadDefaults(raw) {
    var text = String(raw || "").trim()
    if (!text) {
      defaultsConfig = builtinShellConfig
      applyShellConfig()
      return
    }
    try {
      var parsed = JSON.parse(text)
      if (Util.isPlainObject(parsed) && parsed.version === 1) defaultsConfig = parsed
      else defaultsConfig = builtinShellConfig
    } catch (e) {
      console.warn("default shell.json parse failed, using builtin:", e)
      defaultsConfig = builtinShellConfig
    }
    applyShellConfig()
  }

  function persistShellConfig(nextConfig) {
    var payload = JSON.parse(JSON.stringify(nextConfig))
    payload.version = 1
    if (Object.keys(themeLayout).length > 0) {
      var name = themeNameFile.text().trim()
      var parts = ThemeLayout.split(payload, ownShellConfig, themeLayout, themeEdits[name])
      payload = parts.own
      themeEdits[name] = parts.edits
      themeEditsFile.setText(JSON.stringify(themeEdits) + "\n")
    }
    ownShellConfig = payload
    showShellConfig()
    if (userConfigUnreadable) {
      console.warn("shell.json is unreadable, not overwriting it; fix it to save bar changes")
      return
    }
    userConfigFile.setText(JSON.stringify(payload, null, 2) + "\n")
  }

  function effectiveBarConfig() {
    var config = shellConfig
    return config && Util.isPlainObject(config.bar) ? ThemeLayout.styled(config.bar) : builtinShellConfig.bar
  }

  readonly property var barConfig: effectiveBarConfig()
  onBarConfigChanged: {
    if (bar && "barConfig" in bar)
      bar.barConfig = shell.barConfigFor(shell.activeBarManifest)
  }
  FileView {
    id: defaultsFile
    path: shell.defaultsPath
    blockLoading: true
    watchChanges: true
    printErrors: false
    onLoaded: shell.loadDefaults(text())
    onLoadFailed: function(error) {
      console.warn("default shell.json load failed: " + error + " path=" + shell.defaultsPath)
      shell.loadDefaults("")
    }
    onFileChanged: reload()
  }

  FileView {
    id: userConfigFile
    path: shell.userConfigPath
    blockLoading: true
    watchChanges: true
    atomicWrites: true
    printErrors: false
    onLoaded: shell.applyShellConfig()
    onLoadFailed: function(error) { shell.applyShellConfig() }
    onFileChanged: reload()
  }

  // A theme switch replaces the folder, so reloadConfig says when to look again.
  FileView {
    id: themeLayoutFile
    path: shell.statePath + "/current/theme/unpacked/shell.json"
    blockLoading: true
    printErrors: false
    onLoaded: shell.applyShellConfig()
    onLoadFailed: function(error) { shell.applyShellConfig() }
  }

  FileView {
    id: themeNameFile
    path: shell.statePath + "/current/theme.name"
    blockLoading: true
    printErrors: false
    onLoaded: shell.applyShellConfig()
  }

  // The user's changes to what a theme sets, by the theme's name.
  FileView {
    id: themeEditsFile
    path: shell.statePath + "/theme-layout-edits.json"
    blockLoading: true
    atomicWrites: true
    printErrors: false
    onLoaded: shell.applyShellConfig()
  }

  Component.onCompleted: {
    console.log("omarchy-shell paths",
      "omarchyPath=" + shell.omarchyPath,
      "shellDir=" + Quickshell.shellDir,
      "firstPartyPluginsDir=" + shell.firstPartyPluginsDir,
      "defaultsPath=" + shell.defaultsPath,
      "userConfigPath=" + shell.userConfigPath)
    shell.loadDefaults(defaultsFile.text())
    pluginRegistry.firstPartyDir = shell.firstPartyPluginsDir
    pluginRegistry.shellConfigProvider = function() { return shell.shellConfig }
    pluginRegistry.shellConfigMutator = function(mutate) { shell.mutateShellConfig(mutate) }
    shell.syncFormFactorOverride()
    if (!pluginRegistry.scanning && Object.keys(pluginRegistry.installedPlugins).length === 0) {
      pluginRegistry.rescan()
    }
    shell._syncServices()
  }

  function mutateShellConfig(mutator) {
    var copy = JSON.parse(JSON.stringify(shellConfig || builtinShellConfig))
    mutator(copy)
    persistShellConfig(copy)
  }

  // Exposed as a property so child plugins (notifications, future panels)
  // can read barSize/barHidden/position to anchor relative to the active bar.
  readonly property string defaultBarId: "omarchy.bar"
  readonly property string selectedBarId: {
    var config = shell.barConfig
    if (Util.isPlainObject(config)) {
      var configured = Util.canonicalWidgetId(String(config.id || ""))
      if (configured) return configured
    }
    return shell.defaultBarId
  }
  property string failedBarId: ""
  readonly property bool selectedBarAvailable: {
    var revision = shell.pluginRegistry.registryRevision
    return shell.barOptionAvailable(shell.selectedBarId)
  }
  readonly property string activeBarId: selectedBarId !== failedBarId && selectedBarAvailable ? selectedBarId : defaultBarId
  readonly property var activeBarManifest: {
    var revision = shell.pluginRegistry.registryRevision
    return shell.barManifestFor(shell.activeBarId)
  }
  readonly property string activeBarSourceUrl: activeBarId === defaultBarId ? "" : shell.pluginRegistry.entryPointUrl(activeBarManifest, "bar")
  property var bar: null

  onSelectedBarIdChanged: if (failedBarId !== "") failedBarId = ""

  function barManifestFor(pluginId) {
    var plugins = shell.pluginRegistry ? shell.pluginRegistry.installedPlugins : null
    return plugins ? plugins[String(pluginId || "")] || null : null
  }

  function isBarOptionManifest(manifest) {
    return manifest
      && Array.isArray(manifest.kinds)
      && manifest.kinds.indexOf("bar") !== -1
      && manifest.entryPoints
      && manifest.entryPoints.bar
  }

  function barOptionAvailable(pluginId) {
    var id = String(pluginId || "")
    if (id === "" || id === shell.defaultBarId) return true
    var manifest = shell.barManifestFor(id)
    return shell.isBarOptionManifest(manifest) && shell.pluginRegistry.entryPointUrl(manifest, "bar") !== ""
  }

  function isActiveBarOption(pluginId) {
    return String(pluginId || "") === shell.activeBarId
  }

  function configureBar(target, manifest) {
    if (!target) return
    if ("omarchyPath" in target) target.omarchyPath = shell.omarchyPath
    if ("shell" in target) target.shell = shell.pluginShellFor(manifest)
    if ("manifest" in target) target.manifest = shell.publicPluginManifest(manifest)
    if ("barWidgetRegistry" in target) target.barWidgetRegistry = shell.pluginBarWidgetRegistryFor(manifest)
    if ("pluginRegistry" in target) target.pluginRegistry = shell.pluginRegistryFor(manifest)
    if ("barConfig" in target) target.barConfig = shell.barConfigFor(manifest)
    shell.bar = target
  }

  Component {
    id: defaultBarComponent

    Bar {
      omarchyPath: shell.omarchyPath
      barWidgetRegistry: shell.barWidgetRegistry
      barConfig: shell.barConfig
      shell: shell
      manifest: shell.barManifestFor(shell.defaultBarId)
    }
  }

  Loader {
    id: defaultBarLoader

    active: shell.activeBarId === shell.defaultBarId
    sourceComponent: defaultBarComponent
    onLoaded: shell.configureBar(item, shell.barManifestFor(shell.defaultBarId))
    onActiveChanged: if (!active && shell.activeBarId !== shell.defaultBarId) shell.bar = null
  }

  Loader {
    id: pluginBarLoader

    active: !shell.pluginReloading && shell.activeBarId !== shell.defaultBarId && shell.activeBarSourceUrl !== ""
    source: shell.activeBarId !== shell.defaultBarId ? shell.activeBarSourceUrl : ""
    asynchronous: true
    onLoaded: shell.configureBar(item, shell.activeBarManifest)
    onActiveChanged: if (!active) shell.bar = null
    onStatusChanged: {
      if (status === Loader.Error) {
        console.warn("bar option " + shell.activeBarId + " failed to load, falling back to " + shell.defaultBarId)
        shell.failedBarId = shell.activeBarId
      }
    }
  }

  // ------------------------------------------------------------- services
  //
  // Generic loader for any enabled plugin that declares kind "service".
  // First-party infrastructure services are implicitly enabled by the registry;
  // third-party services are enabled by adding the plugin id to shell.json.
  Item {
    id: serviceHost
    visible: false
  }

  property var _services: ({})
  property var _pendingServices: ({})
  property var _pluginShellApis: ({})
  property var _pluginShellApiDescriptors: ({})
  property var _pluginBarEntryShellApis: ({})
  property var _pluginRegistryApis: ({})
  property var _pluginBarWidgetRegistryApis: ({})
  property var _pluginAppLibraryApis: ({})
  property var _pluginBarStateApis: ({})
  property var _pluginFirstPartyServiceApis: ({})

  Component {
    id: pluginShellApiComponent
    PluginShellApi { }
  }

  Component {
    id: pluginRegistryApiComponent
    PluginRegistryApi { }
  }

  Component {
    id: pluginBarWidgetRegistryApiComponent
    PluginBarWidgetRegistryApi { }
  }

  Component {
    id: pluginAppLibraryApiComponent
    PluginAppLibraryApi { }
  }

  Component {
    id: pluginBarStateApiComponent
    PluginBarStateApi { }
  }

  Component {
    id: pluginFirstPartyServiceApiComponent
    PluginFirstPartyServiceApi { }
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
    return JSON.parse(JSON.stringify(shell.barConfig || {}))
  }

  function barConfigFor(manifest) {
    return !manifest || manifest.__isFirstParty
      ? shell.barConfig : shell.publicBarConfig()
  }

  function publicBarWidgetSnapshot() {
    var source = shell.barWidgetRegistry.widgets || {}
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
    return shell.manifestHasKind(manifest, "bar")
  }

  // A clone of the idle or lock plugin sees that plugin's own settings.
  function publicConfigFor(manifest, name) {
    var metadata = manifest && Util.isPlainObject(manifest.omarchy) ? manifest.omarchy : null
    if (!metadata || String(metadata.clonedFrom || "") !== "omarchy." + name) return ({})
    var config = shell.shellConfig && Util.isPlainObject(shell.shellConfig[name])
      ? shell.shellConfig[name] : ({})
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
    return shell.pluginRegistry.resolveEnabledId(String(requestedId || "")) === caller
  }

  function pluginServiceFor(pluginId, requestedId) {
    if (!shell.pluginOwnsTarget(pluginId, requestedId)) return null
    return shell.serviceFor(shell.pluginRegistry.resolveEnabledId(requestedId))
  }

  function barEntryConfigured(pluginId) {
    var location = shell.pluginRegistry.findEntryLocation(shell.shellConfig, pluginId)
    return location && location.kind === "bar"
  }

  function barPluginMayControl(manifest, requestedId) {
    if (!shell.pluginHasBarCapabilities(manifest)) return false
    var id = shell.pluginRegistry.resolveEnabledId(String(requestedId || ""))
    var target = shell.pluginRegistry.installedPlugins[id]
    if (!target || shell.isAuthenticationService(target, id)) return false
    if (shell.barEntryConfigured(id)) return true
    var uiKinds = ["bar-widget", "panel", "overlay", "menu"]
    for (var i = 0; i < uiKinds.length; i++)
      if (shell.manifestHasKind(target, uiKinds[i])) return true
    return false
  }

  function mutatePluginBarConfig(mutator) {
    if (typeof mutator !== "function") return false
    shell.mutateShellConfig(function(config) {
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
      _entryName: function(entry) { return shell.appLibrary.entryName(entry) },
      _entrySubtext: function(entry) { return shell.appLibrary.entrySubtext(entry) },
      _sortedEntries: function(query) { return shell.appLibrary.sortedEntries(query) },
      _iconSource: function(icon) { return shell.appLibrary.iconSource(icon) },
      _refreshIcons: function() { shell.appLibrary.refreshIcons() },
      _launch: function(desktopId, name) { shell.appLibrary.launch(desktopId, name) },
      _remove: function(desktopId, name) { shell.appLibrary.remove(desktopId, name) }
    })
    if (!api) return null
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
    if (!api) return null
    api.barHidden = Qt.binding(function() { return shell.bar ? shell.bar.barHidden === true : false })
    api.barSize = Qt.binding(function() { return shell.bar ? Math.max(0, shell.bar.barSize || 0) : 0 })
    api.barSizes = Qt.binding(function() { return shell.bar ? shell.detachedBarSizes(shell.bar.screenBarSizes) : ({}) })
    api.fontFamily = Qt.binding(function() { return shell.bar ? String(shell.bar.fontFamily || "") : "" })
    api.position = Qt.binding(function() { return shell.bar ? String(shell.bar.position || "top") : "top" })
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
      return shell.serviceFor(shell.pluginRegistry.resolveEnabledId(id))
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
    if (!api) return null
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
      shell.manifestHasKind(manifest, "menu") ? "menu" : "no-menu"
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

  function revokePluginShellApi(cacheKey) {
    var key = String(cacheKey || "")
    if (!key) return
    _pluginAppLibraryApis = shell.cacheWithoutKey(_pluginAppLibraryApis, key, true)
    _pluginFirstPartyServiceApis = shell.cacheWithoutPrefix(_pluginFirstPartyServiceApis, key + "::")
    _pluginBarEntryShellApis = shell.cacheWithoutPrefix(_pluginBarEntryShellApis, key + ":")
    _pluginShellApis = shell.cacheWithoutKey(_pluginShellApis, key, true)
    _pluginShellApiDescriptors = shell.cacheWithoutKey(_pluginShellApiDescriptors, key, false)
  }

  function createScopedPluginShell(manifest, cacheKey, allowOwnService, barCapabilities) {
    var key = String(manifest && manifest.id || "")
    if (!key) return null
    var profile = shell.pluginShellCapabilityProfile(manifest, allowOwnService, barCapabilities)
    var cached = _pluginShellApis[cacheKey]
    var descriptor = _pluginShellApiDescriptors[cacheKey]
    if (cached && descriptor && descriptor.pluginId === key
        && descriptor.profile === profile) return cached
    if (cached || descriptor) shell.revokePluginShellApi(cacheKey)

    function currentManifest() {
      return shell.pluginRegistry.installedPlugins[key] || null
    }

    function hasCurrentBarCapabilities() {
      return barCapabilities && shell.pluginHasBarCapabilities(currentManifest())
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
        firstPartyServices[serviceId] = shell.pluginFirstPartyServiceFor(cacheKey, key, serviceId)
      }
    }

    var api = pluginShellApiComponent.createObject(null, {
      pluginId: key,
      appLibrary: shell.manifestHasKind(manifest, "menu")
        ? shell.pluginAppLibraryFor(cacheKey, key) : null,
      bar: shell.pluginBarStateFor(cacheKey, key),
      barConfig: shell.publicBarConfig(),
      idleConfig: shell.publicConfigFor(manifest, "idle"),
      lockConfig: shell.publicConfigFor(manifest, "lock"),
      _serviceLookup: function(requestedId) {
        return allowOwnService ? shell.pluginServiceFor(key, requestedId) : null
      },
      _firstPartyServiceLookup: function(requestedId) {
        if (allowOwnService && shell.pluginOwnsTarget(key, requestedId))
          return shell.pluginServiceFor(key, requestedId)
        return hasCurrentBarCapabilities() ? (firstPartyServices[requestedId] || null) : null
      },
      _barEntryShellLookup: function(ownerId, moduleName) {
        return hasCurrentBarCapabilities()
          ? shell.pluginShellForBarEntry(cacheKey + ":" + ownerId, moduleName) : null
      },
      _summon: function(requestedId, payloadJson) {
        if (!shell.pluginOwnsTarget(key, requestedId)
            && !shell.barPluginMayControl(currentManifest(), requestedId)
            && !shell.pluginCloneMaySummon(currentManifest(), requestedId)) return false
        return shell.summon(shell.pluginRegistry.resolveEnabledId(requestedId), payloadJson)
      },
      _hide: function(requestedId) {
        var dockHidingMenu = requestedId === "omarchy.menu" && shell.pluginOwnsTarget(key, "omarchy.dock")
        if (!dockHidingMenu && !shell.pluginOwnsTarget(key, requestedId)
            && !shell.barPluginMayControl(currentManifest(), requestedId)) return false
        return shell.hide(shell.pluginRegistry.resolveEnabledId(requestedId))
      },
      _toggle: function(requestedId, payloadJson) {
        if (!shell.pluginOwnsTarget(key, requestedId)
            && !shell.barPluginMayControl(currentManifest(), requestedId)) return false
        return shell.toggle(shell.pluginRegistry.resolveEnabledId(requestedId), payloadJson)
      },
      _isOpen: function(requestedId) {
        if (!shell.pluginOwnsTarget(key, requestedId)
            && !shell.barPluginMayControl(currentManifest(), requestedId)) return false
        return shell.isPluginOpen(shell.pluginRegistry.resolveEnabledId(requestedId))
      },
      _updateSettings: function(requestedId, settings) {
        if (shell.pluginOwnsTarget(key, requestedId)) return shell.updateEntryInline(key, settings)
        if (hasCurrentBarCapabilities() && shell.barEntryConfigured(requestedId))
          return shell.updateEntryInline(requestedId, settings)
        return false
      },
      _mutateBarConfig: function(mutator) {
        return hasCurrentBarCapabilities() ? shell.mutatePluginBarConfig(mutator) : false
      },
      _requestKeyboard: function(purpose) {
        return shell.requestKeyboard(purpose)
      },
      _dismissKeyboard: function() {
        return shell.dismissKeyboard()
      },
      _topOverlayId: function() {
        return shell.topOverlayId()
      }
    })
    if (!api) return null
    api.formFactor = Qt.binding(function() { return shell.formFactor })
    api.isCompact = Qt.binding(function() { return shell.isCompact })
    if (barCapabilities)
      api.sessionLocked = Qt.binding(function() { return shell.sessionLocked })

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
    var manifest = shell.pluginRegistry.installedPlugins[key]
    if (!manifest) return null
    if (!manifest.__isFirstParty) return shell.pluginShellFor(manifest)
    return shell.createScopedPluginShell(manifest, "hosted:" + key, false, false)
  }

  function pluginShellForId(pluginId) {
    return shell.scopedPluginShellForId(pluginId)
  }

  function pluginShellForBarEntry(ownerId, moduleName) {
    var owner = String(ownerId || "")
    var target = String(moduleName || "")
    if (!owner || !target) return null
    if (!shell.barEntryConfigured(target)) return null
    var cacheKey = owner + "::" + target
    if (_pluginBarEntryShellApis[cacheKey]) return _pluginBarEntryShellApis[cacheKey]

    function owns(requestedId) {
      return shell.pluginRegistry.resolveEnabledId(String(requestedId || ""))
        === shell.pluginRegistry.resolveEnabledId(target)
    }

    function currentManifest() {
      var id = shell.pluginRegistry.resolveEnabledId(target)
      return shell.pluginRegistry.installedPlugins[id] || null
    }

    var api = pluginShellApiComponent.createObject(null, {
      pluginId: target,
      barConfig: shell.publicBarConfig(),
      _summon: function(requestedId, payloadJson) {
        if (!owns(requestedId)
            && !shell.pluginCloneMaySummon(currentManifest(), requestedId)) return false
        return shell.summon(shell.pluginRegistry.resolveEnabledId(requestedId), payloadJson)
      },
      _hide: function(requestedId) {
        return owns(requestedId)
          ? shell.hide(shell.pluginRegistry.resolveEnabledId(target)) : false
      },
      _toggle: function(requestedId, payloadJson) {
        return owns(requestedId)
          ? shell.toggle(shell.pluginRegistry.resolveEnabledId(target), payloadJson) : false
      },
      _isOpen: function(requestedId) {
        return owns(requestedId)
          ? shell.isPluginOpen(shell.pluginRegistry.resolveEnabledId(target)) : false
      },
      _updateSettings: function(requestedId, settings) {
        return String(requestedId || "") === target
          ? shell.updateEntryInline(target, settings) : false
      },
      _requestKeyboard: function(purpose) {
        return shell.requestKeyboard(purpose)
      },
      _dismissKeyboard: function() {
        return shell.dismissKeyboard()
      },
      _topOverlayId: function() {
        return shell.topOverlayId()
      }
    })
    if (!api) return null
    api.formFactor = Qt.binding(function() { return shell.formFactor })
    api.isCompact = Qt.binding(function() { return shell.isCompact })
    var next = ({})
    for (var id in _pluginBarEntryShellApis) next[id] = _pluginBarEntryShellApis[id]
    next[cacheKey] = api
    _pluginBarEntryShellApis = next
    return api
  }

  function pluginShellFor(manifest) {
    if (!manifest || manifest.__isFirstParty) return shell
    var key = String(manifest.id || "")
    if (!key) return null
    return shell.createScopedPluginShell(manifest, key, true, shell.pluginHasBarCapabilities(manifest))
  }

  function pluginRegistryFor(manifest) {
    if (!manifest || manifest.__isFirstParty) return shell.pluginRegistry
    var key = String(manifest.id || "")
    if (!key) return null
    if (_pluginRegistryApis[key]) return _pluginRegistryApis[key]

    var api = pluginRegistryApiComponent.createObject(null, {
      pluginId: key,
      manifest: shell.publicPluginManifest(manifest),
      enabled: shell.pluginRegistry.isEnabled(key),
      _entryPointUrl: function(kind) {
        var current = shell.pluginRegistry.installedPlugins[key]
        return current ? shell.pluginRegistry.entryPointUrl(current, kind) : ""
      }
    })
    if (!api) return null

    var next = ({})
    for (var id in _pluginRegistryApis) next[id] = _pluginRegistryApis[id]
    next[key] = api
    _pluginRegistryApis = next
    return api
  }

  function pluginBarWidgetRegistryFor(manifest) {
    if (!manifest || manifest.__isFirstParty) return shell.barWidgetRegistry
    var key = String(manifest.id || "")
    if (!key) return null
    if (_pluginBarWidgetRegistryApis[key]) return _pluginBarWidgetRegistryApis[key]

    var api = pluginBarWidgetRegistryApiComponent.createObject(null, {
      widgets: shell.publicBarWidgetSnapshot(),
      revision: shell.barWidgetRegistry.revision
    })
    if (!api) return null

    var next = ({})
    for (var id in _pluginBarWidgetRegistryApis) next[id] = _pluginBarWidgetRegistryApis[id]
    next[key] = api
    _pluginBarWidgetRegistryApis = next
    return api
  }

  function pluginApiActive(api, plugins) {
    var id = api ? String(api.pluginId || api.ownerPluginId || "") : ""
    var manifest = id ? plugins[id] : null
    return !!manifest && shell.pluginRegistry.isEnabled(id)
  }

  function prunePluginApis() {
    var plugins = shell.pluginRegistry.installedPlugins
    var shellKeys = Object.keys(_pluginShellApis)
    for (var si = 0; si < shellKeys.length; si++) {
      var shellKey = shellKeys[si]
      var shellApi = _pluginShellApis[shellKey]
      var descriptor = _pluginShellApiDescriptors[shellKey]
      var manifest = descriptor ? plugins[descriptor.pluginId] : null
      var barCapabilities = descriptor && descriptor.allowOwnService
        && shell.pluginHasBarCapabilities(manifest)
      var expectedProfile = descriptor
        ? shell.pluginShellCapabilityProfile(manifest, descriptor.allowOwnService, barCapabilities) : ""
      var active = descriptor && manifest && shell.pluginRegistry.isEnabled(descriptor.pluginId)
      if (!active || descriptor.profile !== expectedProfile)
        shell.revokePluginShellApi(shellKey)
    }

    var registryNext = ({})
    for (var registryKey in _pluginRegistryApis) {
      var registryApi = _pluginRegistryApis[registryKey]
      if (shell.pluginApiActive(registryApi, plugins)) registryNext[registryKey] = registryApi
      else if (registryApi && typeof registryApi.destroy === "function") registryApi.destroy()
    }
    _pluginRegistryApis = registryNext

    var widgetNext = ({})
    for (var widgetKey in _pluginBarWidgetRegistryApis) {
      var widgetApi = _pluginBarWidgetRegistryApis[widgetKey]
      if (plugins[widgetKey] && shell.pluginRegistry.isEnabled(widgetKey)) widgetNext[widgetKey] = widgetApi
      else if (widgetApi && typeof widgetApi.destroy === "function") widgetApi.destroy()
    }
    _pluginBarWidgetRegistryApis = widgetNext

    var appNext = ({})
    for (var appKey in _pluginAppLibraryApis) {
      var appApi = _pluginAppLibraryApis[appKey]
      if (shell.pluginApiActive(appApi, plugins)) appNext[appKey] = appApi
      else if (appApi && typeof appApi.destroy === "function") appApi.destroy()
    }
    _pluginAppLibraryApis = appNext

    var barStateNext = ({})
    for (var barStateKey in _pluginBarStateApis) {
      var barStateApi = _pluginBarStateApis[barStateKey]
      if (shell.pluginApiActive(barStateApi, plugins)) barStateNext[barStateKey] = barStateApi
      else if (barStateApi && typeof barStateApi.destroy === "function") barStateApi.destroy()
    }
    _pluginBarStateApis = barStateNext

    var serviceNext = ({})
    for (var serviceKey in _pluginFirstPartyServiceApis) {
      var serviceApi = _pluginFirstPartyServiceApis[serviceKey]
      if (shell.pluginApiActive(serviceApi, plugins)) serviceNext[serviceKey] = serviceApi
      else if (serviceApi && typeof serviceApi.destroy === "function") serviceApi.destroy()
    }
    _pluginFirstPartyServiceApis = serviceNext

    var entryNext = ({})
    for (var entryKey in _pluginBarEntryShellApis) {
      var entryApi = _pluginBarEntryShellApis[entryKey]
      if (entryApi && shell.barEntryConfigured(entryApi.pluginId)) entryNext[entryKey] = entryApi
      else if (entryApi && typeof entryApi.destroy === "function") entryApi.destroy()
    }
    _pluginBarEntryShellApis = entryNext
  }

  function syncPluginApis() {
    shell.prunePluginApis()
    var plugins = shell.pluginRegistry.installedPlugins
    for (var id in _pluginRegistryApis) {
      var registryApi = _pluginRegistryApis[id]
      var manifest = plugins[id]
      registryApi.manifest = shell.publicPluginManifest(manifest)
      registryApi.enabled = !!manifest && shell.pluginRegistry.isEnabled(id)
    }
    for (var widgetId in _pluginBarWidgetRegistryApis) {
      var widgetApi = _pluginBarWidgetRegistryApis[widgetId]
      widgetApi.widgets = shell.publicBarWidgetSnapshot()
      widgetApi.revision = shell.barWidgetRegistry.revision
    }
    for (var shellKey in _pluginShellApis) {
      var shellApi = _pluginShellApis[shellKey]
      var descriptor = _pluginShellApiDescriptors[shellKey]
      var shellManifest = descriptor ? plugins[descriptor.pluginId] : null
      shellApi.barConfig = shell.publicBarConfig()
      shellApi.idleConfig = shell.publicConfigFor(shellManifest, "idle")
      shellApi.lockConfig = shell.publicConfigFor(shellManifest, "lock")
    }
    for (var entryKey in _pluginBarEntryShellApis)
      _pluginBarEntryShellApis[entryKey].barConfig = shell.publicBarConfig()
  }

  // Reassigned as each service registers, so a binding that reads this before
  // looking a service up by id re-evaluates once that service exists.
  readonly property var services: _services

  function serviceFor(pluginId) {
    return _services[String(pluginId)] || null
  }

  function firstPartyServiceFor(pluginId) {
    return serviceFor(shell.pluginRegistry.resolveEnabledId(pluginId))
  }

  // Minimized windows that need the dock turn a disabled one on again, set to
  // off so it is only out while they wait. The wait lets a bar being laid out
  // anew add its list of windows first.
  Timer {
    interval: 1000
    running: MinimizedWindows.needDock && !!shell.pluginRegistry.installedPlugins["omarchy.dock"]
      && !shell.pluginRegistry.isEnabled(shell.pluginRegistry.resolveEnabledId("omarchy.dock"))
    onTriggered: Util.execDetached("omarchy-dock visibility off && omarchy-plugin-enable omarchy.dock")
  }

  function isAuthenticationService(manifest, pluginId) {
    var key = String(pluginId || (manifest && manifest.id) || "")
    return AuthServiceStore.isTrusted(key)
      || (!!manifest && Array.isArray(manifest.__hostCapabilities)
        && manifest.__hostCapabilities.indexOf("authentication") !== -1)
  }

  function ensureService(pluginId) {
    var key = String(pluginId)
    if (_services[key]) return _services[key]
    var manifest = pluginRegistry && pluginRegistry.installedPlugins
      ? pluginRegistry.installedPlugins[key] : null
    if (!manifest) return null
    if (!Array.isArray(manifest.kinds) || manifest.kinds.indexOf("service") === -1) return null
    if (!manifest.entryPoints || !manifest.entryPoints.service) return null
    var url = pluginRegistry.entryPointUrl(manifest, "service")
    if (!url) return null
    if (_pendingServices[key] && _pendingServices[key].url === url) return null
    var authenticationService = shell.isAuthenticationService(manifest, key)
    if (authenticationService && AuthServiceStore.has(key)) return null

    var token = ({ url: url })
    _pendingServices[key] = token
    var comp = Qt.createComponent(url, Component.PreferSynchronous)
    function finalize() {
      if (comp.status === Component.Loading) return
      var stale = _pendingServices[key] !== token
      if (!stale) delete _pendingServices[key]
      if (stale || comp.status !== Component.Ready) {
        if (!stale) console.warn("service plugin load failed for " + key + ": " + comp.errorString())
        comp.destroy()
        return
      }
      var currentManifest = pluginRegistry && pluginRegistry.installedPlugins
        ? pluginRegistry.installedPlugins[key] : null
      var stillService = currentManifest
        && Array.isArray(currentManifest.kinds)
        && currentManifest.kinds.indexOf("service") !== -1
        && currentManifest.entryPoints
        && currentManifest.entryPoints.service
        && pluginRegistry.entryPointUrl(currentManifest, "service") === url
      if (!stillService || !pluginRegistry.isEnabled(key) || shell.pluginReloading) {
        comp.destroy()
        return
      }
      manifest = currentManifest
      authenticationService = shell.isAuthenticationService(manifest, key)
      if ((authenticationService && AuthServiceStore.has(key))
          || (!authenticationService && _services[key])) {
        comp.destroy()
        return
      }
      // Authentication services and third-party services have no visual
      // parent. Parenting either to serviceHost would let a plugin's object
      // traversal walk between the host and credential-bearing QML.
      var inst = comp.createObject(manifest.__isFirstParty && !authenticationService ? serviceHost : null)
      comp.destroy()
      if (!inst) {
        console.warn("service plugin createObject returned null for", key)
        return
      }
      if ("omarchyPath" in inst) inst.omarchyPath = shell.omarchyPath
      if ("shell" in inst) inst.shell = shell.pluginShellFor(manifest)
      if ("manifest" in inst) inst.manifest = shell.publicPluginManifest(manifest)
      if ("barWidgetRegistry" in inst) inst.barWidgetRegistry = shell.pluginBarWidgetRegistryFor(manifest)
      if ("pluginRegistry" in inst) inst.pluginRegistry = shell.pluginRegistryFor(manifest)
      if (authenticationService) {
        var lockMetadata = manifest && Util.isPlainObject(manifest.omarchy) ? manifest.omarchy : null
        var isLock = key === "omarchy.lock" || (!!lockMetadata && String(lockMetadata.clonedFrom || "") === "omarchy.lock")
        if (isLock) {
          var publishLock = function(locked) {
            if (shell.pluginRegistry.resolveEnabledId("omarchy.lock") === key) {
              shell._sessionLockPublisherId = key
              shell.sessionLocked = !!locked
            }
          }
          if ("publishSessionLocked" in inst) inst.publishSessionLocked = publishLock
          else {
            var syncLegacy = function() { publishLock(!!inst.locked || !!inst.strandedLock) }
            if (inst.lockedChanged && typeof inst.lockedChanged.connect === "function")
              inst.lockedChanged.connect(syncLegacy)
            if (inst.strandedLockChanged && typeof inst.strandedLockChanged.connect === "function")
              inst.strandedLockChanged.connect(syncLegacy)
            syncLegacy()
          }
        }
        // Never publish lock/polkit through ShellRoot._services. The private JS
        // import retains their lifetime without adding a traversable property
        // or QObject parent back to the host shell.
        AuthServiceStore.put(key, inst)
      } else {
        var snext = ({})
        for (var sk in _services) snext[sk] = _services[sk]
        snext[key] = inst
        _services = snext
      }
    }
    if (comp.status === Component.Loading) {
      comp.statusChanged.connect(finalize)
      return null
    }
    finalize()
    return authenticationService ? null : (_services[key] || null)
  }

  function isStartupCriticalService(pluginId, manifest) {
    var key = String(pluginId || "")
    var meta = manifest && Util.isPlainObject(manifest.omarchy) ? manifest.omarchy : null
    var sourceId = meta && meta.clonedFrom ? String(meta.clonedFrom) : key
    if (sourceId === "omarchy.background" || sourceId === "omarchy.lock" || sourceId === "omarchy.polkit") {
      return true
    }
    return false
  }

  function _syncServices() {
    if (!pluginRegistry || !pluginRegistry.installedPlugins) return
    var plugins = pluginRegistry.installedPlugins
    for (var id in plugins) {
      var m = plugins[id]
      if (!m) continue
      if (!Array.isArray(m.kinds) || m.kinds.indexOf("service") === -1) continue
      if (!m.entryPoints || !m.entryPoints.service) continue
      if (!pluginRegistry.isEnabled(id)) continue
      if (shell.startupDeferring && !shell.isStartupCriticalService(id, m)) continue
      var authenticationService = shell.isAuthenticationService(m, id)
      if (_services[id]) {
        if (authenticationService) {
          // A service that gains a trusted authentication capability must move
          // out of the host's public service map before it is recreated.
          var published = _services[id]
          if (published && typeof published.destroy === "function") published.destroy()
          var withoutPublished = ({})
          for (var publishedId in _services)
            if (publishedId !== id) withoutPublished[publishedId] = _services[publishedId]
          _services = withoutPublished
        } else {
          // A kept instance outlives the rescan; hand it the fresh manifest.
          var kept = _services[id]
          if (kept && "shell" in kept) kept.shell = shell.pluginShellFor(m)
          if (kept && "manifest" in kept) kept.manifest = shell.publicPluginManifest(m)
          continue
        }
      }
      if (AuthServiceStore.has(id)) {
        if (authenticationService) {
          AuthServiceStore.updateManifest(id, shell.publicPluginManifest(m))
          continue
        }
        // A service that loses its trusted authentication capability can move
        // back to the ordinary service map only after the isolated copy dies.
        AuthServiceStore.destroy(id)
      }
      ensureService(id)
    }
    // Drop services for plugins that have been disabled or removed, or that
    // no longer declare a service entry point.
    for (var existingId in _services) {
      var stillThere = plugins[existingId]
      var stillService = stillThere && Array.isArray(stillThere.kinds)
        && stillThere.kinds.indexOf("service") !== -1
        && stillThere.entryPoints && stillThere.entryPoints.service
      var stillEnabled = stillThere && pluginRegistry.isEnabled(existingId)
      if (stillService && stillEnabled) continue
      var inst = _services[existingId]
      if (inst && typeof inst.destroy === "function") inst.destroy()
      var next = ({})
      for (var k in _services) if (k !== existingId) next[k] = _services[k]
      _services = next
    }
    // Cancel pending async loads for services that are no longer enabled or declared.
    var pendingIds = Object.keys(_pendingServices)
    for (var pi = 0; pi < pendingIds.length; pi++) {
      var pendingId = pendingIds[pi]
      var pendingManifest = plugins[pendingId]
      var stillPendingService = pendingManifest
        && Array.isArray(pendingManifest.kinds)
        && pendingManifest.kinds.indexOf("service") !== -1
        && pendingManifest.entryPoints
        && pendingManifest.entryPoints.service
        && pluginRegistry.isEnabled(pendingId)
        && pluginRegistry.entryPointUrl(pendingManifest, "service") === _pendingServices[pendingId].url
      if (!stillPendingService) delete _pendingServices[pendingId]
    }
    // Authentication services are retained outside the root object graph, so
    // reconcile their disable/remove lifecycle separately from _services.
    var authenticationIds = AuthServiceStore.ids()
    for (var ai = 0; ai < authenticationIds.length; ai++) {
      var authenticationId = authenticationIds[ai]
      var authenticationManifest = plugins[authenticationId]
      var stillAuthenticationService = authenticationManifest
        && Array.isArray(authenticationManifest.kinds)
        && authenticationManifest.kinds.indexOf("service") !== -1
        && authenticationManifest.entryPoints
        && authenticationManifest.entryPoints.service
      if (stillAuthenticationService && pluginRegistry.isEnabled(authenticationId)
          && shell.isAuthenticationService(authenticationManifest, authenticationId)) continue
      AuthServiceStore.destroy(authenticationId)
      if (authenticationId === shell._sessionLockPublisherId) {
        shell._sessionLockPublisherId = ""
        shell.sessionLocked = false
      }
    }
  }

  function serviceKeepLoaded(pluginId) {
    var plugins = pluginRegistry && pluginRegistry.installedPlugins
    var manifest = plugins ? plugins[pluginId] : null
    return !!(manifest && manifest.keepLoaded === true)
  }

  // keepLoaded services (lock, idle, polkit) must survive plugin hot-reload.
  // Destroying omarchy.lock drops the ext-session-lock client while Hyprland
  // still holds the lock, which surfaces the crashed-lockscreen fallback.
  function unloadPluginServices() {
    _pendingServices = ({})
    var next = ({})
    for (var existingId in _services) {
      if (serviceKeepLoaded(existingId)) {
        next[existingId] = _services[existingId]
        continue
      }
      var inst = _services[existingId]
      if (inst && typeof inst.destroy === "function") inst.destroy()
    }
    _services = next
    var authenticationIds = AuthServiceStore.ids()
    for (var ai = 0; ai < authenticationIds.length; ai++) {
      var authenticationId = authenticationIds[ai]
      if (!serviceKeepLoaded(authenticationId))
        AuthServiceStore.destroy(authenticationId)
    }
  }

  // One handler, so the order is ours: services before panels and bar
  // widgets. Services are built synchronously, and a synchronous load waits
  // for every asynchronous one queued before it. Behind the panels and
  // widgets, the lock, polkit, notifications and idle all waited for the
  // whole bar to compile before they could answer.
  Connections {
    target: shell.pluginRegistry
    function onPluginsChanged() {
      shell.syncPluginApis()
      if (shell.pluginReloading) return
      shell._syncServices()
      if (!shell.startupDeferring) shell.syncPanelEntries()
      shell.syncPluginWidgets()
    }
  }

  Connections {
    target: shell.barWidgetRegistry
    function onChanged() { shell.syncPluginApis() }
  }

  Connections {
    target: shell.appLibrary
    function onAppsChanged() {
      for (var id in shell._pluginAppLibraryApis)
        shell._pluginAppLibraryApis[id].appsChanged()
    }
    function onRemovalNeedsTerminal() {
      for (var id in shell._pluginAppLibraryApis)
        shell._pluginAppLibraryApis[id].removalNeedsTerminal()
    }
  }

  // Read inline settings for a bar layout entry or top-level plugin entry from
  // shellConfig (mirroring updateEntryInline). Used to supply persisted
  // settings when a hybrid bar-widget + panel plugin opens standalone.
  function entrySettingsFor(moduleName) {
    var stripped = Util.canonicalWidgetId(moduleName)
    var cfg = shellConfig || builtinShellConfig
    if (!Util.isPlainObject(cfg)) return ({})
    var layout = Util.isPlainObject(cfg.bar) && Util.isPlainObject(cfg.bar.layout) ? cfg.bar.layout : null
    if (layout) {
      var sections = Util.barSections
      for (var s = 0; s < sections.length; s++) {
        var arr = layout[sections[s]] || []
        for (var i = 0; i < arr.length; i++) {
          var item = arr[i]
          if (Util.isPlainObject(item) && Util.canonicalWidgetId(item.id) === stripped) {
            var out = ({})
            for (var k in item) if (k !== "id") out[k] = item[k]
            return JSON.parse(JSON.stringify(out))
          }
        }
      }
    }
    var plugins = Array.isArray(cfg.plugins) ? cfg.plugins : []
    for (var j = 0; j < plugins.length; j++) {
      var entry = plugins[j]
      if (Util.isPlainObject(entry) && Util.canonicalWidgetId(entry.id) === stripped) {
        var pout = ({})
        for (var pk in entry) if (pk !== "id") pout[pk] = entry[pk]
        return JSON.parse(JSON.stringify(pout))
      }
    }
    return ({})
  }

  // Writes inline settings to a bar layout entry or top-level plugin entry in
  // shell.json. moduleName is the entry id; settings is the merged plugin
  // state. Returns true if anything actually changed. Compute the proposed
  // new shellConfig in a local clone, and only persist if anything actually
  // changed so reactive bindings do not dirty shell.json unnecessarily.
  function updateEntryInline(moduleName, settings) {
    var stripped = Util.canonicalWidgetId(moduleName)
    var copy = JSON.parse(JSON.stringify(shellConfig || builtinShellConfig))
    if (!Util.isPlainObject(copy.bar)) copy.bar = { layout: {} }
    if (!Util.isPlainObject(copy.bar.layout)) copy.bar.layout = {}
    if (!Array.isArray(copy.plugins)) copy.plugins = []

    // A widget saves all its settings, the theme's styles too. Only what differs from those is the user's.
    var style = (copy.bar.widgets || []).find(widget => widget.id === stripped) || {}
    var sections = Util.barSections
    var foundInLayout = false
    var dirty = false
    for (var s = 0; s < sections.length; s++) {
      var arr = copy.bar.layout[sections[s]] || []
      for (var i = 0; i < arr.length; i++) {
        if (arr[i] && Util.canonicalWidgetId(arr[i].id) === stripped) {
          var next = { id: stripped }
          for (var k in settings) if (k !== "id") next[k] = k in style && settings[k] === style[k] ? arr[i][k] : settings[k]
          if (JSON.stringify(arr[i]) !== JSON.stringify(next)) {
            arr[i] = next
            dirty = true
          }
          foundInLayout = true
        }
      }
    }
    if (!foundInLayout) {
      var foundInPlugins = false
      for (var j = 0; j < copy.plugins.length; j++) {
        if (copy.plugins[j] && Util.canonicalWidgetId(copy.plugins[j].id) === stripped) {
          var pnext = { id: stripped }
          for (var pk in settings) if (pk !== "id") pnext[pk] = settings[pk]
          if (JSON.stringify(copy.plugins[j]) !== JSON.stringify(pnext)) {
            copy.plugins[j] = pnext
            dirty = true
          }
          foundInPlugins = true
        }
      }
      if (!foundInPlugins) {
        var created = { id: stripped }
        var hasFields = false
        for (var ck in settings) {
          if (ck !== "id") {
            created[ck] = settings[ck]
            hasFields = true
          }
        }
        if (hasFields) {
          copy.plugins.push(created)
          dirty = true
        }
      }
    }
    if (!dirty) return false
    persistShellConfig(copy)
    return true
  }

  // ---------------------------------------------------------- on-demand panels

  // openPanelIds is a plain object treated as a set. A plugin id maps to
  // `true` while the panel is summoned; deleting the key (well, building a new
  // object without it) hides it. Reassigning the whole object is required for
  // QML to notice the change.
  property var openPanelIds: ({})

  // Ordered stack of summoned panel/overlay plugin ids (most recent last).
  property var openPanelOrder: []

  // Keyboard / OSK coordination so first-party and third-party panels can
  // request or dismiss an on-screen keyboard without host-private imports.
  property var _keyboardHandler: null
  property bool keyboardVisible: false
  signal keyboardRequested(string purpose)
  signal keyboardDismissed()

  function registerKeyboardHandler(handler) {
    _keyboardHandler = handler || null
  }

  function requestKeyboard(purpose) {
    var p = String(purpose || "text")
    keyboardVisible = true
    keyboardRequested(p)
    if (_keyboardHandler && typeof _keyboardHandler.show === "function") {
      try { _keyboardHandler.show(p); return true } catch (e) { console.warn("keyboard show() threw:", e) }
    }
    var osk = serviceFor("omarchy.keyboard") || surfaceItem("omarchy.keyboard")
    if (osk && typeof osk.open === "function") {
      try { osk.open(JSON.stringify({ purpose: p })); return true } catch (e2) { console.warn("keyboard open() threw:", e2) }
    }
    return true
  }

  function dismissKeyboard() {
    keyboardVisible = false
    keyboardDismissed()
    if (_keyboardHandler && typeof _keyboardHandler.hide === "function") {
      try { _keyboardHandler.hide(); return true } catch (e) { console.warn("keyboard hide() threw:", e) }
    }
    var osk = serviceFor("omarchy.keyboard") || surfaceItem("omarchy.keyboard")
    if (osk && typeof osk.close === "function") {
      try { osk.close(); return true } catch (e2) { console.warn("keyboard close() threw:", e2) }
    }
    return true
  }

  function _pushOpenPanelOrder(id) {
    var next = openPanelOrder.filter(function(entry) { return entry !== id })
    next.push(id)
    openPanelOrder = next
  }

  function _removeOpenPanelOrder(id) {
    var next = openPanelOrder.filter(function(entry) { return entry !== id })
    if (next.length !== openPanelOrder.length) openPanelOrder = next
  }

  function topOverlayId() {
    for (var i = openPanelOrder.length - 1; i >= 0; i--) {
      var id = openPanelOrder[i]
      if (isPluginOpen(id)) return id
    }
    return ""
  }

  function surfaceItem(pluginId) {
    var id = shell.pluginRegistry.resolveEnabledId(pluginId)
    var loader = panelLoaders[id]
    return loader && loader.item ? loader.item : null
  }

  // Pending payloads to deliver to a plugin's open() once its loader resolves.
  // Keyed by plugin id; the value is an array so two summon() calls before
  // the Loader resolves both reach the plugin in arrival order rather than
  // the second clobbering the first.
  property var pendingPayloads: ({})

  function hasPanelLoaderKind(pluginId) {
    var plugins = shell.pluginRegistry.installedPlugins
    var m = plugins[String(pluginId || "")]
    if (!m || !Array.isArray(m.kinds)) return false
    var loaderKinds = ["panel", "overlay", "menu"]
    for (var i = 0; i < loaderKinds.length; i++) {
      if (m.kinds.indexOf(loaderKinds[i]) !== -1) return true
    }
    return false
  }

  // Bar-widget panels (audio, bluetooth, network, power, monitor, etc.)
  // are mounted inside the bar, not via the panel loader below. Route
  // summon/hide/toggle to the live bar instance so panel hotkeys survive
  // plugin/bar reloads: the bar re-creates the widget, while a fixed IPC
  // target only ever routes to one of the per-monitor instances.
  //
  // Hybrid plugins that declare both "bar-widget" and "panel" with the same
  // QML entry point (e.g. omarchy.network, omarchy.audio) prefer a live bar
  // widget on desktop and fall back to the standalone panel loader when no bar
  // widget is mounted (compact bars, removed icons).
  function isBarWidgetPanelPlugin(pluginId) {
    var plugins = shell.pluginRegistry.installedPlugins
    var m = plugins[String(pluginId || "")]
    if (!m || !Array.isArray(m.kinds)) return false
    if (m.kinds.indexOf("bar-widget") === -1) return false
    // Hybrid bar-widget + panel plugins (sharing Panel.qml or splitting
    // BarWidget.qml + Panel.qml) prefer a live bar widget on desktop and fall
    // back to the standalone panel loader when no bar widget is mounted.
    if (m.kinds.indexOf("panel") !== -1 && m.entryPoints && m.entryPoints.panel)
      return true
    // Plugins that are also overlay/menu kinds (e.g. omarchy.menu) are owned by
    // the panel loader directly.
    return !hasPanelLoaderKind(pluginId)
  }

  function summon(pluginId, payloadJson) {
    if (shell.startupDeferring || deferredStartupTimer.running) {
      if (!shell.pluginReloading) shell.syncPanelEntries()
    }
    var id = shell.pluginRegistry.resolveEnabledId(pluginId)
    if (!id) return false
    var plugins = shell.pluginRegistry.installedPlugins
    if (!plugins[id]) {
      console.warn("summon: unknown plugin", id)
      return false
    }
    // A disabled plugin has no Loader, so setting openPanelIds would only
    // produce an invisible "open" state that toggle() then has to unwind.
    // Tell the caller plainly instead of silently no-op'ing.
    if (!shell.pluginRegistry.isEnabled(id)) {
      console.warn("summon: plugin not enabled, not summoning:", id)
      return false
    }
    if (id === shell.pluginRegistry.resolveEnabledId("omarchy.menu")) {
      var dock = shell.firstPartyServiceFor("omarchy.dock")
      if (dock && typeof dock.closeApps === "function") dock.closeApps()
    }
    // Bar widgets take no payload; payloadJson is dropped on this path.
    if (shell.isBarWidgetPanelPlugin(id)) {
      // Tear down any lingering standalone instance BEFORE opening a restored
      // bar widget so shared hardware resources (such as WifiDevice.scannerEnabled
      // or BlueZ discovery) are released cleanly before the bar widget adopts them.
      var barWidget = shell.bar && typeof shell.bar.findPanelWidget === "function"
        ? shell.bar.findPanelWidget(id) : null
      if (barWidget && typeof barWidget.open === "function" && openPanelIds[id]) {
        invokeIfLoaded(id, "close", null)
        _removeOpenPanelOrder(id)
        var preCleaned = ({})
        for (var pk in openPanelIds) if (pk !== id) preCleaned[pk] = openPanelIds[pk]
        openPanelIds = preCleaned
      }
      var summoned = shell.bar && typeof shell.bar.summonBarWidget === "function"
        && shell.bar.summonBarWidget(id)
      if (summoned === true) {
        // Fallback cleanup for custom bars that implement summonBarWidget
        // without findPanelWidget.
        if (openPanelIds[id]) {
          invokeIfLoaded(id, "close", null)
          _removeOpenPanelOrder(id)
          var cleaned = ({})
          for (var ck in openPanelIds) if (ck !== id) cleaned[ck] = openPanelIds[ck]
          openPanelIds = cleaned
        }
        return true
      }
      if (!shell.hasPanelLoaderKind(id)) {
        console.warn("summon: no live bar widget for:", id)
        return false
      }
      if (!shell.isStandalonePanelAvailable(id)) return false
      // Fall through to standalone panel loader for hybrid bar-widget + panel plugins.
    }
    var next = ({})
    for (var k in openPanelIds) next[k] = openPanelIds[k]
    next[id] = true
    openPanelIds = next
    _pushOpenPanelOrder(id)

    // Stash payload so the Loader.onLoaded handler can hand it to open().
    var pending = ({})
    for (var p in pendingPayloads) pending[p] = pendingPayloads[p].slice()
    var queue = pending[id] || []
    queue.push(payloadJson || "")
    pending[id] = queue
    pendingPayloads = pending

    // If the plugin is keepLoaded and already mounted, deliver immediately.
    deliverIfLoaded(id)
    return true
  }

  function hide(pluginId) {
    var id = shell.pluginRegistry.resolveEnabledId(pluginId)
    if (!id) return false
    var loader = panelLoaders[id]
    var standaloneActive = openPanelIds[id] === true
      || (loader && loader.item && loader.item.opened === true)
    if (shell.isBarWidgetPanelPlugin(id)) {
      var hidden = shell.bar && typeof shell.bar.hideBarWidget === "function"
        && shell.bar.hideBarWidget(id)
      if (hidden === true && !standaloneActive) return true
      if (!shell.hasPanelLoaderKind(id)) {
        if (hidden === true) return true
        console.warn("hide: no live bar widget for:", id)
        return false
      }
      // If a standalone instance was open (e.g. its bar icon was restored
      // while the standalone sheet was visible), close the standalone instance
      // and clear openPanelIds/openPanelOrder as well.
    }
    delete pendingPayloads[id]
    invokeIfLoaded(id, "close", null)
    _removeOpenPanelOrder(id)
    if (!openPanelIds[id]) return true
    var next = ({})
    for (var k in openPanelIds) if (k !== id) next[k] = openPanelIds[k]
    openPanelIds = next
    return true
  }

  function hideAll() {
    var ids = Object.keys(openPanelIds)
    for (var i = 0; i < ids.length; i++) shell.hide(ids[i])

    if (shell.bar && typeof shell.bar.closePopouts === "function") {
      shell.bar.closePopouts()
    } else if (shell.bar) {
      var plugins = shell.pluginRegistry.installedPlugins
      for (var id in plugins) {
        if (!shell.isBarWidgetPanelPlugin(id)) continue
        var widgets = typeof shell.bar.moduleWidgets === "function" ? shell.bar.moduleWidgets(id) : []
        if (!widgets.length) {
          try {
            if (shell.isPluginOpen(id)) shell.hide(id)
          } catch (error) {
            console.warn("bar widget " + id + " close() threw:", error)
          }
          continue
        }
        for (var j = 0; j < widgets.length; j++) {
          var widget = widgets[j]
          try {
            if (widget && widget.opened !== false && typeof widget.close === "function") widget.close()
          } catch (error) {
            console.warn("bar widget " + id + " close() threw:", error)
          }
        }
      }
    }
    // The apps grid is owned by the dock service, not a summoned panel.
    var dock = shell.firstPartyServiceFor("omarchy.dock")
    if (dock && typeof dock.closeApps === "function") dock.closeApps()
  }

  function isPluginOpen(pluginId) {
    var id = shell.pluginRegistry.resolveEnabledId(pluginId)
    if (shell.isBarWidgetPanelPlugin(id)) {
      if (shell.bar && typeof shell.bar.isBarWidgetOpen === "function"
          && shell.bar.isBarWidgetOpen(id)) return true
      if (!shell.hasPanelLoaderKind(id)) return false
    }
    var loader = panelLoaders[id]
    if (loader && loader.item && loader.item.opened !== undefined)
      return loader.item.opened === true
    return openPanelIds[id] === true
  }

  // Whether a hybrid panel's hardware prerequisites are met when no bar widget
  // is mounted to report `panelAvailable`.
  function isStandalonePanelAvailable(pluginId) {
    var id = shell.pluginRegistry.resolveEnabledId(pluginId)
    var loader = panelLoaders[id]
    if (loader && loader.item && loader.item.panelAvailable === false) return false
    if (id === "omarchy.power" || pluginId === "omarchy.power") {
      var bat = shell.firstPartyServiceFor("omarchy.battery")
      if (bat && bat.batteryPresent === false) return false
    }
    return true
  }

  // The bar panels summon would open right now, clones under the built-in id
  // their callers keep using. On compact viewports or when no bar is active,
  // hybrid bar-widget + panel plugins that are not mounted on the bar remain
  // openable via the standalone panel loader when their hardware is present.
  function openablePanels() {
    var ids = []
    var hasBar = !!shell.bar && typeof shell.bar.summonBarWidget === "function"
    for (var id in shell.pluginRegistry.installedPlugins) {
      var target = shell.pluginRegistry.resolveEnabledId(id)
      if (!shell.isBarWidgetPanelPlugin(target) || !shell.pluginRegistry.isEnabled(target)) continue
      var mounted = hasBar && typeof shell.bar.findPanelWidget === "function"
        ? shell.bar.findPanelWidget(target)
        : null
      if (mounted) {
        if (mounted.panelAvailable !== false) ids.push(id)
        continue
      }
      if (hasBar) {
        // A replacement bar may not answer, which leaves the widget's place on it.
        var barOpenable = typeof shell.bar.canSummonBarWidget === "function"
          ? shell.bar.canSummonBarWidget(target)
          : shell.pluginRegistry.inBar(target)
        if (barOpenable) {
          ids.push(id)
          continue
        }
      }
      if ((!hasBar || shell.isCompact)
          && typeof shell.hasPanelLoaderKind === "function"
          && shell.hasPanelLoaderKind(target)
          && (typeof shell.isStandalonePanelAvailable !== "function"
              || shell.isStandalonePanelAvailable(target))) {
        ids.push(id)
      }
    }
    return ids
  }

  function toggle(pluginId, payloadJson) {
    var id = shell.pluginRegistry.resolveEnabledId(pluginId)
    return isPluginOpen(id) ? hide(id) : summon(id, payloadJson)
  }

  // Map of pluginId -> Loader, populated by the Instantiator delegate below.
  property var panelLoaders: ({})

  function registerPanelLoader(pluginId, loader) {
    var next = ({})
    for (var k in panelLoaders) next[k] = panelLoaders[k]
    next[pluginId] = loader
    panelLoaders = next
    deliverIfLoaded(pluginId)
  }

  function unregisterPanelLoader(pluginId) {
    if (!panelLoaders[pluginId]) return
    var next = ({})
    for (var k in panelLoaders) if (k !== pluginId) next[k] = panelLoaders[k]
    panelLoaders = next
  }

  function unloadPanels() {
    for (var id in panelLoaders) hide(id)
    panelEntryModel.clear()
    panelLoaders = ({})
    pendingPayloads = ({})
    openPanelIds = ({})
    openPanelOrder = []
  }

  // Push fresh persisted inline settings from shellConfig into loaded
  // standalone panels. Assigning imperatively (instead of a one-shot
  // Qt.binding) survives panels like omarchy.clock that update `root.settings`
  // locally before calling updateEntryInline().
  function syncPanelSettings(pluginId) {
    if (pluginId) {
      var loader = panelLoaders[pluginId]
      if (loader && loader.item && "settings" in loader.item) {
        loader.item.settings = shell.entrySettingsFor(pluginId)
      }
      return
    }
    for (var id in panelLoaders) {
      var l = panelLoaders[id]
      if (l && l.item && "settings" in l.item) {
        l.item.settings = shell.entrySettingsFor(id)
      }
    }
  }

  function deliverIfLoaded(pluginId) {
    var loader = panelLoaders[pluginId]
    if (!loader || !loader.item) return
    var queue = pendingPayloads[pluginId]
    if (!Array.isArray(queue) || queue.length === 0) return
    shell.syncPanelSettings(pluginId)
    if (typeof loader.item.open === "function") {
      for (var i = 0; i < queue.length; i++) {
        try { loader.item.open(queue[i]) } catch (e) {
          console.warn("plugin " + pluginId + " open() threw:", e)
        }
      }
    }
    var next = ({})
    for (var k in pendingPayloads) if (k !== pluginId) next[k] = pendingPayloads[k].slice()
    pendingPayloads = next
  }

  function invokeIfLoaded(pluginId, method, arg) {
    var loader = panelLoaders[pluginId]
    if (!loader || !loader.item) return
    if (typeof loader.item[method] !== "function") return
    try { loader.item[method](arg) } catch (e) {
      console.warn("plugin " + pluginId + " " + method + "() threw:", e)
    }
  }

  function callIfLoaded(pluginId, method, arg) {
    var id = shell.pluginRegistry.resolveEnabledId(pluginId)
    var loader = panelLoaders[id]
    if (!loader || !loader.item) return "unknown"
    if (typeof loader.item[method] !== "function") return "unknown"
    try {
      var result = loader.item[method](arg)
      return result === undefined || result === null ? "ok" : String(result)
    } catch (e) {
      console.warn("plugin " + id + " " + method + "() threw:", e)
      return "error"
    }
  }

  // One Loader per discoverable panel/overlay/menu plugin. Active when the
  // host marks it open. The Loader holds onto the instance while active so the
  // plugin's FloatingWindow + state survive between summons within a session.
  //
  // The entries live in a ListModel synced in place. Handing the Instantiator
  // a fresh array instead rebuilt every panel on every plugin change, four
  // times over during startup: each rebuild started a new asynchronous load of
  // every keepLoaded panel while the last was in flight, so two OSDs could run
  // at once, each registering its IPC handler. A full plugin reload clears
  // the model in unloadPanels, so panels still rebuild from fresh code then.
  ListModel { id: panelEntryModel }

  function syncPanelEntries() {
    var wanted = ({})
    var order = []
    var entries = computePanelEntries()
    for (var i = 0; i < entries.length; i++) {
      var entry = entries[i]
      entry.sourceUrl = String(shell.pluginRegistry.entryPointUrl(entry.manifest, entry.kind) || "")
      wanted[entry.id] = entry
      order.push(entry.id)
    }

    // Keep an entry whose plugin still loads the same way; drop the rest.
    for (var j = panelEntryModel.count - 1; j >= 0; j--) {
      var row = panelEntryModel.get(j)
      var next = wanted[row.pluginId]
      if (next && next.kind === row.entryKind && next.keepLoaded === row.keepLoaded && next.sourceUrl === row.sourceUrl) {
        var loader = panelLoaders[row.pluginId]
        if (loader && loader.item) {
          if ("shell" in loader.item) loader.item.shell = shell.pluginShellFor(next.manifest)
          if ("manifest" in loader.item) loader.item.manifest = shell.publicPluginManifest(next.manifest)
          if ("service" in loader.item) loader.item.service = shell.serviceFor(row.pluginId)
          if ("moduleName" in loader.item) loader.item.moduleName = row.pluginId
          if ("settings" in loader.item) loader.item.settings = shell.entrySettingsFor(row.pluginId)
        }
        delete wanted[row.pluginId]
      } else {
        panelEntryModel.remove(j)
      }
    }

    for (var k = 0; k < order.length; k++) {
      var added = wanted[order[k]]
      if (!added) continue
      panelEntryModel.append({ pluginId: added.id, entryKind: added.kind, keepLoaded: added.keepLoaded, sourceUrl: added.sourceUrl })
    }
  }

  function computePanelEntries() {
    var out = []
    var plugins = shell.pluginRegistry.installedPlugins
    var panelKinds = ["panel", "overlay", "menu"]
    for (var id in plugins) {
      var m = plugins[id]
      if (!m || !Array.isArray(m.kinds)) continue
      var matched = false
      for (var i = 0; i < panelKinds.length; i++)
        if (m.kinds.indexOf(panelKinds[i]) !== -1) { matched = true; break }
      if (!matched) continue
      if (!shell.pluginRegistry.isEnabled(id)) continue
      var kind = m.kinds.indexOf("panel") !== -1 ? "panel"
        : (m.kinds.indexOf("overlay") !== -1 ? "overlay" : "menu")
      out.push({ id: id, manifest: m, kind: kind, keepLoaded: m.keepLoaded === true })
    }
    return out
  }

  Instantiator {
    model: panelEntryModel
    active: true

    delegate: QtObject {
      id: panelEntry
      required property string pluginId
      required property string entryKind
      required property bool keepLoaded
      required property string sourceUrl
      // The manifest can be replaced on a rescan without the entry changing.
      readonly property var manifest: shell.pluginRegistry.installedPlugins[pluginId]

      property Loader panelLoader: Loader {
        source: panelEntry.sourceUrl
        active: panelEntry.sourceUrl !== "" && ((panelEntry.keepLoaded && !shell.startupDeferring) || shell.openPanelIds[panelEntry.pluginId] === true)
        asynchronous: true
        onLoaded: {
          if (!item) return
          if ("omarchyPath" in item) item.omarchyPath = shell.omarchyPath
          if ("shell" in item) item.shell = shell.pluginShellFor(panelEntry.manifest)
          if ("manifest" in item) item.manifest = shell.publicPluginManifest(panelEntry.manifest)
          if ("barWidgetRegistry" in item) item.barWidgetRegistry = shell.pluginBarWidgetRegistryFor(panelEntry.manifest)
          if ("pluginRegistry" in item) item.pluginRegistry = shell.pluginRegistryFor(panelEntry.manifest)
          if ("moduleName" in item) item.moduleName = panelEntry.pluginId
          if ("settings" in item) item.settings = shell.entrySettingsFor(panelEntry.pluginId)
          // Plugins that pair a panel UI with a service entry read shared
          // state off `service`. Hand them the matching singleton if one was
          // loaded.
          if ("service" in item) item.service = shell.serviceFor(panelEntry.pluginId)
          shell.registerPanelLoader(panelEntry.pluginId, this)
        }
        onStatusChanged: {
          if (status === Loader.Error) {
            // Loader.errorString() reflects the source-load failure even when
            // sourceComponent is null. Surface both so the user sees something
            // actionable instead of a panel that silently refuses to open.
            var detail = errorString && errorString() ? errorString() : ""
            if (!detail && sourceComponent) detail = sourceComponent.errorString()
            console.warn("panel plugin " + panelEntry.pluginId + " failed to load:", detail)
            shell.hide(panelEntry.pluginId)
          }
        }
        Component.onDestruction: shell.unregisterPanelLoader(panelEntry.pluginId)
      }
    }
  }

  // ---------------------------------------------------------- plugin loader

  // Mirror plugin registry state into BarWidgetRegistry whenever it changes.
  // Each enabled plugin with kind "bar-widget" gets a Component created from
  // its manifest entry point and registered under its manifest id. Built-in
  // widgets use the same first-party manifest contract as third-party widgets.
  property var pluginWidgetComponents: ({})
  property var _pendingWidgetRegistrations: ({})
  property bool _widgetRegistrationFlushQueued: false

  function queueWidgetRegistration(registryKey, component, meta) {
    _pendingWidgetRegistrations[registryKey] = { component: component, metadata: meta }
    if (bootIntro && bootIntro.startupRevealing) return
    if (!_widgetRegistrationFlushQueued) {
      _widgetRegistrationFlushQueued = true
      Qt.callLater(shell.flushWidgetRegistrations)
    }
  }

  function flushWidgetRegistrations() {
    _widgetRegistrationFlushQueued = false
    if (bootIntro && bootIntro.startupRevealing) return
    var batch = _pendingWidgetRegistrations
    _pendingWidgetRegistrations = ({})
    shell.barWidgetRegistry.registerBatch(batch)
  }

  function syncPluginWidgets() {
    var plugins = shell.pluginRegistry.installedPlugins
    // Config changes can trigger a sync before the barConfig binding refreshes.
    var placement = { bar: shell.effectiveBarConfig() }
    var seen = ({})
    var batchRegistrations = ({})

    for (var pluginId in plugins) {
      var manifest = plugins[pluginId]
      if (!manifest || !manifest.kinds || manifest.kinds.indexOf("bar-widget") === -1) continue
      if (!shell.pluginRegistry.isEnabled(pluginId)) continue

      var registryKey = String(manifest.id)
      seen[registryKey] = true

      // Already loaded with matching source — leave it alone.
      var existing = pluginWidgetComponents[registryKey]
      var url = shell.pluginRegistry.entryPointUrl(manifest, "barWidget")
      if (!url) {
        console.warn("Plugin " + manifest.id + " has no barWidget entry point")
        continue
      }
      var meta = manifest.barWidget || {}
      meta = {
        displayName: meta.displayName || manifest.name,
        description: meta.description || manifest.description,
        category: meta.category || "Plugin",
        allowMultiple: meta.allowMultiple === true,
        defaults: meta.defaults || {},
        settingsForm: meta.settingsForm || "",
        schema: meta.schema || [],
        pluginId: manifest.id,
        sourceDir: manifest.__sourceDir || "",
        source: "plugin",
        firstParty: !!manifest.__isFirstParty
      }

      var placed = shell.pluginRegistry.findEntryLocation(placement, pluginId).kind === "bar"
      if (!placed) {
        // Keep metadata in the registry so the bar editor and plugin listings
        // still see the widget, without compiling its QML tree until placed.
        if (existing) {
          if (existing.component && typeof existing.component.destroy === "function")
            existing.component.destroy()
          shell.setPluginWidgetComponent(registryKey, null)
        }
        batchRegistrations[registryKey] = { component: null, metadata: meta }
        continue
      }

      // A load already in flight for this URL registers itself when it
      // finishes. Starting a second one produces a second Component for the
      // same widget, and swapping a slot's component rebuilds its item —
      // briefly running two of the widget, each registering its IPC handler.
      if (existing && existing.url === url && !existing.component) continue

      // If the component URL is unchanged, just refresh the metadata in
      // place. We can't skip this even when the URL matches: manifests can
      // change schema, defaults, or sourceDir between rescans, and the
      // settings panel reads metadata from the registry.
      if (existing && existing.url === url && shell.barWidgetRegistry.has(registryKey)) {
        batchRegistrations[registryKey] = { component: existing.component, metadata: meta }
        continue
      }

      loadPluginWidget(registryKey, url, meta)
    }

    shell.barWidgetRegistry.registerBatch(batchRegistrations)

    // Drop registrations and in-flight loads for plugins that are no longer present or enabled,
    // including metadata-only registrations for unplaced widgets not tracked in pluginWidgetComponents.
    var trackedIds = Object.keys(pluginWidgetComponents)
    var registered = shell.barWidgetRegistry.widgets || ({})
    for (var rid in registered) {
      if (registered[rid] && registered[rid].metadata && registered[rid].metadata.source === "plugin"
          && trackedIds.indexOf(rid) === -1)
        trackedIds.push(rid)
    }
    var nextWidgets = null
    for (var i = 0; i < trackedIds.length; i++) {
      var id = trackedIds[i]
      if (seen[id]) continue
      delete _pendingWidgetRegistrations[id]
      if (shell.barWidgetRegistry.has(id)) shell.barWidgetRegistry.unregister(id)
      if (pluginWidgetComponents[id] !== undefined) {
        if (!nextWidgets) {
          nextWidgets = ({})
          for (var k in pluginWidgetComponents) nextWidgets[k] = pluginWidgetComponents[k]
        }
        delete nextWidgets[id]
      }
    }
    if (nextWidgets) pluginWidgetComponents = nextWidgets
  }

  function unloadPluginWidgets() {
    _pendingWidgetRegistrations = ({})
    var registered = shell.barWidgetRegistry.widgets || ({})
    var ids = Object.keys(pluginWidgetComponents)
    for (var rid in registered) {
      if (registered[rid] && registered[rid].metadata && registered[rid].metadata.source === "plugin"
          && ids.indexOf(rid) === -1)
        ids.push(rid)
    }
    for (var i = 0; i < ids.length; i++) shell.barWidgetRegistry.unregister(ids[i])
    pluginWidgetComponents = ({})
  }

  // A rescan asked for while another scan ran; it stays a rescan.
  property bool pluginRescanPending: false

  // The watcher names a plugin by its folder, which need not be its manifest
  // id (Superwhisper's superwhisper-panel folder holds superwhisper.panel).
  function localPluginLoaded(dirName) {
    var dir = String(shell.pluginRegistry.pluginsDir || "").replace(/\/+$/, "") + "/" + dirName
    var installed = shell.pluginRegistry.installedPlugins || ({})
    for (var id in installed) {
      var source = String((installed[id] && installed[id].__sourceDir) || "").replace(/\/+$/, "")
      if (source === dir) return true
    }
    return false
  }

  // Rescan without closing anything: the syncs after the scan add, update and
  // drop plugins in place. Only fresh code needs the full reload, which closes
  // every panel and unloads every service. A first login linking a new
  // plugin's panel (Superwhisper's setup) otherwise closed the menu and
  // blanked the wallpaper.
  function rescanPlugins() {
    if (shell.pluginReloading || shell.pluginRegistry.scanning) {
      shell.pluginRescanPending = true
      return
    }
    shell.pluginRegistry.rescan()
  }

  function reloadPlugins() {
    if (shell.pluginReloading || shell.pluginRegistry.scanning) {
      shell.pluginReloadPending = true
      return
    }
    shell.pluginReloading = true
    shell.unloadPanels()
    shell.unloadPluginServices()
    shell.unloadPluginWidgets()
    Qt.callLater(shell.finishPluginReload)
  }

  function finishPluginReload() {
    if (!shell.pluginReloading) return
    if (shell.pluginRegistry.scanning) {
      shell.pluginReloadPending = true
      return
    }
    if (typeof Qt.clearComponentCache === "function") Qt.clearComponentCache()
    shell.pluginRegistry.rescan()
  }

  Connections {
    target: shell.pluginRegistry
    function onLocalPluginChanged(pluginId) {
      // An edit to a plugin the shell already runs needs its fresh code; a
      // plugin that just appeared only needs adding.
      if (shell.localPluginLoaded(pluginId))
        shell.localPluginNeedsReload = true
      console.log("Local plugin changed:", pluginId)
      localPluginReloadTimer.restart()
    }
    function onScanFinished() {
      if (shell.pluginReloadPending) {
        shell.pluginReloadPending = false
        shell.pluginReloading = false
        shell.pluginRescanPending = false
        Qt.callLater(shell.reloadPlugins)
        return
      }
      var wasReloading = shell.pluginReloading
      shell.pluginReloading = false
      if (wasReloading) {
        shell._syncServices()
        shell.syncPanelEntries()
        shell.syncPluginWidgets()
      }
      if (shell.pluginRescanPending) {
        shell.pluginRescanPending = false
        Qt.callLater(shell.rescanPlugins)
      }
    }
  }

  function setPluginWidgetComponent(registryKey, entry) {
    var next = ({})
    for (var k in pluginWidgetComponents) if (k !== registryKey) next[k] = pluginWidgetComponents[k]
    if (entry) next[registryKey] = entry
    pluginWidgetComponents = next
  }

  function loadPluginWidget(registryKey, url, meta) {
    // Claim the key before the component exists. Qt.createComponent is
    // asynchronous and syncPluginWidgets runs several times while the shell
    // starts, so without a marker the later passes cannot tell a load in
    // flight from one that never happened.
    var token = { url: url, component: null }
    setPluginWidgetComponent(registryKey, token)

    var comp = Qt.createComponent(url, Component.Asynchronous)
    function finalize() {
      if (comp.status === Component.Loading) return
      var currentManifest = shell.pluginRegistry.installedPlugins[registryKey]
      var stillWidget = currentManifest
        && Array.isArray(currentManifest.kinds)
        && currentManifest.kinds.indexOf("bar-widget") !== -1
        && shell.pluginRegistry.isEnabled(registryKey)
        && shell.pluginRegistry.entryPointUrl(currentManifest, "barWidget") === url
      if (pluginWidgetComponents[registryKey] !== token || !stillWidget || shell.pluginReloading) {
        if (pluginWidgetComponents[registryKey] === token) shell.setPluginWidgetComponent(registryKey, null)
        comp.destroy()
        return
      }
      if (comp.status === Component.Ready) {
        shell.setPluginWidgetComponent(registryKey, { url: url, component: comp })
        shell.queueWidgetRegistration(registryKey, comp, meta)
      } else if (comp.status === Component.Error) {
        console.warn("Plugin widget " + registryKey + " failed: " + comp.errorString())
        // Drop the claim so a later rescan can retry.
        shell.setPluginWidgetComponent(registryKey, null)
        shell.pluginRegistry.pluginLoadFailed(registryKey, comp.errorString())
        comp.destroy()
      }
    }
    if (comp.status === Component.Loading) {
      comp.statusChanged.connect(finalize)
    } else {
      finalize()
    }
  }

  // ------------------------------------------------------ global shortcuts
  //
  // Bindings that open a menu route or panel, or step the volume, dispatch
  // these through Hyprland, so a keypress reaches the shell without spawning
  // an IPC client or script. The list is shared with default/hypr/helpers.lua, which binds a
  // route or panel missing from it through the command instead.

  // The IPC targets an ipc shortcut may name, and the service that owns each.
  readonly property var ipcShortcutServices: ({ media: "omarchy.media", notifications: "omarchy.notifications" })

  function runShortcut(entry) {
    if (entry.kind === "menu") {
      shell.toggle("omarchy.menu", JSON.stringify({ menu: entry.target }))
    } else if (entry.kind === "ipc") {
      // "media.next" runs the media service's own IPC handler for next;
      // dotted plugin targets like "omarchy.dock.apps" dispatch through
      // IpcRegistry in-process.
      var dot = entry.target.lastIndexOf(".")
      var target = entry.target.slice(0, dot)
      var method = entry.target.slice(dot + 1)
      var service = shell.serviceFor(shell.ipcShortcutServices[target] || "")
      if (service && service.runShortcut(method)) {
        if (target === "notifications" && method === "toggleDnd")
          IpcRegistry.call("omarchy.indicators", "refresh", [])
        return
      }
      if (IpcRegistry.call(target, method, []).ran) return
      Util.execArgv(["omarchy-shell", target, method])
    } else if (entry.kind === "panelAt") {
      var colon = entry.target.indexOf(":")
      var section = colon >= 0 ? entry.target.slice(0, colon) : "right"
      var index = colon >= 0 ? entry.target.slice(colon + 1) : entry.target
      var id = shell.bar && typeof shell.bar.panelWidgetIdAt === "function"
        ? shell.bar.panelWidgetIdAt(section, index)
        : ""
      if (id) shell.toggle(id, "{}")
    } else if (entry.kind === "brightness") {
      if (!shell.brightnessKeys.handle(entry.target))
        Util.execArgv(["omarchy-brightness-display", entry.target === "raise" ? "+5%" : "5%-"])
    } else if (entry.kind === "audio") {
      var media = shell.serviceFor("omarchy.media")
      if (!media || !media.handleVolumeKey(entry.target))
        Util.execArgv(["omarchy-audio-output-volume", entry.target])
    } else {
      shell.toggle(entry.target, "{}")
    }
  }

  ShortcutList {
    id: shortcutList
    path: shell.omarchyPath ? (shell.omarchyPath + "/default/omarchy/shortcuts") : ""
  }

  // qmllint disable unresolved-type required
  Variants {
    model: shortcutList.shortcuts

    GlobalShortcut {
      required property var modelData

      appid: "omarchy"
      name: modelData.name
      description: modelData.kind === "audio" || modelData.kind === "brightness" ? (modelData.kind === "audio" ? "Volume " : "Brightness ") + modelData.target : (modelData.kind === "ipc" ? "Run " + modelData.target : "Toggle the " + modelData.target + " " + modelData.kind)
      onPressed: shell.runShortcut(modelData)
    }
  }
  // qmllint enable unresolved-type required

  // ------------------------------------------------------------ IPC socket
  //
  // omarchy-shell reaches the shell here first: a qs ipc client costs ~45ms
  // to start per call, socat ~5ms. A request is target, method and arguments
  // separated by unit separators and ended by a record separator. The reply is
  // "OK" and the output, or "SKIP" when nothing ran (no such target or
  // function, or the wrong number of arguments), which omarchy-shell hands to
  // qs ipc for its exact answer. The socket sits in XDG_RUNTIME_DIR, private
  // to the user like qs ipc's own. Like qs ipc, it belongs to one shell: the
  // one running this config on this display. omarchy-shell derives the same
  // name from the same two values.
  readonly property string ipcSocketPath: Quickshell.env("XDG_RUNTIME_DIR") + "/omarchy-shell-"
    + Qt.md5(shell.omarchyPath + "/shell\n" + Quickshell.env("WAYLAND_DISPLAY")).slice(0, 16) + ".sock"

  SocketServer {
    active: shell.omarchyPath !== ""
    path: shell.ipcSocketPath

    handler: Socket {
      id: connection

      parser: SplitParser {
        splitMarker: "\u001e"
        onRead: function(data) {
          var fields = String(data).split("\u001f")
          var result = fields.length >= 2 ? IpcRegistry.call(fields[0], fields[1], fields.slice(2)) : { ran: false }
          connection.write(result.ran ? "OK\u001f" + result.output + "\u001e" : "SKIP\u001e")
          connection.flush()
          connection.connected = false
        }
      }
    }
  }

  // --------------------------------------------------- image selector IPC

  function imagePickerItem() {
    var loader = panelLoaders["omarchy.image-picker"]
    return loader && loader.item ? loader.item : null
  }

  function openImageSelector(imageDirs, imageRowsB64, selectedImage, selectionFile, doneFile,
                             showLabels, filterable, themeDelete) {
    var payload = JSON.stringify({
      imageDirs: imageDirs,
      imageRows: Util.decodeBase64(imageRowsB64),
      selectedImage: selectedImage,
      selectionFile: selectionFile,
      doneFile: doneFile,
      showLabels: showLabels,
      filterable: filterable,
      themeDelete: themeDelete
    })
    return shell.summon("omarchy.image-picker", payload) ? "ok" : "unknown"
  }

  ShellIpc {
    target: "image-selector"

    function open(imageDirs: string,
                  imageRowsB64: string,
                  selectedImage: string,
                  selectionFile: string,
                  doneFile: string,
                  showLabels: string,
                  filterable: string): string {
      return shell.openImageSelector(imageDirs, imageRowsB64, selectedImage, selectionFile, doneFile,
                                     showLabels, filterable, false)
    }

    function openForThemeDeletion(imageDirs: string,
                                  imageRowsB64: string,
                                  selectedImage: string,
                                  selectionFile: string,
                                  doneFile: string,
                                  showLabels: string,
                                  filterable: string): string {
      return shell.openImageSelector(imageDirs, imageRowsB64, selectedImage, selectionFile, doneFile,
                                     showLabels, filterable, true)
    }

    function preload(imageRowsB64: string,
                     selectedImage: string,
                     showLabels: string,
                     filterable: string): string {
      var picker = shell.imagePickerItem()
      if (picker && typeof picker.preloadRows === "function") {
        picker.preloadRows(Util.decodeBase64(imageRowsB64), selectedImage,
                           showLabels, filterable)
      }
      return "ok"
    }

    function cancel(doneFile: string): string {
      var picker = shell.imagePickerItem()
      if (picker && typeof picker.closeSelector === "function") {
        picker.closeSelector(doneFile || "")
      } else {
        shell.hide("omarchy.image-picker")
      }
      return "ok"
    }

    function ping(): string {
      return "ok"
    }

  }

  // ---------------------------------------------------------- shell IPC

  ShellIpc {
    target: "shell"

    function prepareThemeIntro(fromPath: string, token: string, colorsB64: string, shellB64: string): void {
      shell.bootIntro.prepareTheme(fromPath, token, colorsB64, shellB64)
    }

    // A theme switch whose cover is up hands the rest over: the still, the
    // intro if there is one, the reveal and Hyprland's reload.
    function playThemeIntro(token: string, stillPath: string, introPath: string, prepared: string): string {
      return shell.backgroundSwitch.play(token, stillPath, introPath, prepared)
    }

    // omarchy-theme-bg-set's change, with the intro it found or none.
    function switchBackground(path: string, introPath: string): string {
      return shell.backgroundSwitch.switchTo(path, introPath)
    }

    // What the latest background selection names, ahead of the link while
    // its change is still queued or setting up.
    function selectedBackground(): string {
      return shell.backgroundSwitch.selected()
    }

    // A cover is up or revealing, so the screen does not yet show a frame a
    // new switch could capture as its own outgoing cover.
    function themeIntroBusy(): string {
      return shell.backgroundSwitch.busy ? "pending" : "ready"
    }

    function themeIntroStatus(token: string): string {
      return shell.bootIntro.themeStatus(token)
    }

    function themeIntroCoverStatus(token: string): string {
      return shell.bootIntro.themeCoverStatus(token)
    }

    function showShutdownCover(): string {
      return shell.shutdownCover.show()
    }

    function hideShutdownCover(): void {
      shell.shutdownCover.hide()
    }

    function ping(): string {
      return "ok"
    }

    function formFactor(): string {
      return shell.formFactor
    }

    // ping answers while the bar and wallpaper are still loading; a restart
    // keeps its cover up until they are there to fade into. A bar plugin that
    // doesn't say whether it has drawn counts as drawn.
    function desktopReady(): bool {
      return shell.bootIntro.desktopReady && !shell.bootIntro.cover && (typeof shell.bar.drawn !== "function" || shell.bar.drawn())
    }

    function applyTheme(colorsB64: string, shellB64: string): string {
      if (shell.bootIntro) shell.bootIntro.cancelTheme()
      var background = shell.firstPartyServiceFor("omarchy.background")
      if (background && typeof background.setPendingTheme === "function" && typeof background.applyPendingTheme === "function") {
        background.setPendingTheme(colorsB64, shellB64)
        background.applyPendingTheme()
        return "ok"
      }
      var colorsRaw = Commons.Util.decodeBase64(colorsB64)
      var shellRaw = Commons.Util.decodeBase64(shellB64)
      Commons.Color.loadColors(colorsRaw)
      Commons.Color.loadShell(shellRaw)
      Style.scheduleRefresh()
      return "ok"
    }

    // Super+I goes through the bar's reader, which keeps a choice made before
    // any text field has focus until one does.
    function cycleInput(direction: string): string {
      return Commons.InputMethodState.cycle(direction === "back") ? "ok" : "not running"
    }

    // Adds, updates and drops plugins in place, leaving running ones alone.
    function rescanPlugins(): void {
      shell.rescanPlugins()
    }

    // Rebuilds every plugin from fresh code, for an update that kept its manifest.
    function reloadPlugins(): void {
      shell.reloadPlugins()
    }

    function reloadConfig(): string {
      themeNameFile.reload()
      themeLayoutFile.reload()
      themeEditsFile.reload()
      userConfigFile.reload()
      return "ok"
    }

    function setThemeAside(aside: string): void {
      shell.themeAside = aside === "true"
      shell.applyShellConfig()
    }

    // For a command's change while a theme sets some of the config: only the
    // shell tells the two apart. `from` is the config it changed.
    function setShellConfig(from: string, config: string): string {
      if (from !== listShellConfig()) return "changed"
      if (shell.userConfigUnreadable) return "shell.json is unreadable"
      shell.persistShellConfig(JSON.parse(config))
      return "ok"
    }

    // Named for the two-state toggle it once was; it now cycles the bar
    // background from clear to glassy to opaque and around.
    function toggleBarTransparency(): string {
      if (shell.bar && typeof shell.bar.cycleBackground === "function") {
        shell.bar.cycleBackground()
        return "ok"
      }
      return "no-bar"
    }

    function setPluginEnabled(id: string, enabled: string): string {
      return shell.pluginRegistry.setEnabled(id, enabled === "true") ? "ok" : "unknown"
    }

    function enablePlugin(id: string, placementJson: string): string {
      try {
        var placement = JSON.parse(placementJson || "{}")
        if (shell.pluginRegistry.setEnabled(id, true, placement)) return "ok"
        return shell.pluginRegistry.lastEnableError || "unknown"
      } catch (e) {
        return "invalid placement: " + e
      }
    }

    // Enable, but only where the widget is not on the bar already, so a caller
    // that cannot know whether it ran before leaves a placed widget alone.
    function putBarWidget(id: string, placementJson: string): string {
      try {
        var error = shell.pluginRegistry.putBarWidget(id, JSON.parse(placementJson || "{}"))
        return error ? error : "ok"
      } catch (e) {
        return "invalid placement: " + e
      }
    }

    function moveBarWidget(id: string, placementJson: string): string {
      try {
        var error = shell.pluginRegistry.moveBarWidget(id, JSON.parse(placementJson || "{}"))
        return error ? error : "ok"
      } catch (e) {
        return "invalid placement: " + e
      }
    }

    function setBarWidget(id: string, key: string, valueJson: string, selectorJson: string): string {
      try {
        var value = JSON.parse(valueJson)
        var selector = JSON.parse(selectorJson || "{}")
        var error = shell.pluginRegistry.setBarWidget(id, key, value, selector)
        return error ? error : "ok"
      } catch (e) {
        return "invalid widget setting: " + e
      }
    }

    function listPlugins(): string {
      var out = []
      var plugins = shell.pluginRegistry.installedPlugins
      for (var id in plugins) {
        var kinds = plugins[id].kinds || []
        var isBarOption = Array.isArray(kinds) && kinds.indexOf("bar") !== -1
        var isBarWidget = Array.isArray(kinds) && kinds.indexOf("bar-widget") !== -1
        var active = isBarOption && shell.isActiveBarOption(id)
        var metadata = plugins[id].omarchy
        var clonedFrom = Util.isPlainObject(metadata) ? String(metadata.clonedFrom || "") : ""
        out.push({
          id: id,
          name: plugins[id].name,
          kinds: kinds,
          // What `omarchy plugin enable/disable` toggles: for a widget that is
          // its place in the bar, not whether its component is loadable.
          enabled: isBarOption ? active
            : (isBarWidget ? shell.pluginRegistry.inBar(id) : shell.pluginRegistry.isEnabled(id)),
          active: active,
          // A bar has no off, only a successor: you leave one by enabling
          // another, so there is nothing for disable to do to it. Said here so
          // that a caller offering the verbs does not have to read kinds and
          // work it out again.
          canDisable: !isBarOption,
          firstParty: !!plugins[id].__isFirstParty,
          clonedFrom: clonedFrom
        })
      }
      // Consumers should not each invent their own presentation order.
      out.sort(function(left, right) {
        var leftName = String(left.name || left.id)
        var rightName = String(right.name || right.id)
        if (leftName < rightName) return -1
        if (leftName > rightName) return 1
        return String(left.id).localeCompare(String(right.id))
      })
      return JSON.stringify(out)
    }

    // Space separated, for a menu row to ask whether its panel would open.
    function listOpenablePanels(): string {
      return shell.openablePanels().join(" ")
    }

    // Returns the effective shell.json content as JSON. Useful for debugging
    // and for CLI tools that want to inspect the merged state without
    // re-implementing the load logic.
    function listShellConfig(): string {
      return JSON.stringify(shell.shellConfig || {})
    }

    function debugBarGeometry(): string {
      return JSON.stringify(shell.bar && shell.bar.debugBarGeometry ? shell.bar.debugBarGeometry() : [])
    }

    // The stretches of the bar that hold widgets, as the clear bar's text
    // color check is handed them (Bar.widgetSpans).
    function debugBarWidgetSpans(): string {
      return shell.bar && shell.bar.widgetSpans ? shell.bar.widgetSpans() : ""
    }

    function summon(id: string, payloadJson: string): string {
      return shell.summon(id, payloadJson) ? "ok" : "unknown"
    }

    function hide(id: string): void {
      shell.hide(id)
    }

    function hideAll(): void {
      shell.hideAll()
    }

    function toggle(id: string, payloadJson: string): void {
      shell.toggle(id, payloadJson)
    }

    // A bar section's panels answer to their position as well as their id, so a
    // hotkey can mean "the third panel in the right section" and keep meaning
    // it after the bar is rearranged. Returns the id it acted on, or "unknown"
    // when the section holds no panel at that position.
    function togglePanelAt(section: string, index: string): string {
      var id = shell.bar && typeof shell.bar.panelWidgetIdAt === "function"
        ? shell.bar.panelWidgetIdAt(section, index)
        : ""
      if (!id) return "unknown"
      shell.toggle(id, "{}")
      return id
    }

    function call(id: string, method: string, arg: string): string {
      return shell.callIfLoaded(id, method, arg)
    }
  }
}
