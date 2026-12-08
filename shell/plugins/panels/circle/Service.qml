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
  property bool loaded: false

  // Add machine inline state machine: "idle" | "picker" | "probing" | "confirm" | "adding"
  property string addPhase: "idle"
  property string addTarget: ""
  property string addTargetSource: "" // "tailscale" | "ssh"
  property var addPendingHost: null
  property string addError: ""
  property string justAddedSlug: ""

  property string actionStatus: ""
  property string lastError: ""

  readonly property bool busy: statusProc.running || syncStatusProc.running || actionProc.running || checkKeyProc.running || addProc.running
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
  property var _lastTailscaleJson: null
  property string _statusBuf: ""
  property string _syncStatusBuf: ""
  property string _tsBuf: ""
  property string _checkKeyOut: ""
  property string _checkKeyErr: ""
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
    root.candidates = Model.buildTailscaleCandidates(root._lastTailscaleJson, root.peers)
  }

  function binPath(name) {
    return root.omarchyPath + "/bin/" + name
  }

  function refresh(withTailscaleCandidates) {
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
    if (withTailscaleCandidates && !tsProc.running) {
      root._tsBuf = ""
      tsProc.command = ["tailscale", "status", "--json"]
      tsProc.running = true
    }
  }

  function openAddPicker() {
    root.addError = ""
    root.addPendingHost = null
    root.addTarget = ""
    root.addTargetSource = ""
    root.addPhase = "picker"
    root.refresh(true)
  }

  function closeAddPicker() {
    if (checkKeyProc.running) {
      root._cancelPending = true
      checkKeyProc.running = false
    }
    if (addProc.running) {
      root._cancelPending = true
      addProc.running = false
    }
    root.addError = ""
    root.addPendingHost = null
    root.addTarget = ""
    root.addTargetSource = ""
    root.addPhase = "idle"
  }

  function cancelProbe() {
    if (checkKeyProc.running) {
      root._cancelPending = true
      checkKeyProc.running = false
    }
    if (addProc.running) {
      root._cancelPending = true
      addProc.running = false
    }
    root.addPendingHost = null
    root.addError = ""
    root.addPhase = "picker"
  }

  function beginAddHost(target, source) {
    var clean = String(target || "").trim()
    if (clean === "") return
    if (checkKeyProc.running || addProc.running) return
    root.addTarget = clean
    root.addTargetSource = source || "ssh"
    root.addError = ""
    root.addPendingHost = null
    root.addPhase = "probing"
    root._cancelPending = false
    root._checkKeyOut = ""
    root._checkKeyErr = ""
    checkKeyProc.command = [binPath("omarchy-circle-add"), "--check-host-key", clean]
    checkKeyProc.running = true
  }

  function confirmAddPendingHost() {
    if (!root.addPendingHost || root.addPendingHost.changed) return
    if (addProc.running) return
    root.addError = ""
    root.addPhase = "adding"
    root._cancelPending = false
    root._addOut = ""
    root._addErr = ""
    var args = [binPath("omarchy-circle-add"), root.addTarget, "--yes"]
    if (root.addPendingHost.fingerprint) {
      args.push("--expect-fp", String(root.addPendingHost.fingerprint))
    }
    addProc.command = args
    addProc.running = true
  }

  function runTrustedAdd(target, expectedFp) {
    if (addProc.running) return
    root.addPhase = "adding"
    root._cancelPending = false
    root._addOut = ""
    root._addErr = ""
    var args = [binPath("omarchy-circle-add"), target]
    if (expectedFp) args.push("--expect-fp", String(expectedFp))
    addProc.command = args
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
    id: tsProc
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => { root._tsBuf += data }
    }
    onExited: function(code) {
      if (code === 0) {
        var parsed = Model.parseJsonSafe(root._tsBuf)
        if (parsed) {
          root._lastTailscaleJson = parsed
          root.rebuildModels()
        }
      }
    }
  }

  Process {
    id: checkKeyProc
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => { root._checkKeyOut += data }
    }
    stderr: SplitParser {
      splitMarker: ""
      onRead: data => { root._checkKeyErr += data }
    }
    onExited: function(code) {
      if (root._cancelPending) {
        root._cancelPending = false
        return
      }
      if (code !== 0) {
        root.addError = Model.conciseError(root._checkKeyErr, I18n.t("circle.couldNotReach").arg(root.addTarget))
        root.addPhase = "picker"
        return
      }
      var info = Model.parseJsonSafe(root._checkKeyOut)
      if (!info || !info.fingerprint) {
        root.addError = I18n.t("circle.couldNotReach").arg(root.addTarget)
        root.addPhase = "picker"
        return
      }
      root.addPendingHost = info
      if (info.changed === true) {
        root.addPhase = "confirm"
      } else if (info.trusted === true) {
        root.runTrustedAdd(root.addTarget, info.fingerprint)
      } else {
        root.addPhase = "confirm"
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
        root.addPendingHost = null
        root.addPhase = "picker"
        return
      }
      var slug = root.addPendingHost && root.addPendingHost.slug ? String(root.addPendingHost.slug) : root.addTarget
      root.addPendingHost = null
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
