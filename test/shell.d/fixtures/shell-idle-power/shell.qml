import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Verifies that background polling services (agents, dropbox, tailscale) pause
// their polling timers while shell.sessionLocked is true and refresh on unlock,
// and that FrameAnimations in Background, ImagePicker, Dictation, Bond, and
// BackgroundIntro do not spin when idle, locked, hidden, or under reduceMotion.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string agentsLogPath: Quickshell.env("OMARCHY_TEST_AGENTS_LOG")
  readonly property string dropboxLogPath: Quickshell.env("OMARCHY_TEST_DROPBOX_LOG")
  readonly property string tailscaleLogPath: Quickshell.env("OMARCHY_TEST_TAILSCALE_LOG")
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
  property var bondItem: null
  property var introItem: null

  property int agentsLockedBaseline: 0
  property int dropboxLockedBaseline: 0
  property int tailscaleLockedBaseline: 0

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

  function runningPollingTimers(node) {
    return collectDescendants(node, function(n) { return isTimer(n) && n.repeat && n.running }, [])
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

  QtObject {
    id: fakeShell
    property bool sessionLocked: false
    function summon() { return false }
  }

  Item { id: host }

  FileView {
    id: resultFile
    path: root.resultPath
    printErrors: false
  }

  FileView { id: agentsLog; path: root.agentsLogPath; printErrors: false }
  FileView { id: dropboxLog; path: root.dropboxLogPath; printErrors: false }
  FileView { id: tailscaleLog; path: root.tailscaleLogPath; printErrors: false }

  function reloadLogs() {
    agentsLog.reload()
    dropboxLog.reload()
    tailscaleLog.reload()
  }

  function counts() {
    return {
      agents: lineCount(agentsLog.text()),
      dropbox: lineCount(dropboxLog.text()),
      tailscale: lineCount(tailscaleLog.text())
    }
  }

  Timer {
    id: phaseTimer
    property int phase: 0
    property int ticks: 0
    interval: 100
    repeat: true
    running: false
    onTriggered: {
      ticks += 1
      root.reloadLogs()
      var c = root.counts()

      if (phase === 0) {
        // Wait for initial startup polls to finish for all 3 services.
        var ready = c.agents >= 1 && c.dropbox >= 1 && c.tailscale >= 1
          && !root.dropboxService.refreshing && !root.tailscaleService.refreshing
        if (!ready && ticks < 50) return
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

        // Transition to sessionLocked = true.
        fakeShell.sessionLocked = true
        root.agentsLockedBaseline = c.agents
        root.dropboxLockedBaseline = c.dropbox
        root.tailscaleLockedBaseline = c.tailscale

        // Check polling timers immediately stopped while locked.
        var lockedAgentsTimers = root.runningPollingTimers(root.agentsMain).length
        var lockedDropboxTimers = root.runningPollingTimers(root.dropboxService).length
        var lockedTailscaleTimers = root.runningPollingTimers(root.tailscaleService).length
        root.check(lockedAgentsTimers === 0, "agents stops all polling timers while sessionLocked (running=" + lockedAgentsTimers + ")")
        root.check(lockedDropboxTimers === 0, "dropbox stops all polling timers while sessionLocked (running=" + lockedDropboxTimers + ")")
        root.check(lockedTailscaleTimers === 0, "tailscale stops all polling timers while sessionLocked (running=" + lockedTailscaleTimers + ")")

        // Verify FrameAnimations are stopped when locked/idle/hidden/reduceMotion.
        root.imagePickerItem.opened = true
        root.imagePickerItem.layoutSettled = false
        root.imagePickerItem.renderedFrames = 0
        root.backgroundItem.suspended = true

        var prevReduceMotion = Style.reduceMotionOverride
        Style.reduceMotionOverride = true
        root.bondItem.working = true
        root.bondItem.animated = true

        var lockedFrameAnims = root.runningFrameAnimations(host).length
        root.check(lockedFrameAnims === 0, "zero FrameAnimations run while locked/hidden/reduceMotion (running=" + lockedFrameAnims + ")")

        root.imagePickerItem.opened = false
        root.bondItem.working = false
        Style.reduceMotionOverride = prevReduceMotion

        root.metrics = {
          unlockedActivePollingTimers: unlockedAgentsTimers + unlockedDropboxTimers + unlockedTailscaleTimers,
          lockedActivePollingTimers: lockedAgentsTimers + lockedDropboxTimers + lockedTailscaleTimers,
          lockedRunningFrameAnimations: lockedFrameAnims
        }

        phase = 1
        ticks = 0
        return
      }

      if (phase === 1) {
        // Hold locked for 600ms and confirm zero new polls fire while locked.
        if (ticks < 6) return
        root.check(c.agents === root.agentsLockedBaseline, "agents spawned no polls while locked (" + root.agentsLockedBaseline + " -> " + c.agents + ")")
        root.check(c.dropbox === root.dropboxLockedBaseline, "dropbox spawned no polls while locked (" + root.dropboxLockedBaseline + " -> " + c.dropbox + ")")
        root.check(c.tailscale === root.tailscaleLockedBaseline, "tailscale spawned no polls while locked (" + root.tailscaleLockedBaseline + " -> " + c.tailscale + ")")

        // Unlock: sessionLocked transitions true -> false.
        fakeShell.sessionLocked = false
        root.check(root.runningPollingTimers(root.agentsMain).length >= 1, "agents polling timer resumes on unlock")
        root.check(root.runningPollingTimers(root.dropboxService).length >= 1, "dropbox polling timer resumes on unlock")
        root.check(root.runningPollingTimers(root.tailscaleService).length >= 1, "tailscale polling timer resumes on unlock")

        phase = 2
        ticks = 0
        return
      }

      if (phase === 2) {
        var refreshed = c.agents > root.agentsLockedBaseline
          && c.dropbox > root.dropboxLockedBaseline
          && c.tailscale > root.tailscaleLockedBaseline
        if (!refreshed && ticks < 50) return
        root.check(c.agents > root.agentsLockedBaseline, "agents triggers refresh on unlock (" + root.agentsLockedBaseline + " -> " + c.agents + ")")
        root.check(c.dropbox > root.dropboxLockedBaseline, "dropbox triggers refresh on unlock (" + root.dropboxLockedBaseline + " -> " + c.dropbox + ")")
        root.check(c.tailscale > root.tailscaleLockedBaseline, "tailscale triggers refresh on unlock (" + root.tailscaleLockedBaseline + " -> " + c.tailscale + ")")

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
    bondItem = loadComponent("shell/plugins/panels/disklock/Bond.qml", {})
    introItem = loadComponent("shell/services/BackgroundIntro.qml", {
      startupPending: false
    })

    if (!agentsMain || !dropboxService || !tailscaleService || !backgroundItem || !imagePickerItem || !dictationItem || !bondItem || !introItem) {
      finish()
      return
    }
    phaseTimer.start()
  }
}
