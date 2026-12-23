import QtQuick
import Quickshell
import Quickshell.Io

// A bar panel opening ends launch feedback, as when Agent answers with the
// agents panel before an agent is set up.
ShellRoot {
  id: root

  property var failures: []
  property var hidden: []
  property var summoned: []
  property var library: null
  property var dock: null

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
    function summon(id, payload) { root.summoned.push(String(id)); return true }
    function hide(id) { root.hidden.push(String(id)); return true }
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  function load(path, props) {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + path)
    if (comp.status !== Component.Ready) { check(false, path + " loads: " + comp.errorString()); return null }
    return comp.createObject(root, props)
  }

  // The reported timing: the panel opens before the OSD's two-second delay.
  Component.onCompleted: {
    library = load("/shell/services/AppLibrary.qml", { shell: fakeShell })
    fakeShell.appLibrary = library
    dock = library ? load("/shell/plugins/dock/Dock.qml", { shell: fakeShell }) : null
    if (!dock) { finish(); return }

    library.beginLaunchFeedback("Agent")
    dock.launches = { "omarchy-agent": { at: Date.now(), windows: 0 } }

    fakeBar.activePopout = null
    fakeBar.activePopoutChanged()
    check(dock.isLaunching("omarchy-agent"), "a bar panel closing leaves the dock pulse alone")

    fakeBar.activePopout = { id: "omarchy.agents" }
    check(!dock.isLaunching("omarchy-agent"), "a bar panel opening ends the dock pulse")
    afterDelay.start()
  }

  Timer {
    id: afterDelay
    interval: 2500
    onTriggered: {
      root.check(root.summoned.indexOf("omarchy.osd") < 0, "the launch OSD never shows once the panel has opened: " + JSON.stringify(root.summoned))

      // An OSD already on screen when the panel opens is taken down.
      root.library.beginLaunchFeedback("Agent")
      root.library.launchOsdOpen = true
      fakeBar.activePopout = null
      fakeBar.activePopout = { id: "omarchy.agents" }
      root.check(!root.library.launchOsdOpen && root.hidden.indexOf("omarchy.osd") >= 0, "a bar panel opening takes down a launch OSD already on screen")

      root.library.loadDesktopEntryScan("no-startup-notify\tquiet-app\n")
      root.check(root.library.skipsLaunchFeedback("quiet-app") && root.library.skipsLaunchFeedback("quiet-app.desktop") && !root.library.skipsLaunchFeedback("Agent"), "StartupNotify=false entries opt out of launch feedback by desktop ID")
      root.finish()
    }
  }
}
