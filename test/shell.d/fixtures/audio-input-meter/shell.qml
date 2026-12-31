import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import "plugins/panels/audio" as Audio

ShellRoot {
  id: root

  property string phase: "idle"
  // The private graph already contains one synthetic meter link target.
  readonly property bool metering: panel.nodes.filter(node => node && AudioNodes.isShellLevelMeter(node.name)).length > 1

  Audio.Panel {
    id: panel
    bar: QtObject {
      property string fontFamily: "monospace"
      property color foreground: "white"
      property color background: "black"
      property color barForeground: foreground
      property color urgent: "red"
      property string position: "top"
      property int barSize: 24
      property bool vertical: false
      property bool foregroundAnimationEnabled: false
      property var activePopout: null
      function requestPopout(owner) { activePopout = owner }
      function releasePopout(owner) { activePopout = null }
    }
    Component.onCompleted: open()
    onInputLevelShownChanged: Qt.callLater(root.advance)
  }

  onMeteringChanged: Qt.callLater(advance)

  function advance() {
    if (phase === "recording" && panel.inputLevelShown && metering) {
      phase = "stopping"
      stop.running = true
    } else if (phase === "stopping" && !panel.inputLevelShown && !metering) {
      phase = "done"
      result.setText(JSON.stringify({ ok: panel.opened && panel.inputPeakNode?.name === "test_mic" }))
    }
  }

  // Allow an unconditional monitor time to publish its stream before linking the recorder.
  Timer {
    interval: 400
    running: panel.opened && panel.inputPeakNode?.name === "test_mic" && root.phase === "idle"
    onTriggered: {
      if (root.metering || panel.inputLevelShown) {
        result.setText('{"ok":false,"reason":"idle microphone enabled meter"}')
        return
      }
      root.phase = "recording"
      start.running = true
    }
  }

  Process {
    id: start
    command: ["pw-link", "test_mic:monitor_MONO", "fake_app:input_MONO"]
  }

  Process {
    id: stop
    command: ["bash", "-c",
      "pw-link test_mic:monitor_MONO quickshell-peak-monitor:input_MONO && pw-link -d test_mic:monitor_MONO fake_app:input_MONO"]
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    printErrors: false
  }
}
