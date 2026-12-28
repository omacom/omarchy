import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons

// Base item for plugin popup widgets. Many first-party plugins expose a bar
// button plus a popup from one QML entry point; this base owns the shared
// IPC-backed open/close lifecycle while implementations own button behavior,
// keyboard navigation, and content.
//
// Panels can be mounted inside a bar (`bar !== null`, desktop popover mode) or
// standalone via the shell panel loader (`bar === null`, `shell !== null`,
// compact sheet mode). Use `panelForeground`, `panelFontFamily`, `panelUrgent`,
// `effectiveShell`, and `runCommand()` so implementations work identically in
// both modes.
Item {
  id: root

  property QtObject bar: null
  property var shell: null
  property string moduleName: ""
  property var settings: ({})
  property string ipcTarget: ""
  property bool manageIpc: true
  property alias controller: panelController
  property bool popoutSwitching: false
  property bool popoutSwitchClosing: false

  readonly property bool opened: panelController.open
  readonly property bool hasBar: bar !== null
  readonly property var effectiveShell: bar && bar.shell ? bar.shell : shell
  readonly property color barForeground: bar ? bar.barForeground : Commons.Color.foreground
  readonly property color panelForeground: bar ? bar.foreground : Commons.Color.popups.text
  readonly property color panelBackground: bar ? bar.background : Commons.Color.popups.background
  readonly property string panelFontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property color panelUrgent: bar ? bar.urgent : Commons.Color.urgent

  function open(payload) { panelController.show() }
  function close() { panelController.hide() }
  function closeForPopoutSwitch() {
    popoutSwitchClosing = true
    close()
    Qt.callLater(function() { popoutSwitchClosing = false })
  }
  function toggle() { opened ? close() : open() }
  function switchPanel(direction) {
    if (bar && typeof bar.switchPanelFrom === "function") return bar.switchPanelFrom(root, direction)
    return false
  }
  function runCommand(command) {
    if (bar && typeof bar.run === "function") {
      bar.run(command)
      return true
    }
    var cmd = String(command || "").trim()
    if (!cmd) return false
    Quickshell.execDetached(["bash", "-c", cmd])
    return true
  }

  // Read a single value from this panel's inline shell.json entry, with a
  // fallback for missing/null values. Matches BarWidget.setting().
  function setting(name, fallback) {
    var value = settings ? settings[name] : undefined
    return value === undefined || value === null ? fallback : value
  }

  PanelController {
    id: panelController
  }

  ShellIpc {
    // A panel that answers its target itself leaves this one without one.
    target: root.manageIpc ? root.ipcTarget : ""

    function open(): void { root.open() }
    function close(): void { root.close() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
    function toggle(): void { root.toggle() }
  }

}
