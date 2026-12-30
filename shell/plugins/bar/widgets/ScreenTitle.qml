import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Which release this is, and how much memory is left.
//   text - what to say, with %1 for the version and %2 for the free gigabytes
BarWidget {
  id: root
  moduleName: "omarchy.screen-title"

  property string version: ""
  property real freeMemory: 0
  property bool meminfoLoaded: false
  readonly property bool pollingActive: root.visible && !(root.bar && (root.bar.barHidden || root.bar.sessionLocked))

  visible: !vertical && version !== ""
  implicitWidth: visible ? label.implicitWidth + Style.space(16) : 0
  implicitHeight: barSize

  onPollingActiveChanged: if (pollingActive && meminfoLoaded) meminfo.reload()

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
      root.meminfoLoaded = true
      var match = text().match(/^MemAvailable:\s+(\d+) kB/m)
      if (match) root.freeMemory = Number(match[1]) * 1024
    }
  }

  Timer {
    id: refreshTimer
    interval: 5000
    repeat: true
    running: root.pollingActive
    onTriggered: meminfo.reload()
  }

  Text {
    id: label
    anchors.centerIn: parent
    textFormat: Text.PlainText
    text: String(root.setting("text", "") || Commons.I18n.t("screenTitle.text"))
      .replace("%1", root.version)
      .replace("%2", Commons.I18n.formatNumber(root.freeMemory / 1e9, 1))
    color: root.bar ? root.bar.barForeground : Commons.Color.bar.text
    opacity: 0.85
    font.family: root.bar ? root.bar.fontFamily : Style.font.family
    font.pixelSize: Style.font.body
  }
}
