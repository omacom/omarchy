import QtQuick
import Quickshell
import Quickshell.Io
import "services"

ShellRoot {
  id: root
  readonly property string mode: Quickshell.env("OMARCHY_APP_SEARCH_MODE") || "retry"
  property bool enableTriggered: false
  property bool done: false

  function finish(ok, reason) {
    if (done) return
    done = true
    result.setText(JSON.stringify(ok ? { ok: true } : { ok: false, reason: reason }))
  }

  function hasFrecencyPath() {
    for (const child of library.data) if (child instanceof FileView && child.path === library.frecencyPath) return true
    return false
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); preload: false }

  Process {
    id: clearHistory
    command: ["rm", "--", library.frecencyPath]
    onExited: function(code) {
      if (code) root.finish(false, "could not clear launcher history")
    }
  }

  // Fail the actual save, after the private file is ready and loaded.
  Process {
    id: blockSave
    command: ["bash", "-c", "mkdir -- \"$1.saved\" && mv -T --exchange -- \"$1\" \"$1.saved\"", "block-save", library.frecencyPath]
    onExited: function(code) {
      if (code) root.finish(false, "could not block the save")
      else library.recordUsage("app:firefox")
    }
  }

  QtObject {
    id: fakeShell
    property var bar: null
    // Mirror shell.qml: opt-out starts from builtin defaults and switches in ShellRoot.onCompleted.
    property var shellConfig: root.mode === "enable" ? ({ launcher: { frecency: false } }) : ({ launcher: { fuzzy: true, frecency: true } })
  }

  AppLibrary {
    id: library
    shell: root.mode === "retry" ? null : fakeShell
    deferStartupScans: true
    onHistoryAvailableChanged: {
      if (root.mode === "blocked" && !historyAvailable)
        root.finish(!frecencyReady && !root.hasFrecencyPath(), "opened an unavailable history file")
    }

    onFrecencyStoreChanged: {
      if (root.mode === "clear" && frecencyStore.loaded && !frecencyStore.dirty && !root.done) {
        if (frecencyStore.state.entries["app:firefox"]) clearHistory.running = true
        else {
          recordUsage("app:after")
          root.finish(true, "")
        }
      }
      if (root.mode === "retry" && frecencyStore.loaded && !frecencyStore.dirty && !root.done) blockSave.running = true
      if (root.mode !== "enable" || !root.enableTriggered || !frecencyStore.loaded) return
      const opts = menuSearchOptions()
      const existing = opts.usageBoost ? opts.usageBoost("app:existing.desktop", 1200) : 0
      const enabled = opts.usageBoost ? opts.usageBoost("app:enabled.desktop", 1200) : 0
      const ignored = opts.usageBoost ? opts.usageBoost("app:ignored.desktop", 1200) : -1
      const ok = frecencyReady && !fuzzySearchEnabled && frecencyEnabled && opts.fuzzy === false && existing > 0 && enabled > 0 && ignored === 0
      root.finish(ok, ok ? "" : JSON.stringify({ frecencyReady, fuzzySearchEnabled, frecencyEnabled, existing, enabled, ignored }))
    }

    Component.onCompleted: {
      if (root.mode !== "retry") return
      for (const child of data) {
        if (child instanceof FileView) child.saveFailed.connect(function() { if (child.path === library.frecencyPath) root.finish(true, "") })
      }
    }
  }

  Component.onCompleted: {
    if (root.mode !== "opt-out" && root.mode !== "enable") return
    if (root.mode === "opt-out") fakeShell.shellConfig = { launcher: { frecency: false } }
    library.recordUsage("app:ignored.desktop")
    settleTimer.start()
  }

  Timer {
    id: settleTimer
    interval: 200
    onTriggered: {
      const opts = library.menuSearchOptions()
      const ok = !library.frecencyEnabled && library.fuzzySearchEnabled && !library.frecencyReady && !library.frecencyStore.loaded &&
        Object.keys(library.frecencyStore.state.entries).length === 0 && opts.fuzzy === true && opts.usageBoost === null && !root.hasFrecencyPath()
      if (!ok || root.mode === "opt-out") { root.finish(ok, ok ? "" : JSON.stringify({ ready: library.frecencyReady, loaded: library.frecencyStore.loaded, hasPath: root.hasFrecencyPath() })); return }
      root.enableTriggered = true
      fakeShell.shellConfig = { launcher: { fuzzy: false, frecency: true } }
      library.recordUsage("app:enabled.desktop")
    }
  }
}
