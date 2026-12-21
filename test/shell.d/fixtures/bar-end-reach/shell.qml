import QtQuick
import QtTest
import Quickshell
import Quickshell.Io
import qs.Commons

// Clicks in the bar's end padding, out to its outermost pixels, reach the
// widget at that end, even one whose button stops a sliver short of its own
// edge, as the workspaces widget's last button does.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var presses: ({})
  property var bar: null
  property var surface: null
  property var steps: []
  property int step: 0

  function check(condition, message) {
    if (!condition) failures.push(String(message))
  }

  function pressed(name) {
    return presses[name] || 0
  }

  function slotOf(name) {
    return bar.moduleSlots.filter(function(slot) { return slot && slot.moduleName === name })[0] || null
  }

  // A widget whose 30px button leaves 2px of the widget empty at one end:
  // the start for test.leading, the end for the others.
  Component {
    id: gappedWidget

    Item {
      id: widget
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"
      property var registeredBar: null

      implicitWidth: 32
      implicitHeight: 20

      Item {
        id: button
        x: widget.moduleName === "test.leading" ? 2 : 0
        width: 30
        height: widget.height

        function triggerPress(which) {
          var next = {}
          for (var key in root.presses) next[key] = root.presses[key]
          next[widget.moduleName] = (next[widget.moduleName] || 0) + 1
          root.presses = next
        }
      }

      onBarChanged: {
        if (registeredBar && registeredBar.unregisterClickTarget) registeredBar.unregisterClickTarget(button)
        registeredBar = bar
        if (registeredBar && registeredBar.registerClickTarget) registeredBar.registerClickTarget(button)
      }
    }
  }

  QtObject {
    id: registry

    property int revision: 0
    property var widgets: ({
      "test.leading": { component: gappedWidget },
      "test.middle": { component: gappedWidget },
      "test.trailing": { component: gappedWidget }
    })

    function metadataFor(id) {
      return widgets[id] ? { firstParty: true } : null
    }
  }

  QtObject {
    id: host

    property var config: ({
      bar: {
        position: "top",
        background: "opaque",
        layout: {
          left: [{ id: "test.leading" }],
          center: [{ id: "test.middle" }],
          right: [{ id: "test.trailing" }]
        }
      }
    })

    function mutateShellConfig(mutator) {
      var copy = JSON.parse(JSON.stringify(config))
      mutator(copy)
      config = copy
    }
  }

  TestCase {
    id: tc
    name: "bar-end-reach"
    when: false
  }

  FileView {
    id: result
    path: root.resultPath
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
      }, 1200],
      [function() {
        var leading = root.slotOf("test.leading")
        root.surface = leading ? root.bar.slotWindow(leading) : null
        root.check(!!root.surface, "the bar shows its widgets")
        if (!root.surface) return
        var content = root.surface.contentItem
        var trailing = root.slotOf("test.trailing")
        var gap = trailing.mapToItem(content, trailing.width, 0).x
        root.check(gap < content.width - 1, "the bar pads its right end: the widget ends at " + gap + " of " + content.width)
        tc.mouseClick(content, content.width - 1, content.height / 2)
        tc.mouseClick(content, 0, content.height / 2)
        tc.mouseClick(content, content.width - 1, 0)
      }, 300],
      [function() {
        root.check(root.pressed("test.trailing") === 2, "clicks in the right corner reach the last widget's button past its empty sliver: " + root.pressed("test.trailing"))
        root.check(root.pressed("test.leading") === 1, "a click in the left corner reaches the first widget's button past its empty sliver: " + root.pressed("test.leading"))
        root.check(root.pressed("test.middle") === 0, "no corner click lands in the middle")
      }, 50]
    ]
    stepper.start()
  }

  Timer {
    id: stepper
    interval: 10
    onTriggered: {
      if (root.step >= root.steps.length) {
        result.setText(JSON.stringify({ ok: root.failures.length === 0, failures: root.failures }))
        quitter.start()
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
