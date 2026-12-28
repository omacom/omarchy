import QtQuick
import Quickshell
import Quickshell.Io
import "services"
import "services/PluginSnapshotCache.js" as PluginSnapshotCache

ShellRoot {
  id: root

  BarWidgetRegistry { id: widgetRegistry }

  PluginRegistry {
    id: pluginRegistry
    deferWatcher: true
  }

  FileView {
    id: resultFile
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  property int widgetChangedCount: 0
  property int pluginsChangedCount: 0
  property int coalescedSyncCount: 0
  property bool syncQueued: false

  function scheduleSync() {
    if (syncQueued) return
    syncQueued = true
    Qt.callLater(root.runCoalescedSync)
  }

  function runCoalescedSync() {
    syncQueued = false
    coalescedSyncCount++
  }

  Connections {
    target: widgetRegistry
    function onChanged() {
      root.widgetChangedCount++
      root.scheduleSync()
    }
  }

  Connections {
    target: pluginRegistry
    function onPluginsChanged() {
      root.pluginsChangedCount++
    }
  }

  Component {
    id: dummyWidget
    Item { }
  }

  Component.onCompleted: {
    // 1. BarWidgetRegistry skips no-op registerBatch and batches unregisterBatch
    var initialBatch = ({})
    for (var i = 0; i < 12; i++) {
      initialBatch["omarchy.w" + i] = {
        component: dummyWidget,
        metadata: { displayName: "W" + i, defaults: { n: i } }
      }
    }
    widgetRegistry.registerBatch(initialBatch)
    var revAfterInit = widgetRegistry.revision
    var changedAfterInit = root.widgetChangedCount

    // Identical re-registration must be a no-op (zero revision bump, zero signal)
    var noopBatch = ({})
    for (var j = 0; j < 12; j++) {
      noopBatch["omarchy.w" + j] = {
        component: dummyWidget,
        metadata: { displayName: "W" + j, defaults: { n: j } }
      }
    }
    widgetRegistry.registerBatch(noopBatch)
    var revAfterNoop = widgetRegistry.revision
    var changedAfterNoop = root.widgetChangedCount

    // unregisterBatch removes 6 widgets in a single revision bump and signal
    widgetRegistry.unregisterBatch(["omarchy.w0", "omarchy.w1", "omarchy.w2", "omarchy.w3", "omarchy.w4", "omarchy.w5"])
    var revAfterUnregisterBatch = widgetRegistry.revision
    var changedAfterUnregisterBatch = root.widgetChangedCount
    var remainingCount = widgetRegistry.availableIds().length

    // 2. PluginRegistry avoids duplicate pluginsChanged when shellConfigMutator
    //    already bumped registryRevision (as shell.qml's onShellConfigChanged does)
    var hostConfig = {
      version: 1,
      bar: {
        layout: {
          left: [{ id: "omarchy.clock", format: "HH:mm" }, { id: "omarchy.audio" }],
          centerBegin: [],
          center: [],
          centerEnd: [],
          right: []
        }
      },
      plugins: []
    }
    pluginRegistry.shellConfigProvider = function() { return hostConfig }
    pluginRegistry.shellConfigMutator = function(mutator) {
      mutator(hostConfig)
      // Simulate shell.qml onShellConfigChanged
      pluginRegistry.registryRevision++
      pluginRegistry.pluginsChanged()
    }
    root.pluginsChangedCount = 0
    var setErr = pluginRegistry.setBarWidget("omarchy.clock", "format", "HH:mm:ss", {})
    var moveErr = pluginRegistry.moveBarWidget("omarchy.audio", { section: "right" })
    var singleFirePerMutation = (setErr === "" && moveErr === "" && root.pluginsChangedCount === 2)

    // And still fires pluginsChanged when shellConfigMutator does NOT bump revision
    pluginRegistry.shellConfigMutator = function(mutator) { mutator(hostConfig) }
    root.pluginsChangedCount = 0
    var setErr2 = pluginRegistry.setBarWidget("omarchy.clock", "format", "HH:mm", {})
    var standaloneStillFires = (setErr2 === "" && root.pluginsChangedCount === 1)

    // 3. PluginSnapshotCache inside QML V4 engine isolates mutations
    PluginSnapshotCache.reset()
    var snap1 = PluginSnapshotCache.barWidgetSnapshot(widgetRegistry.revision, widgetRegistry.widgets)
    snap1["omarchy.w6"].metadata.displayName = "MUTATED"
    var snap2 = PluginSnapshotCache.barWidgetSnapshot(widgetRegistry.revision, widgetRegistry.widgets)
    var qmlSnapshotIsolated = snap2["omarchy.w6"].metadata.displayName === "W6"

    // Defer result write by one tick so Qt.callLater coalesced sync finishes
    Qt.callLater(function() {
      var result = {
        initChangedOnce: revAfterInit === 1 && changedAfterInit === 1,
        noopSkipped: revAfterNoop === 1 && changedAfterNoop === 1,
        unregisterBatched: revAfterUnregisterBatch === 2 && changedAfterUnregisterBatch === 2 && remainingCount === 6,
        singleFirePerMutation: singleFirePerMutation,
        standaloneStillFires: standaloneStillFires,
        qmlSnapshotIsolated: qmlSnapshotIsolated,
        coalescedSyncOnce: root.coalescedSyncCount === 1
      }
      result.ok = Object.keys(result).every(function(k) { return k === "ok" || result[k] === true })
      resultFile.setText(JSON.stringify(result))
    })
  }
}
