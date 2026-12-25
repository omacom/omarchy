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
  // The server's current default sink name, read from pactl on every sink or
  // card event. The cached defaultSink above can lag behind a switch that never
  // reached the shell as an event (#24541); this name is the server's truth.
  property string defaultSinkName: ""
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
    environment: ({ LC_ALL: "C" })
    onStarted: {
      root.subscribedAt = Date.now()
      refresh.restart()
      refreshDefault.restart()
      root.connected()
    }
    onExited: {
      refresh.stop()
      snapshot.running = false
      root.ports = {}
      root.defaultSinkName = ""
      root.quickExits = Date.now() - root.subscribedAt < 1000 ? root.quickExits + 1 : 0
      reconnect.interval = Math.min(60000, 2000 * Math.pow(2, Math.max(0, root.quickExits - 4)))
      reconnect.start()
    }
    stdout: SplitParser {
      onRead: function(line) {
        if (line.indexOf(" on source #") !== -1) root.sourceChanged()
        if (line.indexOf(" on sink #") !== -1 || line.indexOf(" on card #") !== -1) {
          refresh.restart()
          refreshDefault.restart()
        }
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
    environment: ({ LC_ALL: "C" })
    stdout: StdioCollector { id: snapshotOutput }
    onExited: function(exitCode) {
      root.ports = exitCode === 0 && events.running ? Model.parseSinkPorts(snapshotOutput.text) : {}
    }
  }

  // The default sink name rides on the same event burst as the ports: a switch
  // that never reached the shell as an event must not keep the volume keys on
  // the old output (#24541).
  Timer {
    id: refreshDefault
    interval: 150
    onTriggered: {
      if (defaultSnapshot.running) restart()
      else defaultSnapshot.running = true
    }
  }

  Process {
    id: defaultSnapshot
    command: ["pactl", "--format=json", "info"]
    environment: ({ LC_ALL: "C" })
    stdout: StdioCollector { id: defaultSnapshotOutput }
    onExited: function(exitCode) {
      if (exitCode === 0 && events.running) root.defaultSinkName = Model.parseDefaultSinkName(defaultSnapshotOutput.text)
    }
  }

  Component.onCompleted: events.running = true
}
