pragma Singleton
import QtQuick
import Quickshell

// Tracks the bottom screen inset (in logical pixels) reserved by an active
// on-screen keyboard. Any OSK can publish its visible height by writing a
// non-negative integer to $XDG_RUNTIME_DIR/omarchy-osk-height (and 0 when
// hidden). Uses WatchedFile with no polling and no spawned processes.
Singleton {
  id: root

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string insetFilePath: runtimeDir ? runtimeDir + "/omarchy-osk-height" : ""

  function parseInset(raw) {
    var parsed = parseInt(String(raw || "").trim(), 10)
    return isNaN(parsed) || parsed < 0 ? 0 : parsed
  }

  readonly property int bottomInset: parseInset(insetFile.text)

  function refresh() {
    if (insetFilePath) insetFile.reread()
  }

  readonly property WatchedFile insetFile: WatchedFile {
    path: root.insetFilePath
  }
}
