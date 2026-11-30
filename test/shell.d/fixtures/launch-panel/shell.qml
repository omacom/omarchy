import QtQuick
import Quickshell
import Quickshell.Io

// A bar panel opening ends launch feedback, as when Agent answers with the
// agents panel before an agent is set up.
ShellRoot {
  id: root

  property var failures: []
  property var hidden: []

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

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
    function hide(id) { root.hidden.push(String(id)); return true }
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  function load(path, props) {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + path)
    if (comp.status !== Component.Ready) { check(false, path + " loads: " + comp.errorString()); return null }
    return comp.createObject(root, props)
  }

  Component.onCompleted: {
    var library = load("/shell/services/AppLibrary.qml", { shell: fakeShell })
    fakeShell.appLibrary = library
    var dock = library ? load("/shell/plugins/dock/Dock.qml", { shell: fakeShell }) : null
    if (dock) {
      library.beginLaunchFeedback("Agent")
      library.launchOsdOpen = true
      dock.launches = { "omarchy-agent": { at: Date.now(), windows: 0 } }

      fakeBar.activePopout = null
      fakeBar.activePopoutChanged()
      check(library.launchOsdOpen && dock.isLaunching("omarchy-agent"), "a bar panel closing leaves the launch feedback alone")

      fakeBar.activePopout = { id: "omarchy.agents" }
      check(!library.launchOsdOpen && root.hidden.indexOf("omarchy.osd") >= 0, "a bar panel opening takes down the launch OSD")
      check(!dock.isLaunching("omarchy-agent"), "a bar panel opening ends the dock pulse")
    }
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }
}
