import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.gpu"

  readonly property var gpuService: bar?.shell?.serviceFor(root.moduleName)
  // A replacement bar hosts this widget with a service-less facade, so when
  // the shared service cannot be reached the widget polls for itself and the
  // bar never shows a blank widget.
  property string localLabel: ""
  readonly property string label: gpuService ? gpuService.label : root.localLabel

  visible: label !== ""
  implicitWidth: visible ? row.implicitWidth + Style.space(10) : 0
  implicitHeight: barSize

  Row {
    id: row
    anchors.centerIn: parent
    spacing: Style.space(4)
    visible: root.label !== ""

    Text {
      text: "\uf2db"
      textFormat: Text.PlainText
      font.family: root.bar ? root.bar.fontFamily : ""
      font.pixelSize: Style.font.body
      color: root.bar ? root.bar.barForeground : "white"
      anchors.verticalCenter: parent.verticalCenter
    }

    Text {
      text: root.label
      textFormat: Text.PlainText
      font.family: root.bar ? root.bar.fontFamily : ""
      font.pixelSize: Style.font.body
      color: root.bar ? root.bar.barForeground : "white"
      anchors.verticalCenter: parent.verticalCenter
      visible: !(root.bar && root.bar.vertical)
    }
  }

  Process {
    id: localStatusProc
    command: ["omarchy-ml-gpu-status"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        if (!root.gpuService) root.localLabel = text.trim()
      }
    }
    onExited: function(code) {
      if (code !== 0 && !root.gpuService) root.localLabel = ""
    }
  }

  Timer {
    interval: 5000
    running: !root.gpuService
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      if (!localStatusProc.running) localStatusProc.running = true
    }
  }

  Binding {
    target: root.gpuService
    when: root.gpuService !== null && root.gpuService !== undefined
    property: "barHidden"
    value: root.bar?.barHidden === true
  }

  TapHandler {
    onTapped: {
      if (root.bar) root.bar.run("omarchy-launch-floating-terminal-with-presentation 'nvtop || btop'")
    }
  }
}
