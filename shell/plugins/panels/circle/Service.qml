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
  property var peers: []
  property var candidates: []
  property var plugins: []
  property var serviceStates: ({})
  property bool loaded: false

  // Add machine inline state machine: "idle" | "picker" | "adding"
  property string addPhase: "idle"
  property string addTarget: ""
  property string addTargetSource: ""
  property string addError: ""
  property string justAddedSlug: ""

  property string actionStatus: ""
  property string lastError: ""

  readonly property var servicePluginList: Model.servicePlugins(plugins)
  readonly property bool busy: statusProc.running || pluginsProc.running || serviceStatusProc.running || actionProc.running || addProc.running
  readonly property int onlinePeerCount: {
    var n = 0
    for (var i = 0; i < peers.length; i++) if (peers[i].online) n++
    return n
  }
  readonly property bool anyServiceActive: {
    var keys = Object.keys(serviceStates)
    for (var i = 0; i < keys.length; i++) {
      var st = serviceStates[keys[i]]
      if (st && (st.active === true || st.enabled === true)) return true
    }
    return false
  }
  readonly property bool anyServiceBusy: {
    var keys = Object.keys(serviceStates)
    for (var i = 0; i < keys.length; i++) {
      var st = serviceStates[keys[i]]
      if (st && st.busy === true) return true
    }
    return false
  }
  readonly property bool anyServiceError: {
    var keys = Object.keys(serviceStates)
    for (var i = 0; i < keys.length; i++) {
      var st = serviceStates[keys[i]]
      if (st && st.error === true) return true
    }
    return false
  }
  readonly property string statusText: {
    if (!loaded) return "Checking…" // i18n: ignore
    return selfName + ": " + peers.length + " peers" // i18n: ignore
  }

  property var _lastStatusJson: null
  property var _lastDiscoveredJson: null
  property bool _statusRefreshPending: false
  property string _statusBuf: ""
  property string _discoverBuf: ""
  property string _pluginsBuf: ""
  property string _serviceStatusBuf: ""
  property var _serviceStatusQueue: []
  property string _currentServiceId: ""
  property string _addOut: ""
  property string _addErr: ""
  property string _actionErr: ""
  property var _pendingServiceAction: null
  property string _removingName: ""
  property bool _cancelPending: false

  // Watch ~/.config/omarchy/circle.json reactively — zero polling while closed.
  WatchedFile {
    id: configWatch
    path: root.circleConfigPath
  }

  Connections {
    target: configWatch
    function onTextChanged() {
      root.applyLocalConfigSnapshot(configWatch.text)
    }
  }

  function applyLocalConfigSnapshot(rawText) {
    if (statusProc.running) root._statusRefreshPending = true
    var data = Model.parseJsonSafe(rawText)
    if (!data) {
      if (!root.loaded) {
        root.peers = []
        root.loaded = true
      }
      return
    }
    if (data.self && data.self.name) root.selfName = String(data.self.name)
    if (data.peers && !(data.peers instanceof Array) && root._lastStatusJson && root._lastStatusJson.peers) {
      var prevByName = {}
      var prevPeers = root._lastStatusJson.peers
      if (prevPeers instanceof Array) {
        for (var i = 0; i < prevPeers.length; i++) {
          if (prevPeers[i] && prevPeers[i].name) prevByName[prevPeers[i].name] = prevPeers[i]
        }
      } else if (typeof prevPeers === "object") {
        var prevKeys = Object.keys(prevPeers)
        for (var j = 0; j < prevKeys.length; j++) prevByName[prevKeys[j]] = prevPeers[prevKeys[j]]
      }
      var nextKeys = Object.keys(data.peers)
      for (var k = 0; k < nextKeys.length; k++) {
        var slug = nextKeys[k]
        var prev = prevByName[slug]
        if (prev && data.peers[slug]) {
          if (prev.state && !data.peers[slug].state) data.peers[slug].state = prev.state
        }
      }
    }
    root._lastStatusJson = data
    root.rebuildModels()
    root.loaded = true
  }

  function rebuildModels() {
    root.peers = Model.buildPeers(root._lastStatusJson, root.serviceStates)
    root.candidates = Model.filterDiscoveredCandidates(root._lastDiscoveredJson, root.peers)
  }

  function binPath(name) {
    return root.omarchyPath + "/bin/" + name
  }

  function serviceState(pluginId) {
    return root.serviceStates[pluginId] || ({ enabled: false, active: false, busy: false, error: false, summary: I18n.t("circle.off"), peers: [] })
  }

  function refreshStatus() {
    if (statusProc.running) {
      root._statusRefreshPending = true
      return
    }
    root._statusRefreshPending = false
    root._statusBuf = ""
    statusProc.command = [binPath("omarchy-circle-status"), "--json"]
    statusProc.running = true
  }

  function refresh(withCandidates) {
    refreshStatus()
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

  function pollServicePlugins() {
    var queue = []
    var list = Model.servicePlugins(root.plugins)
    for (var i = 0; i < list.length; i++) {
      if (list[i].service && list[i].service.statusCommand && list[i].service.statusCommand.length > 0) {
        queue.push(list[i])
      }
    }
    root._serviceStatusQueue = queue
    if (!serviceStatusProc.running) nextServiceStatus()
  }

  function nextServiceStatus() {
    if (root._serviceStatusQueue.length === 0) return
    var next = root._serviceStatusQueue[0]
    root._serviceStatusQueue = root._serviceStatusQueue.slice(1)
    root._currentServiceId = String(next.id || "")
    root._serviceStatusBuf = ""
    serviceStatusProc.command = Model.expandPluginCommand(next.service.statusCommand, null)
    serviceStatusProc.running = true
  }

  function actionsForPeer(peer) {
    return Model.actionsForPeer(root.plugins, peer)
  }

  function runPluginAction(plugin, peer) {
    if (!plugin || !peer) return false
    var argv = Model.expandPluginCommand(plugin.command, peer)
    if (argv.length === 0) return false
    Quickshell.execDetached(argv)
    return true
  }

  function togglePluginService(plugin) {
    if (!plugin || !plugin.service || actionProc.running) return
    var st = serviceState(plugin.id)
    var turningOn = !st.enabled
    var cmd = turningOn ? plugin.service.enableCommand : plugin.service.disableCommand
    var argv = Model.expandPluginCommand(cmd, null)
    if (argv.length === 0) return

    root.lastError = ""
    // Optimistic flip for instant switch feedback.
    var nextMap = {}
    for (var k in root.serviceStates) nextMap[k] = root.serviceStates[k]
    var pendingState = {
      enabled: turningOn,
      active: turningOn,
      busy: true,
      error: false,
      summary: turningOn ? I18n.t("circle.starting") : I18n.t("circle.off"),
      peers: st.peers || []
    }
    root._pendingServiceAction = { id: plugin.id, previous: nextMap[plugin.id], state: pendingState }
    nextMap[plugin.id] = pendingState
    root.serviceStates = nextMap
    root._actionErr = ""
    actionProc.command = argv
    actionProc.running = true
  }

  function openPluginService(plugin) {
    if (!plugin || !plugin.service || !plugin.service.openCommand || plugin.service.openCommand.length === 0) return
    var argv = Model.expandPluginCommand(plugin.service.openCommand, null)
    if (argv.length > 0) Quickshell.execDetached(argv)
  }

  function openAddPicker() {
    root.addError = ""
    root.addTarget = ""
    root.addTargetSource = ""
    root.addPhase = "picker"
    root.refresh(true)
  }

  function shellQuote(arg) {
    return "'" + String(arg).replace(/'/g, "'\\''") + "'"
  }

  function closeAddPicker() {
    if (sshdCheckProc.running) {
      root._cancelPending = true
      sshdCheckProc.running = false
    }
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
    if (sshdCheckProc.running) {
      root._cancelPending = true
      sshdCheckProc.running = false
    }
    if (addProc.running) {
      root._cancelPending = true
      addProc.running = false
    }
    root.addError = ""
    root.addPhase = "picker"
  }

  function beginAddHost(target, source) {
    var clean = String(target || "").trim()
    if (clean === "" || addProc.running || sshdCheckProc.running) return
    root.addTarget = clean
    root.addTargetSource = source || "ssh"
    root.addError = ""
    root.addPhase = "adding"
    root._cancelPending = false
    root._addOut = ""
    root._addErr = ""
    sshdCheckProc.command = ["systemctl", "is-active", "--quiet", "sshd.service"]
    sshdCheckProc.running = true
  }

  function removePeer(peer) {
    if (!peer || actionProc.running) return
    root.lastError = ""
    root._actionErr = ""
    root._removingName = peer.name
    // Another machine can take over the name before this runs.
    actionProc.command = [binPath("omarchy-circle-remove"), "--host-key", peer.hostKey]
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
      if (root._statusRefreshPending) {
        Qt.callLater(root.refreshStatus)
        return
      }
      if (code === 0) {
        var parsed = Model.parseJsonSafe(root._statusBuf)
        if (parsed) {
          root._lastStatusJson = parsed
          if (parsed.self && parsed.self.name) root.selfName = String(parsed.self.name)
          root.rebuildModels()
          root.loaded = true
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
          var activeServiceIds = {}
          var svcs = Model.servicePlugins(parsed)
          for (var i = 0; i < svcs.length; i++) activeServiceIds[svcs[i].id] = true
          var pruned = {}
          var changed = false
          for (var k in root.serviceStates) {
            if (activeServiceIds[k]) pruned[k] = root.serviceStates[k]
            else changed = true
          }
          if (changed) {
            root.serviceStates = pruned
            root.rebuildModels()
          }
          root.pollServicePlugins()
        }
      }
    }
  }

  Process {
    id: serviceStatusProc
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => { root._serviceStatusBuf += data }
    }
    onExited: function(code) {
      if (code === 0 && root.servicePluginList.some(plugin => plugin.id === root._currentServiceId)) {
        var parsed = Model.parseJsonSafe(root._serviceStatusBuf)
        if (parsed) {
          var nextMap = {}
          for (var k in root.serviceStates) nextMap[k] = root.serviceStates[k]
          nextMap[root._currentServiceId] = parsed
          root.serviceStates = nextMap
          root.rebuildModels()
        }
      }
      root._currentServiceId = ""
      root.nextServiceStatus()
    }
  }

  Process {
    id: sshdCheckProc
    onExited: function(code) {
      if (root._cancelPending) {
        root._cancelPending = false
        return
      }
      if (code === 0) {
        addProc.command = [binPath("omarchy-circle-add"), "--", root.addTarget]
        addProc.running = true
        return
      }
      var cmd = root.shellQuote(binPath("omarchy-circle-add")) + " -- " + root.shellQuote(root.addTarget)
      Quickshell.execDetached([binPath("omarchy-launch-floating-terminal-with-presentation"), cmd])
      root.addTarget = ""
      root.addError = ""
      root.addPhase = "idle"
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
      // The panel moves the cursor to it as the picker closes.
      root.justAddedSlug = slug
      root.addPhase = "idle"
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
      var pending = root._pendingServiceAction
      root._pendingServiceAction = null
      var removed = root._removingName
      root._removingName = ""
      if (pending && root.serviceStates[pending.id] === pending.state) {
        var nextMap = Object.assign({}, root.serviceStates)
        if (code === 0) {
          nextMap[pending.id] = Object.assign({}, pending.state, { busy: false, summary: pending.state.enabled ? "" : pending.state.summary })
        } else if (pending.previous) {
          nextMap[pending.id] = pending.previous
        } else {
          delete nextMap[pending.id]
        }
        root.serviceStates = nextMap
      }
      if (code !== 0) {
        root.lastError = Model.conciseError(root._actionErr, I18n.t("circle.actionFailed"))
      } else if (removed !== "" && root._actionErr.trim() !== "") {
        root.lastError = I18n.t("circle.stillAuthorized").arg(removed)
      }
      root.refresh(root.addPhase !== "idle")
    }
  }

  Component.onCompleted: {
    if (configWatch.text !== "") {
      applyLocalConfigSnapshot(configWatch.text)
    }
  }
}
