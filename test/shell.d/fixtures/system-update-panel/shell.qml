import QtQuick
import QtQuick.Window
import QtTest
import Quickshell
import Quickshell.Io
import qs
import qs.Commons

// Drives the real Service.qml and UpdatePanel.qml with stub commands. Each step
// acts, waits for a condition, then checks; a condition that never comes true
// fails the run by the step's name.
ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string pluginUrl: "file://" + rootPath + "/shell/plugins/services/system-update/"
  readonly property string stubDir: Quickshell.env("OMARCHY_QML_TEST_STUB_DIR")
  readonly property string sessionDir: Quickshell.env("XDG_RUNTIME_DIR") + "/omarchy-update"

  property var service: null
  property var panel: null
  property var updateProc: null
  property var syncTimer: null
  property var armTimer: null
  property var passed: []
  property var failures: []
  property var modes: []
  // Set until the service has read the last published run.
  property int awaitedSeq: 0
  property int seq: 0
  property int summons: 0
  property var lastSummon: ({})
  property int mark: 0
  property int stepIndex: -1
  property double stepStart: 0
  property double startedAt: Date.now()
  property bool finished: false

  component TextFile: FileView {
    preload: false
    blockAllReads: true
    blockWrites: true
    atomicWrites: true
    printErrors: false
  }

  TextFile { id: resultFile; path: Quickshell.env("OMARCHY_QML_TEST_RESULT") }
  TextFile { id: callsFile; path: root.stubDir + "/calls" }
  TextFile { id: fastFile; path: root.stubDir + "/fast.json" }
  TextFile { id: fullFile; path: root.stubDir + "/full.json" }
  TextFile { id: holdFile; path: root.stubDir + "/hold-full" }
  TextFile { id: terminalLog; path: root.stubDir + "/terminal.log" }
  TextFile { id: statusFile; path: root.stubDir + "/status.json" }
  TextFile { id: stateFile; path: root.sessionDir + "/current.json" }
  TextFile { id: uiStateFile; path: root.sessionDir + "/ui-state.json" }
  TextFile { id: panelSource; path: root.rootPath + "/shell/plugins/services/system-update/UpdatePanel.qml" }

  TestEvent { id: keys }
  Item { id: host }

  QtObject {
    id: mockShell
    property var pluginRegistry: QtObject { function inBar(id) { return false } }
    property string defaultBarId: "omarchy.bar"
    property string activeBarId: "omarchy.bar"
    property var shellConfig: ({})
    property bool pluginReloading: false
    function summon(id, payload) {
      root.summons++
      root.lastSummon = JSON.parse(payload)
      root.panel.open(payload)
      return true
    }
    function hide(id) {
      root.panel.close()
      return true
    }
    function isPluginOpen(id) { return !!root.panel && root.panel.opened }
  }

  Connections {
    target: root.panel
    // Once every handler has run: a mode replaced in the same turn never shows.
    function onScreenModeChanged() { Qt.callLater(root.modeSettled) }
  }

  function modeSettled() { modes.push(panel.screenMode) }
  function settledOn(mode) { return panel.screenMode === mode && modes[modes.length - 1] === mode }

  function calls() {
    callsFile.reload()
    var text = callsFile.text().trim()
    return text ? text.split("\n") : []
  }

  function count(call) {
    return calls().filter(function(line) { return line === call }).length
  }

  function check(condition, message, detail) {
    if (condition) passed.push(message)
    else failures.push(detail === undefined ? message : message + " (" + detail + ")")
  }

  function press(key) { keys.keyClick(key, Qt.NoModifier, 0) }
  function type(text) { keys.keyClickChar(text, Qt.NoModifier, 0) }
  function pressEnter() { press(Qt.Key_Return) }
  function pressEscape() { press(Qt.Key_Escape) }

  function actionIds() {
    return panel.currentActions.map(function(action) { return action.id }).join(" ")
  }

  function panelContent() {
    for (var i = 0; i < panel.data.length; i++) {
      if (panel.data[i] && "contentRevealed" in panel.data[i]) return panel.data[i].contentItem
    }
    throw new Error("UpdatePanel.qml has its window")
  }

  // On screen with the arm delay over, and the keyboard with it.
  function ready(mode) {
    if (!panel.opened || panel.screenMode !== mode || !panel.primaryArmed) return false
    var view = panelContent().Window.window
    return !!view && view.active && !!view.activeFocusItem && view.activeFocusItem !== view.contentItem
  }

  function showsText(text) {
    function visit(item) {
      if (!item.visible) return false
      if (typeof item.text === "string" && item.text.indexOf(text) !== -1) return true
      for (var i = 0; i < item.children.length; i++) {
        if (visit(item.children[i])) return true
      }
      return false
    }
    return visit(panelContent())
  }

  function findItem(predicate) {
    function visit(item) {
      if (!item || !item.visible) return null
      if (predicate(item)) return item
      var children = item.children || []
      for (var i = 0; i < children.length; i++) {
        var found = visit(children[i])
        if (found) return found
      }
      return null
    }
    return visit(panelContent())
  }

  function clickItem(item) {
    keys.mouseClick(item, item.width / 2, item.height / 2, Qt.LeftButton, Qt.NoModifier, 0)
  }

  function findActionButton(label) {
    return findItem(function(item) {
      return typeof item.bordered === "boolean" && typeof item.clicked === "function"
        && item.text === label && item.width > 0 && item.height > 0
    })
  }

  function findPromptOption(value) {
    return findItem(function(item) {
      return !!item.modelData && item.modelData.value === value
        && typeof item.isSelected === "boolean" && typeof item.isHovered === "boolean"
        && item.width > 0 && item.height > 0
    })
  }

  function findWarningCard(cmd) {
    return findItem(function(item) {
      return !!item.modelData && item.modelData.cmd === cmd
        && typeof item.selected === "boolean" && item.width > 0 && item.height > 0
    })
  }

  function run(fields) {
    var state = {
      runId: "run-test", status: "running", phase: "packages", stages: {},
      attention: "none", prompt: null, attached: false, externalCli: false, canAttach: true,
      warnings: [], rebootReasons: [], initramfsWarning: false, bootUnverified: false,
      failedStage: "", updatedAt: Math.floor(Date.now() / 1000)
    }
    for (var key in fields) state[key] = fields[key]
    state.seq = ++seq
    return JSON.stringify(state)
  }

  readonly property var external: ({ runId: "cli-test", transcriptPath: terminalLog.path, phase: "", externalCli: true, attached: true, canAttach: false })

  function publish(fields) {
    var state = run(fields)
    stateFile.setText(state)
    awaitedSeq = seq
    return state
  }

  // The same, seen by the service before this returns, so that a key pressed
  // next lands inside the arm delay however slow the machine is.
  function publishNow(fields) {
    service.parseRunState(publish(fields))
  }

  // FileView drops a reload while it is still reading, so ask until it is in.
  function published() {
    if (awaitedSeq > 0 && service.runState && service.runState.seq === awaitedSeq) awaitedSeq = 0
    if (awaitedSeq > 0) service.reloadSessionFiles()
    return awaitedSeq === 0
  }

  // The stub status command reports this run, or drops an external one for "".
  function reportExternal(active) { statusFile.setText(active ? run(external) : "") }
  function holdInspect(held) { holdFile.setText(held ? "held" : "") }

  function setInspect(packageCount) {
    var packages = []
    for (var i = 0; i < packageCount; i++) packages.push({ name: "pkg" + i, old: "1", new: "2" })
    fullFile.setText(JSON.stringify({ fast: false, packageCount: packageCount, packages: packages, diskOk: true }))
  }

  function setFast(diskOk) {
    var found = { fast: true, packageCount: 0, packages: [], diskOk: diskOk, diskFreeBytes: 1 }
    fastFile.setText(JSON.stringify(found))
    return found
  }

  function createService() {
    var component = Qt.createComponent(pluginUrl + "Service.qml")
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    service = component.createObject(host)
    service.shell = mockShell
    updateProc = null
    for (var i = 0; i < service.data.length; i++) {
      var child = service.data[i]
      if (!updateProc && "command" in child) updateProc = child
      if (child.interval === 10000) syncTimer = child
    }
    if (!updateProc || !syncTimer) throw new Error("Service.qml has its update check and its 10s stale watchdog timer")
  }

  // The real panel, compiled from its own path, minus what only exists under a
  // compositor or would read this machine's connectivity.
  function createPanel() {
    var source = panelSource.text()
    var swaps = [
      ["import Quickshell.Networking\n", "import qs\n"],
      ["  OverlayWindow {\n", "  TestWindow {\n"],
      ["    WlrLayershell.namespace: \"omarchy-system-update\"\n", "\n"]
    ]
    for (var i = 0; i < swaps.length; i++) {
      if (source.split(swaps[i][0]).length !== 2) throw new Error("UpdatePanel.qml no longer has exactly one " + swaps[i][0].trim())
      source = source.replace(swaps[i][0], swaps[i][1])
    }
    panel = Qt.createQmlObject(source, host, pluginUrl + "UpdatePanel.qml")
    panel.shell = mockShell
    panel.manifest = { id: "omarchy.system-update" }
    panel.service = service
    armTimer = null
    for (var i = 0; i < panel.data.length; i++) {
      var child = panel.data[i]
      if (child && child.interval === 220 && child.repeat === false) armTimer = child
    }
    if (!armTimer) throw new Error("UpdatePanel.qml has its 220ms arm timer")
  }

  // Stop the arm timer after a transition so a slow layout tick cannot re-arm
  // before the fixture clicks the newly laid-out control.
  function holdDisarm(label) {
    check(!panel.primaryArmed && armTimer.running, label)
    armTimer.stop()
  }

  function elapsed() { return Date.now() - stepStart }
  // For showing that nothing happens. Too short only makes a check weaker.
  function quiet() { return elapsed() > 300 }

  property var steps: [
    // --- Lock watch ---
    {
      name: "startup",
      until: quiet,
      then: function() {
        check(calls().length === 0, "startup runs no command")
        Quickshell.execDetached([rootPath + "/bin/omarchy-update-lock", "run", "true"])
      }
    },
    { name: "a lock acquire runs status", until: function() { return count("status") > 0 } },
    {
      name: "one status per acquire",
      until: quiet,
      then: function() {
        check(count("status") === 1, "the first lock acquire after login runs status once")
        service.checkStatus()
        service.checkStatus()
      }
    },
    {
      name: "a status asked for during another",
      until: function() { return count("status") >= 3 && quiet() },
      then: function() {
        check(count("status") === 3, "a status asked for during another runs once more", count("status") - 1 + " runs")
        setInspect(3)
        panel.open("{}")
      }
    },

    // --- H4 ---
    {
      name: "ready",
      until: function() { return panel.screenMode === "ready" && !panel.inspecting },
      then: function() {
        holdInspect(true)
        mark = count("inspect")
        panel.activateActionById("recheck")
        check(!updateProc.running, "Check Again does not start the update check beside the inspect")
      }
    },
    {
      name: "the recheck inspect is held",
      until: function() { return count("inspect") === mark + 1 },
      then: function() {
        check(count("available") === 0 && !updateProc.running, "the update check waits for the inspect")
        holdInspect(false)
      }
    },
    {
      name: "the update check follows the recheck",
      until: function() { return count("available") > 0 },
      then: function() {
        var log = calls()
        check(log.lastIndexOf("inspect done") > log.lastIndexOf("inspect")
          && log.lastIndexOf("inspect done") < log.indexOf("available"), "the full inspect finishes before the update check starts")
        check(panel.screenMode === "ready", "a recheck keeps the pending updates on screen")
        terminalLog.setText("initial output")
        reportExternal(true)
        Quickshell.execDetached([rootPath + "/bin/omarchy-update-lock", "run", "true"])
      }
    },

    // --- External mode and M2 ---
    {
      name: "a terminal update shows up through its lock",
      until: function() { return ready("external") && settledOn("external") },
      then: function() {
        check(service.barStatus === "running", "a terminal update shows as running in the bar")
        check(actionIds() === "close", "external mode offers only Close")
        check(panel.footerHints === I18n.t("update.hintExternal"), "external mode hints only at keys that work")
        for (var i = 0; i < 4; i++) type("ctdi"[i])
        press(Qt.Key_Tab)
        pressEnter()
        check(panel.opened && panel.activeView === "progress" && panel.screenMode === "external", "external mode ignores view, terminal and Enter keys")
        terminalLog.setText("later terminal output")
      }
    },
    {
      name: "the external console follows the terminal",
      until: function() { return panel.transcriptLines.some(line => line.text === "later terminal output") },
      then: function() {
        check(true, "a terminal write refreshes the console before the lock is released")
        // The pre-update list is still in memory: 3 packages, now installed.
        setInspect(0)
        holdInspect(true)
        mark = count("inspect")
        modes = []
        reportExternal(false)
      }
    },
    {
      name: "the terminal update ends",
      until: function() { return panel.screenMode !== "external" && count("inspect") === mark + 1 },
      then: function() {
        check(panel.screenMode === "checking", "a terminal update ending with the panel open starts a full inspect")
        holdInspect(false)
      }
    },
    {
      name: "checking ends",
      until: function() { return panel.screenMode !== "checking" && settledOn(panel.screenMode) },
      then: function() {
        check(modes.join(" ") === "checking uptodate", "no stale package list shows after a terminal update", modes.join(" "))
        // An inspect that started before the update did.
        setInspect(5)
        holdInspect(true)
        mark = count("inspect")
        panel.activateActionById("recheck")
      }
    },
    {
      name: "an inspect is in flight",
      until: function() { return count("inspect") === mark + 1 },
      then: function() {
        reportExternal(true)
        service.checkStatus()
      }
    },
    {
      name: "a terminal update starts during the inspect",
      until: function() { return settledOn("external") },
      then: function() {
        setInspect(0)
        modes = []
        reportExternal(false)
        service.checkStatus()
      }
    },
    {
      name: "it ends before the inspect does",
      until: function() { return panel.screenMode !== "external" },
      then: function() { holdInspect(false) }
    },
    {
      name: "the inspect is run again",
      until: function() { return count("inspect") === mark + 2 && settledOn("uptodate") },
      then: function() {
        check(modes.join(" ") === "checking uptodate", "an inspect in flight when an update ends is discarded", modes.join(" "))
        reportExternal(true)
        service.checkStatus()
      }
    },
    {
      name: "a third terminal update",
      until: function() { return ready("external") },
      then: function() {
        pressEscape()
        check(!panel.opened && service.runState !== null, "Esc closes the external card and keeps the run")
        fullFile.setText("broken")
        panel.open("{}")
        reportExternal(false)
        service.checkStatus()
      }
    },
    {
      name: "a failed inspect is not left checking",
      until: function() { return panel.screenMode === "check_error" },
      then: function() {
        check(actionIds().indexOf("recheck") === 0, "a failed inspect offers Check Again")
        setInspect(3)
        panel.activateActionById("recheck")
      }
    },

    // --- M6 ---
    {
      name: "ready again",
      until: function() { return ready("ready") && !panel.inspecting },
      then: function() {
        Networking.connectivity = NetworkConnectivity.None
        check(panel.screenMode === "ready" && showsText(I18n.t("update.offline")), "offline is a caution, not a block")
        check(panel.currentActions[0].label === I18n.t("update.actionUpdateAnyway"), "offline start reads Update Anyway")
        pressEnter()
      }
    },
    {
      name: "start while offline",
      until: function() { return count("start") === 1 },
      then: function() {
        check(true, "offline does not block start")
        publish({ status: "failed", failedStage: "packages" })
      }
    },
    {
      name: "failed while offline",
      until: function() { return ready("failed") },
      then: function() { pressEnter() }
    },
    {
      name: "retry while offline",
      until: function() { return count("start") === 2 && !panel.inspecting },
      then: function() {
        check(true, "offline does not block retry")
        Networking.connectivity = NetworkConnectivity.Full
        panel.inspectData = setFast(false)
        panel.setView("console")
        mark = count("inspect --fast")
        panel.activateActionById("retry")
      }
    },
    {
      name: "retry with low disk",
      until: function() { return count("inspect --fast") === mark + 1 && !panel.inspecting },
      then: function() {
        check(count("start") === 2, "low disk blocks retry")
        check(showsText(I18n.t("update.lowDisk").arg("10.0").arg("0.0")), "a retry refused for disk space says why")
        setFast(true)
        panel.activateActionById("retry")
      }
    },
    {
      name: "space is freed",
      until: function() { return !panel.diskBlocked },
      then: function() {
        check(count("start") === 2, "the retry that re-reads the disk does not start")
        panel.activateActionById("retry")
      }
    },
    {
      name: "retry once space is freed",
      until: function() { return count("start") === 3 },
      then: function() { check(true, "freed space unblocks retry") }
    },

    // --- M3 ---
    {
      name: "failed, left with Esc",
      until: function() { return ready("failed") },
      then: function() {
        pressEscape()
        check(!panel.opened && service.runState !== null, "Esc from failed keeps the run")
        publish({ status: "complete", warnings: ["aur"] })
        panel.open("{}")
      }
    },
    {
      name: "warnings appear",
      until: function() { return ready("warnings") },
      then: function() {
        publishNow({ status: "complete", warnings: ["aur"], rebootReasons: ["kernel"] })
        holdDisarm("entering reboot with warnings disarms the panel")
      }
    },
    {
      name: "a warning click during disarm",
      until: function() {
        return panel.screenMode === "reboot" && !!findWarningCard("omarchy update aur pkgs")
      },
      then: function() {
        check(!panel.primaryArmed, "warning card stays disarmed until the click runs")
        clickItem(findWarningCard("omarchy update aur pkgs"))
        check(panel.opened && !calls().some(function(line) { return /^unexpected/.test(line) }),
          "a warning click landing during the disarm window runs nothing")
        armTimer.restart()
        publishNow({ status: "complete", warnings: ["aur"] })
      }
    },
    {
      name: "warnings, left with Esc",
      until: function() { return ready("warnings") },
      then: function() {
        pressEscape()
        check(!panel.opened && service.runState !== null, "Esc from warnings keeps the run")
        publish({ status: "complete", rebootReasons: ["kernel"] })
        panel.open("{}")
      }
    },
    {
      name: "reboot, left with Esc",
      until: function() { return ready("reboot") },
      then: function() {
        pressEscape()
        check(!panel.opened && service.runState !== null, "Esc from reboot keeps the run")
        publish({ status: "complete" })
        panel.open("{}")
      }
    },
    {
      name: "done, closed by a plugin reload",
      until: function() { return ready("done") },
      then: function() {
        check(count("clear") === 0, "no run is cleared yet")
        mockShell.pluginReloading = true
        mockShell.hide()
        mockShell.pluginReloading = false
        check(service.runState !== null, "a plugin reload does not acknowledge a finished run")
        panel.open("{}")
      }
    },
    {
      name: "done, left with Esc",
      until: function() { return ready("done") },
      then: function() {
        pressEscape()
        check(!panel.opened && service.runState === null && panel.inspectData === null, "Esc from done acknowledges the run at once")
      }
    },
    {
      name: "done is cleared",
      until: function() { return count("clear done") === 1 },
      then: function() {
        check(count("clear") === 1, "Esc from done clears it once")
        publish({ initramfsWarning: true, rebootReasons: ["kernel"] })
        panel.open("{}")
      }
    },

    // --- M4 ---
    {
      name: "an initramfs warning mid-run",
      then: function() {
        check(panel.screenMode === "running", "an initramfs warning waits for the end of the run")
        publish({ status: "complete", initramfsWarning: true, rebootReasons: ["kernel"] })
      }
    },
    {
      name: "unsafe",
      until: function() { return ready("unsafe") },
      then: function() {
        check(actionIds().split(" ").indexOf("reboot") === -1, "unsafe offers no reboot")
        panel.activateActionById("reboot")
        check(panel.opened, "unsafe refuses a reboot outright")
        service.parseRunState(run({ status: "failed", bootUnverified: true, rebootReasons: ["kernel"] }))
        panel.activateActionById("reboot")
        check(panel.screenMode === "unsafe" && panel.opened, "unverified boot files refuse a reboot too")
        check(service.barStatus === "failed", "unsafe shows as failed in the bar")
        service.parseRunState(run({ status: "failed", bootUnverified: true, canAttach: false, transcriptPath: terminalLog.path }))
        check(actionIds().includes("console") && !actionIds().includes("terminal"), "a recovered warning can show a terminal log without attaching")
        service.parseRunState(run({ status: "failed", bootUnverified: true, canAttach: false, transcriptPath: "" }))
        type("c")
        type("t")
        check(panel.opened && !panel.consoleShown && !actionIds().includes("console"), "a warning without a log ignores console and terminal shortcuts")
        check(panel.currentActions[panel.selectedActionIndex].id === "close", "Enter cannot start a retry when there is no log")
        check(actionIds().split(" ").indexOf("done") !== -1, "unsafe offers Dismiss")
        panel.activateActionById("done")
        check(!panel.opened && service.barStatus === "none", "Dismiss acknowledges an unsafe run")
      }
    },
    {
      name: "unsafe is cleared",
      until: function() { return count("clear done") === 2 },
      then: function() {
        mark = count("status")
        publish({})
        panel.open("{}")
      }
    },

    // --- M7 ---
    {
      name: "a run that keeps publishing",
      until: function() { return ready("running") },
      then: function() {
        syncTimer.triggered()
        pressEnter()
        check(panel.opened && panel.screenMode === "running", "Enter does nothing in a plain run")
        publishNow({ status: "complete", rebootReasons: ["kernel"] })
        check(panel.screenMode === "reboot", "the run ends with a reboot pending")
        holdDisarm("entering reboot disarms the panel")
        pressEnter()
        check(panel.opened, "an Enter landing as the run ends does not reboot")
      }
    },
    {
      name: "a click as reboot appears",
      until: function() {
        return panel.screenMode === "reboot" && !!findActionButton(I18n.t("update.actionRebootNow"))
      },
      then: function() {
        check(!panel.primaryArmed, "reboot button stays disarmed until the click runs")
        clickItem(findActionButton(I18n.t("update.actionRebootNow")))
        check(panel.opened && panel.chosenActionIndex === -1 && count("reboot run-test") === 0,
          "a click landing during the disarm window does not reboot")
        armTimer.restart()
      }
    },

    // --- L3 ---
    {
      name: "reboot re-arms",
      until: function() { return ready("reboot") },
      then: function() {
        check(count("reboot run-test") === 0, "nothing rebooted during the arm delay")
        check(count("status") === mark, "a fresh heartbeat runs no status")
        pressEnter()
      }
    },
    {
      name: "a later Enter reboots",
      until: function() { return count("reboot run-test") === 1 },
      then: function() {
        check(!panel.opened, "Enter reboots once armed")
        publish({ updatedAt: 1 })
      }
    },
    {
      name: "a stale heartbeat runs status",
      until: function() { return count("status") === mark + 1 },
      then: function() {
        check(true, "a stale heartbeat runs status")
        syncTimer.triggered()
        syncTimer.triggered()
      }
    },
    {
      name: "still stale",
      until: quiet,
      then: function() {
        check(count("status") === mark + 1, "status is not repeated while still stale")
        service.lastStaleCheckMs -= 10000
        syncTimer.triggered()
      }
    },
    {
      name: "still stale after ten seconds",
      until: function() { return count("status") === mark + 2 },
      then: function() {
        check(true, "status is retried after ten seconds")
        publish({
          status: "needs_input", attention: "conflict",
          prompt: {
            id: "p1", kind: "confirm", source: "conflict", question: "Remove it?", context: [], defaultValue: "n",
            options: [
              { key: "y", label: "Yes", value: "y", isDefault: false, destructive: true },
              { key: "n", label: "No", value: "n", isDefault: true, destructive: false }
            ]
          }
        })
        panel.open("{}")
      }
    },

    // --- Answered prompt ---
    {
      name: "an inline prompt",
      until: function() { return ready("attention") && panel.hasInlinePrompt },
      then: function() {
        pressEnter()
        pressEnter()
      }
    },
    {
      name: "the answer is sent",
      until: function() { return count("reply run-test p1 --value n") > 0 },
      then: function() {
        publishNow({})
        pressEnter()
        check(panel.opened && panel.screenMode === "running", "an Enter landing after the answer opens no terminal")
      }
    },
    {
      name: "the run goes on",
      until: function() { return ready("running") },
      then: function() {
        pressEnter()
        check(panel.opened, "a later Enter opens no terminal either")
        check(count("reply run-test p1 --value n") === 1, "two Enters send the default answer once")
        publishNow({
          status: "needs_input", attention: "conflict",
          prompt: {
            id: "p-click", kind: "confirm", source: "conflict", question: "Remove it?", context: [], defaultValue: "n",
            options: [
              { key: "y", label: "Yes", value: "y", isDefault: false, destructive: true },
              { key: "n", label: "No", value: "n", isDefault: true, destructive: false }
            ]
          }
        })
        holdDisarm("showing an inline prompt disarms the panel")
      }
    },
    {
      name: "a prompt click during disarm",
      until: function() {
        return panel.hasInlinePrompt && !!findPromptOption("y")
      },
      then: function() {
        check(!panel.primaryArmed, "prompt option stays disarmed until the click runs")
        clickItem(findPromptOption("y"))
        check(!panel.sendingReply && count("reply run-test p-click --value y") === 0,
          "a prompt click landing during the disarm window sends no reply")
        armTimer.restart()
        var options = []
        for (var i = 1; i <= 10; i++)
          options.push({ key: String(i), value: String(i), label: "provider-" + i })
        publish({ status: "needs_input", attention: "prompt",
          prompt: { id: "providers", kind: "choice", question: "Provider?", options: options } })
      }
    },
    {
      name: "a numbered choice",
      until: function() { return ready("attention") && panel.hasInlinePrompt },
      then: function() {
        check(count("reply run-test p-click --value y") === 0, "the disarmed prompt click sent no reply later")
        type("1")
      }
    },
    {
      name: "a pause midway through typing 10",
      until: function() { return elapsed() > 1600 },
      then: function() {
        check(count("reply run-test providers --value 1") === 0, "a pause does not choose provider 1")
        type("0")
        pressEnter()
      }
    },
    {
      name: "the complete provider number",
      until: function() { return count("reply run-test providers --value 10") === 1 },
      then: function() {
        check(true, "the complete number selects provider 10")
        publish({ status: "needs_input", attention: "conflict" })
      }
    },

    // --- M8 ---
    {
      name: "a question only the terminal can answer",
      until: function() { return ready("attention") },
      then: function() {
        check(count("attach run-test --terminal") === 0, "nothing opened a terminal yet")
        check(actionIds().indexOf("terminal") === 0 && showsText(I18n.t("update.attentionConflict")), "a conflict without a prompt points to the terminal")
        publish({ status: "needs_input", attention: "auth" })
      }
    },
    {
      name: "auth hands over to the terminal",
      until: function() { return count("attach run-test --terminal") === 1 },
      then: function() {
        check(!panel.opened, "auth after a conflict closes the card and opens the terminal")
        publish({})
      }
    },
    {
      name: "the card returns after auth",
      until: function() { return panel.opened },
      then: function() {
        check(true, "the card reopens after auth")
        mockShell.hide()
        summons = 0
        publish({ status: "needs_input", attention: "auth" })
      }
    },
    {
      name: "auth with the card closed",
      until: quiet,
      then: function() {
        check(!panel.opened && count("attach run-test --terminal") === 1, "auth with the card closed opens nothing by itself")
        panel.open("{}")
      }
    },
    {
      name: "the card opened during auth",
      until: function() { return ready("attention") },
      then: function() {
        check(panel.opened, "the card stays open when opened during auth")
        pressEnter()
        check(!panel.opened, "Enter hands over to the terminal")
        publish({ attached: true })
      }
    },
    {
      name: "auth is done but the terminal is still attached",
      until: quiet,
      then: function() {
        check(count("attach run-test --terminal") === 2 && summons === 0, "the card waits for the terminal to detach")
        publish({})
      }
    },
    {
      name: "the terminal detaches",
      until: function() { return summons === 1 },
      then: function() {
        check(panel.opened, "the card reopens after auth that began with it closed")
        mockShell.hide()
        service.destroy()
      }
    },

    // --- Restore after a shell restart ---
    {
      name: "restart during a managed run attached in a terminal",
      then: function() {
        summons = 0
        mark = count("status")
        stateFile.setText(run({ attached: true }))
        uiStateFile.setText(JSON.stringify({ shown: true, view: "console", followTail: true }))
        createService()
        panel.service = service
      }
    },
    {
      name: "its state loads",
      until: function() { return service.runState && service.savedUiState && quiet() },
      then: function() {
        check(summons === 0 && !panel.opened, "a run attached in a terminal does not reopen the card after a restart")
        check(count("status") === mark, "an existing lock file runs no status at startup")
        service.destroy()
      }
    },
    {
      name: "restart during a terminal update",
      then: function() {
        reportExternal(true)
        stateFile.setText(run(external))
        createService()
        panel.service = service
      }
    },
    {
      name: "a terminal update's card is restored",
      until: function() { return summons === 1 },
      then: function() {
        check(panel.opened && panel.screenMode === "external" && lastSummon.restored === true, "a terminal update's card reopens after a restart")
        reportExternal(false)
      }
    },
    {
      name: "a marker appears without a saved run",
      until: function() { return !service.runState },
      then: function() {
        mark = count("status")
        statusFile.setText(run({ status: "complete", initramfsWarning: true, canAttach: false }))
        Quickshell.execDetached(["touch", Quickshell.env("XDG_STATE_HOME") + "/omarchy/initramfs-warning"])
      }
    },
    {
      name: "the marker wakes the service",
      until: function() { return count("status") > mark && panel.screenMode === "unsafe" },
      then: function() {
        check(!panel.consoleShown && service.barStatus === "failed", "a persistent initramfs warning replaces the terminal log in the panel and bar")
      }
    },
    {
      name: "the end",
      until: quiet,
      then: function() {
        var log = calls()
        var late = log.filter(function(line) { return /^(attach|detach|reboot|start|clear$)/.test(line) }).sort().join(", ")
        check(late === "attach run-test --terminal, attach run-test --terminal, clear, clear, reboot run-test, start, start, start",
          "no attach, detach, reboot, start or clear came late", late)
        check(!log.some(function(line) { return /^unexpected/.test(line) }), "no other command was run")
      }
    }
  ]

  function advance() {
    if (finished) return
    var step = steps[stepIndex]
    if (!step || (published() && (!step.until || step.until()))) {
      if (step && step.then) step.then()
      stepIndex++
      stepStart = Date.now()
      if (stepIndex >= steps.length || failures.length > 0) finish()
    } else if (elapsed() > 5000 || Date.now() - startedAt > 14000) {
      // run_qml_fixture gives up after 15 seconds, without a step to name.
      failures.push("timed out waiting for: " + step.name)
      finish()
    }
  }

  function finish() {
    finished = true
    resultFile.setText(JSON.stringify({
      ok: failures.length === 0,
      failures: failures,
      step: steps[Math.min(stepIndex, steps.length - 1)].name,
      mode: panel ? panel.screenMode : "",
      runState: service ? service.runState : null,
      calls: failures.length > 0 ? calls() : [],
      passed: passed
    }))
  }

  Timer {
    interval: 15
    running: true
    onTriggered: {
      try {
        // A QtTest key click processes events and can re-enter a repeating timer mid-step.
        root.advance()
        if (!root.finished) restart()
      } catch (error) {
        root.failures.push("step " + root.stepIndex + " threw: " + error)
        root.finish()
      }
    }
  }

  Component.onCompleted: {
    try {
      setFast(true)
      setInspect(0)
      createService()
      createPanel()
      stepIndex = 0
      stepStart = Date.now()
    } catch (error) {
      failures.push(String(error) + JSON.stringify(error.qmlErrors || ""))
      stepIndex = 0
      finish()
    }
  }
}
