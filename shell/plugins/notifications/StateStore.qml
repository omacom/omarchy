// Persistent notification state in ~/.local/state/omarchy/notifications/:
// live.json (on screen), history.json, and quiet.json. Each file is read once
// at startup and rewritten whole a moment after it changes, so a burst of
// arrivals writes it once.

import QtQuick
import Quickshell
import Quickshell.Io

import "Store.js" as Store

Item {
  id: store
  visible: false

  required property var host

  readonly property string stateDir: Quickshell.env("HOME") + "/.local/state/omarchy/notifications"
  property bool storeReady: false
  property bool liveLoaded: false
  property bool historyLoaded: false
  property bool quietLoaded: false
  // Persisted rows: on screen oldest first, history newest first.
  property var liveEntries: []
  property var historyEntries: []
  property var unsaved: ({})
  property var storeReloads: ({})

  function storePut(row) {
    // The transient hint asks to by-pass persistence: such a card is not
    // restored after a restart or kept in history, and its sender sends it
    // again when it still applies. An update that turns a card transient takes
    // its stored row out.
    if (row.transient) {
      storeDrop(row.key)
      return
    }
    liveEntries = Store.putLive(liveEntries, Store.persistable(row))
    saveSoon("live")
  }

  // A row that closes moves from live to history.
  function storeClose(key, reason) {
    var entry = Store.liveEntry(liveEntries, key)
    if (!entry) return
    storeDrop(key)
    storeRecord(entry, reason)
  }

  function storeDrop(key) {
    if (!Store.liveEntry(liveEntries, key)) return
    liveEntries = Store.dropLive(liveEntries, key)
    saveSoon("live")
  }

  // Straight to history: a row that closed, or one quiet kept off the screen.
  function storeRecord(row, reason) {
    var now = Date.now() / 1000
    historyEntries = Store.addHistory(historyEntries, Store.closedEntry(row, reason, now), now)
    host.pruneParked()
    saveSoon("history")
  }

  // History as of now: rows past their retention go, from disk too.
  function currentHistory() {
    var kept = Store.retain(historyEntries, Date.now() / 1000)
    if (kept.length !== historyEntries.length) {
      historyEntries = kept
      saveSoon("history")
    }
    return kept
  }

  function saveSoon(file) {
    unsaved[file] = true
    if (!saveTimer.running) saveTimer.start()
  }

  // Started, never restarted, so a flood still writes every quarter second.
  Timer {
    id: saveTimer
    interval: 250
    onTriggered: store.flushStore()
  }

  // A file is written only once it has been read, so startup never
  // overwrites what the last session left; its loader saves again.
  function flushStore(closing) {
    if (unsaved.live && liveLoaded) flushFile("live", liveFile, Store.serialise(liveEntries), closing)
    if (unsaved.history && historyLoaded) flushFile("history", historyFile, Store.serialise(historyEntries), closing)
    if (unsaved.quiet && quietLoaded) flushFile("quiet", quietFile, Store.serialiseQuiet({ dnd: host.doNotDisturb }), closing)
  }

  function flushFile(file, view, contents, closing) {
    if (storeReloads[file] === "reading") return
    if (storeReloads[file] === "failed") {
      if (closing) return
      // FileView caches even failed writes and skips identical text until reloaded.
      storeReloads[file] = "reading"
      view.reload()
      return
    }
    delete unsaved[file]
    view.setText(contents)
  }

  function storeSaveFailed(file, error) {
    unsaved[file] = true
    storeReloads[file] = "failed"
    console.warn("Could not save notification " + file + " state (FileView error " + error + ")")
  }

  function storeRead(file, load, text) {
    if (storeReloads[file] === "reading") {
      storeResumed(file)
    } else {
      load(text)
    }
  }

  function storeResumed(file) {
    if (!storeReloads[file]) return
    // A newer write can finish in place of a reload. Defer the next write in either case.
    delete storeReloads[file]
    saveSoon(file)
  }

  function loadLive(text) {
    if (liveLoaded) return
    var stored = Store.parseLive(text)
    liveLoaded = true
    host.restoreRows(stored, false)
    // A row with no room to come back is not on screen to close later, and
    // anything that arrived while the file was being read is newer.
    liveEntries = Store.mergeLive(stored.filter(function(entry) { return !!host.liveKeys[entry.key] }), liveEntries)
    if (unsaved.live || Store.serialise(liveEntries) !== String(text)) saveSoon("live")
  }

  function loadHistory(text) {
    if (historyLoaded) return
    historyEntries = Store.retain(historyEntries.concat(Store.parseHistory(text)), Date.now() / 1000)
    historyLoaded = true
    if (unsaved.history || Store.serialise(historyEntries) !== String(text)) saveSoon("history")
  }

  function loadQuiet(text) {
    if (quietLoaded) return
    applyQuiet(Store.parseQuiet(text))
  }

  function applyQuiet(read) {
    if (quietLoaded) return
    if (read) {
      host.doNotDisturb = read.dnd
    }
    quietLoaded = true
    if (unsaved.quiet) saveSoon("quiet")
  }

  // The files exist before anything writes them, at 0600; an atomic write
  // keeps the mode of the file it replaces.
  FileView {
    id: liveFile
    path: store.storeReady ? store.stateDir + "/live.json" : ""
    atomicWrites: true
    printErrors: false
    onLoaded: store.storeRead("live", store.loadLive, text())
    onLoadFailed: store.storeRead("live", store.loadLive, "")
    onSaveFailed: function(error) { store.storeSaveFailed("live", error) }
    onSaved: store.storeResumed("live")
  }

  FileView {
    id: historyFile
    path: store.storeReady ? store.stateDir + "/history.json" : ""
    atomicWrites: true
    printErrors: false
    onLoaded: store.storeRead("history", store.loadHistory, text())
    onLoadFailed: store.storeRead("history", store.loadHistory, "")
    onSaveFailed: function(error) { store.storeSaveFailed("history", error) }
    onSaved: store.storeResumed("history")
  }

  FileView {
    id: quietFile
    path: store.storeReady ? store.stateDir + "/quiet.json" : ""
    atomicWrites: true
    printErrors: false
    onLoaded: store.storeRead("quiet", store.loadQuiet, text())
    onLoadFailed: store.storeRead("quiet", store.loadQuiet, "")
    onSaveFailed: function(error) { store.storeSaveFailed("quiet", error) }
    onSaved: store.storeResumed("quiet")
  }

  // Once at startup: the private directory and its files. Older layouts'
  // leftovers are removed by a migration.
  Process {
    id: storePrepare
    command: ["bash", "-c",
      "umask 077\n" +
      "dir=$1\n" +
      "mkdir -p -- \"$dir\" && chmod 700 -- \"$dir\" || exit 1\n" +
      "for name in live.json history.json quiet.json; do\n" +
      "  file=$dir/$name\n" +
      "  if [[ -L $file ]]; then rm -f -- \"$file\"; fi\n" +
      "  if [[ -f $file ]]; then chmod 600 -- \"$file\"; elif [[ ! -e $file ]]; then : >\"$file\"; fi\n" +
      "done\n",
      "omarchy-notifications-state", store.stateDir]
    onExited: function(code) { store.storeReady = code === 0 }
  }

  Component.onCompleted: storePrepare.running = true
}
