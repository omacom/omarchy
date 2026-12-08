import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import "Model.js" as Model

Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  readonly property string homeDir: Quickshell.env("HOME") || ""
  readonly property string configDir: Quickshell.env("XDG_CONFIG_HOME") || (homeDir + "/.config")
  readonly property string circleConfigPath: configDir + "/omarchy/circle.json"

  property string selfName: ""
  property bool syncEnabled: false
  property bool syncRunning: false
  property string syncState: "off"
  property int syncNeedItems: 0
  property int syncLocalFiles: 0
  property string syncFolder: homeDir + "/Circle"
  property bool syncError: false

  property var peers: []
  property var candidates: []
  property var plugins: []
  property bool loaded: false

  // Add machine inline state machine: "idle" | "picker" | "adding"
  property string addPhase: "idle"
  property string addTarget: ""
  property string addTargetSource: "" // "tailscale" | "ssh"
  property string addError: ""
  property string justAddedSlug: ""

  property string actionStatus: ""
  property string lastError: ""

  readonly property bool busy: statusProc.running || syncStatusProc.running || actionProc.running || addProc.running
  readonly property bool syncing: syncEnabled && syncRunning && (syncState === "syncing" || syncState === "scanning")
  readonly property int onlinePeerCount: {
    var n = 0
    for (var i = 0; i < peers.length; i++) if (peers[i].online) n++
    return n
  }
  readonly property string statusText: {
    if (!loaded) return "Checking…" // i18n: ignore
    return selfName + ": " + peers.length + " peers, sync " + (syncEnabled ? syncState : "off") // i18n: ignore
  }

  property var _lastStatusJson: null
  property var _lastSyncJson: null
  property var _lastDiscoveredJson: null
  property string _statusBuf: ""
  property string _syncStatusBuf: ""
  property string _discoverBuf: ""
  property string _pluginsBuf: ""
  property string _addOut: ""
  property string _addErr: ""
  property string _actionErr: ""
  property string _actionKind: ""
  property bool _cancelPending: false
  property bool _inPreviewMode: false

  // Watch ~/.config/omarchy/circle.json reactively — zero polling while closed.
  WatchedFile {
    id: configWatch
    path: root._inPreviewMode ? "" : root.circleConfigPath
  }

  Connections {
    target: configWatch
    function onTextChanged() {
      if (root._inPreviewMode) return
      root.applyLocalConfigSnapshot(configWatch.text)
    }
  }

  function applyLocalConfigSnapshot(rawText) {
    var data = Model.parseJsonSafe(rawText)
    if (!data) {
      if (!root.loaded) {
        root.peers = []
        root.syncEnabled = false
        root.loaded = true
      }
      return
    }
    if (data.self && data.self.name) root.selfName = String(data.self.name)
    root.syncEnabled = Boolean(data.sync && data.sync.enabled === true)
    root._lastStatusJson = data
    root.rebuildModels()
    root.loaded = true
  }

  function rebuildModels() {
    root.peers = Model.buildPeers(root._lastStatusJson, root._lastSyncJson)
    root.candidates = Model.filterDiscoveredCandidates(root._lastDiscoveredJson, root.peers)
  }

  function binPath(name) {
    return root.omarchyPath + "/bin/" + name
  }

  function refresh(withCandidates) {
    if (root._inPreviewMode) return
    if (!statusProc.running) {
      root._statusBuf = ""
      statusProc.command = [binPath("omarchy-circle-status"), "--json"]
      statusProc.running = true
    }
    if (!syncStatusProc.running) {
      root._syncStatusBuf = ""
      syncStatusProc.command = [binPath("omarchy-circle-sync"), "status", "--json"]
      syncStatusProc.running = true
    }
    if (withCandidates && !discoverProc.running) {
      root._discoverBuf = ""
      discoverProc.command = [binPath("omarchy-circle-discover")]
      discoverProc.running = true
    }
    if (!pluginsProc.running) {
      root._pluginsBuf = ""
      pluginsProc.command = [binPath("omarchy-circle-plugins"), "--json"]
      pluginsProc.running = true
    }
  }

  function actionsForPeer(peer) {
    return Model.actionsForPeer(root.plugins, peer)
  }

  function runPluginAction(plugin, peer) {
    if (!plugin || !peer) return false
    var argv = Model.expandPluginCommand(plugin.command, peer, root.omarchyPath)
    if (argv.length === 0) return false
    Quickshell.execDetached(argv)
    return true
  }

  function openAddPicker() {
    root.addError = ""
    root.addTarget = ""
    root.addTargetSource = ""
    root.addPhase = "picker"
    root.refresh(true)
  }

  function closeAddPicker() {
    if (addProc.running) {
      root._cancelPending = true
      addProc.running = false
    }
    root.addError = ""
    root.addTarget = ""
    root.addTargetSource = ""
    root.addPhase = "idle"
  }

  function cancelAdd() {
    if (addProc.running) {
      root._cancelPending = true
      addProc.running = false
    }
    root.addError = ""
    root.addPhase = "picker"
  }

  function beginAddHost(target, source) {
    var clean = String(target || "").trim()
    if (clean === "" || addProc.running) return
    root.addTarget = clean
    root.addTargetSource = source || "ssh"
    root.addError = ""
    root.addPhase = "adding"
    root._cancelPending = false
    root._addOut = ""
    root._addErr = ""
    addProc.command = [binPath("omarchy-circle-add"), clean]
    addProc.running = true
  }

  function toggleSync() {
    if (actionProc.running) return
    var turningOn = !root.syncEnabled
    root.lastError = ""
    root.syncError = false
    root.syncEnabled = turningOn
    root.actionStatus = turningOn ? I18n.t("circle.turningSyncOn") : I18n.t("circle.turningSyncOff")
    root._actionKind = "sync"
    root._actionErr = ""
    actionProc.command = [binPath("omarchy-circle-sync"), turningOn ? "on" : "off"]
    actionProc.running = true
  }

  function openFolder() {
    Quickshell.execDetached([binPath("omarchy-circle-sync"), "open"])
  }

  function togglePeerSync(peer) {
    if (!peer || actionProc.running) return
    root.lastError = ""
    root._actionKind = "trust"
    root._actionErr = ""
    var flag = peer.hasSync ? "-sync" : "+sync"
    actionProc.command = [binPath("omarchy-circle-trust"), peer.name, flag]
    actionProc.running = true
  }

  function removePeer(peer) {
    if (!peer || actionProc.running) return
    root.lastError = ""
    root._actionKind = "remove"
    root._actionErr = ""
    actionProc.command = [binPath("omarchy-circle-remove"), peer.name]
    actionProc.running = true
  }

  function copyText(value, label) {
    var v = String(value || "").trim()
    if (v === "") return
    Quickshell.execDetached(["wl-copy", v])
    root.actionStatus = I18n.t("circle.copied").arg(label || v)
    clearStatusTimer.restart()
  }

  function copyPeer(peer, copyName) {
    if (!peer) return
    if (copyName || !peer.address) copyText(peer.name, peer.name)
    else copyText(peer.address, peer.address)
  }

  Timer {
    id: clearStatusTimer
    interval: 2200
    repeat: false
    onTriggered: root.actionStatus = ""
  }

  Timer {
    id: clearFlashTimer
    interval: 700
    repeat: false
    onTriggered: root.justAddedSlug = ""
  }

  Process {
    id: statusProc
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => { root._statusBuf += data }
    }
    onExited: function(code) {
      if (code === 0) {
        var parsed = Model.parseJsonSafe(root._statusBuf)
        if (parsed) {
          root._lastStatusJson = parsed
          if (parsed.self && parsed.self.name) root.selfName = String(parsed.self.name)
          if (parsed.sync) root.syncEnabled = Boolean(parsed.sync.enabled === true)
          root.rebuildModels()
          root.loaded = true
        }
      }
    }
  }

  Process {
    id: syncStatusProc
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => { root._syncStatusBuf += data }
    }
    onExited: function(code) {
      if (code === 0) {
        var parsed = Model.parseJsonSafe(root._syncStatusBuf)
        if (parsed) {
          root._lastSyncJson = parsed
          root.syncEnabled = Boolean(parsed.enabled === true)
          root.syncRunning = Boolean(parsed.running === true)
          root.syncState = String(parsed.state || (root.syncEnabled ? "stopped" : "off"))
          root.syncNeedItems = Number(parsed.need_items || 0)
          root.syncLocalFiles = Number(parsed.local_files || 0)
          if (parsed.folder) root.syncFolder = String(parsed.folder)
          root.syncError = root.syncEnabled && !root.syncRunning && root.syncState === "stopped"
          root.rebuildModels()
        }
      }
    }
  }

  Process {
    id: discoverProc
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => { root._discoverBuf += data }
    }
    onExited: function(code) {
      if (code === 0) {
        var parsed = Model.parseJsonSafe(root._discoverBuf)
        if (parsed instanceof Array) {
          root._lastDiscoveredJson = parsed
          root.rebuildModels()
        }
      }
    }
  }

  Process {
    id: pluginsProc
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => { root._pluginsBuf += data }
    }
    onExited: function(code) {
      if (code === 0) {
        var parsed = Model.parseJsonSafe(root._pluginsBuf)
        if (parsed instanceof Array) {
          root.plugins = parsed
        }
      }
    }
  }

  Process {
    id: addProc
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => { root._addOut += data }
    }
    stderr: SplitParser {
      splitMarker: ""
      onRead: data => { root._addErr += data }
    }
    onExited: function(code) {
      if (root._cancelPending) {
        root._cancelPending = false
        return
      }
      if (code !== 0) {
        root.addError = Model.conciseError(root._addErr, I18n.t("circle.addFailed").arg(root.addTarget))
        root.addPhase = "picker"
        return
      }
      var m = root._addOut.match(/^Added\s+(\S+)\s+to Circle/)
      var slug = m ? m[1] : root.addTarget
      root.addTarget = ""
      root.addError = ""
      root.addPhase = "idle"
      root.justAddedSlug = slug
      clearFlashTimer.restart()
      root.refresh(true)
    }
  }

  Process {
    id: actionProc
    stderr: SplitParser {
      splitMarker: ""
      onRead: data => { root._actionErr += data }
    }
    onExited: function(code) {
      root.actionStatus = ""
      if (code !== 0) {
        root.lastError = Model.conciseError(root._actionErr, I18n.t("circle.actionFailed"))
      }
      root.refresh(root.addPhase !== "idle")
    }
  }

  Component.onCompleted: {
    if (!root._inPreviewMode && configWatch.text !== "") {
      applyLocalConfigSnapshot(configWatch.text)
    }
  }
}
