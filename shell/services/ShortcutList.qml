import QtQuick
import Quickshell.Io

// Reads and watches default/omarchy/shortcuts for GlobalShortcut registration.
//
// Replacing one package with another (e.g. omarchy-dev -> omarchy) removes the
// old package's files and parent directory before extracting the replacement.
// Deleting the parent directory drops inotify watches on it, so a plain
// FileView clears text() to "" (destroying every GlobalShortcut) and never sees
// the recreated file.
//
// Like WatchedFile, split watching and synchronous reading into separate
// FileViews so every read is synchronous and we always arm the watcher before
// the final read. On load failure (missing or unreadable file/dir), keep the
// last loaded shortcuts intact and poll with backoff until a clean read
// succeeds and re-arms the watcher. On a shrink (such as a non-atomic
// zero-byte creation or partial write), confirm the exact same candidate once
// before dropping existing registrations.
QtObject {
  id: root

  property string path: ""
  property int retryInterval: 250
  property int slowRetryInterval: 2000
  property int fastRetryLimit: 20
  property int confirmInterval: 150
  property var shortcuts: []
  property bool recovering: false
  property bool confirmingShrink: false
  readonly property int activeRetryInterval: retryTimer.interval
  property string _lastRaw: ""
  property string _pendingShrinkRaw: ""
  property int _retryAttempts: 0
  property bool _readFailed: false
  property bool _reregisterPending: false

  function parse(raw) {
    var entries = []
    var lines = String(raw || "").split("\n")
    for (var i = 0; i < lines.length; i++) {
      var match = /^([A-Za-z]+)\s+(\S+)\s*$/.exec(lines[i])
      if (match && ["menu", "panel", "panelAt", "audio", "brightness", "ipc"].indexOf(match[1]) !== -1)
        entries.push({ kind: match[1], target: match[2], name: match[1] + "." + match[2] })
    }
    return entries
  }

  function _clearConfirm() {
    confirmTimer.stop()
    root._pendingShrinkRaw = ""
    if (root.confirmingShrink) root.confirmingShrink = false
  }

  function _enterRecovery() {
    if (!root.path) return
    root._clearConfirm()
    if (!root.recovering) root.recovering = true
    if (!retryTimer.running) {
      root._retryAttempts = 0
      retryTimer.interval = root.retryInterval
      retryTimer.start()
    }
  }

  function _exitRecovery() {
    retryTimer.stop()
    root._retryAttempts = 0
    retryTimer.interval = root.retryInterval
    if (root.recovering) root.recovering = false
  }

  function _rearmWatcher() {
    watcher.watchChanges = false
    watcher.watchChanges = true
    watcher.reload()
  }

  // Quickshell's FileView sets loaded from file existence even when opening
  // fails with a permission/read error, emitting loadFailed separately. Check
  // both so an unreadable existing file enters recovery instead of publishing "".
  function _readSync() {
    root._readFailed = false
    reader.reload()
    var raw = reader.text()
    if (root._readFailed || !reader.loaded) return { ok: false, text: "" }
    return { ok: true, text: String(raw || "") }
  }

  function _clearAll() {
    root._exitRecovery()
    root._clearConfirm()
    root._lastRaw = ""
    if (root.shortcuts.length > 0) root.shortcuts = []
  }

  function _publish(text, mode) {
    if (text === root._lastRaw) {
      root._clearConfirm()
      return
    }
    var parsed = root.parse(text)
    if (mode !== "immediate" && root.shortcuts.length > 0 && parsed.length < root.shortcuts.length) {
      if (mode !== "confirm" || !root.confirmingShrink || text !== root._pendingShrinkRaw) {
        root._pendingShrinkRaw = text
        if (!root.confirmingShrink) root.confirmingShrink = true
        confirmTimer.restart()
        return
      }
    }
    root._clearConfirm()
    root._lastRaw = text
    root.shortcuts = parsed
  }

  function _sync(rearm, mode) {
    if (!root.path) {
      root._clearAll()
      return
    }

    var result = root._readSync()
    if (!result.ok) {
      root._enterRecovery()
      return
    }

    // Now that the directory and file are verified readable on disk, re-arm the
    // watcher and perform the final read after it so no intervening write is
    // missed (matching WatchedFile's watch-before-read ordering).
    if (rearm || root.recovering) {
      root._rearmWatcher()
      result = root._readSync()
      if (!result.ok) {
        root._enterRecovery()
        return
      }
    }

    root._exitRecovery()
    root._publish(result.text, mode)
  }

  function _syncPath() {
    root._sync(true, "watch")
  }

  // Drops and recreates every published shortcut so Quickshell's Variants
  // rebuilds its GlobalShortcut registrations after a compositor drop.
  function reregister() {
    if (!root.path || root._reregisterPending) return
    root._reregisterPending = true
    root._clearConfirm()
    var current = root.shortcuts
    if (current.length > 0) root.shortcuts = []
    // Republish the last good list even if the file can't be read right now.
    Qt.callLater(function() {
      root._reregisterPending = false
      if (!root.path) return
      root.shortcuts = current
      root._syncPath()
    })
  }

  onPathChanged: {
    root._clearConfirm()
    root._exitRecovery()
    if (!root.path) {
      root._clearAll()
      return
    }
    Qt.callLater(root._syncPath)
  }

  Component.onCompleted: {
    if (root.path) root._sync(false, "immediate")
  }

  readonly property Timer retryTimer: Timer {
    interval: root.retryInterval
    repeat: true
    onTriggered: {
      if (!root.path) {
        root._exitRecovery()
        return
      }
      root._retryAttempts++
      if (root._retryAttempts >= root.fastRetryLimit && interval !== root.slowRetryInterval)
        interval = root.slowRetryInterval
      root._sync(true, "watch")
    }
  }

  readonly property Timer confirmTimer: Timer {
    interval: root.confirmInterval
    repeat: false
    onTriggered: root._sync(false, "confirm")
  }

  readonly property FileView reader: FileView {
    path: root.path
    preload: false
    blockAllReads: true
    printErrors: false
    onLoadFailed: root._readFailed = true
  }

  readonly property FileView watcher: FileView {
    path: root.path
    preload: false
    watchChanges: true
    printErrors: false
    onFileChanged: root._sync(true, "watch")
  }
}
