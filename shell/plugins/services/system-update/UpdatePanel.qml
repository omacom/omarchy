import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import Quickshell.Networking
import Quickshell.Services.UPower
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "UpdateModel.js" as UpdateModel

// Centered Omarchy System Update overlay.
// Two peer views inside one fixed-size card: Progress (default) and Console,
// swapped instantaneously via `c` or the header toggle. Interactive terminal
// access pops out to the real tmux-backed PTY via `t` so sudo, gum, and
// package conflicts remain native and secure.
Item {
  id: root

  property var shell: null
  property var manifest: null
  property var service: null

  property bool opened: false
  property string activeView: "progress" // "progress" | "console"
  property bool followTail: true
  property bool showChanges: false
  // Process.running only notifies once the process is up, a few frames late.
  property bool inspecting: false
  // An inspect in flight when a run ends describes the system before it.
  property bool discardFastInspect: false
  property bool discardFullInspect: false
  property bool refreshAfterInspect: false
  property bool primaryArmed: false
  property string demoMode: ""
  property var demoInspect: null
  property var demoRunState: null
  property var demoTranscriptLines: []

  property var inspectData: null
  property var transcriptLines: []
  property int chosenActionIndex: -1
  property int selectedWarningIndex: -1
  property int spinFrame: 0
  property string ctrlCWhisper: ""
  property int nowSec: Math.floor(Date.now() / 1000)
  property bool sendingReply: false
  property string pendingReplyPromptId: ""
  property string lastSeenPromptId: ""

  readonly property var activeRun: demoMode !== "" ? demoRunState : (service ? service.runState : null)
  readonly property bool hasRun: !!activeRun
  readonly property bool isDemo: demoMode !== ""
  readonly property var effectiveInspect: isDemo ? demoInspect : inspectData
  readonly property var effectiveTranscript: isDemo ? demoTranscriptLines : transcriptLines

  readonly property bool isRunning: UpdateModel.isRunActive(activeRun)
  readonly property bool isExternalCli: screenMode === "external"
  readonly property bool isAttached: !!(activeRun && activeRun.attached === true)
  readonly property bool authPopupActive: isRunning && attention === "auth_popup" && !isAttached && !isExternalCli
  readonly property string attention: activeRun && activeRun.attention ? String(activeRun.attention) : "none"
  readonly property var activePrompt: (activeRun && activeRun.prompt && typeof activeRun.prompt === "object") ? activeRun.prompt : null
  readonly property bool hasInlinePrompt: isRunning && !isAttached && !!activePrompt
  readonly property var rebootReasons: (activeRun && Array.isArray(activeRun.rebootReasons)) ? activeRun.rebootReasons : []
  readonly property var runWarnings: (activeRun && Array.isArray(activeRun.warnings)) ? activeRun.warnings : []
  readonly property var actionableWarnings: {
    var out = []
    for (var i = 0; i < runWarnings.length; i++) {
      var w = runWarnings[i]
      if (w === "initramfs") continue
      var meta = UpdateModel.warningMeta(w, Commons.I18n.t)
      out.push({ code: w, label: meta.label, cmd: meta.cmd })
    }
    return out
  }

  readonly property bool isOnline: isDemo ? (demoMode !== "offline") : (Networking.connectivity === NetworkConnectivity.Full || Networking.connectivity === NetworkConnectivity.Unknown)
  readonly property bool diskBlocked: !!(effectiveInspect && effectiveInspect.diskOk === false)
  readonly property bool onBattery: {
    var d = UPower.displayDevice
    return !!(d && d.isPresent && UPower.onBattery)
  }
  readonly property int batteryPercent: {
    var d = UPower.displayDevice
    if (!d || !d.isPresent) return 100
    return Math.round((Number(d.percentage) || 0) * 100)
  }
  readonly property bool lowBattery: onBattery && batteryPercent <= 30

  readonly property string channelName: effectiveInspect && effectiveInspect.channel ? String(effectiveInspect.channel) : ""
  readonly property string versionLabel: effectiveInspect && effectiveInspect.version ? String(effectiveInspect.version) : ""
  readonly property string targetLabel: effectiveInspect && effectiveInspect.targetVersion ? String(effectiveInspect.targetVersion) : ""

  // Overall mode for header, actions, and footer hints.
  readonly property string screenMode: UpdateModel.deriveScreenMode({
    runState: activeRun,
    inspect: effectiveInspect,
    inspecting: inspecting && !isDemo
  })
  // The same without a run or a full disk in the way, for the summary line.
  readonly property string pendingMode: UpdateModel.derivePendingMode(effectiveInspect, inspecting && !isDemo)
  // An update running in a terminal has only its log to show.
  readonly property bool recoveredWarning: screenMode === "unsafe" && activeRun.canAttach === false
  readonly property bool hasConsole: !recoveredWarning || !!activeRun.transcriptPath
  readonly property bool consoleShown: (hasConsole && activeView === "console") || isExternalCli

  readonly property color fg: Commons.Color.popups.text
  readonly property color dim: Qt.darker(fg, 1.4)
  readonly property string fontFamily: Style.font.family

  readonly property string heroTitle: {
    if (isRunning) return Commons.I18n.t("update.titleUpdating")
    if (screenMode === "unsafe") return Commons.I18n.t("update.titleUnsafe")
    if (screenMode === "failed") return Commons.I18n.t("update.titleFailed")
    if (screenMode === "reboot") return Commons.I18n.t("update.titleReboot")
    if (screenMode === "warnings") return Commons.I18n.t("update.titleWarnings")
    if (screenMode === "done") return Commons.I18n.t("update.titleUpdated")
    return Commons.I18n.t("update.title")
  }

  readonly property string heroMeta: {
    var parts = []
    var arrow = Commons.I18n.rightToLeft ? " \u2190 " : " \u2192 "
    var cleanVer = versionLabel
    if (heroDetail !== "" && cleanVer !== "") {
      var prefix = channelName.toLowerCase()
      var lowerVer = cleanVer.toLowerCase()
      if (lowerVer === prefix) {
        cleanVer = ""
      } else if (lowerVer.indexOf(prefix + " (") === 0 && cleanVer.charAt(cleanVer.length - 1) === ")") {
        cleanVer = cleanVer.slice(prefix.length + 2, -1)
      }
    }
    if (channelName === "stable") parts.push(channelName)
    if (cleanVer !== "") {
      if (targetLabel !== "" && targetLabel !== versionLabel && targetLabel !== cleanVer && (screenMode === "ready" || screenMode === "running" || screenMode === "attention"))
        parts.push(cleanVer + arrow + targetLabel)
      else
        parts.push(cleanVer)
    }
    if (screenMode === "uptodate") parts.push(Commons.I18n.t("update.upToDate"))
    return parts.join(" \u00b7 ")
  }

  readonly property string heroDetail: (channelName !== "" && channelName !== "stable") ? channelName.toUpperCase() : ""

  readonly property color heroIconColor: {
    if (screenMode === "unsafe" || screenMode === "failed" || diskBlocked) return Commons.Color.urgent
    if (screenMode === "warnings" || screenMode === "attention") return Commons.Color.warning
    if (isRunning || screenMode === "reboot") return Commons.Color.accent
    return fg
  }

  readonly property var currentActions: {
    if (screenMode === "ready") {
      return [
        { id: "start", label: isOnline ? Commons.I18n.t("update.actionUpdate") : Commons.I18n.t("update.actionUpdateAnyway"), primary: true },
        { id: "changes", label: Commons.I18n.t("update.actionChanges"), primary: false },
        { id: "notes", label: Commons.I18n.t("update.actionReleaseNotes"), primary: false },
        { id: "close", label: Commons.I18n.t("update.actionClose"), primary: false }
      ]
    }
    if (screenMode === "uptodate" || screenMode === "check_error") {
      return [
        { id: "recheck", label: Commons.I18n.t("update.actionCheckAgain"), primary: screenMode === "check_error" },
        { id: "start", label: Commons.I18n.t("update.actionUpdateAnyway"), primary: screenMode === "uptodate" },
        { id: "close", label: Commons.I18n.t("update.actionClose"), primary: false }
      ]
    }
    if (screenMode === "blocked") {
      return [
        { id: "recheck", label: Commons.I18n.t("update.actionCheckAgain"), primary: false },
        { id: "close", label: Commons.I18n.t("update.actionClose"), primary: true }
      ]
    }
    if (screenMode === "attention" && hasInlinePrompt) {
      var promptActions = [
        { id: "console", label: consoleShown ? Commons.I18n.t("update.tabProgress") : Commons.I18n.t("update.actionViewConsole"), primary: false }
      ]
      if (activeRun && activeRun.canAttach !== false)
        promptActions.push({ id: "terminal", label: Commons.I18n.t("update.actionOpenTerminal"), primary: false })
      promptActions.push({ id: "close", label: Commons.I18n.t("update.actionClose"), primary: false })
      return promptActions
    }
    if (screenMode === "attention") {
      if (authPopupActive) {
        return [
          { id: "console", label: consoleShown ? Commons.I18n.t("update.tabProgress") : Commons.I18n.t("update.actionViewConsole"), primary: false },
          { id: "close", label: Commons.I18n.t("update.actionClose"), primary: false }
        ]
      }
      if (isAttached) {
        return [
          { id: "detach", label: Commons.I18n.t("update.actionDetachTerminal"), primary: true },
          { id: "console", label: Commons.I18n.t("update.actionViewConsole"), primary: false },
          { id: "close", label: Commons.I18n.t("update.actionClose"), primary: false }
        ]
      }
      return [
        { id: "terminal", label: Commons.I18n.t("update.actionOpenTerminal"), primary: true },
        { id: "console", label: Commons.I18n.t("update.actionViewConsole"), primary: false },
        { id: "close", label: Commons.I18n.t("update.actionClose"), primary: false }
      ]
    }
    if (screenMode === "running") {
      var list = []
      if (isAttached)
        list.push({ id: "detach", label: Commons.I18n.t("update.actionDetachTerminal"), primary: true })
      else if (activeRun && activeRun.canAttach !== false)
        list.push({ id: "terminal", label: Commons.I18n.t("update.actionOpenTerminal"), primary: false })
      list.push({ id: "console", label: consoleShown ? Commons.I18n.t("update.tabProgress") : Commons.I18n.t("update.actionViewConsole"), primary: false })
      list.push({ id: "close", label: Commons.I18n.t("update.actionClose"), primary: false })
      return list
    }
    if (screenMode === "unsafe") {
      var actions = []
      if (hasConsole)
        actions.push({ id: "console", label: Commons.I18n.t("update.actionViewConsole"), primary: true })
      actions.push({ id: "retry", label: Commons.I18n.t("update.actionRetry"), primary: false })
      if (!recoveredWarning)
        actions.push({ id: "terminal", label: Commons.I18n.t("update.actionOpenTerminal"), primary: false })
      actions.push({ id: "done", label: Commons.I18n.t("update.actionDismiss"), primary: false })
      actions.push({ id: "close", label: Commons.I18n.t("update.actionClose"), primary: !hasConsole })
      return actions
    }
    if (screenMode === "failed") {
      return [
        { id: "retry", label: Commons.I18n.t("update.actionRetry"), primary: true },
        { id: "console", label: Commons.I18n.t("update.actionViewConsole"), primary: false },
        { id: "terminal", label: Commons.I18n.t("update.actionOpenTerminal"), primary: false },
        { id: "help", label: Commons.I18n.t("update.actionHelp"), primary: false },
        { id: "done", label: Commons.I18n.t("update.actionDismiss"), primary: false }
      ]
    }
    if (screenMode === "reboot") {
      return [
        { id: "reboot", label: Commons.I18n.t("update.actionRebootNow"), primary: true },
        { id: "console", label: Commons.I18n.t("update.actionViewConsole"), primary: false },
        { id: "later", label: Commons.I18n.t("update.actionLater"), primary: false }
      ]
    }
    if (screenMode === "warnings" || screenMode === "done") {
      return [
        { id: "done", label: Commons.I18n.t("update.actionDone"), primary: true },
        { id: "console", label: Commons.I18n.t("update.actionViewConsole"), primary: false }
      ]
    }
    return [{ id: "close", label: Commons.I18n.t("update.actionClose"), primary: true }]
  }

  readonly property string footerHints: {
    if (screenMode === "external") return Commons.I18n.t("update.hintExternal")
    if (consoleShown) return Commons.I18n.t("update.hintConsole")
    if (hasInlinePrompt) {
      var pk = activePrompt && activePrompt.kind ? String(activePrompt.kind) : ""
      if (pk === "choice") return Commons.I18n.t("update.hintPromptChoice")
      return Commons.I18n.t("update.hintPromptConfirm")
    }
    if (screenMode === "checking") return Commons.I18n.t("update.hintChecking")
    if (screenMode === "blocked") return Commons.I18n.t("update.hintBlocked")
    if (screenMode === "check_error") return Commons.I18n.t("update.hintCheckError")
    if (screenMode === "ready") return Commons.I18n.t("update.hintPreFlight")
    if (screenMode === "uptodate") return Commons.I18n.t("update.hintUpToDate")
    if (screenMode === "attention" && !isAttached) return Commons.I18n.t("update.hintAttention")
    if (isRunning) return Commons.I18n.t("update.hintRunning")
    if (screenMode === "reboot") return Commons.I18n.t("update.hintReboot")
    if (recoveredWarning) return hasConsole ? Commons.I18n.t("update.hintChecking") : ""
    if (screenMode === "unsafe") return Commons.I18n.t("update.hintUnsafe")
    if (screenMode === "failed") return Commons.I18n.t("update.hintFailed")
    return Commons.I18n.t("update.hintDone")
  }

  // Derived rather than assigned on every mode change, so Enter always means
  // the actions on screen. -1 while a run needs nothing.
  readonly property int selectedActionIndex: {
    if (chosenActionIndex >= 0 && chosenActionIndex < currentActions.length) return chosenActionIndex
    for (var i = 0; i < currentActions.length; i++) {
      if (currentActions[i].primary) return i
    }
    return isRunning ? -1 : 0
  }

  // What is on screen just changed: an Enter already on its way was meant for
  // what was there before.
  function disarm() {
    primaryArmed = false
    if (opened) armTimer.restart()
  }

  onActivePromptChanged: {
    var pid = activePrompt && activePrompt.id ? String(activePrompt.id) : ""
    if (pid !== pendingReplyPromptId) {
      replyTimeoutTimer.stop()
      sendingReply = false
      pendingReplyPromptId = ""
    }
    if (pid !== "" && pid !== lastSeenPromptId) {
      lastSeenPromptId = pid
      disarm()
      // If a brand-new interactive prompt arrives while viewing Console, swap
      // to Progress so the user immediately sees and can answer it.
      if (opened && !isAttached) setView("progress")
    }
  }

  onHasInlinePromptChanged: {
    chosenActionIndex = -1
    disarm()
  }

  onScreenModeChanged: {
    chosenActionIndex = -1
    selectedWarningIndex = -1
    disarm()
    if (opened && !isDemo && (screenMode === "running" || screenMode === "attention"))
      saveUiState(true)
  }

  // If terminal sudo auth is requested while this Exclusive overlay is open,
  // hand over to the real terminal. Native OS popup auth (`auth_popup`) stays
  // on top via PolkitAgent while this panel yields keyboard focus underneath.
  onAttentionChanged: {
    if (!opened) return
    if (attention === "auth") {
      Qt.callLater(function() {
        if (root.opened && !root.isDemo && root.attention === "auth" && !root.isAttached) root.openInTerminal()
      })
    } else if (attention === "none") {
      Qt.callLater(function() {
        if (root.opened) keyGuard.forceActiveFocus()
      })
    }
  }

  onActiveRunChanged: {
    if (opened && consoleShown && !isDemo) reloadTranscript()
  }

  // The package list describes the system before the run that just went away.
  onHasRunChanged: {
    if (hasRun || demoMode !== "") return
    inspectData = null
    discardFastInspect = fastInspectProc.running
    discardFullInspect = fullInspectProc.running
    if (opened) runInspect(false)
  }

  function open(payloadJson) {
    var payload = {}
    try { payload = JSON.parse(payloadJson || "{}") || {} } catch (e) {}

    root.primaryArmed = false
    root.ctrlCWhisper = ""
    root.sendingReply = false
    root.pendingReplyPromptId = ""
    root.lastSeenPromptId = ""
    root.chosenActionIndex = -1
    root.selectedWarningIndex = -1
    root.showChanges = payload.showChanges !== false
    root.activeView = payload.view === "console" ? "console" : "progress"
    root.followTail = payload.followTail !== false

    if (payload.demo) {
      loadDemoScenario(String(payload.demo))
    } else {
      root.demoMode = ""
      root.demoInspect = null
      root.demoRunState = null
      root.demoTranscriptLines = []
      if (service && typeof service.reloadSessionFiles === "function")
        service.reloadSessionFiles()
      runInspect(true)
      if (!isRunning) runInspect(false)
      reloadTranscript()
      saveUiState(true)
    }

    root.opened = true
    root.lastSeenPromptId = root.activePrompt && root.activePrompt.id ? String(root.activePrompt.id) : ""
    armTimer.restart()
    Qt.callLater(function() {
      if (root.opened) keyGuard.forceActiveFocus()
    })
  }

  function close() {
    armTimer.stop()
    whisperTimer.stop()
    replyTimeoutTimer.stop()
    // A plugin reload closes every panel too; the user has not seen this one off.
    var seen = root.opened && !isDemo && !(shell && shell.pluginReloading === true)
      && UpdateModel.shouldAcknowledgeOnClose(screenMode)
    root.opened = false
    root.primaryArmed = false
    root.sendingReply = false
    root.pendingReplyPromptId = ""
    root.ctrlCWhisper = ""
    if (seen && service) service.acknowledge()
    saveUiState(false)
  }

  function dismiss() {
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.system-update")
    else
      close()
  }

  function setView(view) {
    var next = view === "console" ? "console" : "progress"
    if (root.activeView === next) return
    root.activeView = next
    if (next === "console") {
      reloadTranscript()
      if (root.followTail) consoleView.jumpBottom()
    }
    saveUiState(root.opened)
  }

  function toggleView() {
    if (isExternalCli || !hasConsole) return
    setView(activeView === "console" ? "progress" : "console")
  }

  function saveUiState(shown) {
    if (isDemo) return
    Util.execArgv([
      "omarchy-update-session", "ui-state",
      shown ? "shown" : "hidden",
      activeView,
      followTail ? "follow" : "paused"
    ])
  }

  function runInspect(fast) {
    if (isDemo) return
    inspecting = true
    if (fast) fastInspectProc.running = true
    else fullInspectProc.running = true
  }

  function syncInspecting() {
    inspecting = fastInspectProc.running || fullInspectProc.running
  }

  function parseInspect(raw) {
    try {
      var parsed = JSON.parse(raw)
      if (parsed && typeof parsed === "object") return parsed
    } catch (e) {}
    return null
  }

  function reloadTranscript() {
    if (isDemo || !consoleShown) return
    var p = activeRun && (activeRun.transcriptTailPath || activeRun.transcriptPath)
      ? String(activeRun.transcriptTailPath || activeRun.transcriptPath) : ""
    if (!p) {
      transcriptLines = []
      return
    }
    if (transcriptFile.path === p) transcriptFile.reload()
  }

  function startUpdate() {
    if (isDemo) {
      loadDemoScenario("running")
      return
    }
    if (isRunning) return
    if (diskBlocked) {
      // The notice says why; space may have been freed since the last reading.
      setView("progress")
      runInspect(true)
      return
    }
    if (effectiveInspect && effectiveInspect.tmuxAvailable === false) {
      dismiss()
      Util.execArgv(["omarchy-launch-floating-terminal-with-presentation", "omarchy-update"])
      return
    }
    if (!startProc.running) startProc.running = true
  }

  function openInTerminal() {
    if (recoveredWarning) return
    if (isDemo) {
      ctrlCWhisper = Commons.I18n.t("update.attachedNotice")
      whisperTimer.restart()
      return
    }
    var runId = activeRun && activeRun.runId ? String(activeRun.runId) : ""
    if (!runId) return
    // Come back to the card once the password is in and the terminal detaches.
    if (attention === "auth" && service) {
      service.reopenAfterAuth = true
      service.sawAuthAttention = true
    }
    // Release Exclusive keyboard focus before spawning the terminal.
    dismiss()
    Util.execArgv(["omarchy-update-session", "attach", runId, "--terminal"])
  }

  function detachTerminal() {
    if (isDemo) return
    var runId = activeRun && activeRun.runId ? String(activeRun.runId) : ""
    if (!runId) return
    Util.execArgv(["omarchy-update-session", "detach", runId])
  }

  function submitPromptReply(value) {
    if (!hasInlinePrompt || !activePrompt) return
    var replyVal = String(value !== undefined ? value : "")
    if (isDemo) {
      var applied = UpdateModel.applyDemoPromptReply(demoRunState, demoTranscriptLines, replyVal)
      demoTranscriptLines = applied.transcriptLines
      demoRunState = applied.runState
      Qt.callLater(function() {
        if (root.opened) keyGuard.forceActiveFocus()
      })
      return
    }
    if (sendingReply || replyProc.running) return
    var runId = activeRun && activeRun.runId ? String(activeRun.runId) : ""
    var promptId = activePrompt.id ? String(activePrompt.id) : ""
    if (!runId || !promptId) return
    sendingReply = true
    pendingReplyPromptId = promptId
    replyProc.command = ["omarchy-update-session", "reply", runId, promptId, "--value", replyVal]
    replyProc.running = true
    replyTimeoutTimer.restart()
  }

  function rebootNow() {
    if (isDemo || screenMode !== "reboot") return
    var runId = activeRun && activeRun.runId ? String(activeRun.runId) : ""
    if (!runId) return
    Util.execArgv(["omarchy-update-session", "reboot", runId])
    dismiss()
  }

  function acknowledgeDone() {
    dismiss()
    if (!isDemo && service) service.acknowledge()
  }

  function openReleaseNotes() {
    if (isDemo) return
    Util.execArgv(["xdg-open", "https://github.com/omacom/omarchy/releases/latest"])
  }

  function openHelp() {
    if (isDemo) return
    Util.execArgv(["xdg-open", "https://omarchy.org/discord"])
  }

  function runWarningCommand(cmd) {
    if (isDemo || !cmd) return
    Util.execArgv(["omarchy-launch-floating-terminal-with-presentation", cmd])
    dismiss()
  }

  function activateActionById(actionId) {
    if (actionId === "start" || actionId === "retry") {
      startUpdate()
    } else if (actionId === "changes") {
      root.showChanges = !root.showChanges
      if (root.showChanges && !effectiveInspect) runInspect(false)
    } else if (actionId === "notes") {
      openReleaseNotes()
    } else if (actionId === "recheck") {
      if (isDemo) return
      refreshAfterInspect = true
      runInspect(false)
    } else if (actionId === "terminal") {
      openInTerminal()
    } else if (actionId === "detach") {
      detachTerminal()
    } else if (actionId === "console") {
      toggleView()
    } else if (actionId === "reboot") {
      rebootNow()
    } else if (actionId === "later" || actionId === "close") {
      dismiss()
    } else if (actionId === "done") {
      acknowledgeDone()
    } else if (actionId === "help") {
      openHelp()
    }
  }

  function activateCurrent() {
    if (consoleShown) {
      consoleView.jumpBottom()
      return
    }
    if (!primaryArmed) return
    if (hasInlinePrompt) {
      promptCard.submitSelected()
      return
    }
    if (selectedWarningIndex >= 0 && selectedWarningIndex < actionableWarnings.length) {
      var w = actionableWarnings[selectedWarningIndex]
      if (w && w.cmd) runWarningCommand(w.cmd)
      return
    }
    var actions = currentActions
    if (selectedActionIndex >= 0 && selectedActionIndex < actions.length) {
      activateActionById(actions[selectedActionIndex].id)
    }
  }

  function moveFocus(dx, dy) {
    if (consoleShown) {
      if (dy !== 0) consoleView.scrollByLines(dy)
      return
    }
    if (hasInlinePrompt) {
      if (dx !== 0) promptCard.moveOption(dx)
      else if (dy !== 0) promptCard.moveOption(dy)
      return
    }
    if (dy !== 0) {
      if (showChanges && screenMode === "ready") {
        changesList.contentY = Math.max(0, Math.min(
          Math.max(0, changesList.contentHeight - changesList.height),
          changesList.contentY + dy * Style.space(24)))
        return
      }
      if (actionableWarnings.length > 0 && (screenMode === "warnings" || screenMode === "reboot")) {
        if (dy < 0) {
          if (selectedWarningIndex < 0) selectedWarningIndex = actionableWarnings.length - 1
          else if (selectedWarningIndex > 0) selectedWarningIndex--
        } else {
          if (selectedWarningIndex >= 0 && selectedWarningIndex < actionableWarnings.length - 1)
            selectedWarningIndex++
          else
            selectedWarningIndex = -1
        }
        return
      }
    }
    if (dx !== 0) {
      selectedWarningIndex = -1
      var count = currentActions.length
      var from = selectedActionIndex < 0 && dx < 0 ? 0 : selectedActionIndex
      if (count > 0) chosenActionIndex = (from + dx + count) % count
    }
  }

  function loadDemoScenario(name) {
    root.demoMode = name
    var scenario = UpdateModel.buildDemoScenario(name, Math.floor(Date.now() / 1000))
    root.demoInspect = scenario.inspect
    root.demoRunState = scenario.runState
    root.demoTranscriptLines = scenario.transcriptLines
    if (scenario.view === "console") root.activeView = "console"
  }

  // Arm destructive/primary Enter activation only after the overlay has
  // revealed so an Enter press carried over from omarchy.menu cannot start an
  // unstoppable update by accident.
  Timer {
    id: armTimer
    interval: 220
    repeat: false
    onTriggered: if (root.opened && window.contentRevealed) root.primaryArmed = true
  }

  Timer {
    id: whisperTimer
    interval: 2600
    repeat: false
    onTriggered: root.ctrlCWhisper = ""
  }

  Timer {
    id: replyTimeoutTimer
    interval: 6000
    repeat: false
    onTriggered: {
      root.sendingReply = false
      root.pendingReplyPromptId = ""
      root.ctrlCWhisper = Commons.I18n.t("update.promptSendFailed")
      whisperTimer.restart()
    }
  }

  Timer {
    id: spinnerTimer
    interval: 100
    repeat: true
    running: root.opened && root.isRunning && !root.isExternalCli && !Style.reduceMotion
    onTriggered: root.spinFrame = (root.spinFrame + 1) % 10
  }

  Timer {
    id: clockTimer
    interval: 1000
    repeat: true
    running: root.opened && root.isRunning
    onTriggered: root.nowSec = Math.floor(Date.now() / 1000)
  }

  Process {
    id: fastInspectProc
    command: ["omarchy-update-session", "inspect", "--fast"]
    stdout: StdioCollector { id: fastInspectOutput }
    onRunningChanged: root.syncInspecting()
    onExited: {
      var parsed = root.discardFastInspect ? null : root.parseInspect(fastInspectOutput.text)
      root.discardFastInspect = false
      if (parsed) root.inspectData = UpdateModel.mergeFastInspect(root.inspectData, parsed)
    }
  }

  Process {
    id: fullInspectProc
    command: ["omarchy-update-session", "inspect"]
    stdout: StdioCollector { id: fullInspectOutput }
    onRunningChanged: root.syncInspecting()
    onExited: {
      if (root.discardFullInspect) {
        root.discardFullInspect = false
        if (root.opened) {
          root.runInspect(false)
          return
        }
      } else {
        var parsed = root.parseInspect(fullInspectOutput.text)
        if (parsed) root.inspectData = parsed
      }
      // Only now: both checks read the pacman databases.
      if (root.refreshAfterInspect && root.service) root.service.refresh()
      root.refreshAfterInspect = false
    }
  }

  Process {
    id: startProc
    command: ["omarchy-update-session", "start"]
    stdout: StdioCollector { id: startOutput }
    onExited: {
      var parsed = root.parseInspect(startOutput.text)
      if (parsed && parsed.status === "no_tmux") {
        root.dismiss()
        Util.execArgv(["omarchy-launch-floating-terminal-with-presentation", "omarchy-update"])
        return
      }
      if (root.service && typeof root.service.reloadSessionFiles === "function")
        root.service.reloadSessionFiles()
    }
  }

  Process {
    id: replyProc
    onExited: function(exitCode) {
      if (exitCode !== 0) {
        replyTimeoutTimer.stop()
        root.sendingReply = false
        root.pendingReplyPromptId = ""
        root.ctrlCWhisper = Commons.I18n.t("update.promptSendFailed")
        whisperTimer.restart()
      }
      if (root.service && typeof root.service.reloadSessionFiles === "function")
        root.service.reloadSessionFiles()
    }
  }

  component Notice: BorderSurface {
    id: notice
    property color tint: Commons.Color.warning
    property color textColor: tint
    property bool strong: false
    property string message: ""
    Layout.fillWidth: true
    implicitHeight: noticeText.implicitHeight + Style.spacing.xl * 2
    color: Util.alpha(tint, 0.12)
    borderSpec: Border.flat(tint, Style.normalBorderWidth)
    radius: Style.cornerRadius

    Text {
      id: noticeText
      anchors.fill: parent
      anchors.margins: Style.spacing.xl
      textFormat: Text.PlainText
      text: notice.message
      color: notice.textColor
      font.family: root.fontFamily
      font.pixelSize: Style.font.body
      font.bold: notice.strong
      wrapMode: Text.WordWrap
    }
  }

  component DiskNotice: Notice {
    tint: Commons.Color.urgent
    message: "\u2717  " + Commons.I18n.t("update.lowDisk")
      .arg(UpdateModel.formatGiB(root.effectiveInspect && root.effectiveInspect.diskRequiredBytes ? root.effectiveInspect.diskRequiredBytes : 10 * 1024 * 1024 * 1024, Commons.I18n.formatNumber))
      .arg(UpdateModel.formatGiB(root.effectiveInspect && root.effectiveInspect.diskFreeBytes >= 0 ? root.effectiveInspect.diskFreeBytes : 0, Commons.I18n.formatNumber))
  }

  readonly property string tailTranscriptPath: root.opened && !root.isDemo && root.consoleShown && root.activeRun && root.activeRun.transcriptTailPath
    ? String(root.activeRun.transcriptTailPath)
    : ""
  readonly property string externalTranscriptPath: root.opened && !root.isDemo && root.consoleShown && root.activeRun && !root.activeRun.transcriptTailPath && root.activeRun.transcriptPath
    ? String(root.activeRun.transcriptPath)
    : ""

  onExternalTranscriptPathChanged: {
    if (externalTranscriptPath !== "") {
      externalTailDebounce.stop()
      externalTailProc.running = true
    } else {
      externalTailDebounce.stop()
    }
  }

  // Bounded 64 KiB tail files (GUI runs and recovered unsafe runs) load directly.
  FileView {
    id: transcriptFile
    path: root.tailTranscriptPath
    watchChanges: path !== ""
    printErrors: false
    onLoaded: root.transcriptLines = UpdateModel.parseTranscriptLines(text(), 800)
    onFileChanged: if (!transcriptReloadDebounce.running) transcriptReloadDebounce.start()
  }

  Timer {
    id: transcriptReloadDebounce
    interval: 150
    repeat: false
    onTriggered: if (transcriptFile.path !== "") transcriptFile.reload()
  }

  // Live terminal logs (/tmp/omarchy-update.log) can grow to many megabytes, so
  // watch without loading into QML memory and read only the trailing 64 KiB.
  FileView {
    id: externalTranscriptWatch
    path: root.externalTranscriptPath
    preload: false
    watchChanges: path !== ""
    printErrors: false
    onFileChanged: if (!externalTailDebounce.running) externalTailDebounce.start()
  }

  Timer {
    id: externalTailDebounce
    interval: 150
    repeat: false
    onTriggered: if (root.externalTranscriptPath !== "") externalTailProc.running = true
  }

  Process {
    id: externalTailProc
    command: ["tail", "-c", "65536", root.externalTranscriptPath]
    stdout: StdioCollector { id: externalTailOut; waitForEnd: true }
    onExited: function(exitCode) {
      if (exitCode === 0 && root.externalTranscriptPath !== "") {
        root.transcriptLines = UpdateModel.parseTranscriptLines(externalTailOut.text, 800)
      }
    }
  }

  OverlayWindow {
    id: window
    shown: root.opened && !root.authPopupActive
    WlrLayershell.namespace: "omarchy-system-update"

    onContentRevealedChanged: {
      if (contentRevealed && root.opened) {
        if (!armTimer.running) root.primaryArmed = true
        Qt.callLater(function() {
          if (root.opened) keyGuard.forceActiveFocus()
        })
      }
    }

    Rectangle {
      anchors.fill: parent
      color: Commons.Color.menu.scrim
      opacity: card.shown

      MouseArea {
        anchors.fill: parent
        onClicked: root.dismiss()
      }
    }

    PanelKeyCatcher {
      id: keyCatcher
      anchors.fill: parent

      onCloseRequested: root.dismiss()
      onMoveRequested: function(dx, dy) { root.moveFocus(dx, dy) }
      onTabRequested: function(dir) {
        if (root.consoleShown) root.toggleView()
        else if (root.hasInlinePrompt) promptCard.moveOption(dir)
        else root.moveFocus(dir, 0)
      }
      // Only Return/Enter activates destructive/primary actions; Space is ignored on start/reboot.
      onReturnRequested: root.activateCurrent()
      onTextKey: function(t, modifiers) {
        if (modifiers & Qt.ControlModifier) return
        if (!root.consoleShown && root.hasInlinePrompt) {
          if (promptCard.isConfirm && (t === "y" || t === "Y" || t === "n" || t === "N")) {
            if (root.primaryArmed) promptCard.submitByKey(t)
            return
          }
          if (promptCard.isChoice && t >= "0" && t <= "9") {
            if (root.primaryArmed) promptCard.submitByKey(t)
            return
          }
        }
        if (t === "c" || t === "C") {
          root.toggleView()
        } else if (t === "t" || t === "T") {
          if ((root.isRunning && !root.isExternalCli) || root.screenMode === "failed" || root.screenMode === "unsafe")
            root.openInTerminal()
        } else if (t === "d" || t === "D") {
          if (root.isAttached && !root.isExternalCli) root.detachTerminal()
        } else if (t === "p" || t === "P") {
          if (root.activeView === "progress" && root.screenMode === "ready")
            root.activateActionById("changes")
        } else if (t === "n" || t === "N") {
          if (root.activeView === "progress" && (root.screenMode === "ready" || root.screenMode === "uptodate"))
            root.openReleaseNotes()
        } else if (t === "r") {
          // `r` ONLY refreshes; it never triggers reboot or retry.
          if (root.activeView === "progress" && (root.screenMode === "uptodate" || root.screenMode === "check_error" || root.screenMode === "blocked"))
            root.activateActionById("recheck")
        } else if (t === "g" && root.consoleShown) {
          consoleView.jumpTop()
        } else if (t === "G" && root.consoleShown) {
          consoleView.jumpBottom()
        }
      }

      // Focused child inside PanelKeyCatcher so keyGuard intercepts auto-repeat
      // Return, Ctrl+C, and Console paging FIRST; unhandled keys propagate up
      // to PanelKeyCatcher normally.
      Item {
        id: keyGuard
        anchors.fill: parent
        focus: true
        Keys.onPressed: function(event) {
          if (event.isAutoRepeat && (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)) {
            event.accepted = true
            return
          }
          if ((event.modifiers & Qt.ControlModifier) && event.key === Qt.Key_C) {
            if (root.isRunning) {
              root.ctrlCWhisper = Commons.I18n.t("update.ctrlCHint")
              whisperTimer.restart()
            }
            event.accepted = true
            return
          }
          if (root.consoleShown) {
            if ((event.modifiers & Qt.ControlModifier) && event.key === Qt.Key_D) {
              consoleView.scrollHalfPage(1)
              event.accepted = true
              return
            }
            if ((event.modifiers & Qt.ControlModifier) && event.key === Qt.Key_U) {
              consoleView.scrollHalfPage(-1)
              event.accepted = true
              return
            }
            if (event.key === Qt.Key_PageDown) {
              consoleView.scrollHalfPage(1)
              event.accepted = true
              return
            }
            if (event.key === Qt.Key_PageUp) {
              consoleView.scrollHalfPage(-1)
              event.accepted = true
              return
            }
          }
        }

      // One fixed-size card shared by both Progress and Console views.
      BorderSurface {
        id: card
        anchors.centerIn: parent
        width: Math.min(Style.space(660), Math.max(Style.space(420), parent.width - Style.gapsOut * 6))
        height: Math.min(Style.space(520), Math.max(Style.space(360), parent.height - Style.gapsOut * 6))
        color: Commons.Color.popups.background
        borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Math.max(1, Style.space(2)))
        padding: Style.spacing.panelPadding
        radius: Style.cornerRadius

        property real shown: root.opened ? 1 : 0
        Behavior on shown {
          id: cardReveal
          NumberAnimation {
            duration: Style.duration(cardReveal.targetValue > 0 ? 180 : 120)
            easing.type: Easing.Bezier
            easing.bezierCurve: Style.easeOut
          }
        }
        opacity: shown
        transform: Scale {
          origin.x: card.width / 2
          origin.y: card.height / 2
          xScale: 0.97 + 0.03 * card.shown
          yScale: 0.97 + 0.03 * card.shown
        }

        MouseArea {
          anchors.fill: parent
          acceptedButtons: Qt.AllButtons
        }

        ColumnLayout {
          anchors.fill: parent
          anchors.topMargin: card.contentTopInset
          anchors.rightMargin: card.contentRightInset
          anchors.bottomMargin: card.contentBottomInset
          anchors.leftMargin: card.contentLeftInset
          spacing: Style.spacing.panelGap

          // Header: Omarchy hero + aligned channel badge & Progress | Console switch.
          PanelHero {
            Layout.fillWidth: true
            title: root.heroTitle
            meta: root.heroMeta
            detail: ""
            foreground: root.fg
            fontFamily: root.fontFamily
            iconComponent: Component {
              Text {
                textFormat: Text.PlainText
                text: "\ue900"
                font.family: "omarchy"
                font.pixelSize: Style.font.display
                color: root.heroIconColor
              }
            }
            trailingControl: Component {
              Row {
                spacing: Style.spacing.md

                BorderSurface {
                  visible: root.heroDetail !== ""
                  anchors.verticalCenter: parent.verticalCenter
                  implicitWidth: channelBadgeText.implicitWidth + Style.space(18)
                  implicitHeight: switchBox.implicitHeight
                  color: "transparent"
                  borderSpec: Border.controlSpec("normal", root.fg, Commons.Color.accent)
                  radius: Style.cornerRadius

                  Text {
                    id: channelBadgeText
                    anchors.centerIn: parent
                    textFormat: Text.PlainText
                    text: root.heroDetail
                    color: root.dim
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.caption
                    font.bold: true
                    font.letterSpacing: 0.8
                  }
                }

                BorderSurface {
                  id: switchBox
                  visible: !root.isExternalCli && root.hasConsole
                  anchors.verticalCenter: parent.verticalCenter
                  implicitWidth: switchRow.implicitWidth + Style.space(4)
                  implicitHeight: switchRow.implicitHeight + Style.space(4)
                  color: Style.normalFillFor(root.fg, Commons.Color.accent)
                  borderSpec: Border.controlSpec("normal", root.fg, Commons.Color.accent)
                  radius: Style.cornerRadius

                  Row {
                    id: switchRow
                    anchors.centerIn: parent
                    spacing: Style.space(2)

                    Repeater {
                      model: [
                        { id: "progress", label: Commons.I18n.t("update.tabProgress") },
                        { id: "console", label: Commons.I18n.t("update.tabConsole") }
                      ]

                      BorderSurface {
                        required property var modelData
                        readonly property bool isActive: root.activeView === modelData.id
                        implicitWidth: tabLabel.implicitWidth + Style.space(18)
                        implicitHeight: tabLabel.implicitHeight + Style.space(10)
                        color: isActive ? Style.selectedFillFor(root.fg, Commons.Color.accent) : "transparent"
                        borderSpec: isActive
                          ? Border.flat(Commons.Color.accent, Style.normalBorderWidth)
                          : Border.none()
                        radius: Style.cornerRadius

                        Text {
                          id: tabLabel
                          anchors.centerIn: parent
                          textFormat: Text.PlainText
                          text: modelData.label
                          color: isActive ? Commons.Color.accent : root.dim
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.caption
                          font.bold: isActive
                        }

                        MouseArea {
                          anchors.fill: parent
                          cursorShape: Qt.PointingHandCursor
                          onClicked: root.setView(modelData.id)
                        }
                      }
                    }
                  }
                }
              }
            }
          }

          PanelSeparator {
            Layout.fillWidth: true
          }

          // Main body: instant swap between Progress view and Console view.
          Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true

            // ---------- PROGRESS VIEW ----------
            ColumnLayout {
              id: progressPane
              anchors.fill: parent
              visible: !root.consoleShown
              spacing: Style.spacing.panelGap

              // 1. Checking state
              Item {
                visible: root.screenMode === "checking"
                Layout.fillWidth: true
                Layout.fillHeight: true

                Text {
                  anchors.centerIn: parent
                  textFormat: Text.PlainText
                  text: Commons.I18n.t("update.checking")
                  color: root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                }
              }

              // 2. Pre-flight: Ready / Up-to-date / Check error / Blocked
              ColumnLayout {
                visible: root.screenMode === "ready" || root.screenMode === "uptodate" || root.screenMode === "check_error" || root.screenMode === "blocked"
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: Style.spacing.xxl

                // Concise summary line (zero green-checkmark clutter).
                ColumnLayout {
                  Layout.fillWidth: true
                  spacing: Style.spacing.sm

                  Text {
                    Layout.fillWidth: true
                    textFormat: Text.PlainText
                    color: root.pendingMode === "check_error" ? Commons.Color.warning : root.fg
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.subtitle
                    font.bold: true
                    wrapMode: Text.WordWrap
                    text: {
                      if (root.pendingMode === "checking") return Commons.I18n.t("update.checking")
                      if (root.pendingMode === "check_error") return Commons.I18n.t("update.checkFailed")
                      if (root.pendingMode === "uptodate") {
                        var ago = root.service && root.service.lastCheckedMs > 0
                          ? UpdateModel.formatAgo(root.service.lastCheckedMs, Commons.I18n.t, Commons.I18n.formatNumber)
                          : ""
                        var suffix = ago !== "" ? Commons.I18n.t("update.checkedAgo").arg(ago) : Commons.I18n.t("update.checkedJustNow")
                        return Commons.I18n.t("update.upToDate") + "  \u00b7  " + suffix
                      }
                      var bits = []
                      var commits = root.effectiveInspect ? (root.effectiveInspect.devCommits || 0) : 0
                      var pkgs = root.effectiveInspect ? (root.effectiveInspect.packageCount || 0) : 0
                      if (commits > 0) bits.push(Commons.I18n.tn("update.commitsCount", commits).arg(Commons.I18n.formatNumber(commits)))
                      if (pkgs > 0) bits.push(Commons.I18n.tn("update.packagesCount", pkgs).arg(Commons.I18n.formatNumber(pkgs)))
                      if (bits.length === 0) return Commons.I18n.t("bar.pendingUpdates")
                      if (root.screenMode === "blocked") return bits.join(" \u00b7 ")
                      return Commons.I18n.t("update.readySummary").arg(bits.join(" \u00b7 "))
                    }
                  }

                  Text {
                    readonly property int aur: root.effectiveInspect ? (root.effectiveInspect.aurInstalled || 0) : 0
                    visible: aur > 0 && (root.screenMode === "ready" || root.screenMode === "uptodate")
                    Layout.fillWidth: true
                    textFormat: Text.PlainText
                    text: Commons.I18n.tn("update.aurAlsoChecked", aur).arg(Commons.I18n.formatNumber(aur))
                    color: root.dim
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.bodySmall
                  }

                  Text {
                    visible: root.screenMode === "ready"
                    Layout.fillWidth: true
                    textFormat: Text.PlainText
                    text: Commons.I18n.t("update.cannotStop")
                    color: root.dim
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.bodySmall
                  }
                }

                // Failing / cautionary pre-flight checks ONLY.
                ColumnLayout {
                  Layout.fillWidth: true
                  spacing: Style.spacing.md
                  visible: root.diskBlocked || !root.isOnline || root.lowBattery
                    || (root.effectiveInspect && root.effectiveInspect.snapperStatus === "unconfigured")

                  DiskNotice { visible: root.diskBlocked }

                  Notice {
                    visible: !root.isOnline
                    message: "!  " + Commons.I18n.t("update.offline")
                  }

                  Notice {
                    visible: root.lowBattery
                    message: "!  " + Commons.I18n.t("update.lowBattery").arg(Commons.I18n.formatNumber(root.batteryPercent))
                  }

                  Notice {
                    visible: !!(root.effectiveInspect && root.effectiveInspect.snapperStatus === "unconfigured")
                    message: "!  " + Commons.I18n.t("update.noSnapshotReady")
                  }
                }

                // Expandable "What's changing" monospace column table (behind `p`).
                BorderSurface {
                  visible: root.showChanges && root.screenMode === "ready"
                  Layout.fillWidth: true
                  Layout.fillHeight: true
                  color: Util.alpha(Commons.Color.background, 0.45)
                  borderSpec: Border.controlSpec("normal", root.fg, Commons.Color.accent)
                  radius: Style.cornerRadius

                  readonly property var pkgs: (root.effectiveInspect && Array.isArray(root.effectiveInspect.packages))
                    ? root.effectiveInspect.packages : []
                  readonly property var colWidths: UpdateModel.computePackageColumnWidths(pkgs)

                  ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Style.spacing.xl
                    spacing: Style.spacing.md

                    Text {
                      textFormat: Text.PlainText
                      text: Commons.I18n.t("update.whatsChanging").toUpperCase()
                      color: root.dim
                      font.family: root.fontFamily
                      font.pixelSize: Style.font.caption
                      font.bold: true
                      font.letterSpacing: 1.2
                    }

                    ListView {
                      id: changesList
                      Layout.fillWidth: true
                      Layout.fillHeight: true
                      clip: true
                      model: parent.parent.pkgs
                      spacing: Style.space(3)
                      boundsBehavior: Flickable.StopAtBounds

                      delegate: Text {
                        required property var modelData
                        width: changesList.width
                        textFormat: Text.PlainText
                        LayoutMirroring.enabled: false
                        text: UpdateModel.formatPackageRow(modelData, changesList.parent.parent.colWidths.name, changesList.parent.parent.colWidths.old)
                        color: (modelData && (modelData.name === "omarchy" || modelData.name === "omarchy-dev" || modelData.name === "linux" || modelData.name === "hyprland"))
                          ? Commons.Color.accent
                          : root.fg
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.bodySmall
                        elide: Text.ElideRight
                      }

                      WheelScroll { flickable: changesList }
                    }

                    Text {
                      visible: parent.parent.pkgs.length === 0
                      textFormat: Text.PlainText
                      text: root.inspecting
                        ? Commons.I18n.t("update.loadingChanges")
                        : Commons.I18n.t("update.noPackageDetails")
                      color: root.dim
                      font.family: root.fontFamily
                      font.pixelSize: Style.font.bodySmall
                    }
                  }
                }

                Item {
                  visible: !(root.showChanges && root.screenMode === "ready")
                  Layout.fillHeight: true
                }
              }

              // 3. Running / Attention / Complete / Warnings / Reboot / Failed / Unsafe
              ColumnLayout {
                visible: root.screenMode === "running" || root.screenMode === "attention"
                  || root.screenMode === "reboot" || root.screenMode === "warnings"
                  || root.screenMode === "done" || root.screenMode === "failed"
                  || root.screenMode === "unsafe"
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: Style.spacing.xxl

                // Status callout: unsafe boot, attached in a terminal, or a
                // question only the terminal can answer.
                Notice {
                  readonly property bool unsafe: root.screenMode === "unsafe"
                  readonly property bool asking: root.screenMode === "attention" && !root.isAttached
                  visible: unsafe || root.isAttached || (asking && !root.hasInlinePrompt)
                  tint: unsafe ? Commons.Color.urgent : asking ? Commons.Color.warning : Commons.Color.accent
                  textColor: unsafe || asking ? tint : root.fg
                  strong: unsafe || asking
                  message: {
                    if (unsafe) {
                      if (!root.hasConsole) {
                        return root.activeRun.bootUnverified ? Commons.I18n.t("update.bootPending") : Commons.I18n.t("update.initramfsPending")
                      }
                      return root.activeRun && root.activeRun.bootUnverified === true
                        ? "\u2717  " + Commons.I18n.t("update.bootUnverifiedBody")
                        : "!  " + Commons.I18n.t("update.initramfsWarningBody")
                    }
                    if (!asking) return "\u00b7  " + Commons.I18n.t("update.attachedNotice")
                    if (root.attention === "auth_popup") return "\u00b7  " + Commons.I18n.t("update.attentionAuthPopup")
                    if (root.attention === "auth") return "!  " + Commons.I18n.t("update.attentionAuth")
                    if (root.attention === "conflict") return "!  " + Commons.I18n.t("update.attentionConflict")
                    return "!  " + Commons.I18n.t("update.attentionPrompt")
                  }
                }

                // A retry refused for disk space says so here.
                DiskNotice {
                  visible: root.diskBlocked && (root.screenMode === "failed" || root.screenMode === "unsafe")
                }

                // Compact current-stage line while an inline prompt card is active
                // (stays well within minimum 420px card width in any locale).
                RowLayout {
                  visible: root.hasInlinePrompt
                  Layout.fillWidth: true
                  spacing: Style.spacing.md

                  readonly property string curStageId: (root.activeRun && root.activeRun.phase) ? String(root.activeRun.phase) : "packages"
                  readonly property int curStageNum: {
                    for (var i = 0; i < UpdateModel.STAGES.length; i++) {
                      if (UpdateModel.STAGES[i].id === curStageId) return i + 1
                    }
                    return 2
                  }

                  Text {
                    textFormat: Text.PlainText
                    text: UpdateModel.stageGlyph("running", root.spinFrame, Style.reduceMotion)
                    color: Commons.Color.accent
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.caption
                    font.bold: true
                  }

                  Text {
                    Layout.fillWidth: true
                    textFormat: Text.PlainText
                    text: UpdateModel.stageLabel(parent.curStageId, Commons.I18n.t)
                      + " \u00b7 " + Commons.I18n.formatNumber(parent.curStageNum) + "/" + Commons.I18n.formatNumber(UpdateModel.STAGES.length)
                    color: root.fg
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.caption
                    font.bold: true
                    elide: Text.ElideRight
                  }
                }

                // Inline native interactive prompt card (pacman conflicts, provider choices, migrations).
                PromptCard {
                  id: promptCard
                  visible: root.hasInlinePrompt
                  Layout.fillWidth: true
                  Layout.fillHeight: !!(root.activePrompt && root.activePrompt.kind === "choice")
                  promptData: root.activePrompt
                  sending: root.sendingReply
                  fontFamily: root.fontFamily
                  onReplySubmitted: function(val) {
                    root.submitPromptReply(val)
                  }
                }

                // 5-stage vertical monospace text checklist (true Omarchy aesthetic).
                ColumnLayout {
                  visible: !root.hasInlinePrompt
                  Layout.fillWidth: true
                  spacing: Style.spacing.md

                  Repeater {
                    model: UpdateModel.STAGES

                    ColumnLayout {
                      required property var modelData
                      Layout.fillWidth: true
                      spacing: Style.spacing.xs

                      readonly property var st: (root.activeRun && root.activeRun.stages && root.activeRun.stages[modelData.id])
                        ? root.activeRun.stages[modelData.id]
                        : ({ status: "pending", durationSec: 0, startedAt: 0 })
                      readonly property string stStatus: String(st.status || "pending")
                      readonly property bool isCurrent: stStatus === "running"
                      readonly property int elapsedSec: isCurrent && st.startedAt > 0
                        ? Math.max(0, root.nowSec - st.startedAt)
                        : (st.durationSec || 0)
                      readonly property string counterText: (modelData.id === "packages" && isCurrent && root.activeRun && root.activeRun.counter)
                        ? (Commons.I18n.formatNumber(root.activeRun.counter.current) + "/" + Commons.I18n.formatNumber(root.activeRun.counter.total))
                        : ""

                      RowLayout {
                        Layout.fillWidth: true
                        spacing: Style.spacing.xl

                        Text {
                          Layout.preferredWidth: Style.space(18)
                          horizontalAlignment: Text.AlignHCenter
                          textFormat: Text.PlainText
                          text: UpdateModel.stageGlyph(stStatus, root.spinFrame, Style.reduceMotion)
                          color: stStatus === "failed"
                            ? Commons.Color.urgent
                            : stStatus === "warning"
                              ? Commons.Color.warning
                              : isCurrent
                                ? Commons.Color.accent
                                : root.dim
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.body
                          font.bold: isCurrent || stStatus === "failed" || stStatus === "warning"
                        }

                        Text {
                          Layout.fillWidth: true
                          textFormat: Text.PlainText
                          text: UpdateModel.stageLabel(modelData.id, Commons.I18n.t) + (counterText !== "" ? ("  " + counterText) : "")
                          color: stStatus === "failed"
                            ? Commons.Color.urgent
                            : stStatus === "warning"
                              ? Commons.Color.warning
                              : isCurrent
                                ? root.fg
                                : root.dim
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.body
                          font.bold: isCurrent || stStatus === "failed"
                        }

                        Text {
                          visible: elapsedSec > 0 && (stStatus === "done" || stStatus === "warning" || stStatus === "failed" || isCurrent)
                          textFormat: Text.PlainText
                          text: UpdateModel.formatDuration(elapsedSec, Commons.I18n.t, Commons.I18n.formatNumber)
                          color: isCurrent ? Commons.Color.accent : root.dim
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.caption
                        }
                      }

                      // 1-line dim live activity ticker directly under the running stage.
                      Text {
                        visible: isCurrent && !!(root.activeRun && root.activeRun.ticker)
                        Layout.fillWidth: true
                        Layout.leftMargin: Style.space(28)
                        LayoutMirroring.enabled: false
                        textFormat: Text.PlainText
                        text: root.activeRun && root.activeRun.ticker ? String(root.activeRun.ticker) : ""
                        color: root.dim
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.bodySmall
                        elide: Text.ElideRight

                        MouseArea {
                          anchors.fill: parent
                          cursorShape: Qt.PointingHandCursor
                          onClicked: root.setView("console")
                        }
                      }
                    }
                  }
                }

                // Merged reboot reasons box (only when safe to reboot).
                BorderSurface {
                  visible: root.screenMode === "reboot"
                  Layout.fillWidth: true
                  implicitHeight: rebootCol.implicitHeight + Style.spacing.xl * 2
                  color: Style.normalFillFor(root.fg, Commons.Color.accent)
                  borderSpec: Border.controlSpec("normal", root.fg, Commons.Color.accent)
                  radius: Style.cornerRadius

                  ColumnLayout {
                    id: rebootCol
                    anchors.fill: parent
                    anchors.margins: Style.spacing.xl
                    spacing: Style.spacing.xs

                    Repeater {
                      model: root.rebootReasons
                      Text {
                        required property string modelData
                        Layout.fillWidth: true
                        textFormat: Text.PlainText
                        text: "\u00b7  " + UpdateModel.rebootReasonLabel(modelData, Commons.I18n.t)
                        color: root.fg
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.bodySmall
                      }
                    }
                  }
                }

                // Actionable non-fatal warnings (mise / AUR / snapshot).
                ColumnLayout {
                  visible: root.actionableWarnings.length > 0 && (root.screenMode === "warnings" || root.screenMode === "reboot")
                  Layout.fillWidth: true
                  spacing: Style.spacing.sm

                  Repeater {
                    model: root.actionableWarnings

                    BorderSurface {
                      required property int index
                      required property var modelData
                      readonly property bool selected: root.selectedWarningIndex === index
                      Layout.fillWidth: true
                      implicitHeight: warnRow.implicitHeight + Style.spacing.lg * 2
                      color: selected ? Style.hoverFillFor(Commons.Color.warning, Commons.Color.warning) : Util.alpha(Commons.Color.warning, 0.08)
                      borderSpec: Border.flat(selected ? Commons.Color.warning : Util.alpha(Commons.Color.warning, 0.5), Style.normalBorderWidth)
                      radius: Style.cornerRadius

                      RowLayout {
                        id: warnRow
                        anchors.fill: parent
                        anchors.margins: Style.spacing.lg
                        spacing: Style.spacing.md

                        Text {
                          Layout.fillWidth: true
                          textFormat: Text.PlainText
                          text: "!  " + modelData.label
                          color: Commons.Color.warning
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.bodySmall
                          elide: Text.ElideRight
                        }

                        Text {
                          visible: modelData.cmd !== ""
                          textFormat: Text.PlainText
                          text: modelData.cmd
                          color: selected ? root.fg : root.dim
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.caption
                        }
                      }

                      MouseArea {
                        anchors.fill: parent
                        enabled: modelData.cmd !== ""
                        cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                        onClicked: root.runWarningCommand(modelData.cmd)
                      }
                    }
                  }
                }

                // Inline failure evidence (last ~8 log lines) when failed.
                BorderSurface {
                  visible: root.screenMode === "failed"
                  Layout.fillWidth: true
                  Layout.fillHeight: true
                  color: Util.alpha(Commons.Color.urgent, 0.08)
                  borderSpec: Border.flat(Util.alpha(Commons.Color.urgent, 0.7), Style.normalBorderWidth)
                  radius: Style.cornerRadius

                  ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Style.spacing.xl
                    spacing: Style.spacing.sm

                    Text {
                      textFormat: Text.PlainText
                      text: Commons.I18n.t("update.failedDuring").arg(
                        UpdateModel.stageLabel(root.activeRun ? root.activeRun.failedStage : "packages", Commons.I18n.t))
                      color: Commons.Color.urgent
                      font.family: root.fontFamily
                      font.pixelSize: Style.font.body
                      font.bold: true
                    }

                    Flickable {
                      Layout.fillWidth: true
                      Layout.fillHeight: true
                      clip: true
                      contentHeight: failTail.implicitHeight
                      boundsBehavior: Flickable.StopAtBounds

                      Text {
                        id: failTail
                        width: parent.width
                        LayoutMirroring.enabled: false
                        textFormat: Text.PlainText
                        text: {
                          var lines = (root.activeRun && Array.isArray(root.activeRun.tailLines))
                            ? root.activeRun.tailLines.slice(-8) : []
                          return lines.join("\n")
                        }
                        color: root.fg
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.caption
                        wrapMode: Text.WrapAtWordBoundaryOrAnywhere
                      }
                    }
                  }
                }

                // Calm completion duration summary.
                Text {
                  visible: root.screenMode === "done"
                  Layout.fillWidth: true
                  textFormat: Text.PlainText
                  text: {
                    var elapsed = (root.activeRun && root.activeRun.startedAt && root.activeRun.finishedAt)
                      ? Math.max(1, root.activeRun.finishedAt - root.activeRun.startedAt) : 0
                    return elapsed > 0
                      ? Commons.I18n.t("update.completedIn").arg(UpdateModel.formatDuration(elapsed, Commons.I18n.t, Commons.I18n.formatNumber))
                      : Commons.I18n.t("update.upToDate")
                  }
                  color: root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.bodySmall
                }

                Item {
                  visible: root.screenMode !== "failed" && !(root.hasInlinePrompt && root.activePrompt && root.activePrompt.kind === "choice")
                  Layout.fillHeight: true
                }
              }
            }

            // ---------- CONSOLE VIEW ----------
            ColumnLayout {
              anchors.fill: parent
              visible: root.consoleShown
              spacing: Style.spacing.panelGap

              Notice {
                visible: root.isExternalCli
                tint: Commons.Color.accent
                textColor: root.fg
                message: "\u00b7  " + Commons.I18n.t("update.externalCliNotice")
              }

              ConsoleView {
                id: consoleView
                Layout.fillWidth: true
                Layout.fillHeight: true
                lines: root.effectiveTranscript
                followTail: root.followTail
                running: root.isRunning
                hasRun: root.hasRun
                statusWhisper: root.ctrlCWhisper
                fontFamily: root.fontFamily
                onFollowChanged: function(following) {
                  root.followTail = following
                  root.saveUiState(root.opened)
                }
              }
            }
          }

          PanelSeparator {
            Layout.fillWidth: true
          }

          // Action bar + key hints footer.
          ColumnLayout {
            Layout.fillWidth: true
            spacing: Style.spacing.md

            RowLayout {
              Layout.fillWidth: true
              spacing: Style.spacing.md

              Repeater {
                model: root.currentActions

                Button {
                  required property int index
                  required property var modelData
                  readonly property bool focusedBtn: !root.consoleShown && !root.hasInlinePrompt && root.selectedWarningIndex < 0 && root.selectedActionIndex === index
                  text: modelData.label
                  bordered: true
                  selected: modelData.primary
                  hasCursor: focusedBtn
                  foreground: modelData.primary ? Commons.Color.accent : root.fg
                  accent: Commons.Color.accent
                  fontFamily: root.fontFamily
                  onClicked: {
                    root.chosenActionIndex = index
                    root.activateActionById(modelData.id)
                  }
                }
              }

              Item { Layout.fillWidth: true }

              Text {
                visible: root.ctrlCWhisper !== "" && !root.consoleShown
                textFormat: Text.PlainText
                text: root.ctrlCWhisper
                color: Commons.Color.warning
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
              }
            }

            Text {
              Layout.fillWidth: true
              textFormat: Text.PlainText
              text: root.footerHints
              color: root.dim
              font.family: root.fontFamily
              font.pixelSize: Style.font.caption
              elide: Text.ElideRight
            }
          }
        }
      }
      }
    }
  }
}
