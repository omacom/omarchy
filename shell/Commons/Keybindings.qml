pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io

// The live keybindings, as `omarchy-menu-keybindings --records` prints them.
// Read after startup settles, again when Hyprland's config, the keyboard layout
// or the display language changes, and when someone calls refresh().
Singleton {
  id: root

  readonly property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  readonly property var labels: I18n.parseCatalog(labelsFile.text)
  property string records: ""
  readonly property bool loaded: records !== ""
  readonly property bool reading: reader.running
  property bool refreshPending: false

  WatchedFile {
    id: labelsFile
    path: I18n.language === "en" ? "" : (root.omarchyPath + "/default/i18n/" + I18n.language + "/keybindings.json")
  }

  function refresh() {
    preloadTimer.stop()
    settleTimer.stop()
    if (reader.running) {
      root.refreshPending = true
      return
    }
    root.refreshPending = false
    reader.collected = ""
    reader.running = true
  }

  // For changes that come in bursts, as a config reload does.
  function refreshSoon() {
    preloadTimer.stop()
    settleTimer.restart()
  }

  Process {
    id: reader
    property string collected: ""
    command: ["omarchy-menu-keybindings", "--records"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: reader.collected = text
    }
    onExited: function(exitCode, exitStatus) {
      if (exitCode === 0 && exitStatus === 0 && reader.collected.length > 0) root.records = reader.collected
      if (root.refreshPending) Qt.callLater(root.refresh)
    }
  }

  Timer {
    id: preloadTimer
    interval: 1000
    running: true
    onTriggered: root.refresh()
  }

  Timer {
    id: settleTimer
    interval: 250
    onTriggered: root.refresh()
  }

  Connections {
    target: I18n
    function onLanguageChanged() { root.refreshSoon() }
  }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (!event || !event.name) return
      var name = String(event.name)
      if (name === "configreloaded" || name.indexOf("activelayout") !== -1) root.refreshSoon()
    }
  }
}
