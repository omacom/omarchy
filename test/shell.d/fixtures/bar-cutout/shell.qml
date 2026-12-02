import QtQuick
import Quickshell
import Quickshell.Io

// Starts the real bar on a screen a described cutout panel may belong to,
// before Hyprland has reported the screen's mode, so the bar waits for the
// mode and maps once it arrives. That wait must end without a binding loop
// (checked against the log by bar-cutout-test.sh) and leave the bar mapped.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var bar: null
  property var surface: null
  property bool waitedAtStart: false
  property bool hiddenAtStart: false
  // Whether the mode had ended the wait when the bar mapped; the two-second
  // fallback maps a bar that is still waiting.
  property bool mappedAfterMode: false
  property bool mapped: false
  property var failures: []

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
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
    }
  }

  QtObject {
    id: registry

    property int revision: 0
    property var widgets: ({ "test.a": { component: testWidget } })

    function metadataFor(id) {
      return widgets[id] ? { firstParty: true } : null
    }
  }

  QtObject {
    id: host

    property var config: ({ bar: { position: "top", background: "opaque", layout: { left: [{ id: "test.a" }], center: [], right: [] } } })

    function mutateShellConfig(mutator) {}
  }

  FileView {
    id: result
    path: root.resultPath
  }

  Component.onCompleted: {
    var screen = Quickshell.screens[0]
    if (!screen) {
      root.check(false, "a screen to put the bar on")
      finish.start()
      return
    }
    var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/bar/Bar.qml")
    if (component.status !== Component.Ready) {
      root.check(false, "Bar.qml loads: " + component.errorString())
      finish.start()
      return
    }
    // A panel described for this screen's connector at a size it never has,
    // so only Hyprland's mode can settle the wait. A binding keeps the list a
    // JavaScript array, as the bar's own file handler leaves it.
    var cutouts = [{
      connector: screen.name,
      width: Math.round(screen.width * screen.devicePixelRatio) + 100,
      height: Math.round(screen.height * screen.devicePixelRatio) + 100,
      top: 64
    }]
    root.bar = component.createObject(root, {
      barWidgetRegistry: registry,
      shell: host,
      barConfig: host.config.bar,
      displayCutouts: Qt.binding(function() { return cutouts })
    })
    if (!root.bar) {
      finish.start()
      return
    }
    // The bar keeps its surfaces in a Variants among its resources, one per
    // screen; the first screen's is the one the panel above is described for.
    root.surface = root.bar.resources.reduce(function(found, item) {
      return found || (item && item.instances || []).filter(function(instance) {
        return instance && instance.cutoutPending !== undefined && instance.screen === screen
      })[0] || null
    }, null)
    root.waitedAtStart = !!root.surface && root.surface.cutoutPending
    root.hiddenAtStart = !!root.surface && !root.surface.visible
    finish.start()
  }

  Connections {
    target: root.surface
    function onVisibleChanged() {
      if (!root.surface.visible || root.mapped) return
      root.mapped = true
      root.mappedAfterMode = !root.surface.cutoutPending
      // A moment for any loop warning to reach the log before the result.
      finish.interval = 300
      finish.restart()
    }
  }

  Timer {
    id: finish

    // A watchdog until the bar maps; the order of events decides, not time.
    interval: 5000
    onTriggered: {
      if (root.failures.length === 0) {
        root.check(root.bar, "the bar exists")
        root.check(root.surface, "the bar has a surface on the first screen")
        root.check(root.waitedAtStart, "the bar starts out waiting for the screen's mode")
        root.check(root.hiddenAtStart, "a waiting bar starts out unmapped")
        root.check(root.mapped, "the bar maps")
        root.check(root.mappedAfterMode, "Hyprland's mode, not the fallback, ends the wait")
      }
      result.setText(JSON.stringify({ ok: root.failures.length === 0, failures: root.failures }))
      quitter.start()
    }
  }

  Timer {
    id: quitter
    interval: 50
    onTriggered: Qt.quit()
  }
}
