pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root
  property var titles: []
  property string version: ""
  property real freeMemory: 0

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
    running: root.titles.some(title => title && title.visible && !title.underFullscreen && !(title.bar && title.bar.barHidden))
    onTriggered: meminfo.reload()
  }
}
