import QtQuick
import Quickshell
import Quickshell.Io

// Moves the real dock across horizontal and vertical edges repeatedly while
// mapped and actively rendering, verifying that layer-shell reanchoring avoids
// zero-size protocol errors, preserves full-edge span on every edge, and keeps
// an open dock settings menu open across configuration moves.
ShellRoot {
  id: root

  property var failures: []
  property var library: null
  property var dock: null
  property var dockWindow: null
  property var pulseItem: null
  property bool stressActive: false
  property int flipCount: 0
  property double stressStart: 0
  property int step: 0
  property var steps: []
  readonly property var edges: ["left", "top", "right", "bottom"]

  Component {
    id: pulseOverlay

    Rectangle {
      width: 4
      height: 4
      color: "white"

      SequentialAnimation on opacity {
        running: true
        loops: Animation.Infinite
        NumberAnimation { from: 0.1; to: 1.0; duration: 60 }
        NumberAnimation { from: 1.0; to: 0.1; duration: 60 }
      }
    }
  }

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
        check(dockWindow.position === "bottom" && dockWindow.width >= dockWindow.screen.width - 80, "bottom dock spans its horizontal edge: " + dockWindow.width + "x" + dockWindow.height)
        // Drive continuous render-thread frame swaps while flipping orientation
        // rapidly, reproducing the live animation/drag race across all four edges.
        pulseItem = pulseOverlay.createObject(dockWindow.contentItem)
        stressActive = true
        flipCount = 0
        stressStart = Date.now()
        flipDriver.interval = 4
        flipDriver.start()
      }, 50],
      [function() {
        if (stressActive) {
          root.step--
          return
        }
        if (pulseItem) {
          pulseItem.destroy()
          pulseItem = null
        }
        setPosition("left")
      }, 50],
      [function() {}, 300],
      [function() {
        if (!dockWindow) return
        check(dockWindow.position === "left" && dockWindow.height >= dockWindow.screen.height - 80, "left dock spans its vertical edge: " + dockWindow.width + "x" + dockWindow.height)
        setPosition("top")
      }, 300],
      [function() {
        if (!dockWindow) return
        check(dockWindow.position === "top" && dockWindow.width >= dockWindow.screen.width - 80, "top dock spans its horizontal edge: " + dockWindow.width + "x" + dockWindow.height)
        setPosition("right")
      }, 300],
      [function() {
        if (!dockWindow) return
        check(dockWindow.position === "right" && dockWindow.height >= dockWindow.screen.height - 80, "right dock spans its vertical edge: " + dockWindow.width + "x" + dockWindow.height)
        setPosition("bottom")
      }, 300],
      [function() {
        if (!dockWindow) return
        check(dockWindow.position === "bottom" && dockWindow.width >= dockWindow.screen.width - 80, "bottom dock spans its horizontal edge again: " + dockWindow.width + "x" + dockWindow.height)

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
        check(dockWindow.position === "left" && dockWindow.settingsMenu && dockWindow.menuOpen, "open dock settings menu stays open across orientation remap: settingsMenu=" + dockWindow.settingsMenu + " menuOpen=" + dockWindow.menuOpen)
        dockWindow.closeMenu()
        setPosition("bottom")
      }, 150]
    ]
    stepper.start()
  }

  Timer {
    id: flipDriver
    interval: 4
    repeat: false
    onTriggered: {
      if (!root.stressActive) return
      if (root.flipCount >= 500 || (root.flipCount >= 40 && Date.now() - root.stressStart >= 5500)) {
        root.stressActive = false
        return
      }
      var nextEdge = root.edges[root.flipCount % root.edges.length]
      root.flipCount++
      root.setPosition(nextEdge)
      // Sweep delays across 4..10ms so orientation flips overlap render-thread
      // frame commits without phase-locking to the compositor cadence.
      interval = 4 + (root.flipCount % 7)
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
