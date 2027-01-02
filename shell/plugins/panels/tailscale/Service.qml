import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui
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
  readonly property bool busy: whichProcess.running || statusProcess.running || mullvadExitNodesProcess.running || accountsProcess.running || actionProcess.running || accountActionBusy
  readonly property string userName: Quickshell.env("USER") || Quickshell.env("LOGNAME")

  property string _loginOutput: ""
  property string _loginError: ""
  property bool _loginInProgress: false
  property bool _loginUrlOpened: false
  property bool _addingAccount: false
  property string _preLoginAuthUrl: ""
  property double _lastAccountsRefreshMs: 0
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
      whichProcess.run(["which", "tailscale"])
    }
  }

  function refreshStatusAndAccounts(forceAccounts, fullPeers) {
    if (!installed) return
    var launched = false
    var wantPanelDetails = fullPeers === true || peersWanted
    if (!statusProcess.running) {
      refreshing = true
      _statusFullPeers = wantPanelDetails || _pendingFullPeers
      if (_statusFullPeers) _pendingFullPeers = false
      statusProcess.run(_statusFullPeers
        ? ["tailscale", "status", "--json"]
        : ["tailscale", "status", "--json", "--peers=false"])
      launched = true
    } else if (wantPanelDetails && !_statusFullPeers) {
      // A full-peer request arrived while a light poll is in flight; remember
      // it so the panel is not left stale until the next periodic refresh.
      _pendingFullPeers = true
    }
    if (wantPanelDetails && !mullvadExitNodesProcess.running) {
      mullvadExitNodesProcess.run(["tailscale", "exit-node", "list"])
      launched = true
    }
    var now = Date.now()
    var shouldRefreshAccounts = forceAccounts === true || (wantPanelDetails && (accounts.length === 0 || now - _lastAccountsRefreshMs > 60000))
    if (shouldRefreshAccounts && !accountsProcess.running) {
      _lastAccountsRefreshMs = now
      accountsProcess.run(["tailscale", "switch", "--list", "--json"])
      launched = true
    }
    if (wantPanelDetails && !bridgesProcess.running) {
      bridgesProcess.trigger()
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

  function parseStatus(raw) {
    var parsed = Model.parseStatus(raw, I18n.t)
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
    running = parsed.running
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
    if (addBridgeProcess.running) addBridgeProcess.cancel()
    actionStatus = I18n.t("tailscale.addingBridge")
    actionStatusTimer.restart()
    addBridgeProcess.trigger()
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
    switchingAccountId = accountId
    switchProcess.run(["tailscale", "switch", accountId])
  }

  function renameAccount(id, nickname) {
    if (!installed || loginStarting || renameProcess.running || switchProcess.running || exitNodeProcess.running) return
    var plan = Model.renamePlan(id, selectedAccountId, nickname)
    if (!plan) return
    renamingAccountId = String(id || "")
    renameProcess.run(plan.command)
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
    settingExitNodeId = String(peer.id || "")
    exitNodeProcess.run(["tailscale", "set", "--exit-node=" + target])
  }

  function authorizeTailscaleOperator() {
    if (!installed || operatorProcess.running || !/^[A-Za-z0-9_][A-Za-z0-9_.-]*$/.test(userName)) return
    actionStatus = I18n.t("tailscale.authorizingOperator")
    operatorProcess.run(["pkexec", "tailscale", "set", "--operator=" + userName])
  }

  function runAction(command, label) {
    if (actionProcess.running) return
    actionStatus = label || ""
    actionProcess.run(command)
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
      if (statusProcess.running) {
        statusProcess.cancel()
        root.refreshing = false
      }
      mullvadExitNodesProcess.cancel()
      accountsProcess.cancel()
      bridgesProcess.cancel()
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

  CommandRunner {
    id: whichProcess
    label: "tailscale.which"
    logErrors: false
    onSucceeded: {
      root.installed = true
      root.refreshStatusAndAccounts()
    }
    onFailed: {
      root.installed = false
      root.refreshing = false
      root.resetUnavailable("Not installed")
    }
  }

  CommandRunner {
    id: statusProcess
    label: "tailscale.status"
    onSucceeded: function(output) {
      root.refreshing = false
      root.parseStatus(output)
      if (root._pendingFullPeers) {
        root._pendingFullPeers = false
        root.refreshStatusAndAccounts(false, true)
      }
    }
    onFailed: function(exitCode, stderrText) {
      root.refreshing = false
      root.resetUnavailable("Disconnected")
      root.lastError = stderrText.trim()
      if (root._pendingFullPeers) {
        root._pendingFullPeers = false
        root.refreshStatusAndAccounts(false, true)
      }
    }
  }

  CommandRunner {
    id: accountsProcess
    label: "tailscale.accounts"
    onSucceeded: function(output) { root.parseAccounts(output) }
    onFailed: function(exitCode, stderrText) {
      var stdout = accountsProcess.lastStdout
      root.parseAccounts("")
      if (/profiles access denied/i.test(stderrText) || /profiles access denied/i.test(stdout)) {
        root.accountsAccessDenied = true
        root.lastError = I18n.t("tailscale.authorizeToShowConnections")
      } else {
        root.lastError = elideStatus(stderrText || stdout || I18n.t("tailscale.listConnectionsFailed"))
      }
    }
  }

  CommandRunner {
    id: bridgesProcess
    label: "tailscale.bridges"
    command: ["omarchy-tailscale-bridge", "list", "--json"]
    onSucceeded: function(output) { root.parseBridges(output) }
  }

  CommandRunner {
    id: addBridgeProcess
    label: "tailscale.add-bridge"
    command: ["omarchy-tailscale-bridge", "add"]
    onSucceeded: {
      root.lastError = ""
      delayedRefresh.restart()
    }
    onFailed: function(exitCode, stderrText) {
      root.lastError = elideStatus(stderrText || addBridgeProcess.lastStdout || I18n.t("tailscale.commandFailed"))
      root.actionStatus = root.lastError
      actionStatusTimer.restart()
      delayedRefresh.restart()
    }
  }

  CommandRunner {
    id: mullvadExitNodesProcess
    label: "tailscale.mullvad-exit-nodes"
    onSucceeded: function(output) { root.parseMullvadExitNodes(output) }
    onFailed: root.parseMullvadExitNodes("")
  }

  CommandRunner {
    id: actionProcess
    label: "tailscale.action"
    onSucceeded: {
      root.lastError = ""
      root.actionStatus = ""
      delayedRefresh.restart()
    }
    onFailed: function(exitCode, stderrText) {
      root._desired = -1
      root.lastError = elideStatus(stderrText || actionProcess.lastStdout || I18n.t("tailscale.commandFailed"))
      root.actionStatus = root.lastError
      actionStatusTimer.restart()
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

  CommandRunner {
    id: switchProcess
    label: "tailscale.switch"
    onSucceeded: {
      root.lastError = ""
      root.actionStatus = ""
      root._lastAccountsRefreshMs = 0
      // Optimistic so a rename requested right after a switch takes the
      // in-place path; the next accounts poll confirms it.
      root.selectedAccountId = root.switchingAccountId
      root.switchingAccountId = ""
      delayedRefresh.restart()
    }
    onFailed: function(exitCode, stderrText) {
      root.lastError = elideStatus(stderrText || switchProcess.lastStdout || I18n.t("tailscale.switchFailed"))
      root.actionStatus = root.lastError
      actionStatusTimer.restart()
      root.switchingAccountId = ""
      delayedRefresh.restart()
    }
  }

  CommandRunner {
    id: renameProcess
    label: "tailscale.rename"
    onSucceeded: {
      root.lastError = ""
      root.actionStatus = ""
      root._lastAccountsRefreshMs = 0
      root.renamingAccountId = ""
      delayedRefresh.restart()
    }
    onFailed: function(exitCode, stderrText) {
      root.lastError = elideStatus(stderrText || renameProcess.lastStdout || I18n.t("tailscale.renameFailed"))
      root.actionStatus = root.lastError
      actionStatusTimer.restart()
      root.renamingAccountId = ""
      delayedRefresh.restart()
    }
  }

  CommandRunner {
    id: exitNodeProcess
    label: "tailscale.exit-node"
    onSucceeded: {
      root.lastError = ""
      root.actionStatus = ""
      root.settingExitNodeId = ""
      delayedRefresh.restart()
    }
    onFailed: function(exitCode, stderrText) {
      root.lastError = elideStatus(stderrText || exitNodeProcess.lastStdout || I18n.t("tailscale.exitNodeFailed"))
      root.actionStatus = root.lastError
      actionStatusTimer.restart()
      root.settingExitNodeId = ""
      delayedRefresh.restart()
    }
  }

  CommandRunner {
    id: operatorProcess
    label: "tailscale.operator"
    onSucceeded: {
      root.accountsAccessDenied = false
      root.lastError = ""
      root.actionStatus = I18n.t("tailscale.operatorAuthorized")
      actionStatusTimer.restart()
      root._lastAccountsRefreshMs = 0
      delayedRefresh.restart()
    }
    onFailed: function(exitCode, stderrText) {
      root.lastError = elideStatus(stderrText || operatorProcess.lastStdout || I18n.t("tailscale.authorizationFailed"))
      root.actionStatus = root.lastError
      actionStatusTimer.restart()
      delayedRefresh.restart()
    }
  }
}
