import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import "Model.js" as Model

Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  readonly property string homeDir: Quickshell.env("HOME") || ""
  readonly property string circleConfigPath: homeDir + "/.config/omarchy/circle.json"

  property string selfName: ""
  property var peers: []
  property var candidates: []
  property var plugins: []
  property var serviceStates: ({})
  property var usage: ({}) // by machine name, with this one under ""
  property bool loaded: false
  property bool watching: false // the panel is open

  // Add machine inline state machine: "idle" | "picker" | "adding"
  property string addPhase: "idle"
  property string addTarget: ""
  property string addTargetSource: ""
  property string addError: ""
  property string justAddedSlug: ""

  property string actionStatus: ""
  property string lastError: ""

  readonly property var servicePluginList: Model.servicePlugins(plugins)
  readonly property var statusPlugins: servicePluginList.filter(plugin => plugin.service.statusCommand?.length)
  readonly property bool changing: actionProc.running || addProc.running
  readonly property bool busy: changing || statusProc.running || pluginsProc.running || serviceStatusProc.running
  readonly property var _states: Object.values(serviceStates).filter(Boolean)
  readonly property bool anyServiceActive: _states.some(st => st.active === true || st.enabled === true)
  readonly property bool anyServiceBusy: _states.some(st => st.busy === true)
  readonly property bool anyServiceError: _states.some(st => st.error === true)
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
  property string _removingName: ""
  property bool _cancelPending: false

  // Setting up SSH goes on in a terminal, which the panel would cover.
  signal terminalOpened()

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
    if (data.peers) {
      for (var slug in data.peers) {
        var known = root.peers.find(peer => peer.name === slug)
        if (known) data.peers[slug].state = known.state
      }
    }
    root._lastStatusJson = data
    root.rebuildModels()
    root.loaded = true
  }

  function rebuildModels() {
    // New lists make new rows, so keep the ones that say the same.
    var nextPeers = Model.buildPeers(root._lastStatusJson, root.serviceStates)
    if (JSON.stringify(nextPeers) !== JSON.stringify(root.peers)) root.peers = nextPeers
    var nextCandidates = Model.filterDiscoveredCandidates(root._lastDiscoveredJson, root.peers)
    if (JSON.stringify(nextCandidates) !== JSON.stringify(root.candidates)) root.candidates = nextCandidates
  }

  function binPath(name) {
    return root.omarchyPath + "/bin/" + name
  }

  function serviceState(pluginId) {
    return root.serviceStates[pluginId] || ({ enabled: false, active: false, busy: false, error: false, summary: "", peers: [] })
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
    root._serviceStatusQueue = root.statusPlugins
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

  function setUsage(name, line) {
    var next = Object.assign({}, root.usage)
    var parsed = Model.parseUsage(line)
    if (parsed) next[name] = parsed
    else delete next[name]
    root.usage = next
  }

  function actionsForPeer(peer) {
    return Model.actionsForPeer(root.plugins, peer)
  }

  function runPluginAction(plugin, peer) {
    if (!plugin || !peer) return false
    var argv = Model.expandPluginCommand(plugin.command, peer)
    if (argv.length === 0) return false
    Util.execArgv(argv)
    return true
  }

  function openPluginService(plugin) {
    if (!plugin || !plugin.service || !plugin.service.openCommand || plugin.service.openCommand.length === 0) return false
    if (!serviceState(plugin.id).enabled) return false
    var argv = Model.expandPluginCommand(plugin.service.openCommand, null)
    if (argv.length === 0) return false
    Util.execArgv(argv)
    return true
  }

  function openAddPicker() {
    root.addError = ""
    root.addTarget = ""
    root.addTargetSource = ""
    root.addPhase = "picker"
    root.refresh(true)
  }

  function cancelAdd() {
    if (sshdCheckProc.running || addProc.running) root._cancelPending = true
    sshdCheckProc.running = false
    addProc.running = false
    root.addError = ""
    root.addPhase = "picker"
  }

  function closeAddPicker() {
    cancelAdd()
    root.addTarget = ""
    root.addTargetSource = ""
    root.addPhase = "idle"
  }

  function beginAddHost(target, source) {
    var clean = String(target || "").trim()
    if (clean === "" || addProc.running || sshdCheckProc.running) return
    root.addTarget = clean
    root.addTargetSource = source || "ssh"
    root.addError = ""
    root.lastError = ""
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

  function leave() {
    if (actionProc.running) return
    root.lastError = ""
    root._actionErr = ""
    root._removingName = ""
    actionProc.command = [binPath("omarchy-circle-leave")]
    actionProc.running = true
  }

  // what: "terminal" | "screen" | "files"
  function openPeer(peer, what) {
    Util.execArgv([binPath("omarchy-circle-open"), what, peer.name])
  }

  function copyText(value) {
    var v = String(value || "").trim()
    if (v === "") return
    Quickshell.execDetached(["wl-copy", v])
    root.actionStatus = I18n.t("circle.copied").arg(v)
    clearStatusTimer.restart()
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

  // Nothing tells us what a plugin is up to, so keep asking while it's at work or on show.
  Timer {
    interval: 3000
    repeat: true
    running: (root.anyServiceBusy || root.watching && root.statusPlugins.length > 0) && !serviceStatusProc.running
    onTriggered: root.pollServicePlugins()
  }

  // Each machine tells how busy it is while the panel is open. One that's asleep doesn't
  // hold up the others, and is tried again in case it wakes up.
  Variants {
    model: root.watching && root.peers.length > 0 ? [""].concat(root.peers.map(peer => peer.name)) : []

    Scope {
      id: machine
      required property string modelData

      Process {
        id: usageProc
        running: true
        command: [root.binPath("omarchy-circle-usage")].concat(machine.modelData || [])
        stdout: SplitParser {
          onRead: line => root.setUsage(machine.modelData, line)
        }
        onExited: root.setUsage(machine.modelData, "")
      }

      Timer {
        interval: 10000
        running: !usageProc.running
        onTriggered: usageProc.running = true
      }

      Component.onDestruction: root.setUsage(modelData, "")
    }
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
          var svcs = root.statusPlugins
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
      if (root.statusPlugins.some(plugin => plugin.id === root._currentServiceId)) {
        var parsed = code === 0 && Model.parseJsonSafe(root._serviceStatusBuf)
        var nextMap = Object.assign({}, root.serviceStates)
        nextMap[root._currentServiceId] = parsed || { error: true }
        root.serviceStates = nextMap
        root.rebuildModels()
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
      var cmd = Util.shellQuote(binPath("omarchy-circle-add")) + " -- " + Util.shellQuote(root.addTarget)
      Util.execArgv([binPath("omarchy-launch-floating-terminal-with-presentation"), cmd])
      root.addTarget = ""
      root.addPhase = "idle"
      root.terminalOpened()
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
      root.lastError = Model.conciseError(root._addErr, "")
      // The panel moves the cursor to it as the picker closes.
      root.justAddedSlug = slug
      root.addPhase = "idle"
      clearFlashTimer.restart()
      root.refresh(false)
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
      var removed = root._removingName
      root._removingName = ""
      if (code !== 0) {
        root.lastError = Model.conciseError(root._actionErr, I18n.t("circle.actionFailed"))
      } else if (removed !== "") {
        var warnings = []
        if (root._actionErr.includes("still authorized")) warnings.push(I18n.t("circle.stillAuthorized").arg(removed))
        if (root._actionErr.includes("couldn't be told")) warnings.push(I18n.t("circle.notTold").arg(removed))
        root.lastError = warnings.join("\n")
      } else {
        // It left, but nobody could be told.
        root.lastError = Model.conciseError(root._actionErr, "")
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
