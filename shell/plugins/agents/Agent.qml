import QtQuick
import Quickshell.Io

// One agent's usage record, read straight off the data file that
// omarchy-agent-usage-update maintains. The panel never learns how the
// numbers were made — a record that appears in the usage directory is an
// agent, whoever wrote it.
Item {
  id: root
  visible: false

  property string agentId: ""
  property string path: ""
  property var record: null
  property double updatedAtMs: 0

  // The text the current record was parsed from, so a reload that finds the
  // file unchanged doesn't hand every listener an identical new record.
  property string parsedText: ""

  FileView {
    id: agentFile
    path: root.path
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.parse(text())
    onLoadFailed: root.clear()
  }

  // The usage update rewrites records with an atomic mv, which replaces the
  // inode. Should inotify fail to rearm on the new one (watch quota, ENOSPC),
  // the FileView goes quiet, so Main.qml also reloads every record after each
  // update run (#9974).
  function reload() { agentFile.reload() }

  function clear() {
    root.parsedText = ""
    root.record = null
    root.updatedAtMs = 0
  }

  function parse(content) {
    var text = String(content || "")
    // Every usage update stamps a fresh updatedAt even on unchanged records;
    // keep the parsed record reference unchanged so idle refreshes don't
    // rebuild the panel, while refreshing updatedAtMs for staleness checks.
    var key = text.replace(/"updatedAt"\s*:\s*"[^"]*"/, "")
    if (root.record && key === root.parsedText) {
      var match = text.match(/"updatedAt"\s*:\s*"([^"]*)"/)
      var freshMs = match ? Date.parse(match[1]) : NaN
      if (isFinite(freshMs)) root.updatedAtMs = freshMs
      return
    }
    try {
      var parsed = JSON.parse(text)
      root.record = parsed && typeof parsed === "object" ? parsed : null
      root.parsedText = root.record ? key : ""
      var parsedMs = root.record ? Date.parse(String(root.record.updatedAt || "")) : NaN
      root.updatedAtMs = isFinite(parsedMs) ? parsedMs : 0
    } catch (e) {
      console.warn("agents", "Ignoring bad usage record", root.path, e)
      root.clear()
    }
  }
}
