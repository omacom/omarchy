pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

Singleton {
  component Probe: Process {
    property int watchers: 0
    property bool pending: false
    property bool ok: false
    onWatchersChanged: if (!watchers) ok = false

    // A broadcast reaches both blocks on every screen in the same turn.
    function refresh() { Qt.callLater(run) }

    function run() {
      if (!watchers) return
      pending = running
      if (!running) running = true
    }

    onExited: function(exitCode, exitStatus) {
      ok = watchers > 0 && exitCode === 0 && exitStatus === 0
      if (pending) refresh()
    }
  }

  readonly property Probe sudo: Probe {
    command: ["omarchy-sudo-passwordless", "--active"]
  }

  readonly property Probe login: Probe {
    command: ["omarchy-security-passwordless-login", "--active"]
  }

  readonly property Probe recording: Probe {
    command: ["omarchy-capture-screenrecording", "--status"]
  }

  readonly property Probe reminder: Probe {
    property var data: ({})
    command: ["omarchy-reminder", "show", "--json"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: reminder.data = Util.parseModuleJson(text)
    }
  }
}
