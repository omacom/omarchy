pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import "AudioNodesModel.js" as Model

Singleton {
  id: root

  // The strict volume target (#24541): null while a read is in flight, so the
  // caller falls back to the script that resolves the server default at call
  // time, and null when the fresh default names no tracked node, so a switch
  // never sends a volume change back to the previous output.
  //
  // defaultPort is what a presentation consumer (the audio panel's AirPods row,
  // the OSD) shows for the default output, so it takes the port of the sink the
  // panel displays. A server event that changes only the default source still
  // restarts the read; a port taken from the strict target would then blank the
  // AirPods section for that window.
  readonly property var defaultSink: defaultSnapshot.running || defaultSnapshot.stale ? null
    : Model.defaultSinkFor(Pipewire.nodes ? Pipewire.nodes.values : [], defaultSinkName, Pipewire.defaultAudioSink)
  readonly property var defaultPort: portFor(displaySink)
  property var ports: ({})
  property string defaultSinkName: ""
  property real subscribedAt: 0
  property int quickExits: 0

  // The last output a fresh read resolved. The panel shows displaySink so a
  // refresh window or a default whose node is not tracked does not blank it;
  // the volume keys stay strict on defaultSink.
  property var resolvedSink: null
  onDefaultSinkChanged: if (defaultSink) resolvedSink = defaultSink
  readonly property var displaySink: defaultSink || resolvedSink || Pipewire.defaultAudioSink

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
      defaultSnapshot.inFlight = false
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
          // A volume change emits a sink event too, so retry the default only
          // while the shell holds no verified target: an ordinary press spawns
          // nothing, and a default whose node is gone re-resolves once its
          // node appears.
          if (defaultSink === null) root.refreshDefault()
        }
        // Switching between existing outputs can emit only a server event.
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

  // Start a fresh default read, coalescing a burst into one: an event during a
  // read marks it stale and it re-runs after the read exits. inFlight tracks
  // the read explicitly, so the retry cannot depend on Process.running, which
  // still reads true while a process signals its exit, and stale cannot latch.
  function refreshDefault() {
    if (!events.running) return
    if (defaultSnapshot.inFlight) {
      defaultSnapshot.stale = true
      return
    }
    defaultSnapshot.inFlight = true
    defaultSnapshot.stale = false
    defaultSnapshot.running = true
  }

  Process {
    id: defaultSnapshot
    property bool stale: false
    property bool inFlight: false
    command: ["pactl", "--format=json", "info"]
    environment: ({ LC_ALL: "C" })
    stdout: StdioCollector { id: defaultSnapshotOutput }
    onExited: function(exitCode) {
      defaultSnapshot.inFlight = false
      if (defaultSnapshot.stale) Qt.callLater(root.refreshDefault)
      else root.defaultSinkName = exitCode === 0 && events.running ? Model.parseDefaultSinkName(defaultSnapshotOutput.text) : ""
    }
  }

  Component.onCompleted: events.running = true
}
