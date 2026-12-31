import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Moves the real dock across horizontal and vertical edges while its own
// movingDock opacity fade is animating, verifying that layer-shell reanchoring
// avoids zero-size protocol errors, preserves full-edge span on every edge,
// syncs cleanly from hidden state, and keeps an open settings menu open. The
// real desktop icons stand beside a dock on their side.
ShellRoot {
  id: root

  property var failures: []
  property var library: null
  property var dock: null
  property var dockWindow: null
  property var icons: null
  property bool stressActive: false
  property int flipCount: 0
  property double stressStart: 0
  property int verifyIndex: 0
  property int step: 0
  property var steps: []
  readonly property var edges: ["left", "top", "right", "bottom"]

  function check(cond, msg) { if (!cond) failures = failures.concat([String(msg)]) }

  function finish() {
    Style.reduceMotionOverride = null
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
    quitter.start()
  }

  function setDock(edge, visibility) {
    fakeShell.shellConfig = { dock: { position: edge, visibility: visibility || "always", background: "glassy" }, desktop: { side: "left" } }
  }

  // How far in from the left the icons start on the primary screen.
  function iconsMargin() {
    for (var i = 0; i < icons.resources.length; i++) {
      var windows = icons.resources[i].instances
      if (windows && windows.length > 0) return windows[0].margins.left
    }
    return -1
  }

  function checkEdge(edge) {
    var a = dockWindow.anchors
    check(a.top === (edge !== "bottom") && a.bottom === (edge !== "top") &&
      a.left === (edge !== "right") && a.right === (edge !== "left"), "dock anchors to " + edge)
    var vertical = edge === "left" || edge === "right"
    var full = vertical ? dockWindow.height === dockWindow.screen.height : dockWindow.width === dockWindow.screen.width
    check(dockWindow.visible && dockWindow.position === edge && full, edge + " dock spans its full edge: " + dockWindow.width + "x" + dockWindow.height)
  }

  QtObject {
    id: fakeBar
    property var activePopout: null
    property string position: "top"
    property bool barHidden: false
    function barSizeFor(screenName) { return Style.bar.sizeVertical }
  }

  QtObject {
    id: fakeShell
    property var bar: fakeBar
    property var appLibrary: null
    property var shellConfig: ({ dock: { position: "bottom", visibility: "always", background: "glassy" } })
    property var defaultsConfig: ({ dock: { pinned: [] } })
    function summon() { return true }
    function hide() { return true }
    function firstPartyServiceFor(id) { return id === "omarchy.dock" ? root.dock : null }
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  function load(path, props) {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + path)
    if (comp.status !== Component.Ready) { check(false, path + " loads: " + comp.errorString()); return null }
    return comp.createObject(root, props)
  }

  Component.onCompleted: {
    Style.reduceMotionOverride = false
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
        check(dockWindow.position === "bottom" && dockWindow.width > dockWindow.screen.width / 2, "bottom dock spans its horizontal edge: " + dockWindow.width + "x" + dockWindow.height)
        stressActive = true
        flipCount = 0
        stressStart = Date.now()
        dockWindow.movingDock = true
        flipDriver.interval = 2
        flipDriver.start()
      }, 50],
      [function() {
        if (stressActive) {
          root.step--
          return
        }
        if (dockWindow) {
          dockWindow.movingDock = false
          // Measure the whole output without the running desktop's reserved edges.
          dockWindow.exclusionMode = ExclusionMode.Ignore
        }
        verifyIndex = 0
        setDock(edges[0])
      }, 300],
      [function() {
        if (!dockWindow) return
        checkEdge(edges[verifyIndex])
        verifyIndex++
        if (verifyIndex < edges.length) {
          setDock(edges[verifyIndex])
          root.step--
        } else {
          // Changing visibility and edge together from hidden maps on the new edge.
          setDock("bottom", "off")
        }
      }, 300],
      [function() {
        icons = load("/shell/plugins/desktop-icons/DesktopIcons.qml", { shell: fakeShell })
        setDock("left")
      }, 300],
      [function() {
        var depth = dockWindow.gap + dockWindow.slotSize
        check(iconsMargin() >= depth, "icons start after a dock on their side: " + iconsMargin() + " of " + depth)
        setDock("left", "hidden")
      }, 100],
      [function() {
        check(iconsMargin() === Style.bar.frame, "a dock that hides leaves the icons at the edge: " + iconsMargin())
        fakeBar.position = "left"
        setDock("bar")
      }, 100],
      [function() {
        check(dockWindow.inBar && iconsMargin() === Style.bar.frame, "a dock in the bar leaves the icons at the edge: " + iconsMargin())
        fakeBar.position = "top"
        setDock("right")
      }, 100],
      [function() {
        check(iconsMargin() === Style.bar.frame, "a dock on the other side leaves the icons at the edge: " + iconsMargin())
        setDock("bottom", "off")
      }, 300],
      [function() {
        if (!dockWindow) return
        check(!dockWindow.visible, "dock unmaps when visibility is off")
        setDock("right", "always")
      }, 300],
      [function() {
        if (!dockWindow) return
        checkEdge("right")

        // An open dock menu stays open when configuration moves the dock across
        // orientations rather than being dismissed by the surface remap.
        dockWindow.settingsMenu = true
      }, 200],
      [function() {
        if (!dockWindow) return
        check(dockWindow.settingsMenu && dockWindow.menuOpen, "dock settings menu is open before moving: settingsMenu=" + dockWindow.settingsMenu)
        setDock("bottom")
      }, 400],
      [function() {
        if (!dockWindow) return
        check(dockWindow.position === "bottom" && dockWindow.settingsMenu && dockWindow.menuOpen, "open dock settings menu stays open across orientation remap: settingsMenu=" + dockWindow.settingsMenu + " menuOpen=" + dockWindow.menuOpen)
        dockWindow.closeMenu()
      }, 100]
    ]
    stepper.start()
  }

  // Drive DockWindow's real 120ms body.opacity fade throughout the stress window.
  Timer {
    id: animDriver
    interval: 100
    repeat: true
    running: root.stressActive
    onTriggered: if (root.dockWindow) root.dockWindow.movingDock = !root.dockWindow.movingDock
  }

  Timer {
    id: flipDriver
    interval: 2
    repeat: false
    onTriggered: {
      if (!root.stressActive) return
      if (root.flipCount >= 2000 || (root.flipCount >= 40 && Date.now() - root.stressStart >= 4500)) {
        root.stressActive = false
        return
      }
      var nextEdge = root.edges[root.flipCount % root.edges.length]
      root.flipCount++
      root.setDock(nextEdge)
      interval = 1 + (root.flipCount % 4)
      restart()
    }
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
