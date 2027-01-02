import Quickshell
import Quickshell.Io
import "Commons" as Commons

ShellRoot {
  id: root

  readonly property var port: Commons.PulseAudio.portFor({ name: "analog" })
  property int transition: 0
  property int phase: 0
  readonly property string output: Commons.PulseAudio.defaultSinkName

  readonly property bool portsChecked: transition === 3 && output === "analog"
  onPortsCheckedChanged: if (portsChecked) changeDefault.running = true
  // A server event re-reads the server default (#24541). While the shell holds
  // no verified target, a sink-only event retries it too, so the name must
  // follow that switch as well.
  onOutputChanged: {
    if (transition !== 3) return
    if (output === "earbuds" && phase === 0) {
      phase = 1
      changeDefaultSink.running = true
    } else if (output === "sinkswitch" && phase === 1) {
      result.setText('{"ok":true}')
    }
  }

  onPortChanged: {
    var expected = ["Speakers", "Headphones", "Speakers"]
    if (!port || port.label !== expected[transition]) return
    transition++
    if (transition < expected.length) {
      changePort.command = ["pactl", "test-switch", transition === 1 ? "headphones" : "speaker"]
      changePort.running = true
    }
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    printErrors: false
  }

  Process { id: changePort }
  Process { id: changeDefault; command: ["pactl", "test-default"] }
  Process { id: changeDefaultSink; command: ["pactl", "test-default-sink"] }
}
