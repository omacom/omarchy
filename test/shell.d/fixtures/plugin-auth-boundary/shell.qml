import QtQuick
import Quickshell
import Quickshell.Io
import "services"

ShellRoot {
  id: root

  property var calls: []
  property QtObject ownService: QtObject {
    property string marker: "own"
    property var manifest: null
  }

  AuthStoreOwner { id: authStoreOwner }
  AuthStoreReader { id: authStoreReader }

  Component {
    id: apiComponent
    PluginShellApi { }
  }

  FileView {
    id: resultFile
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  ShellConfigStore {
    id: brokenConfigStore
    defaultsPath: ""
    userConfigPath: Quickshell.env("OMARCHY_TEST_BROKEN_CONFIG")
  }

  ShellConfigStore {
    id: validConfigStore
    defaultsPath: ""
    userConfigPath: Quickshell.env("OMARCHY_TEST_VALID_CONFIG")
  }

  property var pendingResult: null
  property bool brokenConfigSaveAttempted: false

  function finalizeResult(result) {
    brokenConfigStore.userConfigFile.waitForJob()
    result.unreadableNotWritten = !root.brokenConfigSaveAttempted
      && brokenConfigStore.userConfigFile.text() === "{broken json"
    result.ok = Object.keys(result).every(function(key) {
      return key === "ok" || key === "calls" || result[key] === true
    }) && JSON.stringify(result.calls) === JSON.stringify(["summon", "hide", "toggle", "settings"])
    resultFile.setText(JSON.stringify(result))
  }

  Connections {
    target: brokenConfigStore.userConfigFile
    function onSaved() {
      root.brokenConfigSaveAttempted = true
    }
    function onSaveFailed() {
      root.brokenConfigSaveAttempted = true
    }
  }

  Connections {
    target: validConfigStore.userConfigFile
    function onSaved() {
      if (root.pendingResult) {
        var result = root.pendingResult
        root.pendingResult = null
        root.finalizeResult(result)
      }
    }
  }

  QtObject {
    id: mockHost
    property var barConfig: ({ position: "top", layout: { left: [{ id: "acme.widget" }] } })
    property var shellConfig: ({ version: 1, idle: { screensaver: 90, lock: 180 }, bar: barConfig, plugins: [] })
    property bool sessionLocked: false
    property var bar: ({ barHidden: false, barSize: 28, screenBarSizes: ({ "DP-1": 28 }), fontFamily: "Mono", position: "top" })
    property var appLibrary: QtObject {
      signal appsChanged()
      signal removalNeedsTerminal()
      function entryName(e) { return String(e || "") }
      function entrySubtext(e) { return "" }
      function sortedEntries(q) { return [] }
      function iconSource(i) { return "" }
      function refreshIcons() {}
      function launch(d, n) {}
      function remove(d, n) {}
    }
    property var barWidgetRegistry: QtObject {
      property var widgets: ({ "acme.widget": { component: null, metadata: { displayName: "Acme" } } })
      property int revision: 3
    }
    property var pluginRegistry: QtObject {
      property var installedPlugins: ({})
      property var enabledMap: ({})
      function isEnabled(id) { return !!enabledMap[String(id || "")] }
      function resolveEnabledId(id) { return String(id || "") }
      function entryPointUrl(m, kind) { return m && m.entryPoints && m.entryPoints[kind] ? String(m.entryPoints[kind]) : "" }
      function findEntryLocation(cfg, id) {
        return String(id || "") === "acme.widget" ? ({ kind: "bar" }) : ({ kind: "none" })
      }
    }
    function serviceFor(id) { return id === "omarchy.media" ? ({ activePlayer: null, sourcePlayers: [] }) : null }
    function isAuthenticationService(m, id) { return id === "omarchy.lock" }
    function summon(id, payload) { return true }
    function hide(id) { return true }
    function toggle(id, payload) { return true }
    function isPluginOpen(id) { return false }
    function updateEntryInline(id, settings) { return true }
    function mutateShellConfig(mutator) {
      var copy = JSON.parse(JSON.stringify(shellConfig))
      mutator(copy)
      shellConfig = copy
    }
  }

  PluginFacadeManager {
    id: facadeManager
    host: mockHost
  }

  Component.onCompleted: {
    var caller = "example.safe"
    authStoreOwner.retain("omarchy.lock", root.ownService)
    authStoreOwner.updateManifest("omarchy.lock", { version: "kept" })
    var api = apiComponent.createObject(null, {
      pluginId: caller,
      idleConfig: { screensaver: 60, lock: 120 },
      _serviceLookup: function(requestedId) {
        return requestedId === caller ? root.ownService : null
      },
      _summon: function(requestedId) {
        if (requestedId !== caller) return false
        root.calls = root.calls.concat(["summon"])
        return true
      },
      _hide: function(requestedId) {
        if (requestedId !== caller) return false
        root.calls = root.calls.concat(["hide"])
        return true
      },
      _toggle: function(requestedId) {
        if (requestedId !== caller) return false
        root.calls = root.calls.concat(["toggle"])
        return true
      },
      _isOpen: function(requestedId) { return requestedId === caller },
      _updateSettings: function(requestedId) {
        if (requestedId !== caller) return false
        root.calls = root.calls.concat(["settings"])
        return true
      }
    })

    var own = api.serviceFor(caller)
    // Verify ShellConfigStore unreadable-config preservation and inline updates.
    brokenConfigStore.loadDefaults(JSON.stringify({
      version: 1,
      bar: { position: "bottom", background: "none", layout: { center: [{ id: "omarchy.clock", format: "HH:mm" }] } },
      plugins: []
    }))
    var unreadableDetected = brokenConfigStore.userConfigUnreadable === true
    var fellBackToDefaults = brokenConfigStore.barConfig.position === "bottom"
    brokenConfigStore.mutateShellConfig(function(cfg) { cfg.bar.position = "left" })
    // Drain any queued write to the unreadable config so a regression that drops
    // the guard finishes writing before assertions or the Bash disk check run.
    brokenConfigStore.userConfigFile.waitForJob()
    var unreadableMutatedInMemory = brokenConfigStore.barConfig.position === "left"

    validConfigStore.applyShellConfig()
    var validReadable = validConfigStore.userConfigUnreadable === false
    var noopInlineFalse = validConfigStore.updateEntryInline("omarchy.clock", { format: "HH:mm" }) === false
    var changedInlineTrue = validConfigStore.updateEntryInline("omarchy.clock", { format: "dddd HH:mm" }) === true

    // Verify PluginFacadeManager creation, caching, capability-drift revocation, and pruning.
    var firstPartyManifest = { id: "omarchy.bar", __isFirstParty: true, kinds: ["bar"] }
    var thirdPartyManifest = {
      id: "acme.demo",
      __isFirstParty: false,
      __sourceDir: "/tmp/acme.demo",
      __hostCapabilities: ["authentication"],
      kinds: ["bar", "menu"],
      entryPoints: { bar: "Bar.qml" }
    }
    mockHost.pluginRegistry.installedPlugins = { "acme.demo": thirdPartyManifest }
    mockHost.pluginRegistry.enabledMap = { "acme.demo": true }

    var fpShellIsHost = facadeManager.pluginShellFor(firstPartyManifest) === mockHost
    var tpShell1 = facadeManager.pluginShellFor(thirdPartyManifest)
    var tpShell2 = facadeManager.pluginShellFor(thirdPartyManifest)
    var tpShellCached = !!tpShell1 && tpShell1 === tpShell2 && !!tpShell1.appLibrary
    var tpRegApi = facadeManager.pluginRegistryFor(thirdPartyManifest)
    var tpWidgetRegApi = facadeManager.pluginBarWidgetRegistryFor(thirdPartyManifest)
    var tpManifestStripped = !!tpRegApi && tpRegApi.manifest.__sourceDir === "/tmp/acme.demo"
      && !("__isFirstParty" in tpRegApi.manifest) && !("__hostCapabilities" in tpRegApi.manifest)
    var tpBarProxyPresent = Object.keys(facadeManager._pluginFirstPartyServiceApis).length > 0

    // Drop bar + menu capabilities from manifest -> prunePluginApis must revoke cached shell facade.
    var narrowedManifest = {
      id: "acme.demo",
      __isFirstParty: false,
      __sourceDir: "/tmp/acme.demo",
      kinds: ["panel"],
      entryPoints: { panel: "Panel.qml" }
    }
    mockHost.pluginRegistry.installedPlugins = { "acme.demo": narrowedManifest }
    facadeManager.prunePluginApis()
    var revokedOnDrift = !facadeManager._pluginShellApis["acme.demo"]
      && !facadeManager._pluginShellApiDescriptors["acme.demo"]
      && !facadeManager._pluginAppLibraryApis["acme.demo"]
      && Object.keys(facadeManager._pluginFirstPartyServiceApis).length === 0

    var tpShellAfterDrift = facadeManager.pluginShellFor(narrowedManifest)
    var reissuedWithoutMenu = !!tpShellAfterDrift && tpShellAfterDrift !== tpShell1 && tpShellAfterDrift.appLibrary === null

    // Disable plugin -> prunePluginApis must clear all remaining facade caches.
    mockHost.pluginRegistry.enabledMap = {}
    facadeManager.prunePluginApis()
    var prunedOnDisable = Object.keys(facadeManager._pluginShellApis).length === 0
      && Object.keys(facadeManager._pluginRegistryApis).length === 0
      && Object.keys(facadeManager._pluginBarWidgetRegistryApis).length === 0
      && Object.keys(facadeManager._pluginBarStateApis).length === 0

    var result = {
      detached: api.parent === undefined || api.parent === null,
      ownService: own && own.marker === "own",
      foreignService: api.serviceFor("omarchy.lock") === null,
      firstPartyService: api.firstPartyServiceFor("omarchy.polkit") === null,
      ownSummon: api.summon(caller, "{}") === true,
      foreignSummon: api.summon("omarchy.lock", "{}") === false,
      ownHide: api.hide(caller) === true,
      foreignHide: api.hide("omarchy.lock") === false,
      ownToggle: api.toggle(caller, "{}") === true,
      foreignToggle: api.toggle("omarchy.lock", "{}") === false,
      ownOpen: api.isPluginOpen(caller) === true,
      foreignOpen: api.isPluginOpen("omarchy.lock") === false,
      ownSettings: api.updateEntryInline(caller, {}) === true,
      foreignSettings: api.updateEntryInline("omarchy.lock", {}) === false,
      detachedIdleConfig: api.idleConfig.screensaver === 60 && api.idleConfig.lock === 120,
      authStoreOwnerRetains: authStoreOwner.has("omarchy.lock") === true,
      authStoreOwnerRemembersTrust: authStoreOwner.isTrusted("omarchy.lock") === true,
      authStoreOwnerUpdatesManifest: root.ownService.manifest
        && root.ownService.manifest.version === "kept",
      authStoreImportIsolated: authStoreReader.has("omarchy.lock") === false,
      noGenericPluginShellFactory: typeof api.pluginShellForId !== "function",
      unreadableDetected: unreadableDetected,
      fellBackToDefaults: fellBackToDefaults,
      unreadableMutatedInMemory: unreadableMutatedInMemory,
      validReadable: validReadable,
      noopInlineFalse: noopInlineFalse,
      changedInlineTrue: changedInlineTrue,
      fpShellIsHost: fpShellIsHost,
      tpShellCached: tpShellCached,
      tpManifestStripped: tpManifestStripped,
      tpBarProxyPresent: tpBarProxyPresent,
      revokedOnDrift: revokedOnDrift,
      reissuedWithoutMenu: reissuedWithoutMenu,
      prunedOnDisable: prunedOnDisable,
      calls: root.calls
    }
    if (changedInlineTrue) {
      root.pendingResult = result
    } else {
      root.finalizeResult(result)
    }
  }
}
