import Quickshell
import Quickshell.Io
import "Commons" as Commons

ShellRoot {
  id: root

  readonly property var port: Commons.PulseAudio.portFor({ name: "analog" })
  property int transition: 0
  readonly property string output: Commons.PulseAudio.defaultSinkName

  readonly property bool portsChecked: transition === 3 && output === "analog"
  onPortsCheckedChanged: if (portsChecked) changeDefault.running = true
  onOutputChanged: if (output === "earbuds" && transition === 3) result.setText('{"ok":true}')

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
}
