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
// and re-arms the watcher while an opted-in overlay is open so creation or
// delete-and-recreate after opening is picked up immediately, with zero idle
// timers or spawned processes when no overlay is open.
Singleton {
  id: root

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string insetFilePath: runtimeDir ? runtimeDir + "/omarchy-osk-height" : ""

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
  // creation or delete-and-recreate that FileView's inotify watch misses.
  readonly property Timer watchTimer: Timer {
    interval: 250
    repeat: true
    running: root.activeOverlayCount > 0 && root.insetFilePath !== ""
    onTriggered: root.refresh()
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
}
