import QtQuick
import Quickshell.Io

Item {
  id: root

  property var shell: null
  property var manifest: null
  property string label: ""
  property bool barHidden: false

  readonly property string widgetId: manifest?.id ?? "omarchy.gpu"
  // The built-in bar places its widgets in bar.layout. A replacement bar
  // renders registered widgets its own way, so keep polling whenever one is
  // active: this service is the one shared poller for every bar that shows
  // the widget, and stopping the timer would leave those bars blank.
  readonly property bool replacementBarActive: shell && shell.activeBarId !== undefined
    ? String(shell.activeBarId) !== String(shell.defaultBarId || "omarchy.bar") : false
  readonly property bool inBar: isPlaced(shell?.barConfig, widgetId) || root.replacementBarActive

  function isPlaced(config, id) {
    var layout = config?.layout || {}
    for (var section in layout) {
      var entries = layout[section]
      if (!Array.isArray(entries)) continue
      for (var i = 0; i < entries.length; i++) {
        if (String(typeof entries[i] === "string" ? entries[i] : entries[i]?.id || "") === id) return true
      }
    }
    return false
  }

  function refresh() {
    if (!statusProc.running) statusProc.running = true
  }

  Process {
    id: statusProc
    command: ["omarchy-ml-gpu-status"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.label = text.trim()
    }
    onExited: function(code) {
      if (code !== 0) root.label = ""
    }
  }

  // nvidia-smi and rocm-smi have no change signal, so one shared service polls.
  Timer {
    interval: 5000
    running: root.inBar && !root.barHidden
    repeat: true
    triggeredOnStart: true
    onTriggered: root.refresh()
  }
}
