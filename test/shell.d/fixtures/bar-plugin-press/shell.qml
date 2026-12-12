import QtQuick
import Quickshell
import Quickshell.Io

// A third-party widget's bar lists only its own click targets, so its open
// panel can't find a stock widget's icon under a click on the bar. The host
// presses it instead, but only while that plugin's panel is the open one.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var bar: null
  property var stock: null
  property var plugin: null
  property var steps: []
  property int step: 0

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  function itemOf(name) {
    var slot = bar.moduleSlots.filter(function(s) { return s && s.moduleName === name && s.activeItem })[0]
    return slot ? slot.activeItem : null
  }

  // Asks through the plugin's own bar to press whatever is at the middle of
  // `item`, in the bar window's content coordinates.
  function pressThroughPlugin(item, button) {
    var window = bar.targetWindow(item)
    var p = item.mapToItem(window.contentItem, item.width / 2, item.height / 2)
    return plugin.bar.forwardBarClick(window, p.x, p.y, button)
  }

  Component {
    id: testWidget

    Rectangle {
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property var presses: []

      function triggerPress(button) { presses = presses.concat([button]) }

      implicitWidth: 30
      implicitHeight: 20
      color: "steelblue"
      onBarChanged: if (bar) bar.registerClickTarget(this)
    }
  }

  QtObject {
    id: registry

    property int revision: 0
    property var widgets: ({
      "test.stock": { component: testWidget },
      "test.plugin": { component: testWidget }
    })

    function metadataFor(id) {
      return widgets[id] ? { firstParty: id === "test.stock" } : null
    }
  }

  QtObject {
    id: host

    property var config: ({
      bar: {
        position: "top",
        background: "opaque",
        layout: { left: [{ id: "test.stock" }], right: [{ id: "test.plugin" }] }
      }
    })

    function mutateShellConfig(mutator) {
      var copy = JSON.parse(JSON.stringify(config))
      mutator(copy)
      config = copy
    }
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
        root.stock = root.itemOf("test.stock")
        root.plugin = root.itemOf("test.plugin")
        root.check(root.stock && root.plugin, "both widgets are in the bar: " + JSON.stringify(root.bar.moduleSlots.map(function(s){ return s ? s.moduleName + ":" + !!s.activeItem : "null" })))
        if (!root.stock || !root.plugin) return
        root.check(root.plugin.bar !== root.bar && root.plugin.bar.clickTargets.indexOf(root.stock) === -1, "the plugin's bar does not list the stock widget")

        root.check(root.pressThroughPlugin(root.stock, Qt.LeftButton) === false && root.stock.presses.length === 0, "with no panel of its own open, the plugin presses nothing")

        root.plugin.bar.requestPopout(root.plugin)
        root.check(root.pressThroughPlugin(root.stock, Qt.LeftButton) === true, "with its panel open, the plugin's bar presses the widget under the click")
        root.check(JSON.stringify(root.stock.presses) === JSON.stringify([Qt.LeftButton]), "the stock widget is pressed once, with that button: " + JSON.stringify(root.stock.presses))
        root.check(root.pressThroughPlugin(root.stock, Qt.BackButton) === false && root.stock.presses.length === 1, "only left, right and middle clicks are passed on")

        root.plugin.bar.releasePopout(root.plugin)
        root.check(root.pressThroughPlugin(root.stock, Qt.LeftButton) === false && root.stock.presses.length === 1, "once its panel closes, the plugin presses nothing again")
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
