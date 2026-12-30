pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import "AudioNodesModel.js" as Model

Singleton {
  id: root

  readonly property var defaultSink: Pipewire.defaultAudioSink
  readonly property var defaultPort: portFor(defaultSink)
  property var ports: ({})
  property real subscribedAt: 0
  property int quickExits: 0

  signal sourceChanged
  signal connected

  function portFor(node) {
    return node ? ports[node.name] : undefined
  }

  Process {
    id: events
    command: ["setpriv", "--pdeathsig", "TERM", "pactl", "subscribe"]
    // Quickshell Process.environment is QVariantHash; QML object literals type as QVariantMap.
    // qmllint disable incompatible-type
    environment: ({ LC_ALL: "C" })
    // qmllint enable incompatible-type
    onStarted: {
      root.subscribedAt = Date.now()
      refresh.restart()
      root.connected()
    }
    onExited: {
      refresh.stop()
      snapshot.running = false
      root.ports = {}
      root.quickExits = Date.now() - root.subscribedAt < 1000 ? root.quickExits + 1 : 0
      reconnect.interval = Math.min(60000, 2000 * Math.pow(2, Math.max(0, root.quickExits - 4)))
      reconnect.start()
    }
    stdout: SplitParser {
      onRead: function(line) {
        if (line.indexOf(" on source #") !== -1) root.sourceChanged()
        if (line.indexOf(" on sink #") !== -1 || line.indexOf(" on card #") !== -1) refresh.restart()
      }
    }
  }

  Timer {
    id: reconnect
    onTriggered: events.running = true
  }

  // A route change and a volume adjustment can both emit a sink event.
  // Fold a burst of events into one read, including an event during a read.
  Timer {
    id: refresh
    interval: 150
    onTriggered: {
      if (snapshot.running) restart()
      else snapshot.running = true
    }
  }

  Process {
    id: snapshot
    command: ["pactl", "--format=json", "list", "sinks"]
    // Quickshell Process.environment is QVariantHash; QML object literals type as QVariantMap.
    // qmllint disable incompatible-type
    environment: ({ LC_ALL: "C" })
    // qmllint enable incompatible-type
    stdout: StdioCollector { id: snapshotOutput }
    onExited: function(exitCode) {
      root.ports = exitCode === 0 && events.running ? Model.parseSinkPorts(snapshotOutput.text) : {}
    }
  }

  Component.onCompleted: events.running = true
}
