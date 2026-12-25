import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// What a screen's title bar once said: which release this is, and how much
// memory is left, to the byte.
BarWidget {
  id: root
  moduleName: "omarchy.screen-title"

  property string version: ""
  property real freeMemory: 0

  visible: !vertical && version !== ""
  implicitWidth: visible ? label.implicitWidth + Style.space(16) : 0
  implicitHeight: barSize

  Process {
    running: true
    command: ["omarchy-version"]
    stdout: StdioCollector {
      onStreamFinished: root.version = String(text).trim().split(/\s/)[0]
    }
  }

  FileView {
    id: meminfo
    path: "/proc/meminfo"
    onLoaded: {
      var match = text().match(/^MemAvailable:\s+(\d+) kB/m)
      if (match) root.freeMemory = Number(match[1]) * 1024
    }
  }

  Timer {
    interval: 5000
    repeat: true
    running: root.visible && !root.underFullscreen
    onTriggered: meminfo.reload()
  }

  Text {
    id: label
    anchors.centerIn: parent
    textFormat: Text.PlainText
    text: Commons.I18n.t("screenTitle.label").arg(root.version).arg(String(root.freeMemory))
    color: root.bar ? root.bar.barForeground : Commons.Color.bar.text
    font.family: Style.font.family
    font.pixelSize: Style.font.body
  }
}
