import QtQuick
import Quickshell.Io

Item {
  id: root

  property var shell: null
  property var manifest: null
  property string label: ""

  readonly property string widgetId: manifest?.id ?? "omarchy.gpu"
  readonly property bool inBar: isPlaced(shell?.barConfig, widgetId)
  // `omarchy toggle bar` hides the bar off-screen; stop polling while it is.
  readonly property bool barShown: !(shell?.bar?.barHidden === true)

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
    running: root.inBar && root.barShown
    repeat: true
    triggeredOnStart: true
    onTriggered: root.refresh()
  }
}
