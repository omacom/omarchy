import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons

// Verifies that:
// 1. Background polling services (agents, dropbox, tailscale) pause polling
//    timers while shell.sessionLocked is true, do NOT restart refresh timers
//    when in-flight control/action commands exit while locked, and refresh on
//    unlock.
// 2. Real Background.qml, Dictation.qml, ImagePicker.qml, Bar.qml, Bond.qml,
//    and BackgroundIntro.qml FrameAnimations stop when locked, hidden,
//    settled, or under reduceMotion (and actively run before locking so
//    reverting any guard makes this test fail).
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string agentsLogPath: Quickshell.env("OMARCHY_TEST_AGENTS_LOG")
  readonly property string findLogPath: Quickshell.env("OMARCHY_TEST_FIND_LOG")
  readonly property string dropboxLogPath: Quickshell.env("OMARCHY_TEST_DROPBOX_LOG")
  readonly property string tailscaleLogPath: Quickshell.env("OMARCHY_TEST_TAILSCALE_LOG")
  readonly property string actionsLogPath: Quickshell.env("OMARCHY_TEST_ACTIONS_LOG")
  readonly property string releaseGatePath: Quickshell.env("OMARCHY_TEST_RELEASE_GATE")
  readonly property string dropboxRoot: Quickshell.env("OMARCHY_TEST_DROPBOX_ROOT")

  property var failures: []
  property var metrics: ({})
  property bool finished: false

  property var agentsMain: null
  property var dropboxService: null
  property var tailscaleService: null
  property var backgroundItem: null
  property var imagePickerItem: null
  property var dictationItem: null
  property var barItem: null
  property var bondItem: null
  property var introItem: null

  property int agentsLockedBaseline: 0
  property int findLockedBaseline: 0
  property int dropboxLockedBaseline: 0
  property int tailscaleLockedBaseline: 0

  property int maxLockedAgentsRefreshTimers: 0
  property int maxLockedDropboxRefreshTimers: 0
  property int maxLockedTailscaleRefreshTimers: 0
  property int lockedDoneTick: -1

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  function finish() {
    if (finished) return
    finished = true
    resultFile.setText(JSON.stringify({
      ok: failures.length === 0,
      failures: failures,
      metrics: metrics
    }, null, 2) + "\n")
    Qt.callLater(function() { Qt.quit() })
  }

  function collectDescendants(node, predicate, out, seen) {
    if (!node) return out
    if (!seen) seen = []
    if (seen.indexOf(node) !== -1) return out
    seen.push(node)
    if (predicate(node)) out.push(node)
    var lists = []
    if (node.children) lists.push(node.children)
    if (node.resources) lists.push(node.resources)
    if (node.data) lists.push(node.data)
    for (var i = 0; i < lists.length; i++) {
      for (var j = 0; j < lists[i].length; j++) {
        collectDescendants(lists[i][j], predicate, out, seen)
      }
    }
    return out
  }

  function isTimer(node) {
    return ("interval" in node) && ("repeat" in node) && ("running" in node) && ("triggeredOnStart" in node)
  }

  function isFrameAnimation(node) {
    return ("frameTime" in node) && ("currentFrame" in node) && ("running" in node)
  }

  function isPanelWindow(node) {
    return ("exclusionMode" in node) && ("visible" in node) && ("screen" in node)
  }

  function isProcess(node) {
    return ("command" in node) && ("running" in node) && !("interval" in node)
  }

  function runningProcesses(node) {
    return collectDescendants(node, function(n) { return isProcess(n) && n.running }, [])
  }

  function runningPollingTimers(node) {
    return collectDescendants(node, function(n) { return isTimer(n) && n.repeat && n.running }, [])
  }

  // Excludes non-polling UI/watchdog timers (15s pollWatchdog, 2.2s
  // actionStatusTimer, 10s loginTimeoutTimer) while catching single-shot
  // refresh/retry/debounce timers (600ms/1000ms delayedRefresh, 1500ms
  // settleTimer, 1000ms syncDebounce, 30000ms limitsRetry) and repeat timers.
  function runningRefreshTimers(node) {
    return collectDescendants(node, function(n) {
      return isTimer(n) && n.running
        && (n.repeat || (n.interval !== 15000 && n.interval !== 2200 && n.interval !== 10000))
    }, [])
  }

  function runningFrameAnimations(node) {
    return collectDescendants(node, function(n) { return isFrameAnimation(n) && n.running }, [])
  }

  function lineCount(text) {
    var trimmed = String(text || "").trim()
    return trimmed === "" ? 0 : trimmed.split("\n").length
  }

  function loadComponent(relPath, props) {
    var comp = Qt.createComponent("file://" + rootPath + "/" + relPath, Component.PreferSynchronous)
    if (comp.status !== Component.Ready) {
      check(false, relPath + " failed to load: " + comp.errorString())
      return null
    }
    var obj = comp.createObject(host, props || {})
    if (!obj) {
      check(false, relPath + " failed to instantiate: " + comp.errorString())
      return null
    }
    return obj
  }

  Component {
    id: testBarWidget

    Rectangle {
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"
      implicitWidth: 30
      implicitHeight: 20
      color: "steelblue"
    }
  }

  QtObject {
    id: barRegistry
    property int revision: 0
    property var widgets: ({
      "test.a": { component: testBarWidget },
      "test.b": { component: testBarWidget }
    })
    function metadataFor(id) {
      return widgets[id] ? { firstParty: true } : null
    }
  }

  QtObject {
    id: fakeShell
    property bool sessionLocked: false
    property var config: ({
      bar: {
        position: "top",
        background: "opaque",
        layout: {
          left: [{ id: "test.a" }],
          center: [],
          right: [{ id: "test.b" }]
        }
      }
    })
    function summon() { return false }
    function firstPartyServiceFor() { return null }
    function mutateShellConfig(mutator) {
      var copy = JSON.parse(JSON.stringify(config))
      mutator(copy)
      config = copy
    }
  }

  QtObject {
    id: fakeBar
    property bool sessionLocked: fakeShell.sessionLocked
    property color foreground: Commons.Color.foreground
    property color barForeground: Commons.Color.foreground
    property color urgent: Commons.Color.urgent
    property string fontFamily: Style.font.family
    property bool vertical: false
    property int barSize: Style.bar.sizeHorizontal
    property bool foregroundAnimationEnabled: false
    property string position: "top"
    property var shell: fakeShell
  }

  Item { id: host }

  FileView {
    id: resultFile
    path: root.resultPath
    printErrors: false
  }

  FileView { id: agentsLog; path: root.agentsLogPath; printErrors: false }
  FileView { id: findLog; path: root.findLogPath; printErrors: false }
  FileView { id: dropboxLog; path: root.dropboxLogPath; printErrors: false }
  FileView { id: tailscaleLog; path: root.tailscaleLogPath; printErrors: false }
  FileView { id: actionsLog; path: root.actionsLogPath; printErrors: false }
  FileView { id: releaseGateFile; path: root.releaseGatePath; printErrors: false }

  function reloadLogs() {
    agentsLog.reload()
    findLog.reload()
    dropboxLog.reload()
    tailscaleLog.reload()
    actionsLog.reload()
  }

  function counts() {
    return {
      agents: lineCount(agentsLog.text()),
      find: lineCount(findLog.text()),
      dropbox: lineCount(dropboxLog.text()),
      tailscale: lineCount(tailscaleLog.text())
    }
  }

  function verifyRealFrameAnimations() {
    var prevReduceMotion = Style.reduceMotionOverride
    Style.reduceMotionOverride = false

    // 1. Background.qml: real decoded PNG wallpaper (base.ready === true).
    var screen = Quickshell.screens.length > 0 ? Quickshell.screens[0] : null
    var bgPanel = screen ? backgroundItem.panelForScreen(screen) : null
    check(!!bgPanel && backgroundItem.ready, "Background.qml decoded real wallpaper and reached ready state")
    if (bgPanel) {
      bgPanel.readyFrames = 0
      check(runningFrameAnimations(bgPanel).length === 1,
        "Background.qml FrameAnimation runs when unlocked, visible, and readyFrames < 2 (running=" + runningFrameAnimations(bgPanel).length + ")")

      // Hidden via suspended (while unlocked) must stop the FrameAnimation.
      backgroundItem.suspended = true
      check(runningFrameAnimations(bgPanel).length === 0,
        "Background.qml FrameAnimation stops when suspended/hidden while unlocked (running=" + runningFrameAnimations(bgPanel).length + ")")
      backgroundItem.suspended = false
      check(runningFrameAnimations(bgPanel).length === 1,
        "Background.qml FrameAnimation resumes when visible again while unlocked")

      // Locked while STILL visible (suspended === false) must stop the FrameAnimation.
      fakeShell.sessionLocked = true
      check(runningFrameAnimations(bgPanel).length === 0,
        "Background.qml FrameAnimation stops on sessionLocked even while panel.visible is true (running=" + runningFrameAnimations(bgPanel).length + ")")
      bgPanel.readyFrames = 2
      fakeShell.sessionLocked = false
    }

    // 2. Dictation.qml: real PanelWindow visible=true -> FrameAnimation runs unlocked, stops locked.
    var dictationWindows = collectDescendants(dictationItem, isPanelWindow, [])
    var dictationWindow = dictationWindows.length > 0 ? dictationWindows[0] : null
    check(!!dictationWindow, "Dictation.qml exposes its PanelWindow")
    if (dictationWindow) {
      dictationWindow.visible = true
      check(runningFrameAnimations(dictationItem).length === 1,
        "Dictation.qml FrameAnimation runs when window.visible is true and unlocked (running=" + runningFrameAnimations(dictationItem).length + ")")
      fakeShell.sessionLocked = true
      check(runningFrameAnimations(dictationItem).length === 0,
        "Dictation.qml FrameAnimation stops on sessionLocked even while window.visible is true (running=" + runningFrameAnimations(dictationItem).length + ")")
      dictationWindow.visible = false
      fakeShell.sessionLocked = false
    }

    // 3. ImagePicker.qml: opened & unsettled -> FrameAnimation runs unlocked, stops locked.
    imagePickerItem.opened = true
    imagePickerItem.layoutSettled = false
    imagePickerItem.renderedFrames = 0
    check(runningFrameAnimations(imagePickerItem).length === 1,
      "ImagePicker.qml FrameAnimation runs when opened and unlocked (running=" + runningFrameAnimations(imagePickerItem).length + ")")
    fakeShell.sessionLocked = true
    check(runningFrameAnimations(imagePickerItem).length === 0,
      "ImagePicker.qml FrameAnimation stops on sessionLocked (running=" + runningFrameAnimations(imagePickerItem).length + ")")
    imagePickerItem.opened = false
    fakeShell.sessionLocked = false

    // 4. Bar.qml: real roomFader FrameAnimation guards (settled, lock clears drag, locked blocks start).
    check(!!barItem && barItem.moduleSlots.length >= 2, "Bar.qml instantiated with real widget slots")
    if (barItem && barItem.moduleSlots.length >= 2) {
      // 4a. Already settled drag shares must not start roomFader.
      barItem.clearBarDrag()
      barItem.setBarDragRemoveArmed(true)
      check(runningFrameAnimations(barItem).length === 0,
        "Bar.qml roomFader does not start when dragRoomSettled() is already true (running=" + runningFrameAnimations(barItem).length + ")")
      barItem.clearBarDrag()

      // 4b. Unsettled drag starts roomFader while unlocked; locking clears drag and stops roomFader.
      var slot = barItem.moduleSlots[0]
      barItem.barDragSource = slot
      barItem.barDragWindow = barItem.slotWindow(slot)
      barItem.barDragShares = ({ "left:0": 1 })
      barItem.setBarDragRemoveArmed(true)
      check(runningFrameAnimations(barItem).length === 1,
        "Bar.qml roomFader runs during active unsettled drag while unlocked (running=" + runningFrameAnimations(barItem).length + ")")
      fakeShell.sessionLocked = true
      check(barItem.barDragSource === null, "Bar.qml clears barDragSource on sessionLocked")
      check(runningFrameAnimations(barItem).length === 0,
        "Bar.qml roomFader stops on sessionLocked (running=" + runningFrameAnimations(barItem).length + ")")

      // 4c. While locked, setBarDragRemoveArmed must not start roomFader even with unsettled shares.
      barItem.barDragShares = ({ "left:0": 1 })
      barItem.setBarDragRemoveArmed(true)
      check(runningFrameAnimations(barItem).length === 0,
        "Bar.qml roomFader does not start while sessionLocked (running=" + runningFrameAnimations(barItem).length + ")")
      barItem.clearBarDrag()
      fakeShell.sessionLocked = false
    }

    // 5. Bond.qml: reduceMotion stops FrameAnimation.
    Style.reduceMotionOverride = true
    bondItem.working = true
    bondItem.animated = true
    check(runningFrameAnimations(bondItem).length === 0,
      "Bond.qml FrameAnimation stops under reduceMotion (running=" + runningFrameAnimations(bondItem).length + ")")
    bondItem.working = false
    Style.reduceMotionOverride = prevReduceMotion
  }

  // Verify the real Panel.qml wrappers propagate bar.sessionLocked into their
  // child service instances (without passing shell directly).
  function verifyPanelLockWiring() {
    var specs = [
      {
        label: "agents/Panel.qml",
        path: "shell/plugins/agents/Panel.qml",
        props: { bar: fakeBar, settings: { refreshIntervalSec: 30 } }
      },
      {
        label: "dropbox/Panel.qml",
        path: "shell/plugins/panels/dropbox/Panel.qml",
        props: { bar: fakeBar, omarchyPath: dropboxRoot, settings: { refreshIntervalSec: 10 } }
      },
      {
        label: "tailscale/Panel.qml",
        path: "shell/plugins/panels/tailscale/Panel.qml",
        props: { bar: fakeBar, settings: { refreshIntervalSec: 5 } }
      }
    ]
    var panels = []
    for (var i = 0; i < specs.length; i++) {
      var spec = specs[i]
      var panelObj = loadComponent(spec.path, spec.props)
      if (!panelObj) continue
      panels.push(panelObj)
      var svcs = collectDescendants(panelObj, function(n) {
        return n !== panelObj && ("effectiveSessionLocked" in n) && ("sessionLocked" in n)
      }, [])
      check(svcs.length >= 1, spec.label + " exposes a lock-aware child service (found=" + svcs.length + ")")
      for (var j = 0; j < svcs.length; j++) {
        var svc = svcs[j]
        check(!svc.shell, spec.label + " child service shell is unset so lock relies on Panel.qml binding")
        fakeShell.sessionLocked = false
        check(svc.sessionLocked === false && svc.effectiveSessionLocked === false,
          spec.label + " service unlocked when bar.sessionLocked is false (sessionLocked=" + svc.sessionLocked + ", effective=" + svc.effectiveSessionLocked + ")")
        fakeShell.sessionLocked = true
        check(svc.sessionLocked === true && svc.effectiveSessionLocked === true,
          spec.label + " service locked when bar.sessionLocked is true (sessionLocked=" + svc.sessionLocked + ", effective=" + svc.effectiveSessionLocked + ")")
        fakeShell.sessionLocked = false
        check(svc.sessionLocked === false && svc.effectiveSessionLocked === false,
          spec.label + " service unlocked again when bar.sessionLocked returns false (sessionLocked=" + svc.sessionLocked + ", effective=" + svc.effectiveSessionLocked + ")")
      }
    }
    fakeShell.sessionLocked = false
    for (var k = 0; k < panels.length; k++) {
      panels[k].destroy()
    }
  }

  Timer {
    id: phaseTimer
    property int phase: 0
    property int ticks: 0
    interval: 50
    repeat: true
    running: false
    onTriggered: {
      ticks += 1
      root.reloadLogs()
      var c = root.counts()
      var actionsText = String(actionsLog.text() || "")

      if (phase === 0) {
        // Wait for initial startup polls, real wallpaper decode, bar slots,
        // and idle agents startup processes before starting in-flight commands.
        var ready = c.agents >= 1 && c.find >= 1 && c.dropbox >= 1 && c.tailscale >= 1
          && root.runningProcesses(root.agentsMain).length === 0
          && !root.dropboxService.refreshing && !root.tailscaleService.refreshing
          && root.backgroundItem.ready
          && root.barItem.moduleSlots.length >= 2
        if (!ready && ticks < 160) return
        root.check(c.agents >= 1, "agents performed initial startup poll (count=" + c.agents + ")")
        root.check(c.dropbox >= 1, "dropbox performed initial startup poll (count=" + c.dropbox + ")")
        root.check(c.tailscale >= 1, "tailscale performed initial startup poll (count=" + c.tailscale + ")")

        // Record unlocked active polling timer counts.
        var unlockedAgentsTimers = root.runningPollingTimers(root.agentsMain).length
        var unlockedDropboxTimers = root.runningPollingTimers(root.dropboxService).length
        var unlockedTailscaleTimers = root.runningPollingTimers(root.tailscaleService).length
        root.check(unlockedAgentsTimers >= 1, "agents polling timer runs while unlocked")
        root.check(unlockedDropboxTimers >= 1, "dropbox polling timer runs while unlocked")
        root.check(unlockedTailscaleTimers >= 1, "tailscale polling timer runs while unlocked")
        root.metrics = {
          unlockedActivePollingTimers: unlockedAgentsTimers + unlockedDropboxTimers + unlockedTailscaleTimers
        }

        // Start in-flight agents update (plus queued limits and manual force
        // requests), dropbox pause, and tailscale down right BEFORE locking so
        // their exit handlers run AFTER sessionLocked becomes true.
        root.agentsMain.refreshAll(true)
        root.agentsMain.refreshLimits()
        root.agentsMain.refreshAll(true)
        root.dropboxService.pause()
        root.tailscaleService.down()

        phase = 1
        ticks = 0
        return
      }

      if (phase === 1) {
        // Wait until all 3 in-flight commands have actually started. Each
        // blocks on releaseGateFile until we lock and capture baselines, so
        // even a long VM pause cannot let them finish before sessionLocked.
        var allStarted = actionsText.indexOf("agents update start") !== -1
          && actionsText.indexOf("dropbox-cli stop start") !== -1
          && actionsText.indexOf("tailscale down start") !== -1
        if (!allStarted && ticks < 80) return
        root.check(allStarted, "all three in-flight commands started before locking")

        // Transition to sessionLocked = true while all 3 commands are parked
        // on the release gate.
        fakeShell.sessionLocked = true
        root.reloadLogs()
        c = root.counts()
        actionsText = String(actionsLog.text() || "")
        root.check(actionsText.indexOf("agents update done") === -1,
          "in-flight omarchy-agent-usage-update had not exited before sessionLocked")
        root.check(actionsText.indexOf("dropbox-cli stop done") === -1,
          "in-flight dropbox-cli stop had not exited before sessionLocked")
        root.check(actionsText.indexOf("tailscale down done") === -1,
          "in-flight tailscale down had not exited before sessionLocked")
        root.agentsLockedBaseline = c.agents
        root.findLockedBaseline = c.find
        root.dropboxLockedBaseline = c.dropbox
        root.tailscaleLockedBaseline = c.tailscale
        root.maxLockedAgentsRefreshTimers = 0
        root.maxLockedDropboxRefreshTimers = 0
        root.maxLockedTailscaleRefreshTimers = 0
        root.lockedDoneTick = -1

        // Release all 3 parked stubs now that sessionLocked is true and
        // baselines are captured.
        releaseGateFile.setText("release\n")

        // Check polling timers immediately stopped while locked.
        var lockedAgentsTimers = root.runningPollingTimers(root.agentsMain).length
        var lockedDropboxTimers = root.runningPollingTimers(root.dropboxService).length
        var lockedTailscaleTimers = root.runningPollingTimers(root.tailscaleService).length
        root.check(lockedAgentsTimers === 0, "agents stops all polling timers while sessionLocked (running=" + lockedAgentsTimers + ")")
        root.check(lockedDropboxTimers === 0, "dropbox stops all polling timers while sessionLocked (running=" + lockedDropboxTimers + ")")
        root.check(lockedTailscaleTimers === 0, "tailscale stops all polling timers while sessionLocked (running=" + lockedTailscaleTimers + ")")

        var lockedFrameAnims = root.runningFrameAnimations(host).length
        root.check(lockedFrameAnims === 0, "zero FrameAnimations run while locked (running=" + lockedFrameAnims + ")")

        root.metrics.lockedActivePollingTimers = lockedAgentsTimers + lockedDropboxTimers + lockedTailscaleTimers
        root.metrics.lockedRunningFrameAnimations = lockedFrameAnims

        phase = 2
        ticks = 0
        return
      }

      if (phase === 2) {
        // Sample running refresh timers on EVERY 50ms tick while locked so a
        // single-shot timer (such as tailscale's 600ms delayedRefresh or
        // dropbox's 1000ms delayedRefresh) restarted by an exit handler is
        // caught before it can fire and stop.
        root.maxLockedAgentsRefreshTimers = Math.max(
          root.maxLockedAgentsRefreshTimers,
          root.runningRefreshTimers(root.agentsMain).length
        )
        root.maxLockedDropboxRefreshTimers = Math.max(
          root.maxLockedDropboxRefreshTimers,
          root.runningRefreshTimers(root.dropboxService).length
        )
        root.maxLockedTailscaleRefreshTimers = Math.max(
          root.maxLockedTailscaleRefreshTimers,
          root.runningRefreshTimers(root.tailscaleService).length
        )

        var allDone = actionsText.indexOf("agents update done") !== -1
          && actionsText.indexOf("dropbox-cli stop done") !== -1
          && actionsText.indexOf("tailscale down done") !== -1
        if (allDone && root.lockedDoneTick < 0) root.lockedDoneTick = ticks

        // Hold locked for at least 1250ms (25 * 50ms) AFTER all three released
        // stubs finish so any mistakenly restarted delayedRefresh/settleTimer
        // is observed running and has time to fire (bounded at 120 ticks).
        if ((root.lockedDoneTick < 0 || ticks - root.lockedDoneTick < 25) && ticks < 120) return
        root.check(actionsText.indexOf("agents update done") !== -1,
          "in-flight omarchy-agent-usage-update ran and exited while locked")
        root.check(actionsText.indexOf("dropbox-cli stop done") !== -1,
          "in-flight dropbox-cli stop ran and exited while locked")
        root.check(actionsText.indexOf("tailscale down done") !== -1,
          "in-flight tailscale down ran and exited while locked")
        root.check(root.maxLockedAgentsRefreshTimers === 0,
          "agents started no refresh timers after updateProcess exited while locked (maxRunning=" + root.maxLockedAgentsRefreshTimers + ")")
        root.check(root.maxLockedDropboxRefreshTimers === 0,
          "dropbox started no refresh timers after controlProcess exited while locked (maxRunning=" + root.maxLockedDropboxRefreshTimers + ")")
        root.check(root.maxLockedTailscaleRefreshTimers === 0,
          "tailscale started no refresh timers after actionProcess exited while locked (maxRunning=" + root.maxLockedTailscaleRefreshTimers + ")")
        root.check(c.agents === root.agentsLockedBaseline, "agents spawned no queued update while locked (" + root.agentsLockedBaseline + " -> " + c.agents + ")")
        root.check(c.find === root.findLockedBaseline, "agents spawned no rescan find while locked (" + root.findLockedBaseline + " -> " + c.find + ")")
        root.check(c.dropbox === root.dropboxLockedBaseline, "dropbox spawned no polls while locked (" + root.dropboxLockedBaseline + " -> " + c.dropbox + ")")
        root.check(c.tailscale === root.tailscaleLockedBaseline, "tailscale spawned no polls while locked (" + root.tailscaleLockedBaseline + " -> " + c.tailscale + ")")

        // Unlock: sessionLocked transitions true -> false.
        fakeShell.sessionLocked = false
        root.check(root.runningPollingTimers(root.agentsMain).length >= 1, "agents polling timer resumes on unlock")
        root.check(root.runningPollingTimers(root.dropboxService).length >= 1, "dropbox polling timer resumes on unlock")
        root.check(root.runningPollingTimers(root.tailscaleService).length >= 1, "tailscale polling timer resumes on unlock")

        phase = 3
        ticks = 0
        return
      }

      if (phase === 3) {
        var refreshed = c.agents > root.agentsLockedBaseline
          && c.dropbox > root.dropboxLockedBaseline
          && c.tailscale > root.tailscaleLockedBaseline
        if (!refreshed && ticks < 100) return
        root.check(c.agents > root.agentsLockedBaseline, "agents triggers refresh on unlock (" + root.agentsLockedBaseline + " -> " + c.agents + ")")
        var agentLines = String(agentsLog.text() || "").trim().split("\n")
        var postUnlockAgentLines = agentLines.slice(root.agentsLockedBaseline)
        var replayedForce = postUnlockAgentLines.some(function(line) { return line.indexOf("--force") !== -1 })
        root.check(replayedForce, "agents replays queued manual --force refresh on unlock (postUnlock=" + JSON.stringify(postUnlockAgentLines) + ")")
        root.check(c.dropbox > root.dropboxLockedBaseline, "dropbox triggers refresh on unlock (" + root.dropboxLockedBaseline + " -> " + c.dropbox + ")")
        root.check(c.tailscale > root.tailscaleLockedBaseline, "tailscale triggers refresh on unlock (" + root.tailscaleLockedBaseline + " -> " + c.tailscale + ")")

        // Exercise real FrameAnimations in Background, Dictation, ImagePicker, Bar, and Bond.
        root.verifyRealFrameAnimations()

        // Verify real Panel.qml wrappers forward bar.sessionLocked to their services.
        root.verifyPanelLockWiring()

        // Verify idle unlocked state also has zero running FrameAnimations.
        var idleFrameAnims = root.runningFrameAnimations(host).length
        root.check(idleFrameAnims === 0, "zero FrameAnimations run at idle (running=" + idleFrameAnims + ")")
        root.metrics.idleRunningFrameAnimations = idleFrameAnims

        phaseTimer.stop()
        root.finish()
      }
    }
  }

  Component.onCompleted: {
    agentsMain = loadComponent("shell/plugins/agents/Main.qml", {
      shell: fakeShell,
      settings: { refreshIntervalSec: 30 }
    })
    dropboxService = loadComponent("shell/plugins/panels/dropbox/Service.qml", {
      shell: fakeShell,
      omarchyPath: dropboxRoot,
      settings: { refreshIntervalSec: 10 },
      panelOpen: true
    })
    tailscaleService = loadComponent("shell/plugins/panels/tailscale/Service.qml", {
      shell: fakeShell,
      settings: { refreshIntervalSec: 5 }
    })
    backgroundItem = loadComponent("shell/plugins/background/Background.qml", {
      shell: fakeShell
    })
    imagePickerItem = loadComponent("shell/plugins/image-picker/ImagePicker.qml", {
      shell: fakeShell
    })
    dictationItem = loadComponent("shell/plugins/dictation/Dictation.qml", {
      shell: fakeShell
    })
    barItem = loadComponent("shell/plugins/bar/Bar.qml", {
      barWidgetRegistry: barRegistry,
      shell: fakeShell,
      barConfig: fakeShell.config.bar
    })
    if (barItem) barItem.barConfig = Qt.binding(function() { return fakeShell.config.bar })
    bondItem = loadComponent("shell/plugins/panels/disklock/Bond.qml", {})
    introItem = loadComponent("shell/services/BackgroundIntro.qml", {
      startupPending: false
    })

    if (!agentsMain || !dropboxService || !tailscaleService || !backgroundItem || !imagePickerItem || !dictationItem || !barItem || !bondItem || !introItem) {
      finish()
      return
    }
    phaseTimer.start()
  }
}
