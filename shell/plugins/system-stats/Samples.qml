pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root
  property var values: [null, null, null, null]
  property int readers: 0

  onReadersChanged: {
    retry.stop()
    sampler.running = readers > 0
  }

  Process {
    id: sampler
    command: ["python3", Quickshell.env("OMARCHY_PATH") + "/default/system-stats/sample.py"]
    stdout: SplitParser {
      onRead: line => { root.values = JSON.parse(line) }
    }
    onExited: {
      root.values = [null, null, null, null]
      if (root.readers > 0) retry.restart()
    }
  }

  Timer {
    id: retry
    interval: 3000
    onTriggered: sampler.running = root.readers > 0
  }
}
