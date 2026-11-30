import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Copies of the agents usage model, as each monitor's panel builds one: two
// copies cost one timed refresh and a copy added later none, a record that
// refresh writes reaches every copy, and once the owning copy is gone the next
// copy refreshes. The updater on PATH is a stub that logs each run and writes
// a record.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var component: null
  property var copies: []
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

  function count(then) {
    afterCount = then
    countProcess.running = true
  }

  function addCopy() {
    var copy = component.createObject(root, { settings: {} })
    if (!copy) {
      check(false, "a copy of the usage model builds")
      return false
    }
    copies = copies.concat([copy])
    return true
  }

  // Counts after a quiet window, so a run that should not have started has had
  // time to.
  function settle(then) {
    after(1500, function() { count(then) })
  }

  function begin() {
    component = Qt.createComponent("file://" + rootPath + "/shell/plugins/agents/Main.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) {
      check(false, "the usage model loads: " + component.errorString())
      return finish()
    }
    if (!addCopy() || !addCopy()) return finish()
    settle(function() {
      check(runs === 1, "two monitors' copies cost one refresh, ran " + runs)
      var seen = copies.every(function(copy) { return copy.agentIds.indexOf("demo") >= 0 })
      check(seen, "a record the refresh writes reaches every copy")
      if (!addCopy()) return finish()
      settle(function() {
        check(runs === 1, "a copy added later starts no refresh of its own, ran " + runs)
        // The first copy built ticks first, so it owns the refresh.
        copies[0].destroy()
        copies = copies.slice(1)
        settle(function() {
          check(runs === 1, "the owner leaving starts nothing, ran " + runs)
          if (!addCopy()) return finish()
          settle(function() {
            check(runs === 2, "with the owner gone the next copy to tick refreshes, ran " + runs)
            finish()
          })
        })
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
}
