import QtQuick
import Quickshell
import Quickshell.Io

// Runs the real Clipboard plugin against a fake shell config and stubbed
// wl-paste/wl-copy, in one of two scenarios (CLIPBOARD_SCENARIO):
// - "switch": a history in memory loads there from the start, entries expire
//   on load and on time, an expired text is cleared from the live clipboard,
//   and switching to disk and back moves the history and its image each way.
// - "hold": a shell.json that is unreadable, or reads as defaults for a moment
//   while being rewritten, never moves a history in memory to disk; a switch
//   held while it was unreadable applies once it reads again; and a switch made
//   while the history is still being moved is applied after it.
// - "failed-move": a move to disk that init.sh cannot finish leaves the history
//   in memory and records nothing; "failed-switch" does the same for a switch
//   made while the history runs, whose stopped watchers must not come back.
// - "unreadable-start" and "unreadable-start-disk": a shell started with an
//   unreadable shell.json starts where the history already is, in memory or
//   on disk, and moves nothing until shell.json reads again.
// - "re-report": the selection reported when the history starts (a snapshot,
//   and each watcher's first report) keeps the age of its entry.
// - "clone": a clone of the plugin, whose shell is the scoped plugin API with
//   no shellConfig, keeps a history set to memory there.
ShellRoot {
  id: root

  readonly property string scenario: Quickshell.env("CLIPBOARD_SCENARIO")
  readonly property string home: Quickshell.env("HOME")
  readonly property string runtime: Quickshell.env("XDG_RUNTIME_DIR")
  readonly property string stub: Quickshell.env("CLIPBOARD_STUB")
  readonly property string diskHistory: home + "/.local/state/omarchy/clipboard-history.json"
  readonly property string diskImages: home + "/.local/state/omarchy/clipboard-images"
  readonly property string memoryHistory: runtime + "/omarchy/clipboard/history.json"
  readonly property string memoryImages: runtime + "/omarchy/clipboard/images"
  readonly property var memoryConfig: ({ version: 1, clipboard: { history: "memory" } })
  readonly property var diskConfig: ({ version: 1, clipboard: { history: "disk" } })

  property var failures: []
  property var clipboard: null
  property string phase: "seed"
  property int ticks: 0
  property int waited: 0
  property real seededAt: 0
  readonly property bool simpleScenario: scenario !== "switch" && scenario !== "hold"
  readonly property bool startsUnreadable: scenario.indexOf("unreadable-start") === 0

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

  function finish() {
    poll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures, phase: phase }))
  }

  function texts() {
    return clipboard.history.map(function(entry) { return entry.type === "text" ? entry.text : "image:" + entry.path })
  }

  // Asks bash about the files, so the checks see the disk as it is.
  function probe(nextPhase) {
    probeProc.nextPhase = nextPhase
    probeProc.command = ["bash", "-c",
      "while read -r target; do echo \"init $target\"; done < \"$CLIPBOARD_STUB/init.log\"; " +
      "echo \"watches $(wc -l < \"$CLIPBOARD_STUB/watch.log\" 2>/dev/null || echo 0)\"; " +
      "for f in \"$@\"; do if [[ -e $f ]]; then stat -c '%n %a' -- \"$f\"; else echo \"$f missing\"; fi; done",
      "probe", diskHistory, diskImages + "/pic.png", memoryHistory, memoryImages + "/pic.png"]
    phase = "probing"
    probeProc.running = true
  }

  function probed(path) {
    var lines = probeProc.output.split("\n")
    for (var i = 0; i < lines.length; i++)
      if (lines[i].indexOf(path + " ") === 0) return lines[i].slice(path.length + 1)
    return "unknown"
  }

  // How many times a watcher had started at the last probe.
  function watchStarts() {
    var line = probeProc.output.split("\n").filter(function(l) { return l.indexOf("watches ") === 0 })[0]
    return line ? Number(line.slice(8)) : -1
  }

  // The targets init.sh had been run with at the last probe.
  function initTargets() {
    return probeProc.output.split("\n").filter(function(line) { return line.indexOf("init ") === 0 })
      .map(function(line) { return line.slice(5) })
  }

  QtObject {
    id: fakeShell
    property var shellConfig: root.scenario === "failed-move" ? root.diskConfig
      : root.startsUnreadable ? ({ version: 1 }) : root.memoryConfig
    property bool userConfigUnreadable: root.startsUnreadable
  }

  // The scoped API a cloned plugin gets: its section, and no shellConfig.
  QtObject {
    id: cloneShell
    property var clipboardConfig: ({ history: "memory" })
    property bool userConfigUnreadable: false
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }
  FileView { id: seedFile; path: root.scenario === "unreadable-start-disk" ? root.diskHistory : root.memoryHistory; atomicWrites: true; onSaved: root.start() }
  FileView { id: liveFile; path: root.stub + "/live"; atomicWrites: true }
  // blockLoading makes reload() and text() read the file as it is now.
  FileView { id: copyLog; path: root.stub + "/wl-copy.log"; blockLoading: true; printErrors: false }
  FileView { id: failFile; path: root.stub + "/fail-init"; atomicWrites: true }
  FileView { id: slowFile; path: root.stub + "/slow-init"; atomicWrites: true }

  Process {
    id: probeProc
    property string nextPhase: ""
    property string output: ""
    stdout: StdioCollector { onStreamFinished: probeProc.output = text }
    onExited: root.phase = nextPhase
  }

  Component.onCompleted: {
    var minute = 60000
    seededAt = Date.now()
    var entries = scenario !== "switch" ? [{ type: "text", text: "kept", copiedAt: seededAt - 10 * minute }] : [
      { type: "text", text: "expired-on-load", copiedAt: seededAt - 61 * minute },
      { type: "text", text: "expires-soon", copiedAt: seededAt - 60 * minute + 5000 },
      { type: "text", text: "undated" },
      { type: "image", path: memoryImages + "/pic.png", mime: "image/png", copiedAt: seededAt }
    ]
    seedFile.setText(JSON.stringify(entries))
  }

  function start() {
    if (clipboard) return
    var path = Quickshell.env("OMARCHY_PATH")
    var comp = Qt.createComponent("file://" + path + "/shell/plugins/clipboard/Clipboard.qml")
    if (comp.status !== Component.Ready) { check(false, "Clipboard.qml loads: " + comp.errorString()); finish(); return }
    clipboard = comp.createObject(root, { omarchyPath: path, initScript: root.stub + "/init-logged" })
    // The shell's Loader hands `shell` over after the plugin is created.
    clipboard.shell = scenario === "clone" ? cloneShell : fakeShell
    phase = simpleScenario ? "started" : "memory-start"
    poll.start()
  }

  Timer {
    id: poll
    interval: 100
    repeat: true
    onTriggered: {
      if (++root.ticks > 125) {
        root.check(false, "timed out in phase " + root.phase + " with " + JSON.stringify({
          loaded: root.clipboard.historyLoaded, path: root.clipboard.historyPath, history: root.clipboard.history }))
        root.finish()
        return
      }
      var c = root.clipboard
      switch (root.phase) {
      case "started":
        if (!c.historyLoaded) return
        root.probe("started-files")
        return
      case "started-files":
        if (root.scenario === "failed-move") {
          root.check(c.historyLoaded && c.history.length === 0 && c.loadedHistoryPath === "",
            "a failed move records nothing: " + JSON.stringify({ path: c.loadedHistoryPath, history: c.history }))
          root.check(root.probed(root.memoryHistory) !== "missing", "a failed move leaves the history in memory")
          root.check(root.probed(root.diskHistory) === "missing", "a failed move puts nothing on disk")
        }
        if (root.scenario === "unreadable-start") {
          root.check(c.historyPath === root.memoryHistory, "an unreadable shell.json starts where the history is, in memory: " + c.historyPath)
          // A history on disk as well (left by an older setup) is not moved into memory over this one.
          root.check(root.probed(root.diskHistory) !== "missing", "an unreadable shell.json moves no history between places")
          root.check(JSON.stringify(root.texts()) === JSON.stringify(["kept"]), "the history in memory loads: " + JSON.stringify(root.texts()))
          // Read again, still asking for memory: nothing moves.
          fakeShell.shellConfig = root.memoryConfig
          fakeShell.userConfigUnreadable = false
          root.waited = 0
          root.phase = "readable-again"
          return
        }
        if (root.scenario === "unreadable-start-disk") {
          root.check(c.historyPath === root.diskHistory, "an unreadable shell.json starts where the history is, on disk: " + c.historyPath)
          root.check(root.probed(root.memoryHistory) === "missing", "an unreadable shell.json moves no history to memory")
          root.check(JSON.stringify(root.texts()) === JSON.stringify(["kept"]), "the history on disk loads: " + JSON.stringify(root.texts()))
        }
        if (root.scenario === "failed-switch") {
          root.check(root.watchStarts() === 2, "both watchers start with the history: " + root.watchStarts())
          failFile.setText("1")
          fakeShell.shellConfig = root.diskConfig
          root.phase = "switch-failing"
          return
        }
        if (root.scenario === "re-report") {
          root.waited = 0
          root.phase = "reported"
          return
        }
        if (root.scenario === "clone") {
          root.check(c.historyPath === root.memoryHistory, "a clone keeps a history set to memory there: " + c.historyPath)
          root.check(root.probed(root.diskHistory) === "missing", "a clone puts no history on disk")
          root.check(JSON.stringify(root.texts()) === JSON.stringify(["kept"]), "a clone loads the history in memory: " + JSON.stringify(root.texts()))
        }
        root.finish()
        return
      case "reported":
        // The snapshot and the watcher report within a moment of the start.
        if (++root.waited < 15) return
        root.check(JSON.stringify(root.texts()) === JSON.stringify(["kept"]), "the reported selection is the entry: " + JSON.stringify(root.texts()))
        root.check(c.history[0].copiedAt === root.seededAt - 10 * 60000,
          "the selection reported at start keeps its entry's age: " + (root.seededAt - c.history[0].copiedAt) + " ms old")
        root.finish()
        return
      case "switch-failing":
        if (!c.historyReady || c.loadedHistoryPath !== "" || c.historyPath !== root.diskHistory) return
        // Longer than the watchers' restart delay.
        root.waited = 0
        root.phase = "switch-failed"
        return
      case "switch-failed":
        if (++root.waited < 25) return
        root.probe("switch-failed-files")
        return
      case "switch-failed-files":
        root.check(root.watchStarts() === 2, "no watcher comes back after a failed switch: " + root.watchStarts() + " starts")
        root.check(c.history.length === 0, "a failed switch records nothing: " + JSON.stringify(c.history))
        root.check(root.probed(root.memoryHistory) !== "missing", "a failed switch leaves the history in memory")
        root.finish()
        return
      case "readable-again":
        if (++root.waited < 15) return
        root.probe("readable-files")
        return
      case "readable-files":
        root.check(root.initTargets().length === 1, "a shell.json that reads again as memory moves nothing: " + JSON.stringify(root.initTargets()))
        root.check(c.historyPath === root.memoryHistory, "the history stays in memory")
        root.finish()
        return
      case "memory-start":
        if (!c.historyLoaded) return
        root.probe("memory-started")
        return
      case "memory-started":
        root.check(root.initTargets().length === 1, "the history was prepared once at start: " + JSON.stringify(root.initTargets()))
        root.check(c.historyPath === root.memoryHistory, "a history set to memory loads from memory: " + c.historyPath)
        root.check(root.initTargets().every(function(target) { return target !== root.diskHistory }),
          "starting in memory never prepares a history on disk: " + JSON.stringify(root.initTargets()))
        if (root.scenario === "hold") {
          fakeShell.userConfigUnreadable = true
          fakeShell.shellConfig = { version: 1 }
          root.waited = 0
          root.phase = "unreadable"
          return
        }
        root.check(c.expireMs === 60 * 60000, "history in memory expires after 60 minutes by default: " + c.expireMs)
        root.check(JSON.stringify(root.texts()) === JSON.stringify(["expires-soon", "undated", "image:" + root.memoryImages + "/pic.png"]),
          "an expired entry is dropped on load: " + JSON.stringify(root.texts()))
        root.check(c.history.length > 1 && c.history[1].copiedAt >= root.seededAt, "an undated entry is dated when expiry starts: " + JSON.stringify(c.history))
        liveFile.setText("expires-soon")
        root.phase = "expiring"
        return
      case "expiring":
        if (c.history.some(function(entry) { return entry.text === "expires-soon" })) return
        root.check(JSON.stringify(root.texts()) === JSON.stringify(["undated", "image:" + root.memoryImages + "/pic.png"]),
          "an entry leaves the history when it expires: " + JSON.stringify(root.texts()))
        root.phase = "clearing"
        return
      case "clearing":
        copyLog.reload()
        if ((copyLog.text() || "").indexOf("--clear") < 0) return
        fakeShell.shellConfig = root.diskConfig
        root.phase = "to-disk"
        return
      case "to-disk":
        if (!c.historyLoaded || c.historyPath !== root.diskHistory) return
        root.check(c.expireMs === 0, "on disk, nothing expires by default")
        root.check(JSON.stringify(root.texts()) === JSON.stringify(["undated", "image:" + root.diskImages + "/pic.png"]),
          "the history moves to disk with its image: " + JSON.stringify(root.texts()))
        root.probe("disk-files")
        return
      case "disk-files":
        root.check(root.probed(root.memoryHistory) === "missing", "no history is left in memory")
        root.check(root.probed(root.memoryImages + "/pic.png") === "missing", "no image is left in memory")
        root.check(root.probed(root.diskHistory) === "600", "the history on disk is private: " + root.probed(root.diskHistory))
        root.check(root.probed(root.diskImages + "/pic.png") !== "missing", "the image moved to disk")
        fakeShell.shellConfig = root.memoryConfig
        root.phase = "to-memory"
        return
      case "to-memory":
        if (!c.historyLoaded || c.historyPath !== root.memoryHistory) return
        root.check(JSON.stringify(root.texts()) === JSON.stringify(["undated", "image:" + root.memoryImages + "/pic.png"]),
          "the history moves back to memory with its image: " + JSON.stringify(root.texts()))
        root.probe("memory-files")
        return
      case "memory-files":
        root.check(root.probed(root.diskHistory) === "missing", "no history is left on disk")
        root.check(root.probed(root.diskImages + "/pic.png") === "missing", "no image is left on disk")
        root.check(root.probed(root.memoryHistory) === "600", "the history in memory is private: " + root.probed(root.memoryHistory))
        root.check(root.probed(root.memoryImages + "/pic.png") !== "missing", "the image moved to memory")
        root.finish()
        return
      case "unreadable":
        if (++root.waited < 15) return
        root.check(c.historyInMemory && c.historyPath === root.memoryHistory, "an unreadable shell.json keeps the history in memory")
        // Fixed to a config without the section: the held switch to disk applies.
        fakeShell.userConfigUnreadable = false
        fakeShell.shellConfig = { version: 1 }
        root.phase = "fixed-to-disk"
        return
      case "fixed-to-disk":
        if (!c.historyLoaded || c.historyPath !== root.diskHistory) return
        fakeShell.shellConfig = root.memoryConfig
        root.phase = "back-to-memory"
        return
      case "back-to-memory":
        if (!c.historyLoaded || c.historyPath !== root.memoryHistory) return
        root.waited = 0
        root.phase = "rewriting"
        return
      case "rewriting":
        ++root.waited
        if (root.waited === 1) fakeShell.shellConfig = { version: 1 }
        if (root.waited === 4) fakeShell.shellConfig = root.memoryConfig
        if (root.waited < 15) return
        root.check(c.historyInMemory && c.historyPath === root.memoryHistory, "a shell.json read mid-rewrite keeps the history in memory")
        root.check(JSON.stringify(root.texts()) === JSON.stringify(["kept"]), "the history in memory is intact: " + JSON.stringify(root.texts()))
        root.probe("hold-files")
        return
      case "hold-files":
        root.check(root.initTargets().length === 3, "a rewrite of shell.json moves nothing: " + JSON.stringify(root.initTargets()))
        root.check(root.probed(root.diskHistory) === "missing", "no history reached the disk")
        // A slow move to disk, and a switch back to memory while it runs.
        slowFile.setText("1")
        fakeShell.shellConfig = root.diskConfig
        root.phase = "slow-switch"
        return
      case "slow-switch":
        // initProc runs once the switch is applied; switch back while it does.
        if (!c.historyReady) {
          fakeShell.shellConfig = root.memoryConfig
          root.phase = "after-slow-switch"
        }
        return
      case "after-slow-switch":
        if (!c.historyLoaded || c.historyPath !== root.memoryHistory) return
        root.probe("after-slow-files")
        return
      case "after-slow-files":
        root.check(root.initTargets().length === 5, "the move to disk and the switch back each ran: " + JSON.stringify(root.initTargets()))
        slowFile.setText("")
        root.check(c.historyInMemory && c.historyPath === root.memoryHistory, "a switch made during a move is applied after it: " + c.historyPath)
        root.check(JSON.stringify(root.texts()) === JSON.stringify(["kept"]), "the history comes back to memory intact: " + JSON.stringify(root.texts()))
        root.probe("final-files")
        return
      case "final-files":
        root.check(root.probed(root.diskHistory) === "missing", "no history is left on disk after switching back")
        root.finish()
        return
      }
    }
  }
}
