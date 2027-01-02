import QtQuick
import Quickshell
import Quickshell.Io
import "plugins/panels/bluetooth" as BluetoothPanel

ShellRoot {
  id: root
  property bool checked: false

  QtObject {
    id: host
    property color foreground: "white"
    property color barForeground: foreground
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    property bool vertical: false
    property int barSize: 30
    property string position: "top"
    property string fontFamily: "monospace"
    function hideTooltip(target) {}
    function moduleWidgets(name) { return [first, second] }
  }

  BluetoothPanel.Panel {
    id: first
    bar: host
    onConnectingPendingChanged: {
      if (root.checked && !connectingPending) Qt.callLater(root.finish)
    }
  }
  BluetoothPanel.Panel { id: second; bar: host }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    printErrors: false
  }

  Component.onCompleted: {
    first.connectDevice({ address: "AA:BB:CC:DD:EE:FF" })
    // An intermediate LE connection or the row timeout clears the UI state.
    first.pendingActions = ({})
    if (!first.connectingPending || !second.connectingPending) {
      result.setText('{"ok":false,"reason":"discovery resumed during pairing"}')
      return
    }
    checked = true
  }

  function finish() {
    result.setText(JSON.stringify({ ok: !first.connectingPending && !second.connectingPending }))
  }
}
