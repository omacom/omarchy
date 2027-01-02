import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import "Model.js" as Model

Item {
  id: root

  property var settings: ({})

  property bool installed: false
  property bool running: false
  property bool needsLogin: false

  // Optimistic off state so the UI reacts the instant you click, rather than
  // waiting for the next status refresh. _desired is -1 while we just follow
  // the real state, or 0/1 while a toggle is still catching up.
  property int _desired: -1
  readonly property bool active: _desired === -1 ? running : (_desired === 1)
  property bool refreshing: false
  property string backendState: "Unknown"
  // statusText answers the IPC status() call, so it stays English.
  property string statusText: "Checking…"  // i18n: ignore
  property string selfName: ""
  property string selfDnsName: ""
  property string selfIp: ""
  property string selfUserId: ""
  property bool fileSharing: false
  property string authUrl: ""
  property var peers: []
  property var exitNodes: []
  property var tailnetExitNodes: []
  property var mullvadExitNodes: []
  property var mullvadRegions: []
  property var accounts: []
  property string selectedAccountId: ""
  property string selectedAccountLabel: ""
  // Tailnets bridged by omarchy-tailscale-bridge: [{ tailnet, suffix, state }].
  // Read while the panel is open, and pushed by the command when it changes one.
  property var bridges: []
  readonly property var connections: Model.connectionRows(accounts, bridges)
  // The panel's machine list: this tailnet's machines, then each bridge's.
  // Bridges stay connected while Tailscale itself is off, so their machines
  // are listed either way.
  readonly property var machines: (active ? peers : []).concat(Model.bridgePeers(bridges))
  readonly property bool machinesShown: active || bridges.some(function(bridge) { return bridge.state === "Running" })
  property string bridgePendingTailnet: ""
  property string switchingAccountId: ""
  property string renamingAccountId: ""
  property string settingExitNodeId: ""
  property bool accountsAccessDenied: false
  property string actionStatus: ""
  property string lastError: ""

  readonly property int refreshIntervalSec: intSetting("refreshIntervalSec", 30, 5, 3600)
  readonly property bool loginStarting: loginProcess.running && !_loginUrlOpened
  readonly property bool accountActionBusy: loginStarting || switchProcess.running || renameProcess.running || exitNodeProcess.running || operatorProcess.running
  readonly property bool busy: whichProcess.running || statusProcess.running || _statusSocketActive || mullvadExitNodesProcess.running || accountsProcess.running || actionProcess.running || accountActionBusy
  readonly property string userName: Quickshell.env("USER") || Quickshell.env("LOGNAME")

  property string _statusOutput: ""
  property string _statusError: ""
  property string _accountsOutput: ""
  property string _accountsError: ""
  property string _mullvadExitNodesOutput: ""
  property string _mullvadExitNodesError: ""
  property string _actionOutput: ""
  property string _actionError: ""
  property string _loginOutput: ""
  property string _loginError: ""
  property bool _loginInProgress: false
  property bool _loginUrlOpened: false
  property bool _addingAccount: false
  property string _preLoginAuthUrl: ""
  property double _lastAccountsRefreshMs: 0
  property string _switchOutput: ""
  property string _switchError: ""
  property string _renameOutput: ""
  property string _renameError: ""
  property string _exitNodeOutput: ""
  property string _exitNodeError: ""
  property string _operatorOutput: ""
  property string _operatorError: ""
  property string _addBridgeOutput: ""
  property string _addBridgeError: ""
  property bool _restartAddBridge: false
  // Change signatures for the big arrays. A 4k-machine tailnet makes every
  // status poll rebuild thousands of delegate rows if the arrays are
  // reassigned unconditionally, so only publish an array whose content
  // actually changed.
  property string _peersSig: "[]"
  property string _accountsSig: "[]"
  property string _bridgesSig: "[]"
  property string _tailnetExitNodesSig: "[]"
  property string _exitNodesSig: "[]"
  property string _mullvadRegionsSig: "[]"

  // The full status JSON is ~4.6MB on a 4k-machine tailnet, and the bar icon
  // only needs Self/BackendState. Poll light (--peers=false) while the panel
  // is closed; the panel binds peersWanted and forces a full fetch on open.
  property bool peersWanted: false
  property bool _statusFullPeers: false
  property bool _pendingFullPeers: false
  property bool _statusSocketActive: false
  property bool _statusSocketClosing: false
  property string _statusSocketBuf: ""
  property var _statusSocketParser: null
  property double _statusSocketRetryAfterMs: 0
  property string statusSocketPath: "/run/tailscale/tailscaled.sock"
  // False until a full peer fetch has answered, so the panel can tell
  // "still loading" apart from "this tailnet has no machines".
  property bool peersLoaded: false

  function publishPeers(next) {
    var sig = JSON.stringify(next)
    if (sig === _peersSig) return
    _peersSig = sig
    peers = next
  }

  function publishTailnetExitNodes(next) {
    var sig = JSON.stringify(next)
    if (sig === _tailnetExitNodesSig) return
    _tailnetExitNodesSig = sig
    tailnetExitNodes = next
  }

  function syncExitNodes() {
    var next = running ? tailnetExitNodes.concat(mullvadRegions) : []
    var sig = JSON.stringify(next)
    if (sig === _exitNodesSig) return
    _exitNodesSig = sig
    exitNodes = next
  }

  function setting(name, fallback) {
    var value = settings ? settings[name] : undefined
    return value === undefined || value === null ? fallback : value
  }

  function intSetting(name, fallback, min, max) {
    var n = parseInt(String(setting(name, fallback)), 10)
    if (!isFinite(n)) n = fallback
    if (n < min) n = min
    if (n > max) n = max
    return n
  }

  function filterIPv4(ips) {
    return Model.filterIPv4(ips)
  }

  function cleanDnsName(name) {
    return Model.cleanDnsName(name)
  }

  function shortDnsName(name) {
    return Model.shortDnsName(name)
  }

  function displayHostName(hostName, dnsName) {
    return Model.displayHostName(hostName, dnsName, I18n.t)
  }

  function osIcon(os) {
    return Model.osIcon(os)
  }

  function accountLabel(account) {
    return Model.accountLabel(account, I18n.t)
  }

  function copyToClipboard(value, label) {
    var text = String(value || "")
    if (text === "") return
    Quickshell.execDetached(["bash", "-c", "printf %s " + Util.shellQuote(text) + " | wl-copy"])
  }

  function copyPeerIp(peer) {
    if (!peer) return
    var ips = filterIPv4(peer.TailscaleIPs || [])
    copyToClipboard(ips.length > 0 ? ips[0] : "", displayHostName(peer.HostName, peer.DNSName) + " IP")
  }

  function copyPeerName(peer) {
    if (!peer) return
    copyToClipboard(displayHostName(peer.HostName, peer.DNSName), displayHostName(peer.HostName, peer.DNSName) + " name")
  }

  function copyPeerDnsName(peer) {
    if (!peer) return
    copyToClipboard(cleanDnsName(peer.DNSName), displayHostName(peer.HostName, peer.DNSName) + " DNS name")
  }

  function peerAddress(peer) {
    if (!peer) return ""
    if (peer.DNSName) return cleanDnsName(peer.DNSName)
    if (peer.HostName) return String(peer.HostName)
    var ips = filterIPv4(peer.TailscaleIPs || [])
    return ips.length > 0 ? ips[0] : ""
  }

  function canSendFiles(peer) {
    if (!peer) return false
    // A bridged machine is sent to through its bridge, whatever this one does.
    if (!peer.Bridge && (!fileSharing || !running)) return false
    return Model.isTaildropTarget(peer, selfUserId)
  }

  function sendFile(peer) {
    if (!canSendFiles(peer)) return
    var target = peerAddress(peer)
    if (target === "") return
    Quickshell.execDetached(["omarchy-tailscale-send", target])
  }

  function canSsh(peer) {
    return !!peer && (!!peer.Bridge || running) && peerAddress(peer) !== ""
  }

  function sshTo(peer) {
    if (!canSsh(peer)) return
    Util.execArgv(["omarchy-launch-terminal", "--", "ssh", "--", peerAddress(peer)])
  }

  function refresh(forceAccounts, fullPeers) {
    if (installed) {
      refreshStatusAndAccounts(forceAccounts === true, fullPeers === true)
      return
    }
    if (!whichProcess.running) {
      refreshing = true
      whichProcess.command = ["which", "tailscale"]
      whichProcess.running = true
    }
  }

  function startStatusProcess() {
    _statusOutput = ""
    _statusError = ""
    statusProcess.command = _statusFullPeers
      ? ["tailscale", "status", "--json"]
      : ["tailscale", "status", "--json", "--peers=false"]
    statusProcess.running = true
  }

  function fallbackStatusFromSocket() {
    _statusSocketActive = false
    _statusSocketBuf = ""
    _statusSocketParser = null
    _statusSocketRetryAfterMs = Date.now() + 300000
    if (statusSocket.connected) {
      _statusSocketClosing = true
      statusSocket.connected = false
    }
    if (!statusProcess.running) startStatusProcess()
    refreshing = true
  }

  function refreshStatusAndAccounts(forceAccounts, fullPeers) {
    if (!installed) return
    var launched = false
    var wantPanelDetails = fullPeers === true || peersWanted
    if (!statusProcess.running && !_statusSocketActive) {
      _statusFullPeers = wantPanelDetails || _pendingFullPeers
      if (_statusFullPeers) _pendingFullPeers = false
      refreshing = true
      if (statusSocket.connected || _statusSocketClosing) {
        // The previous socket is still closing; use the CLI without arming
        // the backoff since the socket itself is not broken.
        startStatusProcess()
      } else if (Date.now() >= _statusSocketRetryAfterMs) {
        _statusSocketActive = true
        _statusSocketBuf = ""
        _statusSocketParser = Model.createLocalApiHttpParser()
        statusSocket.connected = true
      } else {
        startStatusProcess()
      }
      launched = true
    } else if (wantPanelDetails && !_statusFullPeers) {
      // A full-peer request arrived while a light poll is in flight; remember
      // it so the panel is not left stale until the next periodic refresh.
      _pendingFullPeers = true
    }
    if (wantPanelDetails && !mullvadExitNodesProcess.running) {
      _mullvadExitNodesOutput = ""
      _mullvadExitNodesError = ""
      mullvadExitNodesProcess.command = ["tailscale", "exit-node", "list"]
      mullvadExitNodesProcess.running = true
      launched = true
    }
    var now = Date.now()
    var shouldRefreshAccounts = forceAccounts === true || (wantPanelDetails && (accounts.length === 0 || now - _lastAccountsRefreshMs > 60000))
    if (shouldRefreshAccounts && !accountsProcess.running) {
      _accountsOutput = ""
      _accountsError = ""
      _lastAccountsRefreshMs = now
      accountsProcess.command = ["tailscale", "switch", "--list", "--json"]
      accountsProcess.running = true
      launched = true
    }
    if (wantPanelDetails && !bridgesProcess.running) {
      bridgesProcess.running = true
      launched = true
    }
    // Arm on the launch that needs watching and leave it alone after that.
    // Restarting it every refresh pushes the deadline out ahead of a hung
    // process forever once the refresh interval is shorter than the timeout,
    // and refreshIntervalSec goes down to five seconds.
    if (launched && !pollWatchdog.running) pollWatchdog.start()
  }

  function elideStatus(text) {
    var value = String(text || "").replace(/\s+/g, " ").trim()
    return value.length > 140 ? value.substring(0, 137) + "…" : value
  }

  function resetUnavailable(message) {
    running = false
    needsLogin = false
    _desired = -1
    backendState = "Unavailable"
    statusText = message
    selfName = ""
    selfDnsName = ""
    selfIp = ""
    selfUserId = ""
    fileSharing = false
    authUrl = ""
    publishPeers([])
    publishTailnetExitNodes([])
    peersLoaded = false
    syncExitNodes()
    mullvadExitNodes = []
    mullvadRegions = []
    _mullvadRegionsSig = "[]"
    _accountsSig = "[]"
    accounts = []
    selectedAccountId = ""
    selectedAccountLabel = ""
    switchingAccountId = ""
    renamingAccountId = ""
    settingExitNodeId = ""
    accountsAccessDenied = false
  }

  function applyParsedStatus(parsed) {
    if (!parsed.ok) {
      resetUnavailable(parsed.message || "Status error")
      lastError = I18n.t("tailscale.statusParseFailed")
      console.warn("tailscale", parsed.error || "Failed to parse tailscale status")
      return
    }
    if (parsed.unavailable) {
      resetUnavailable(parsed.message || "Disconnected")
      return
    }

    backendState = parsed.backendState
    var wasRunning = running
    running = parsed.running
    if (!wasRunning && running) _statusSocketRetryAfterMs = 0
    // Reality caught up to the pending toggle — stop overriding.
    if (_desired !== -1 && running === (_desired === 1)) _desired = -1
    needsLogin = parsed.needsLogin
    authUrl = parsed.authUrl
    if (needsLogin && _loginInProgress && !_loginUrlOpened && authUrl !== "" && authUrl !== _preLoginAuthUrl) openAuthUrlFrom(authUrl, false)
    selfName = parsed.selfName
    selfDnsName = parsed.selfDnsName
    selfIp = parsed.selfIp
    selfUserId = parsed.selfUserId
    fileSharing = parsed.fileSharing
    // A light poll carries no peer data — keep the last full machine list
    // while running, and only clear it when tailscale actually went down.
    if (_statusFullPeers) {
      publishPeers(parsed.running ? parsed.peers : [])
      publishTailnetExitNodes(parsed.running ? parsed.exitNodes : [])
      // A stopped tailnet publishes no peers, so a later light poll finding it
      // running again must not read as "fetched, and this tailnet is empty".
      peersLoaded = parsed.running
    } else if (!parsed.running) {
      publishPeers([])
      publishTailnetExitNodes([])
      peersLoaded = false
    }
    syncExitNodes()

    if (needsLogin) statusText = "Needs login"
    else if (running) {
      statusText = "Connected"
      // Leave login tracking to loginProcess.onExited while it is still
      // running, so an earlier Running poll (during addAccount's pkexec) or a
      // poll racing exit cannot clear _loginInProgress/_loginUrlOpened early.
      if (!loginProcess.running) {
        _loginInProgress = false
        _loginUrlOpened = false
        _preLoginAuthUrl = ""
        loginTimeoutTimer.stop()
      }
    } else if (backendState === "Stopped") {
      statusText = "Disconnected"
    } else {
      statusText = backendState
    }
    lastError = ""
  }

  function parseStatus(raw) {
    applyParsedStatus(Model.parseStatus(raw, I18n.t))
  }

  function parseAccounts(raw) {
    var parsed = Model.parseAccounts(raw, I18n.t)
    // Reassigning the array rebuilds every row — including one with an open
    // rename editor whose draft would be lost — so only publish when the
    // content really changed between polls.
    var sig = JSON.stringify(parsed.accounts) + "\n" + parsed.selectedAccountId
    if (sig === _accountsSig) return
    _accountsSig = sig
    accounts = parsed.accounts
    selectedAccountId = parsed.selectedAccountId
    selectedAccountLabel = parsed.selectedAccountLabel
    accountsAccessDenied = false
  }

  function parseMullvadExitNodes(raw) {
    // The raw node list is small and nothing hot binds to it, so publish it
    // unconditionally; only the derived regions need the churn guard.
    mullvadExitNodes = Model.parseExitNodeList(raw)
    var nextRegions = Model.mullvadRegionOptions(mullvadExitNodes)
    var sig = JSON.stringify(nextRegions)
    if (sig !== _mullvadRegionsSig) {
      _mullvadRegionsSig = sig
      mullvadRegions = nextRegions
    }
    syncExitNodes()
  }

  function toggleTailscale() {
    if (!installed) return
    if (active) down()
    else loginOrUp()
  }

  function down() {
    // No progress status here — the greyed icon and hero line already convey
    // the optimistic off; only surface a message if the command fails.
    _desired = 0
    runAction(["tailscale", "down"])
  }

  function loginOrUp() {
    if (!installed || loginStarting) return
    _desired = -1
    var plan = Model.loginPlan(needsLogin, authUrl)
    if (plan.authUrl !== "") {
      _loginUrlOpened = false
      openAuthUrlFrom(plan.authUrl, true)
      return
    }
    if (loginProcess.running) return
    _loginOutput = ""
    _loginError = ""
    if (needsLogin) actionStatus = I18n.t("tailscale.startingLogin")
    else _desired = 1
    _addingAccount = false
    _loginInProgress = needsLogin
    _loginUrlOpened = false
    _preLoginAuthUrl = authUrl
    loginProcess.command = plan.command
    loginProcess.running = true
    if (needsLogin) loginTimeoutTimer.restart()
  }

  function addAccount() {
    if (!installed || accountActionBusy) return
    if (loginProcess.running) {
      if (needsLogin && authUrl !== "") {
        _loginUrlOpened = false
        openAuthUrlFrom(authUrl, true)
      }
      return
    }
    var plan = Model.addAccountPlan(userName)
    if (!plan) return
    _desired = -1
    _loginOutput = ""
    _loginError = ""
    actionStatus = I18n.t("tailscale.addingAccount")
    _addingAccount = true
    _loginInProgress = true
    _loginUrlOpened = false
    _preLoginAuthUrl = authUrl
    loginProcess.command = plan.command
    loginProcess.running = true
  }

  // Clicking again while a sign-in is still waiting starts it over: a sign-in
  // that failed in the browser would otherwise hold the button for the ten
  // minutes `tailscale up` waits.
  function addBridge() {
    if (!installed || bridgePendingTailnet !== "") return
    if (addBridgeProcess.running) {
      _restartAddBridge = true
      addBridgeProcess.running = false
      return
    }
    _addBridgeOutput = ""
    _addBridgeError = ""
    actionStatus = I18n.t("tailscale.addingBridge")
    actionStatusTimer.restart()
    addBridgeProcess.running = true
  }

  function bridgeFor(account) {
    var tailnet = account ? String(account.tailnet || "") : ""
    for (var i = 0; i < bridges.length; i++) {
      if (bridges[i].tailnet === tailnet) return bridges[i]
    }
    return null
  }

  function parseBridges(raw) {
    // A list cut short, by the watchdog say, keeps the bridges already shown.
    var next
    try { next = JSON.parse(String(raw || "").trim() || "[]") } catch (error) { return }
    if (!Array.isArray(next)) return
    var sig = JSON.stringify(next)
    bridgePendingTailnet = ""
    if (sig === _bridgesSig) return
    _bridgesSig = sig
    bridges = next
  }

  // The command runs on its own: adding waits on a browser sign-in, and
  // pushes a refresh at each step, so the panel can close meanwhile.
  function toggleBridge(account) {
    var tailnet = account ? String(account.tailnet || "") : ""
    if (!installed || tailnet === "" || bridgePendingTailnet !== "") return
    bridgePendingTailnet = tailnet
    Quickshell.execDetached(["omarchy-tailscale-bridge", bridgeFor(account) ? "remove" : "add", tailnet])
  }

  function switchAccount(id) {
    var accountId = String(id || "")
    // A switch racing an in-flight rename would move the daemon between the
    // rename's switch and its set --nickname, renaming the wrong profile.
    // Also wait out an in-flight exit-node change or login startup: they act
    // on the same active profile this switch would move.
    if (!installed || accountId === "" || accountId === selectedAccountId || loginStarting || switchProcess.running || renameProcess.running || exitNodeProcess.running) return
    _switchOutput = ""
    _switchError = ""
    switchingAccountId = accountId
    switchProcess.command = ["tailscale", "switch", accountId]
    switchProcess.running = true
  }

  function renameAccount(id, nickname) {
    if (!installed || loginStarting || renameProcess.running || switchProcess.running || exitNodeProcess.running) return
    var plan = Model.renamePlan(id, selectedAccountId, nickname)
    if (!plan) return
    _renameOutput = ""
    _renameError = ""
    renamingAccountId = String(id || "")
    renameProcess.command = plan.command
    renameProcess.running = true
  }

  function exitNodeTarget(peer) {
    if (!peer) return ""
    if (peer.Mullvad === true) {
      var mullvadIps = filterIPv4(peer.TailscaleIPs || [])
      if (mullvadIps.length > 0) return mullvadIps[0]
    }
    return peerAddress(peer)
  }

  function setExitNode(peer) {
    // An exit-node command landing inside a rename's temporary profile
    // switch would apply the exit node to the wrong profile, or have its own
    // target swapped underneath it.
    if (!installed || !running || !peer || loginStarting || exitNodeProcess.running || renameProcess.running || switchProcess.running) return
    var active = peer.ExitNode === true
    var target = active ? "" : exitNodeTarget(peer)
    if (!active && target === "") return
    _exitNodeOutput = ""
    _exitNodeError = ""
    settingExitNodeId = String(peer.id || "")
    exitNodeProcess.command = ["tailscale", "set", "--exit-node=" + target]
    exitNodeProcess.running = true
  }

  function authorizeTailscaleOperator() {
    if (!installed || operatorProcess.running || !/^[A-Za-z0-9_][A-Za-z0-9_.-]*$/.test(userName)) return
    _operatorOutput = ""
    _operatorError = ""
    actionStatus = I18n.t("tailscale.authorizingOperator")
    operatorProcess.command = ["pkexec", "tailscale", "set", "--operator=" + userName]
    operatorProcess.running = true
  }

  function runAction(command, label) {
    if (actionProcess.running) return
    _actionOutput = ""
    _actionError = ""
    actionStatus = label || ""
    actionProcess.command = command
    actionProcess.running = true
  }

  function openAuthUrlFrom(text, allowFallback) {
    if (_loginUrlOpened) return true
    var match = String(text || "").match(/https?:\/\/\S+/)
    var url = match && match[0] ? match[0] : (allowFallback === true ? authUrl : "")
    if (url !== "") {
      // Turning on ended up needing browser auth — stop pretending we're up.
      _desired = -1
      _loginUrlOpened = true
      _loginInProgress = false
      actionStatus = ""
      loginTimeoutTimer.stop()
      Util.execArgv(["omarchy-launch-browser", url])
      if (_addingAccount) {
        _lastAccountsRefreshMs = 0
        delayedRefresh.restart()
      }
      return true
    }
    return false
  }

  function handleLoginOutput(data, isError) {
    var text = String(data || "")
    if (isError) _loginError += text + "\n"
    else _loginOutput += text + "\n"
    if (_loginInProgress && !_loginUrlOpened) openAuthUrlFrom(text, false)
  }

  Timer {
    id: refreshTimer
    interval: root.refreshIntervalSec * 1000
    repeat: true
    running: true
    triggeredOnStart: true
    onTriggered: root.refresh()
  }

  Timer {
    // After a fresh boot the startup poll usually lands before tailscaled has
    // connected, which left the icon stale until the next periodic refresh.
    // Poll quickly until the service shows up, or give up after ~30 seconds.
    id: startupRamp
    property int ticks: 0
    interval: 2000
    repeat: true
    running: true
    onTriggered: {
      ticks += 1
      if (root.running || ticks >= 15) startupRamp.running = false
      else root.refresh()
    }
  }

  Timer {
    id: delayedRefresh
    interval: 600
    repeat: false
    onTriggered: root.refresh()
  }

  Timer {
    // Every poll is skipped while its own process is still running, so one that
    // never exits — tailscale can hang on a network that is coming and going —
    // silently stops the panel refreshing at all, and it stays stopped. Reap
    // anything still running well inside the refresh interval so the next tick
    // starts clean.
    id: pollWatchdog
    interval: 15000
    repeat: false
    onTriggered: {
      if (statusProcess.running) statusProcess.running = false
      if (root._statusSocketActive) {
        root.fallbackStatusFromSocket()
        pollWatchdog.restart()
      }
      if (mullvadExitNodesProcess.running) mullvadExitNodesProcess.running = false
      if (accountsProcess.running) accountsProcess.running = false
      if (bridgesProcess.running) bridgesProcess.running = false
    }
  }

  Timer {
    id: actionStatusTimer
    interval: 2200
    repeat: false
    onTriggered: root.actionStatus = ""
  }

  Timer {
    id: loginTimeoutTimer
    interval: 10000
    repeat: false
    onTriggered: {
      if (!root._loginInProgress || root._loginUrlOpened) return
      if (!root.openAuthUrlFrom(root.authUrl, true)) {
        if (!loginProcess.running) root._loginInProgress = false
        root.actionStatus = I18n.t("tailscale.loginLinkUnavailable")
      }
    }
  }

  Process {
    id: whichProcess
    running: false
    command: []
    onExited: function(exitCode) {
      root.installed = exitCode === 0
      if (root.installed) root.refreshStatusAndAccounts()
      else {
        root.refreshing = false
        root.resetUnavailable("Not installed")
      }
    }
  }

  Socket {
    id: statusSocket
    path: root.statusSocketPath
    onConnectedChanged: {
      if (connected) {
        if (root._statusSocketActive) {
          root._statusSocketBuf = ""
          if (!root._statusSocketParser) root._statusSocketParser = Model.createLocalApiHttpParser()
          write(Model.statusLocalApiRequest(root._statusFullPeers))
          flush()
        } else {
          root._statusSocketClosing = true
          connected = false
        }
      } else {
        root._statusSocketClosing = false
        if (root._statusSocketActive) {
          root.fallbackStatusFromSocket()
        } else if (root._pendingFullPeers) {
          root._pendingFullPeers = false
          root.refreshStatusAndAccounts(false, true)
        }
      }
    }
    onError: {
      // Disconnecting synchronously inside onError while connected tears down
      // Quickshell's native QLocalSocket mid-callback; let onConnectedChanged
      // fall back after peer disconnect, and handle connect failures directly.
      if (root._statusSocketActive && !connected) root.fallbackStatusFromSocket()
    }
    parser: SplitParser {
      splitMarker: "\n"
      onRead: function(data) {
        if (!root._statusSocketActive) return
        var parser = root._statusSocketParser
        if (!parser) {
          parser = Model.createLocalApiHttpParser()
          root._statusSocketParser = parser
        }
        var result = parser.feed(String(data || "") + "\n")
        if (result.state === "incomplete") return
        root._statusSocketParser = null
        if (result.state === "ok") {
          var parsed = Model.parseStatus(result.body, I18n.t)
          if (String(result.body || "").trim() === "" || parsed.error) {
            root.fallbackStatusFromSocket()
            return
          }
          root._statusSocketActive = false
          root._statusSocketBuf = ""
          root.refreshing = false
          root.applyParsedStatus(parsed)
          var wasConnected = statusSocket.connected
          root._statusSocketClosing = wasConnected
          statusSocket.connected = false
          if (!wasConnected && root._pendingFullPeers) {
            root._pendingFullPeers = false
            root.refreshStatusAndAccounts(false, true)
          }
          return
        }
        root.fallbackStatusFromSocket()
      }
    }
  }

  Process {
    id: statusProcess
    running: false
    command: []
    stdout: StdioCollector { id: statusStdout; waitForEnd: true; onStreamFinished: root._statusOutput = text }
    stderr: StdioCollector { id: statusStderr; waitForEnd: true; onStreamFinished: root._statusError = text }
    onExited: function(exitCode) {
      root.refreshing = false
      var stdout = String(statusStdout.text || root._statusOutput || "")
      var stderr = String(statusStderr.text || root._statusError || "")
      if (exitCode === 0) root.parseStatus(stdout)
      else {
        root.resetUnavailable("Disconnected")
        root.lastError = stderr.trim()
      }
      if (root._pendingFullPeers) {
        root._pendingFullPeers = false
        root.refreshStatusAndAccounts(false, true)
      }
    }
  }

  Process {
    id: accountsProcess
    running: false
    command: []
    stdout: StdioCollector { id: accountsStdout; waitForEnd: true; onStreamFinished: root._accountsOutput = text }
    stderr: StdioCollector { id: accountsStderr; waitForEnd: true; onStreamFinished: root._accountsError = text }
    onExited: function(exitCode) {
      var stdout = String(accountsStdout.text || root._accountsOutput || "")
      var stderr = String(accountsStderr.text || root._accountsError || "")
      if (exitCode === 0) root.parseAccounts(stdout)
      else {
        root.parseAccounts("")
        if (/profiles access denied/i.test(stderr) || /profiles access denied/i.test(stdout)) {
          root.accountsAccessDenied = true
          root.lastError = I18n.t("tailscale.authorizeToShowConnections")
        } else {
          root.lastError = elideStatus(stderr || stdout || I18n.t("tailscale.listConnectionsFailed"))
        }
      }
    }
  }

  Process {
    id: bridgesProcess
    running: false
    command: ["omarchy-tailscale-bridge", "list", "--json"]
    // Parse when the output is complete: onExited can arrive before it is.
    stdout: StdioCollector { waitForEnd: true; onStreamFinished: root.parseBridges(text) }
  }

  Process {
    id: addBridgeProcess
    running: false
    command: ["omarchy-tailscale-bridge", "add"]
    stdout: StdioCollector { id: addBridgeStdout; waitForEnd: true; onStreamFinished: root._addBridgeOutput = text }
    stderr: StdioCollector { id: addBridgeStderr; waitForEnd: true; onStreamFinished: root._addBridgeError = text }
    onExited: function(exitCode) {
      var stdout = String(addBridgeStdout.text || root._addBridgeOutput || "")
      var stderr = String(addBridgeStderr.text || root._addBridgeError || "")
      if (root._restartAddBridge) {
        root._restartAddBridge = false
        if (exitCode !== 0) {
          root.addBridge()
          return
        }
      }
      if (exitCode !== 0) {
        root.lastError = elideStatus(stderr || stdout || I18n.t("tailscale.commandFailed"))
        root.actionStatus = root.lastError
        actionStatusTimer.restart()
      } else {
        root.lastError = ""
      }
      delayedRefresh.restart()
    }
  }

  Process {
    id: mullvadExitNodesProcess
    running: false
    command: []
    stdout: StdioCollector { id: mullvadExitNodesStdout; waitForEnd: true; onStreamFinished: root._mullvadExitNodesOutput = text }
    stderr: StdioCollector { id: mullvadExitNodesStderr; waitForEnd: true; onStreamFinished: root._mullvadExitNodesError = text }
    onExited: function(exitCode) {
      var stdout = String(mullvadExitNodesStdout.text || root._mullvadExitNodesOutput || "")
      if (exitCode === 0) root.parseMullvadExitNodes(stdout)
      else root.parseMullvadExitNodes("")
    }
  }

  Process {
    id: actionProcess
    running: false
    command: []
    stdout: StdioCollector { id: actionStdout; waitForEnd: true; onStreamFinished: root._actionOutput = text }
    stderr: StdioCollector { id: actionStderr; waitForEnd: true; onStreamFinished: root._actionError = text }
    onExited: function(exitCode) {
      var stdout = String(actionStdout.text || root._actionOutput || "")
      var stderr = String(actionStderr.text || root._actionError || "")
      if (exitCode !== 0) {
        root._desired = -1
        root.lastError = elideStatus(stderr || stdout || I18n.t("tailscale.commandFailed"))
        root.actionStatus = root.lastError
        actionStatusTimer.restart()
      } else {
        root.lastError = ""
        root.actionStatus = ""
      }
      delayedRefresh.restart()
    }
  }

  Process {
    id: loginProcess
    running: false
    command: []
    stdout: SplitParser { onRead: function(data) { root.handleLoginOutput(data, false) } }
    stderr: SplitParser { onRead: function(data) { root.handleLoginOutput(data, true) } }
    onExited: function(exitCode) {
      var wasAdding = root._addingAccount
      var combined = String(root._loginOutput || "") + "\n" + String(root._loginError || "")
      if (exitCode === 0) {
        if (!wasAdding && root._loginInProgress && !root._loginUrlOpened) root.openAuthUrlFrom(combined, false)
        root._addingAccount = false
        root._loginInProgress = false
        root._loginUrlOpened = false
        root._preLoginAuthUrl = ""
        loginTimeoutTimer.stop()
        root.lastError = ""
        root.actionStatus = ""
      } else if (wasAdding && exitCode === 126) {
        // A dismissed polkit dialog is a change of mind, not a failure.
        root._addingAccount = false
        root._desired = -1
        root._loginInProgress = false
        root._loginUrlOpened = false
        root.actionStatus = ""
        return
      } else {
        var wasLogin = root._loginInProgress
        var opened = root.openAuthUrlFrom(combined, !wasAdding)
        root._addingAccount = false
        root._loginInProgress = false
        root._loginUrlOpened = false
        if (!opened) {
          root._desired = -1
          root.lastError = elideStatus(combined) || (wasAdding ? I18n.t("tailscale.addAccountFailed") : (wasLogin ? I18n.t("tailscale.loginLinkUnavailable") : I18n.t("tailscale.upFailed")))
          root.actionStatus = root.lastError
          actionStatusTimer.restart()
        }
      }
      if (wasAdding) root._lastAccountsRefreshMs = 0
      delayedRefresh.restart()
    }
  }

  Process {
    id: switchProcess
    running: false
    command: []
    stdout: StdioCollector { id: switchStdout; waitForEnd: true; onStreamFinished: root._switchOutput = text }
    stderr: StdioCollector { id: switchStderr; waitForEnd: true; onStreamFinished: root._switchError = text }
    onExited: function(exitCode) {
      var stdout = String(switchStdout.text || root._switchOutput || "")
      var stderr = String(switchStderr.text || root._switchError || "")
      if (exitCode !== 0) {
        root.lastError = elideStatus(stderr || stdout || I18n.t("tailscale.switchFailed"))
        root.actionStatus = root.lastError
        actionStatusTimer.restart()
      } else {
        root.lastError = ""
        root.actionStatus = ""
        root._lastAccountsRefreshMs = 0
        // Optimistic so a rename requested right after a switch takes the
        // in-place path; the next accounts poll confirms it.
        root.selectedAccountId = root.switchingAccountId
      }
      root.switchingAccountId = ""
      delayedRefresh.restart()
    }
  }

  Process {
    id: renameProcess
    running: false
    command: []
    stdout: StdioCollector { id: renameStdout; waitForEnd: true; onStreamFinished: root._renameOutput = text }
    stderr: StdioCollector { id: renameStderr; waitForEnd: true; onStreamFinished: root._renameError = text }
    onExited: function(exitCode) {
      var stdout = String(renameStdout.text || root._renameOutput || "")
      var stderr = String(renameStderr.text || root._renameError || "")
      if (exitCode !== 0) {
        root.lastError = elideStatus(stderr || stdout || I18n.t("tailscale.renameFailed"))
        root.actionStatus = root.lastError
        actionStatusTimer.restart()
      } else {
        root.lastError = ""
        root.actionStatus = ""
        root._lastAccountsRefreshMs = 0
      }
      root.renamingAccountId = ""
      delayedRefresh.restart()
    }
  }

  Process {
    id: exitNodeProcess
    running: false
    command: []
    stdout: StdioCollector { id: exitNodeStdout; waitForEnd: true; onStreamFinished: root._exitNodeOutput = text }
    stderr: StdioCollector { id: exitNodeStderr; waitForEnd: true; onStreamFinished: root._exitNodeError = text }
    onExited: function(exitCode) {
      var stdout = String(exitNodeStdout.text || root._exitNodeOutput || "")
      var stderr = String(exitNodeStderr.text || root._exitNodeError || "")
      if (exitCode !== 0) {
        root.lastError = elideStatus(stderr || stdout || I18n.t("tailscale.exitNodeFailed"))
        root.actionStatus = root.lastError
        actionStatusTimer.restart()
      } else {
        root.lastError = ""
        root.actionStatus = ""
      }
      root.settingExitNodeId = ""
      delayedRefresh.restart()
    }
  }

  Process {
    id: operatorProcess
    running: false
    command: []
    stdout: StdioCollector { id: operatorStdout; waitForEnd: true; onStreamFinished: root._operatorOutput = text }
    stderr: StdioCollector { id: operatorStderr; waitForEnd: true; onStreamFinished: root._operatorError = text }
    onExited: function(exitCode) {
      var stdout = String(operatorStdout.text || root._operatorOutput || "")
      var stderr = String(operatorStderr.text || root._operatorError || "")
      if (exitCode !== 0) {
        root.lastError = elideStatus(stderr || stdout || I18n.t("tailscale.authorizationFailed"))
        root.actionStatus = root.lastError
        actionStatusTimer.restart()
      } else {
        root.accountsAccessDenied = false
        root.lastError = ""
        root.actionStatus = I18n.t("tailscale.operatorAuthorized")
        actionStatusTimer.restart()
        root._lastAccountsRefreshMs = 0
      }
      delayedRefresh.restart()
    }
  }
}
