pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import "AudioNodesModel.js" as Model

Singleton {
  id: root

  // While a switch is in flight, let the volume command query the server directly.
  readonly property var defaultSink: defaultSnapshot.running || defaultSnapshot.stale ? null
    : Model.defaultSinkFor(Pipewire.nodes.values, defaultSinkName, Pipewire.defaultAudioSink)
  readonly property var defaultPort: portFor(defaultSink)
  property var ports: ({})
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
      root.refreshDefault()
      root.connected()
    }
    onExited: {
      refresh.stop()
      snapshot.running = false
      defaultSnapshot.running = false
      defaultSnapshot.stale = false
      root.ports = {}
      root.defaultSinkName = ""
      root.quickExits = Date.now() - root.subscribedAt < 1000 ? root.quickExits + 1 : 0
      reconnect.interval = Math.min(60000, 2000 * Math.pow(2, Math.max(0, root.quickExits - 4)))
      reconnect.start()
    }
    stdout: SplitParser {
      onRead: function(line) {
        if (line.indexOf(" on source #") !== -1) root.sourceChanged()
        if (line.indexOf(" on sink #") !== -1 || line.indexOf(" on card #") !== -1) refresh.restart()
        if (line.indexOf(" on server #") !== -1) root.refreshDefault()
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

  // Switching between existing outputs can emit only a server event.
  function refreshDefault() {
    if (!events.running) return
    defaultSnapshot.stale = defaultSnapshot.running
    if (!defaultSnapshot.running) defaultSnapshot.running = true
  }

  Process {
    id: defaultSnapshot
    property bool stale: false
    command: ["pactl", "--format=json", "info"]
    environment: ({ LC_ALL: "C" })
    stdout: StdioCollector { id: defaultSnapshotOutput }
    onExited: function(exitCode) {
      if (stale) Qt.callLater(root.refreshDefault)
      else root.defaultSinkName = exitCode === 0 && events.running ? Model.parseDefaultSinkName(defaultSnapshotOutput.text) : ""
    }
  }

  Component.onCompleted: events.running = true
}
