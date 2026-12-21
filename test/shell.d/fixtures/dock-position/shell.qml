import QtQuick
import Quickshell
import Quickshell.Io

// Moves the real dock across horizontal and vertical edges repeatedly while
// mapped, verifying that layer-shell reanchoring avoids zero-size protocol
// errors and preserves full-edge span on every edge.
ShellRoot {
  id: root

  property var failures: []
  property var library: null
  property var dock: null
  property var dockWindow: null
  property int step: 0
  property var steps: []

  function check(cond, msg) { if (!cond) failures = failures.concat([String(msg)]) }

  function finish() {
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
    quitter.start()
  }

  function setPosition(edge) {
    fakeShell.shellConfig = { dock: { position: edge, visibility: "always", background: "none" } }
  }

  QtObject {
    id: fakeBar
    property var activePopout: null
    property string position: "top"
    property bool barHidden: false
  }

  QtObject {
    id: fakeShell
    property var bar: fakeBar
    property var appLibrary: null
    property var shellConfig: ({ dock: { position: "bottom", visibility: "always", background: "none" } })
    property var defaultsConfig: ({ dock: { pinned: [] } })
    function summon() { return true }
    function hide() { return true }
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  function load(path, props) {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + path)
    if (comp.status !== Component.Ready) { check(false, path + " loads: " + comp.errorString()); return null }
    return comp.createObject(root, props)
  }

  Component.onCompleted: {
    steps = [
      [function() {
        library = load("/shell/services/AppLibrary.qml", { shell: fakeShell })
        fakeShell.appLibrary = library
        dock = library ? load("/shell/plugins/dock/Dock.qml", { shell: fakeShell }) : null
      }, 600],
      [function() {
        dockWindow = dock && Quickshell.screens.length > 0 ? dock.dockOn(Quickshell.screens[0]) : null
        check(dockWindow !== null && dockWindow.visible, "dock window maps on the primary screen")
        if (!dockWindow) return
        check(dockWindow.surfaceEdge === "bottom" && dockWindow.width >= dockWindow.screen.width - 80, "bottom dock spans its horizontal edge: " + dockWindow.width + "x" + dockWindow.height)
        setPosition("left")
      }, 40],
      [function() { setPosition("top") }, 40],
      [function() { setPosition("right") }, 40],
      [function() { setPosition("bottom") }, 40],
      [function() { setPosition("left") }, 300],
      [function() {
        if (!dockWindow) return
        check(dockWindow.surfaceEdge === "left" && dockWindow.height >= dockWindow.screen.height - 80, "left dock spans its vertical edge: " + dockWindow.width + "x" + dockWindow.height)
        setPosition("top")
      }, 300],
      [function() {
        if (!dockWindow) return
        check(dockWindow.surfaceEdge === "top" && dockWindow.width >= dockWindow.screen.width - 80, "top dock spans its horizontal edge: " + dockWindow.width + "x" + dockWindow.height)
        setPosition("right")
      }, 300],
      [function() {
        if (!dockWindow) return
        check(dockWindow.surfaceEdge === "right" && dockWindow.height >= dockWindow.screen.height - 80, "right dock spans its vertical edge: " + dockWindow.width + "x" + dockWindow.height)
        setPosition("bottom")
      }, 300],
      [function() {
        if (!dockWindow) return
        check(dockWindow.surfaceEdge === "bottom" && dockWindow.width >= dockWindow.screen.width - 80, "bottom dock spans its horizontal edge again: " + dockWindow.width + "x" + dockWindow.height)

        // An open dock menu stays open when configuration moves the dock across
        // orientations rather than being dismissed by the surface remap.
        dockWindow.settingsMenu = true
      }, 200],
      [function() {
        if (!dockWindow) return
        check(dockWindow.settingsMenu && dockWindow.menuOpen, "dock settings menu is open before moving: settingsMenu=" + dockWindow.settingsMenu)
        setPosition("left")
      }, 400],
      [function() {
        if (!dockWindow) return
        check(dockWindow.surfaceEdge === "left" && dockWindow.settingsMenu && dockWindow.menuOpen, "open dock settings menu stays open across orientation remap: settingsMenu=" + dockWindow.settingsMenu + " menuOpen=" + dockWindow.menuOpen)
        dockWindow.closeMenu()
        setPosition("bottom")
      }, 150]
    ]
    stepper.start()
  }

  Timer {
    id: stepper
    interval: 10
    onTriggered: {
      if (root.step >= root.steps.length) {
        root.finish()
        return
      }
      var current = root.steps[root.step++]
      try {
        current[0]()
      } catch (e) {
        root.check(false, "step " + root.step + " threw: " + e)
      }
      interval = current[1]
      restart()
    }
  }

  Timer {
    id: quitter
    interval: 50
    onTriggered: Qt.quit()
  }
}
