pragma Singleton
import QtQuick
import Quickshell

// Tracks the bottom screen inset (in logical pixels) reserved by an active
// on-screen keyboard, and optionally the Wayland output name it occupies.
// Any OSK can publish its visible height to $XDG_RUNTIME_DIR/omarchy-osk-height
// as `<height>` or `<height> <output>` (and write `0` when hidden). Uses
// WatchedFile with no polling and no spawned processes.
Singleton {
  id: root

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string insetFilePath: runtimeDir ? runtimeDir + "/omarchy-osk-height" : ""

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

  readonly property var insetState: parseState(insetFile.text)
  readonly property int bottomInset: insetState.height
  readonly property string output: insetState.output

  function refresh() {
    if (insetFilePath) insetFile.reread()
  }

  readonly property WatchedFile insetFile: WatchedFile {
    path: root.insetFilePath
  }
}
