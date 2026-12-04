pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire

// Where the default output's loudness lives, shared by the audio panel's
// slider and the volume keys.
//
// A DSP sink -- a speaker tuning, or EasyEffects -- can be the selected output
// without being where loudness lives: changing its volume alters the level going
// *into* the processing, so the slider would move while the speakers did not,
// and on a chain with a limiter it would change the tone as well.
//
// omarchy-audio-output-sink resolves the *current* default output through any
// such sink to the physical one, which is the same definition the output
// switcher uses. Resolving the default (rather than "whatever a tuning fronts")
// is what keeps this correct when headphones or HDMI are selected while a
// tuning still exists. Resolving here, once per routing change, is what lets
// the volume keys step a tuned output in the shell rather than run the script
// on every press.
Singleton {
  id: root

  readonly property var sink: Pipewire.defaultAudioSink
  readonly property var nodes: Pipewire.nodes ? Pipewire.nodes.values : []

  // The physical sink's name, "" until the first resolve.
  property string volumeSinkName: ""

  // False while a resolve is running, owed, or waiting out a burst of graph
  // changes, when volumeSinkName may still name the output selected before:
  // EasyEffects moving from speakers to headphones changes only the links.
  readonly property bool settled: !volumeSinkProc.running && !volumeSinkStale && !volumeSinkResolveTimer.running

  // Re-resolve whenever the selected output changes, and when nodes or links
  // come and go: a tuning being applied or removed underneath us, or a DSP sink
  // rerouted to another output, shows up as exactly that.
  onSinkChanged: resolveVolumeSink()
  onNodesChanged: volumeSinkResolveTimer.restart()

  Connections {
    target: Pipewire.linkGroups
    function onValuesChanged() { volumeSinkResolveTimer.restart() }
  }

  property bool volumeSinkStale: false
  // Bumped by every resolve, so a script read still running from before cannot
  // overwrite a newer answer, the hardware fast path's included.
  property int volumeSinkGeneration: 0
  property int volumeSinkRequest: -1

  function resolveVolumeSink() {
    volumeSinkGeneration++
    // A hardware output (ALSA or Bluetooth) is its own volume sink, as
    // omarchy-audio-output-sink reports without looking further, so only a DSP
    // sink needs the script.
    var name = sink ? String(sink.name) : ""
    if (name.indexOf("alsa_output.") === 0 || name.indexOf("bluez_output.") === 0) {
      volumeSinkName = name
      return
    }
    if (volumeSinkProc.running) {
      volumeSinkStale = true
      return
    }
    volumeSinkRequest = volumeSinkGeneration
    volumeSinkProc.running = true
  }

  // An idle EasyEffects is resolved through its configured output device, which
  // changes without touching the Pipewire graph.
  FileView {
    path: (Quickshell.env("XDG_CONFIG_HOME") || (Quickshell.env("HOME") + "/.config")) + "/easyeffects/db/easyeffectsrc"
    watchChanges: true
    printErrors: false
    onFileChanged: volumeSinkResolveTimer.restart()
  }

  Process {
    id: volumeSinkProc
    command: ["omarchy-audio-output-sink"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        if (root.volumeSinkRequest === root.volumeSinkGeneration) root.volumeSinkName = String(text).trim()
      }
    }
    onExited: {
      if (!root.volumeSinkStale) return
      root.volumeSinkStale = false
      // Deferred: the process still reports running while it signals exit.
      Qt.callLater(root.resolveVolumeSink)
    }
  }

  // The bar shows and scrolls the output volume and the keys step it whether or
  // not the panel is open, so an unresolved sink would read and change the
  // virtual tuning sink instead of the speakers. Streams starting and stopping
  // also change the graph, so a burst of changes resolves once.
  Timer {
    id: volumeSinkResolveTimer
    interval: 500
    onTriggered: root.resolveVolumeSink()
  }

  Component.onCompleted: root.resolveVolumeSink()
}
