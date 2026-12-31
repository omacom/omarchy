import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import "MenuModel.js" as MenuModel

// Keeps keybinding records warm in memory so SUPER+K opens on the first frame
// with no subprocess in the open path. Preloaded once after startup settles
// and refreshed on Hyprland config/layout changes or language switches.
Item {
  id: store
  visible: false

  property string raw: ""
  property var entries: []
  property var options: []
  property bool loaded: false
  property bool refreshPending: false
  readonly property bool running: keybindingsProc.running

  signal recordsUpdated(bool firstLoad)

  function refresh() {
    if (keybindingsProc.running) {
      store.refreshPending = true
      return
    }
    store.refreshPending = false
    keybindingsProc.collected = ""
    keybindingsProc.command = ["omarchy-menu-keybindings", "--records"]
    keybindingsProc.running = true
  }

  function stopPreload() {
    keybindingsPreloadTimer.stop()
  }

  function scheduleRefresh() {
    keybindingsPreloadTimer.stop()
    keybindingsRefreshTimer.restart()
  }

  Process {
    id: keybindingsProc
    property string collected: ""
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: keybindingsProc.collected = text
    }
    onExited: function(exitCode, exitStatus) {
      if (exitCode === 0 && exitStatus === 0 && keybindingsProc.collected.length > 0) {
        var firstLoad = !store.loaded
        if (keybindingsProc.collected !== store.raw) {
          var parsed = MenuModel.parseKeybindingsRecords(keybindingsProc.collected)
          store.raw = keybindingsProc.collected
          store.entries = parsed.entries
          store.options = parsed.options
          store.loaded = true
          store.recordsUpdated(firstLoad)
        } else if (firstLoad) {
          store.loaded = true
        }
      }
      if (store.refreshPending) Qt.callLater(function() { store.refresh() })
    }
  }

  Timer {
    id: keybindingsPreloadTimer
    interval: 1000
    repeat: false
    running: true
    onTriggered: store.refresh()
  }

  Timer {
    id: keybindingsRefreshTimer
    interval: 250
    repeat: false
    onTriggered: store.refresh()
  }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (!event || !event.name) return
      var name = String(event.name)
      if (name === "configreloaded" || name.indexOf("activelayout") !== -1)
        keybindingsRefreshTimer.restart()
    }
  }
}
