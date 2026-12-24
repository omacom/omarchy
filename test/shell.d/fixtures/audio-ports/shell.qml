import Quickshell
import Quickshell.Io
import "Commons" as Commons

ShellRoot {
  id: root

  readonly property var port: Commons.PulseAudio.portFor({ name: "analog" })
  property int transition: 0

  onPortChanged: {
    var expected = ["Speakers", "Headphones", "Speakers"]
    if (!port || port.label !== expected[transition]) return
    transition++
    if (transition === expected.length) {
      result.setText('{"ok":true}')
    } else {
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
}
