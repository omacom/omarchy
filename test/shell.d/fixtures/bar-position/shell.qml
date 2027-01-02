import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Moves the real bar across horizontal and vertical edges while both BarPanel
// and BarMistPanel are actively animating, verifying that reanchoring avoids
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
  property int verifyIndex: 0
  property int settleWaits: 0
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
    Style.reduceMotionOverride = null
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
    Style.reduceMotionOverride = false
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
        // A fresh mist answer must wait for a frame before starting the fade.
        // Observe the first frame itself. The watchdog can start a late fade
        // before the next step even if the frame handler is broken.
        function checkFadeStart() {
          if (!root.bar.barMist) return
          root.bar.barMistChanged.disconnect(checkFadeStart)
          root.check(root.bar.mistReady, "the watchdog did not start the fade before the first frame")
        }
        function checkFirstFrame() {
          if (!root.bar.mistReady) return
          root.bar.mistReadyChanged.disconnect(checkFirstFrame)
          root.check(root.bar.barMist, "the first presented frame starts the mist fade")
        }
        root.bar.barMistChanged.connect(checkFadeStart)
        root.bar.mistReadyChanged.connect(checkFirstFrame)
        root.bar.sampledKey = root.bar.sampleKey()
        root.bar.sampledAnswer = "mist"
        root.bar.settleTransparentForeground()
        root.check(!root.bar.barMist, "the mist waits for its first frame")
      }, 800],
      [function() {
        root.check(root.bar.mistReady && root.bar.mistLevel > 0, "the mist fades in after presenting a frame")
        root.bar.sampledAnswer = "#ffffff"
        root.bar.settleTransparentForeground()
        root.check(root.bar.mistReady && root.bar.mistLevel > 0, "the mist stays mapped for the fade-out")
      }, 500],
      [function() {
        root.check(!root.bar.mistReady && root.bar.mistLevel === 0, "the clear bar releases the mist surface")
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
        // Measure the whole output without the running desktop's reserved edges.
        if (!root.surface) return
        root.surface.exclusiveZone = 0
        root.surface.exclusionMode = ExclusionMode.Ignore
        root.verifyIndex = 0
        setBarPosition(root.edges[0], "none")
      }, 500],
      [function() {
        if (!root.surface) return
        // A busy machine can need more than one step to settle the last move.
        if (root.surface.settle !== "" && root.settleWaits < 5) {
          root.settleWaits++
          root.step--
          return
        }
        var edge = root.edges[root.verifyIndex]
        var vertical = edge === "left" || edge === "right"
        root.check(root.surface.visible && root.surface.settle === "" && root.surface.surfaceEdge === edge, edge + " edge settles after flips: " + root.surface.settle + " " + root.surface.surfaceEdge)
        var a = root.surface.anchors
        root.check(a.top === (edge !== "bottom") && a.bottom === (edge !== "top") &&
          a.left === (edge !== "right") && a.right === (edge !== "left"), "bar anchors to " + edge)
        var okSpan = vertical
          ? root.surface.width === root.surface.thickness && root.surface.height === root.surface.screen.height
          : root.surface.height === root.surface.thickness && root.surface.width === root.surface.screen.width
        root.check(okSpan, edge + " bar spans its full edge: " + root.surface.width + "x" + root.surface.height + " on " + root.surface.screen.width + "x" + root.surface.screen.height)
        root.verifyIndex++
        if (root.verifyIndex < root.edges.length) {
          setBarPosition(root.edges[root.verifyIndex], root.edges[root.verifyIndex] === "top" ? "opaque" : "none")
          root.step--
        }
      }, 500]
    ]
    stepper.start()
  }

  // Drive BarMistPanel's real 250ms mistLevel fade throughout the stress window.
  Timer {
    id: mistDriver
    interval: 200
    repeat: true
    running: root.stressActive
    onTriggered: if (root.bar) root.bar.barMist = !root.bar.barMist
  }

  Timer {
    id: flipDriver
    interval: 4
    repeat: false
    onTriggered: {
      if (!root.stressActive) return
      var elapsed = Date.now() - root.stressStart
      if (root.flipCount >= 1200 || (root.flipCount >= 40 && elapsed >= 5000)) {
        root.stressActive = false
        return
      }
      var nextEdge = root.edges[root.flipCount % root.edges.length]
      root.flipCount++
      root.setBarPosition(nextEdge, "none")
      // First 3.5s hammer BarMistPanel at 4..10ms; the remaining 1.5s space out
      // past BarPanel's 2-frame settle so BarPanel.holdSurface() flips too.
      interval = elapsed < 3500 ? 4 + (root.flipCount % 7) : 38 + (root.flipCount % 9)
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
