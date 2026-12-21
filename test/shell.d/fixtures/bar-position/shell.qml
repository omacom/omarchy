import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Moves the real bar across horizontal and vertical edges while its layer
// surfaces are actively rendering frames, verifying that reanchoring avoids
// Wayland zero-size protocol errors and preserves full-edge span on every edge.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var bar: null
  property var surface: null
  property bool stressActive: false
  property int flipCount: 0
  property double stressStart: 0
  property var steps: []
  property int step: 0
  readonly property var edges: ["left", "bottom", "right", "top"]
  readonly property var baseLayout: ({
    left: [{ id: "test.a" }],
    center: [{ id: "test.clock" }],
    right: []
  })

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  function finish() {
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
    quitter.start()
  }

  function setBarPosition(edge, bg) {
    host.config = { bar: { position: edge, background: bg || "none", layout: baseLayout } }
  }

  Component {
    id: testWidget

    Rectangle {
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"
      implicitWidth: 30
      implicitHeight: 20
      color: "steelblue"

      SequentialAnimation on opacity {
        running: root.stressActive
        loops: Animation.Infinite
        NumberAnimation { from: 0.3; to: 1.0; duration: 60 }
        NumberAnimation { from: 1.0; to: 0.3; duration: 60 }
      }
    }
  }

  QtObject {
    id: registry
    property int revision: 0
    property var widgets: ({
      "test.a": { component: testWidget },
      "test.clock": { component: testWidget }
    })
    function metadataFor(id) { return widgets[id] ? { firstParty: true } : null }
  }

  QtObject {
    id: host
    property var config: ({ bar: { position: "top", background: "none", layout: root.baseLayout } })
    function mutateShellConfig(mutator) {
      var copy = JSON.parse(JSON.stringify(config))
      mutator(copy)
      config = copy
    }
  }

  FileView {
    id: result
    path: root.resultPath
    atomicWrites: true
  }

  Component.onCompleted: {
    steps = [
      [function() {
        var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/bar/Bar.qml")
        if (component.status !== Component.Ready) {
          root.check(false, "Bar.qml loads: " + component.errorString())
          return
        }
        root.bar = component.createObject(root, { barWidgetRegistry: registry, shell: host, barConfig: host.config.bar })
        root.bar.barConfig = Qt.binding(function() { return host.config.bar })
      }, 800],
      [function() {
        var a = root.bar ? root.bar.moduleSlots.filter(function(slot) { return slot && slot.moduleName === "test.a" })[0] : null
        root.surface = a ? root.bar.slotWindow(a) : null
        root.check(root.surface !== null && root.surface.visible, "bar surface maps on the primary screen")
        if (!root.surface) return
        root.bar.barMist = true
        root.stressActive = true
        root.flipCount = 0
        root.stressStart = Date.now()
        flipDriver.interval = 4
        flipDriver.start()
      }, 50],
      [function() {
        if (root.stressActive) {
          root.step--
          return
        }
        setBarPosition("left", "none")
      }, 50],
      [function() {}, 500],
      [function() {
        if (!root.surface) return
        root.check(root.surface.settle === "" && root.surface.surfaceEdge === "left", "left edge settles after rapid flips: " + root.surface.settle + " " + root.surface.surfaceEdge)
        root.check(root.surface.width === root.surface.thickness && root.surface.height >= root.surface.screen.height - 80, "left bar spans its full vertical edge: " + root.surface.width + "x" + root.surface.height + " on " + root.surface.screen.width + "x" + root.surface.screen.height)
        setBarPosition("bottom", "none")
      }, 500],
      [function() {
        if (!root.surface) return
        root.check(root.surface.settle === "" && root.surface.surfaceEdge === "bottom", "bottom edge settles after left bar: " + root.surface.settle + " " + root.surface.surfaceEdge)
        root.check(root.surface.height === root.surface.thickness && root.surface.width >= root.surface.screen.width - 80, "bottom bar spans its full horizontal edge: " + root.surface.width + "x" + root.surface.height + " on " + root.surface.screen.width + "x" + root.surface.screen.height)
        setBarPosition("right", "none")
      }, 500],
      [function() {
        if (!root.surface) return
        root.check(root.surface.settle === "" && root.surface.surfaceEdge === "right", "right edge settles after bottom bar: " + root.surface.settle + " " + root.surface.surfaceEdge)
        root.check(root.surface.width === root.surface.thickness && root.surface.height >= root.surface.screen.height - 80, "right bar spans its full vertical edge: " + root.surface.width + "x" + root.surface.height + " on " + root.surface.screen.width + "x" + root.surface.screen.height)
        setBarPosition("top", "opaque")
      }, 500],
      [function() {
        if (!root.surface) return
        root.check(root.surface.settle === "" && root.surface.surfaceEdge === "top", "top edge settles after right bar: " + root.surface.settle + " " + root.surface.surfaceEdge)
        root.check(root.surface.height === root.surface.thickness && root.surface.width >= root.surface.screen.width - 80, "top bar spans its full horizontal edge: " + root.surface.width + "x" + root.surface.height + " on " + root.surface.screen.width + "x" + root.surface.screen.height)
      }, 50]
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
      root.setBarPosition(nextEdge, "none")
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
