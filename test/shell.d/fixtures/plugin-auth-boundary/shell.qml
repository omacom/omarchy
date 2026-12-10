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

  Component {
    id: appLibraryApiComponent
    PluginAppLibraryApi { }
  }

  FileView {
    id: resultFile
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  Component.onCompleted: {
    var caller = "example.safe"
    authStoreOwner.retain("omarchy.lock", root.ownService)
    authStoreOwner.updateManifest("omarchy.lock", { version: "kept" })
    var appLibApi = appLibraryApiComponent.createObject(null, {
      ownerPluginId: caller,
      _refreshVersions: function() { root.calls = root.calls.concat(["refreshVersions"]) },
      _version: function(entry) { return entry && entry.id === "foot" ? "1.20" : "" },
      _dockClickMode: function(id) { return id === "foot" ? "new" : "" }
    })
    var api = apiComponent.createObject(null, {
      pluginId: caller,
      appLibrary: appLibApi,
      idleConfig: { screensaver: 60, lock: 120 },
      dockConfig: { position: "left", pinned: ["foot"] },
      defaultDockConfig: { position: "bottom", pinned: ["folio"] },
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
      detachedDockConfig: api.dockConfig.position === "left" && api.dockConfig.pinned[0] === "foot"
        && api.defaultDockConfig.position === "bottom",
      appLibraryDockMethods: (api.appLibrary.refreshVersions(), api.appLibrary.version({ id: "foot" }) === "1.20"
        && api.appLibrary.dockClickMode("foot") === "new"),
      authStoreOwnerRetains: authStoreOwner.has("omarchy.lock") === true,
      authStoreOwnerRemembersTrust: authStoreOwner.isTrusted("omarchy.lock") === true,
      authStoreOwnerUpdatesManifest: root.ownService.manifest
        && root.ownService.manifest.version === "kept",
      authStoreImportIsolated: authStoreReader.has("omarchy.lock") === false,
      noGenericPluginShellFactory: typeof api.pluginShellForId !== "function",
      calls: root.calls
    }
    result.ok = Object.keys(result).every(function(key) {
      return key === "ok" || key === "calls" || result[key] === true
    }) && JSON.stringify(result.calls) === JSON.stringify(["summon", "hide", "toggle", "settings", "refreshVersions"])
    resultFile.setText(JSON.stringify(result))
  }
}
