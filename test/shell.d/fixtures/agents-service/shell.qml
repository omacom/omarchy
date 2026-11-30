import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

// The agents usage service and three copies of the agents panel, as the bar
// builds one per monitor, handed a shell that returns the service: every
// panel reads it, and neither the first two panels nor one added later start
// a refresh of their own; under a replacement bar, which hosts the panel
// without the service in reach, the service refreshes nothing. The updater on
// PATH is a stub that logs each run.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var service: null
  property var mainComponent: null
  property var panelComponent: null
  property var panels: []
  property int runs: -1
  property var afterCount: null

  function check(condition, message) {
    if (!condition) failures.push(String(message))
  }

  function finish() {
    var payload = JSON.stringify({ ok: failures.length === 0, failures: failures })
    Quickshell.execDetached(["bash", "-c", "printf '%s' \"$1\" > \"$2\"", "write", payload, resultPath])
  }

  function after(ms, then) {
    wait.then = then
    wait.interval = ms
    wait.restart()
  }

  // Counts the stub's runs now, then carries on.
  function count(then) {
    afterCount = then
    countProcess.running = true
  }

  function addPanel() {
    var panel = panelComponent.createObject(host, {})
    if (!panel) {
      check(false, "the agents panel builds")
      return false
    }
    panel.moduleName = "omarchy.agents"
    panel.settings = {}
    panel.bar = fakeBar
    panels = panels.concat([panel])
    return true
  }

  function begin() {
    mainComponent = Qt.createComponent("file://" + rootPath + "/shell/plugins/agents/Main.qml", Component.PreferSynchronous)
    panelComponent = Qt.createComponent("file://" + rootPath + "/shell/plugins/agents/Panel.qml", Component.PreferSynchronous)
    if (mainComponent.status !== Component.Ready || panelComponent.status !== Component.Ready) {
      check(false, "the agents service and panel load: " + mainComponent.errorString() + panelComponent.errorString())
      return finish()
    }
    service = mainComponent.createObject(root, {})
    if (!service) {
      check(false, "the agents service builds")
      return finish()
    }
    service.shell = fakeShell
    service.manifest = { id: "omarchy.agents" }
    waitForFirstRun(50)
  }

  function waitForFirstRun(tries) {
    count(function() {
      if (runs >= 1) return addTwoPanels()
      if (tries <= 0) {
        check(false, "the service refreshes once it is on the bar")
        return finish()
      }
      after(100, function() { waitForFirstRun(tries - 1) })
    })
  }

  function addTwoPanels() {
    if (!addPanel() || !addPanel()) return finish()
    check(panels[0].usage === service && panels[1].usage === service, "every monitor's panel reads the service")
    after(1500, function() {
      count(function() {
        check(runs === 1, "one refresh serves two monitors, ran " + runs)
        addThirdPanel()
      })
    })
  }

  function addThirdPanel() {
    if (!addPanel()) return finish()
    check(panels[2].usage === service, "a monitor added later reads the same service")
    after(1500, function() {
      count(function() {
        check(runs === 1, "a monitor added later starts no refresh of its own, ran " + runs)
        underReplacementBar()
      })
    })
  }

  function underReplacementBar() {
    var standing = mainComponent.createObject(root, {})
    if (!standing) {
      check(false, "a second agents service builds")
      return finish()
    }
    standing.shell = replacementShell
    standing.manifest = { id: "omarchy.agents" }
    check(standing.onBar === false, "under a replacement bar the service is off the bar")
    standing.refreshAll(true)
    after(1500, function() {
      count(function() {
        check(runs === 1, "under a replacement bar the service refreshes nothing, ran " + runs)
        finish()
      })
    })
  }

  Component.onCompleted: after(1, begin)

  Timer {
    id: wait
    property var then: null
    repeat: false
    onTriggered: then()
  }

  Process {
    id: countProcess
    command: ["bash", "-c", "grep -c . \"$1\" 2>/dev/null || true", "count", Quickshell.env("OMARCHY_TEST_UPDATER_LOG")]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        root.runs = parseInt(String(text).trim() || "0")
        var then = root.afterCount
        root.afterCount = null
        if (then) then()
      }
    }
  }

  Item { id: host }

  QtObject {
    id: fakeShell
    property var barConfig: ({ layout: { right: ["omarchy.agents"] } })
    property string activeBarId: "omarchy.bar"
    property string defaultBarId: "omarchy.bar"
    property var pluginRegistry: ({ isTray: function(id) { return id === "omarchy.tray" } })
    function firstPartyServiceFor(id) { return id === "omarchy.agents" ? root.service : null }
    function updateEntryInline(id, settings) { return true }
  }

  QtObject {
    id: replacementShell
    property var barConfig: ({ id: "me.neon-bar", layout: { right: ["omarchy.agents"] } })
    property string activeBarId: "me.neon-bar"
    property string defaultBarId: "omarchy.bar"
    property var pluginRegistry: fakeShell.pluginRegistry
    function firstPartyServiceFor(id) { return null }
    function updateEntryInline(id, settings) { return true }
  }

  QtObject {
    id: fakeBar
    property bool vertical: false
    property bool barHidden: false
    property bool sessionLocked: false
    property int barSize: 26
    property string omarchyPath: root.rootPath
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color barForeground: "white"
    property bool foregroundAnimationEnabled: true
    property color background: "black"
    property color urgent: "red"
    property var shell: fakeShell
    function run(command) {}
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function requestPopout(owner) {}
    function releasePopout(owner) {}
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
  }
}
