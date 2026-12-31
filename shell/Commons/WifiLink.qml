pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// One iw reader for the network widgets on every screen.
Singleton {
  id: root

  // Wi-Fi interface name, "" without an adapter.
  property string device: ""
  // Network widgets currently loaded. Nothing to update without one.
  property int users: 0
  readonly property bool active: users > 0 && device !== ""

  signal dumped(string text)

  function read() {
    if (active && !dump.running) dump.running = true
  }

  // Coalesces a burst of events into one read, after the link has settled.
  function refresh() {
    settle.restart()
  }

  // The kernel says when a scan lands or the link roams, which NetworkManager
  // only surfaces when the access point list itself changes. A roam within one
  // SSID must update the bar badge, so this listens with the panel closed too.
  Process {
    running: root.active
    command: ["setpriv", "--pdeathsig", "TERM", "iw", "event"]
    stdout: SplitParser {
      onRead: function(line) {
        if (/: (scan finished|connected|roamed)/.test(line)) root.refresh()
      }
    }
  }

  Timer {
    id: settle
    interval: 500
    onTriggered: {
      // A read already in flight may predate this change, so go again after it.
      if (dump.running) restart()
      else root.read()
    }
  }

  // Cached kernel scan results, so no root and no extra scan.
  Process {
    id: dump
    command: ["sh", "-c", 'iw dev "$1" link; iw dev "$1" scan dump', "sh", root.device]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.dumped(text)
    }
  }
}
