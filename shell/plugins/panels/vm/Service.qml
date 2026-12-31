pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import "Model.js" as Model

Singleton {
  id: root

  // Share pending commands across screens. Only polling follows the open panel.
  property QtObject panel: null
  readonly property bool sessionLocked: !!(panel && panel.bar && panel.bar.sessionLocked)
  readonly property bool panelOpen: !!(panel && panel.opened) && !sessionLocked

  property bool installed: false
  property bool checkedInstall: false
  property string omamoxBin: "omamox"
  property bool appInstalled: false
  property string appBin: ""
  property bool daemonRunning: false
  property bool hasBaseImage: false
  property var vms: []
  property int runningCount: 0
  property var pool: ({ target: 0, ready: 0, warming: 0 })
  property var host: ({ memUsedBytes: 0, memTotalBytes: 0 })
  property string pendingVmName: ""
  property string actionStatus: ""
  property string actionError: ""
  property string lastError: ""

  readonly property int refreshIntervalSec: intSetting("refreshIntervalSec", 5, 2, 3600)
  readonly property bool canLaunchScratch: installed && daemonRunning && hasBaseImage
  readonly property bool needsBaseImage: installed && daemonRunning && !hasBaseImage
  readonly property bool canOpenApp: appInstalled || installed
  readonly property bool actionBusy: actionProcess.running
  readonly property bool pollingTimersRunning: openRefreshTimer.running || delayedRefresh.running || settleTimer.running
  readonly property string statusText: Model.headerBadge(installed, daemonRunning, runningCount, pool)

  property string _locateOutput: ""
  property string _statusOutput: ""
  property string _statusError: ""
  property bool _statusFallback: false
  property bool _refreshQueued: false
  property bool _autoStartAttempted: false
  property string _actionOutput: ""
  property string _actionError: ""
  property string _vmsSig: "[]"
  property var _pendingOpenArgs: null

  function setting(name, fallback) {
    var settings = panel?.settings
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

  function elideStatus(text) {
    var value = String(text || "").replace(/\s+/g, " ").trim()
    return value.length > 140 ? value.substring(0, 137) + "…" : value
  }

  function showActionStatus(text) {
    actionError = ""
    actionStatus = String(text || "")
    if (actionStatus !== "") actionStatusTimer.restart()
  }

  function publishVMs(next) {
    var sig = JSON.stringify(next)
    if (sig === _vmsSig) return
    _vmsSig = sig
    vms = next
  }

  function clearRuntimeState() {
    daemonRunning = false
    hasBaseImage = false
    runningCount = 0
    pool = { target: 0, ready: 0, warming: 0 }
    host = { memUsedBytes: 0, memTotalBytes: 0 }
    publishVMs([])
  }

  function refresh(recheck) {
    if (sessionLocked) return
    if (!installed || (recheck === true && !appInstalled)) {
      if (locateProcess.running || statusProcess.running) {
        _refreshQueued = true
        return
      }
      _locateOutput = ""
      locateProcess.command = [
        "bash", "-lc",
        'printf "%s\\n%s\\n" "$(command -v omamox 2>/dev/null || true)" "$(command -v omamox-app 2>/dev/null || true)"'
      ]
      locateProcess.running = true
      return
    }
    if (statusProcess.running) {
      _refreshQueued = true
      return
    }
    pollStatus(false)
  }

  function pollStatus(useFallback) {
    _refreshQueued = false
    _statusFallback = useFallback === true
    _statusOutput = ""
    _statusError = ""
    statusProcess.command = _statusFallback
      ? [omamoxBin, "ls", "--json"]
      : [omamoxBin, "panel-status"]
    statusProcess.running = true
  }

  function applyStatus(raw) {
    var parsed = Model.parsePanelStatus(raw)
    if (!parsed.ok) {
      lastError = I18n.t("vm.parseError")
      return
    }
    daemonRunning = parsed.daemonRunning
    hasBaseImage = parsed.hasBaseImage
    runningCount = parsed.runningCount
    pool = parsed.pool
    host = parsed.host
    publishVMs(parsed.vms)
    lastError = ""
  }

  function execInTerminal(argv) {
    if (!argv || argv.length === 0) return
    Quickshell.execDetached(Util.childEnvPrefix().concat(["omarchy-launch-terminal", "--"]).concat(argv))
  }

  function launchScratchGliff() {
    if (!canLaunchScratch) return false
    lastError = ""
    Util.execArgv([omamoxBin, "run", "--rm", "--control"])
    showActionStatus(I18n.t("vm.launchScreen"))
    kickSettle()
    return true
  }

  function launchScratchTerminal() {
    if (!canLaunchScratch) return false
    lastError = ""
    execInTerminal([omamoxBin, "run", "--rm"])
    showActionStatus(I18n.t("vm.launchTerminal"))
    kickSettle()
    return true
  }

  function openScreen(vmName) {
    var name = String(vmName || "").trim()
    if (!canOpenApp || name === "") return false
    if (!openApp(["--vm", name, "--tab", "screen"])) return false
    showActionStatus(I18n.t("vm.openingScreen").arg(name))
    return true
  }

  function openTerminal(vmName) {
    var name = String(vmName || "").trim()
    if (!canOpenApp || name === "") return false
    if (!openApp(["--vm", name, "--tab", "terminal"])) return false
    showActionStatus(I18n.t("vm.openingTerminal").arg(name))
    return true
  }

  function startVM(vmName) {
    runVmAction(vmName, "start", I18n.t("vm.startingVm").arg(vmName))
  }

  function resumeVM(vmName) {
    runVmAction(vmName, "resume", I18n.t("vm.resumingVm").arg(vmName))
  }

  function stopVM(vmName) {
    runVmAction(vmName, "stop", I18n.t("vm.stoppingVm").arg(vmName))
  }

  function runVmAction(vmName, subcommand, message) {
    var name = String(vmName || "").trim()
    if (!installed || !daemonRunning || name === "" || actionProcess.running) return
    pendingVmName = name
    actionError = ""
    lastError = ""
    actionStatus = message
    actionStatusTimer.stop()
    _actionOutput = ""
    _actionError = ""
    actionProcess.command = [omamoxBin, subcommand, name]
    actionProcess.running = true
  }

  function openApp(extra) {
    if (!checkedInstall) {
      if (root._pendingOpenArgs !== null) return false
      root._pendingOpenArgs = extra
      root.refresh(true)
      return true
    }

    if (appInstalled && appBin !== "") {
      lastError = ""
      Util.execArgv([appBin].concat(extra))
      if (!daemonRunning) kickSettle()
      return true
    }

    if (!installed) return false

    if (extra.indexOf("--templates") >= 0) {
      lastError = ""
      execInTerminal([omamoxBin, "image", "pull", "omarchy-cloud"])
      showActionStatus(I18n.t("vm.pullingCloud"))
      kickSettle()
      return true
    }

    var vmIdx = extra.indexOf("--vm")
    var vmName = vmIdx >= 0 && vmIdx + 1 < extra.length ? extra[vmIdx + 1] : ""
    var tabIdx = extra.indexOf("--tab")
    var tab = tabIdx >= 0 && tabIdx + 1 < extra.length ? extra[tabIdx + 1] : ""

    lastError = ""
    if (vmName !== "" && tab === "terminal") {
      execInTerminal([omamoxBin, "ssh", vmName])
      return true
    }
    if (vmName !== "" && tab === "screen") {
      Util.execArgv([omamoxBin, "control", vmName])
      return true
    }

    Util.execArgv([omamoxBin, "open"].concat(extra))
    if (!daemonRunning) kickSettle()
    return true
  }

  function openTemplates() {
    if (!canOpenApp) return false
    return openApp(["--templates"])
  }

  function maybeAutoStartDaemon() {
    if (!panelOpen || !installed || daemonRunning || _autoStartAttempted || daemonStartProcess.running) return
    _autoStartAttempted = true
    daemonStartProcess.command = [
      "bash", "-c",
      'command -v systemctl >/dev/null 2>&1 && [ "$(systemctl --user show -p LoadState --value omamox.service 2>/dev/null)" = "loaded" ] && (systemctl --user enable --now omamox.service 2>/dev/null || systemctl --user start omamox.service 2>/dev/null)'
    ]
    daemonStartProcess.running = true
  }

  onPanelOpenChanged: {
    if (panelOpen) {
      refresh(true)
      return
    }
    // A failure that arrives while hidden must survive the next status refresh.
    if (!(panel && panel.opened)) actionError = ""
    _refreshQueued = false
    delayedRefresh.stop()
    settleTimer.stop()
    settleTimer.ticks = 0
  }

  function kickSettle() {
    if (!root.panelOpen) return
    settleTimer.ticks = 0
    settleTimer.restart()
    delayedRefresh.restart()
  }

  Timer {
    id: openRefreshTimer
    interval: root.refreshIntervalSec * 1000
    repeat: true
    running: root.panelOpen && root.installed
    onTriggered: root.refresh()
  }

  Timer {
    id: delayedRefresh
    interval: 1000
    repeat: false
    onTriggered: if (root.panelOpen) root.refresh()
  }

  Timer {
    id: settleTimer
    property int ticks: 0
    interval: 2000
    repeat: true
    running: false
    onTriggered: {
      if (!root.panelOpen) {
        settleTimer.ticks = 0
        settleTimer.running = false
        return
      }
      settleTimer.ticks += 1
      root.refresh()
      if (settleTimer.ticks >= 4) {
        settleTimer.ticks = 0
        settleTimer.running = false
      }
    }
  }

  Timer {
    id: actionStatusTimer
    interval: 2600
    repeat: false
    onTriggered: root.actionStatus = ""
  }

  Process {
    id: locateProcess
    running: false
    command: []
    stdout: StdioCollector { id: locateStdout; waitForEnd: true; onStreamFinished: root._locateOutput = text }
    onExited: function(exitCode) {
      root.checkedInstall = true
      var lines = String(locateStdout.text || root._locateOutput || "").split(/\r?\n/)
      var cliPath = String(lines[0] || "").trim()
      var guiPath = String(lines[1] || "").trim()
      root.appBin = guiPath
      root.appInstalled = guiPath !== ""
      if (exitCode === 0 && cliPath !== "") {
        root.omamoxBin = cliPath
        root.installed = true
        if (!root.sessionLocked) root.pollStatus(false)
      } else {
        root.installed = false
        root.clearRuntimeState()
      }
      if (root._pendingOpenArgs !== null) {
        var pending = root._pendingOpenArgs
        root._pendingOpenArgs = null
        if (!root.sessionLocked) root.openApp(pending)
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
      var stdout = String(statusStdout.text || root._statusOutput || "")
      var stderr = String(statusStderr.text || root._statusError || "")
      if (exitCode === 0) {
        root.applyStatus(stdout)
      } else if (!root._statusFallback) {
        // Older omamox binary without `panel-status` — fall back to `ls --json`.
        if (!root.sessionLocked) {
          root.pollStatus(true)
          return
        }
      } else {
        root.clearRuntimeState()
        var errText = stderr || stdout
        if (errText !== "" && !Model.isDaemonOfflineError(errText)) {
          root.lastError = root.elideStatus(errText)
        } else {
          root.lastError = ""
        }
      }
      if (root.panelOpen && root.installed && !root.daemonRunning) {
        root.maybeAutoStartDaemon()
      }
      if (root._refreshQueued) {
        root._refreshQueued = false
        if (!root.sessionLocked) root.refresh()
      }
    }
  }

  Process {
    id: daemonStartProcess
    running: false
    command: []
    onExited: function(exitCode) {
      if (exitCode === 0 && root.panelOpen) {
        root.kickSettle()
      }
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
      root.pendingVmName = ""
      root.actionStatus = ""
      root.actionError = exitCode === 0 ? "" : root.elideStatus(stderr || stdout || I18n.t("vm.commandFailed"))
      root.kickSettle()
    }
  }
}
