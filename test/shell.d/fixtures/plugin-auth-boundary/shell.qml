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
  property QtObject batteryTarget: QtObject {
    property var usage: ({ "100": { screen: 600, plugged: 0, start: 80, end: 76 } })
    property string activePowerProfile: "balanced"
    property int chargeLimitSignals: 1
    property int refreshPowerProfileCalls: 0

    function refreshPowerProfile() {
      refreshPowerProfileCalls++
    }

    function recordUsage(save) {
      return save
    }

    function setScreenOn(on) {
      return on
    }
  }

  AuthStoreOwner { id: authStoreOwner }
  AuthStoreReader { id: authStoreReader }

  Component {
    id: apiComponent
    PluginShellApi { }
  }

  Component {
    id: firstPartyServiceComponent
    PluginFirstPartyServiceApi { }
  }

  function createBatteryProxy(ownerId, serviceId) {
    var proxy = firstPartyServiceComponent.createObject(null, {
      ownerPluginId: ownerId,
      serviceId: serviceId || "omarchy.battery",
      _refreshPowerProfile: function() {
        root.batteryTarget.refreshPowerProfile()
      }
    })
    proxy.usage = Qt.binding(function() {
      return root.batteryTarget && root.batteryTarget.usage ? root.batteryTarget.usage : ({})
    })
    proxy.activePowerProfile = Qt.binding(function() {
      return root.batteryTarget ? String(root.batteryTarget.activePowerProfile || "") : ""
    })
    proxy.chargeLimitSignals = Qt.binding(function() {
      return root.batteryTarget ? Number(root.batteryTarget.chargeLimitSignals || 0) : 0
    })
    return proxy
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

    var barBatteryProxy = root.createBatteryProxy("example.bar")
    var barApi = apiComponent.createObject(null, {
      pluginId: "example.bar",
      _firstPartyServiceLookup: function(requestedId) {
        return String(requestedId || "") === "omarchy.battery" ? barBatteryProxy : null
      }
    })

    var hostedBatteryProxy = root.createBatteryProxy("omarchy.power")
    var hostedPowerApi = apiComponent.createObject(null, {
      pluginId: "omarchy.power",
      _firstPartyServiceLookup: function(requestedId) {
        return String(requestedId || "") === "omarchy.battery" ? hostedBatteryProxy : null
      }
    })

    var entryBatteryProxy = root.createBatteryProxy("omarchy.power")
    var powerBarEntryApi = apiComponent.createObject(null, {
      pluginId: "omarchy.power",
      _firstPartyServiceLookup: function(requestedId) {
        return String(requestedId || "") === "omarchy.battery" ? entryBatteryProxy : null
      }
    })

    var otherBarEntryApi = apiComponent.createObject(null, {
      pluginId: "omarchy.clock",
      _firstPartyServiceLookup: function() { return null }
    })

    var nonBatteryProxy = root.createBatteryProxy("example.bar", "omarchy.idle")

    var barBattery = barApi.firstPartyServiceFor("omarchy.battery")
    var hostedBattery = hostedPowerApi.firstPartyServiceFor("omarchy.battery")
    var entryBattery = powerBarEntryApi.firstPartyServiceFor("omarchy.battery")

    var profileSignalCount = 0
    var chargeLimitSignalCount = 0
    entryBattery.activePowerProfileChanged.connect(function() { profileSignalCount++ })
    entryBattery.chargeLimitSignalsChanged.connect(function() { chargeLimitSignalCount++ })

    var initialBatteryOk = !!barBattery && !!hostedBattery && !!entryBattery
      && barBattery.usage["100"].screen === 600
      && hostedBattery.usage["100"].screen === 600
      && entryBattery.usage["100"].screen === 600
      && barBattery.activePowerProfile === "balanced"
      && hostedBattery.activePowerProfile === "balanced"
      && entryBattery.activePowerProfile === "balanced"
      && barBattery.chargeLimitSignals === 1
      && hostedBattery.chargeLimitSignals === 1
      && entryBattery.chargeLimitSignals === 1

    barBattery.refreshPowerProfile()
    hostedBattery.refreshPowerProfile()
    entryBattery.refreshPowerProfile()
    nonBatteryProxy.refreshPowerProfile()

    root.batteryTarget.usage = { "101": { screen: 1800, plugged: 300, start: 76, end: 70 } }
    root.batteryTarget.activePowerProfile = "performance"
    root.batteryTarget.chargeLimitSignals = 2

    var reactiveBatteryOk = barBattery.usage["101"].screen === 1800
      && hostedBattery.usage["101"].screen === 1800
      && entryBattery.usage["101"].screen === 1800
      && barBattery.activePowerProfile === "performance"
      && hostedBattery.activePowerProfile === "performance"
      && entryBattery.activePowerProfile === "performance"
      && barBattery.chargeLimitSignals === 2
      && hostedBattery.chargeLimitSignals === 2
      && entryBattery.chargeLimitSignals === 2
      && profileSignalCount === 1
      && chargeLimitSignalCount === 1

    var narrowBatteryProxy = typeof barBattery.recordUsage === "undefined"
      && typeof barBattery.setScreenOn === "undefined"
      && typeof hostedBattery.recordUsage === "undefined"
      && typeof hostedBattery.setScreenOn === "undefined"
      && typeof entryBattery.recordUsage === "undefined"
      && typeof entryBattery.setScreenOn === "undefined"

    var own = api.serviceFor(caller)
    var result = {
      detached: api.parent === undefined || api.parent === null,
      ownService: own && own.marker === "own",
      foreignService: api.serviceFor("omarchy.lock") === null,
      firstPartyService: api.firstPartyServiceFor("omarchy.polkit") === null,
      thirdPartyNoBatteryService: api.firstPartyServiceFor("omarchy.battery") === null,
      nonPowerBarEntryNoBatteryService: otherBarEntryApi.firstPartyServiceFor("omarchy.battery") === null,
      hostedPowerNoOtherService: hostedPowerApi.firstPartyServiceFor("omarchy.idle") === null,
      powerBarEntryNoOtherService: powerBarEntryApi.firstPartyServiceFor("omarchy.idle") === null,
      batteryProxyInitial: initialBatteryOk,
      batteryProxyReactive: reactiveBatteryOk,
      batteryProxyRefresh: root.batteryTarget.refreshPowerProfileCalls === 3,
      batteryProxyNarrowSurface: narrowBatteryProxy,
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
      calls: root.calls
    }
    result.ok = Object.keys(result).every(function(key) {
      return key === "ok" || key === "calls" || result[key] === true
    }) && JSON.stringify(result.calls) === JSON.stringify(["summon", "hide", "toggle", "settings"])
    resultFile.setText(JSON.stringify(result))
  }
}
