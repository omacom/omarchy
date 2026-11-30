import QtQuick
import Quickshell
import Quickshell.Io

// A launch whose entry answers with a panel, as the Agent entry does before an
// agent is set up, ends its launch OSD and dock pulse when that panel opens,
// and no other panel ends any launch.
ShellRoot {
  id: root

  property var failures: []
  property var hidden: []
  property var opened: []
  property var dock: null
  property var library: null

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

  function finish() {
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  QtObject {
    id: fakeBar
    property var activePopout: null
  }

  QtObject {
    id: fakeShell
    property var bar: fakeBar
    property var appLibrary: null
    property var shellConfig: ({})
    property var defaultsConfig: ({})
    property var openPanels: ({})
    function isPluginOpen(id) { return openPanels[id] === true }
    function hide(id) { root.hidden.push(String(id)); return true }
    // What a bar panel opening does: it is open, then it claims the popout.
    function openPanel(id) {
      var next = {}
      next[id] = true
      openPanels = next
      fakeBar.activePopout = { id: id }
    }
    function closePanels() {
      openPanels = ({})
      fakeBar.activePopout = null
    }
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  function load(path, props) {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + path)
    if (comp.status !== Component.Ready) { check(false, path + " loads: " + comp.errorString()); return null }
    return comp.createObject(root, props)
  }

  // Launches as the dock does: the serial launch() returns is what its pulse
  // is settled by. dock-test.sh stubs uwsm-app, so nothing really starts.
  function launch(id, name) {
    var serial = library.launch(id, name)
    var next = Object.assign({}, dock.launches)
    next[id] = { at: Date.now(), windows: 0, serial: serial }
    dock.launches = next
    return serial
  }

  Component.onCompleted: {
    library = load("/shell/services/AppLibrary.qml", { shell: fakeShell })
    if (!library) { finish(); return }
    fakeShell.appLibrary = library
    dock = load("/shell/plugins/dock/Dock.qml", { shell: fakeShell })
    if (!dock) { finish(); return }
    library.launchOpenedPanel.connect(function(serial) { root.opened.push(serial) })
    try { run() } catch (e) { check(false, "fixture threw: " + e) }
    finish()
  }

  function run() {
    library.loadDesktopEntryScan("launch-panel\tomarchy.agents\tomarchy-fixture-agent\n")
    check(library.launchPanel("omarchy-fixture-agent.desktop") === "omarchy.agents", "the scan's launch-panel line names the entry's panel")

    var agent = launch("omarchy-fixture-agent", "Agent")
    check(agent === library.launchSerial, "launch() returns the serial it started")
    check(library.launchPending() && dock.isLaunching("omarchy-fixture-agent"), "a launch starts the OSD timers and the dock pulse")

    fakeShell.openPanel("omarchy.audio")
    check(library.launchPending() && dock.isLaunching("omarchy-fixture-agent"), "a panel the entry does not name leaves the launch pending")

    fakeShell.closePanels()
    fakeShell.openPanel("omarchy.agents")
    check(!library.launchPending(), "the entry's panel opening ends the launch OSD")
    check(!dock.isLaunching("omarchy-fixture-agent"), "the entry's panel opening ends the dock pulse")
    check(JSON.stringify(root.opened) === JSON.stringify([agent]), "the panel is reported against its launch: " + JSON.stringify(root.opened))
    fakeShell.closePanels()

    agent = launch("omarchy-fixture-agent", "Agent")
    var other = launch("omarchy-fixture-app", "App")
    fakeShell.openPanel("omarchy.agents")
    check(!dock.isLaunching("omarchy-fixture-agent"), "the agent's panel settles the agent's pulse after another launch")
    check(library.launchPending() && dock.isLaunching("omarchy-fixture-app"), "the agent's panel leaves the later launch pending")
    check(root.opened[root.opened.length - 1] === agent && root.opened.indexOf(other) < 0, "only the agent's launch is reported: " + JSON.stringify(root.opened))
    fakeShell.closePanels()

    var count = root.opened.length
    launch("omarchy-fixture-app", "App")
    fakeShell.openPanel("omarchy.agents")
    check(library.launchPending() && root.opened.length === count, "an ordinary launch is not ended by any panel")
    fakeShell.closePanels()

    // Any focus change closes the OSD early; the panel must still end the pulse.
    agent = launch("omarchy-fixture-agent", "Agent")
    library.closeLaunchFeedback(agent)
    fakeShell.openPanel("omarchy.agents")
    check(!dock.isLaunching("omarchy-fixture-agent"), "the panel ends the dock pulse after a focus change closed the OSD")
    fakeShell.closePanels()

    library.launchOsdOpen = true
    launch("omarchy-fixture-agent", "Agent")
    fakeShell.openPanel("omarchy.agents")
    check(root.hidden.indexOf("omarchy.osd") >= 0 && !library.launchOsdOpen, "a launch OSD already on screen is taken down")
  }
}
