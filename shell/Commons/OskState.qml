pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// Tracks the bottom screen inset (in logical pixels) reserved by an active
// on-screen keyboard, and optionally the Wayland output name it occupies.
// Any OSK can publish its visible height to $XDG_RUNTIME_DIR/omarchy-osk-height
// as `<height>` or `<height> <output>` (and write `0` when hidden).
//
// Splits watcher and synchronous reader FileViews (matching ShortcutList.qml)
// and watches $XDG_RUNTIME_DIR via inotifywait only while an opted-in overlay
// is open, so creation, atomic replacement, and delete-and-recreate after
// opening are picked up immediately with zero polling and zero idle processes.
Singleton {
  id: root

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string insetFileName: "omarchy-osk-height"
  readonly property string insetFilePath: runtimeDir ? runtimeDir + "/" + insetFileName : ""

  property int activeOverlayCount: 0
  property string insetText: ""
  property bool _readFailed: false

  function attach() {
    activeOverlayCount++
    refresh()
  }

  function detach() {
    activeOverlayCount = Math.max(0, activeOverlayCount - 1)
  }

  function parseState(raw) {
    var trimmed = String(raw || "").trim()
    if (!trimmed) return { height: 0, output: "" }
    var match = /^(\d+)(?:\s+(\S+))?$/.exec(trimmed)
    if (!match) return { height: 0, output: "" }
    var parsed = parseInt(match[1], 10)
    if (isNaN(parsed) || parsed <= 0) return { height: 0, output: "" }
    return {
      height: parsed,
      output: match[2] || ""
    }
  }

  function parseInset(raw) {
    return parseState(raw).height
  }

  function insetForScreen(screenName, multiMonitor) {
    var current = insetState
    if (current.height <= 0) return 0
    if (current.output) return screenName && current.output === screenName ? current.height : 0
    return multiMonitor ? 0 : current.height
  }

  function handlesDirEvent(fileName) {
    return String(fileName || "").trim() === root.insetFileName
  }

  readonly property var insetState: parseState(insetText)
  readonly property int bottomInset: insetState.height
  readonly property string output: insetState.output

  function _rearmWatcher() {
    watcher.watchChanges = false
    watcher.watchChanges = true
    watcher.reload()
  }

  function refresh() {
    if (!insetFilePath) {
      insetText = ""
      return
    }
    _rearmWatcher()
    _readFailed = false
    reader.reload()
    insetText = !_readFailed && reader.loaded ? String(reader.text() || "") : ""
  }

  onInsetFilePathChanged: Qt.callLater(function() { root.refresh() })

  // Runs only while at least one opted-in overlay is open, catching file
  // creation, atomic move-over, or delete-and-recreate without polling.
  readonly property Process dirWatcher: Process {
    command: ["setpriv", "--pdeathsig", "TERM", "inotifywait", "-m", "-q",
      "-e", "create,modify,close_write,delete,moved_to,moved_from",
      "--format", "%f", root.runtimeDir]
    running: root.activeOverlayCount > 0 && root.runtimeDir !== ""
    onRunningChanged: if (running) root.refresh()
    stdout: SplitParser {
      onRead: function(line) {
        if (root.handlesDirEvent(line)) root.refresh()
      }
    }
  }

  readonly property FileView reader: FileView {
    path: root.insetFilePath
    preload: false
    blockAllReads: true
    printErrors: false
    onLoadFailed: root._readFailed = true
  }

  readonly property FileView watcher: FileView {
    path: root.insetFilePath
    watchChanges: true
    printErrors: false
    preload: false
    onFileChanged: root.refresh()
  }

  Component.onDestruction: dirWatcher.running = false
}
