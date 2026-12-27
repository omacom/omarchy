import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Where the cursor can cross from one display to another: only where the two
// touch, which is Hyprland's own way, or along the whole edge, also where the
// bigger one reaches past the smaller. The Display panel offers the choice, and
// crossing.py does the second for as long as it runs.
Item {
  id: root

  property bool wholeEdge: false
  // One display has nowhere to cross to.
  readonly property bool wanted: wholeEdge && Quickshell.screens.length > 1
  property bool restartPending: false

  function setWholeEdge(value) {
    root.wholeEdge = value
    Quickshell.execDetached(["omarchy-toggle", "whole-edge-crossing", value ? "on" : "off"])
  }

  FileView {
    id: flag
    path: Quickshell.env("HOME") + "/.local/state/omarchy/toggles/whole-edge-crossing"
    printErrors: false
    onLoaded: root.wholeEdge = true
    onLoadFailed: root.wholeEdge = false
  }

  // setpriv stops it along with the shell, which Quickshell does not always do.
  Process {
    command: ["setpriv", "--pdeathsig", "TERM", "/usr/bin/python3",
      Quickshell.env("OMARCHY_PATH") + "/shell/plugins/services/cursor-crossing/crossing.py"]
    running: root.wanted && !root.restartPending
    stderr: StdioCollector {
      waitForEnd: true
      onStreamFinished: if (text.trim() !== "") console.warn("cursor-crossing", text.trim())
    }
    onExited: function(exitCode) {
      // 78 is a Hyprland that lacks what it needs, which trying again won't change.
      if (root.wanted && exitCode !== 78) root.restartPending = true
    }
  }

  Timer {
    interval: 5000
    running: root.restartPending
    onTriggered: root.restartPending = false
  }

  ShellIpc {
    target: "omarchy.cursor-crossing"

    // For bin/omarchy-toggle-whole-edge-crossing, which flips the flag.
    function refresh(): void {
      flag.reload()
    }
  }
}
