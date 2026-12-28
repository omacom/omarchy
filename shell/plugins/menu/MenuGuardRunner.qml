import Quickshell.Io
import QtQuick
import "MenuModel.js" as MenuModel
import "MenuLayout.js" as MenuLayout

// Batches `when:`, `checked:`, and `disabled:` bash guards into one subprocess
// per (re)load or open so the open path never blocks on shell probes.
Item {
  id: runner
  visible: false

  property bool guardsPending: false
  property var _latestItems: ({})

  signal evaluated(var whenResults, var checkedResults, var disabledResults)

  function evaluate(items) {
    runner._latestItems = items || ({})
    // Process ignores a command change while it is running, and `collected`
    // belongs to the run in flight, so a second evaluation cannot overwrite
    // the first: it would throw away the lines already read and never start.
    // The surviving tail then lands as the whole answer, and every id lost
    // with it goes back to showing, since a `when:` only hides on an explicit
    // false. Wait for the run in flight and evaluate once it lands instead.
    if (guardProc.running) {
      runner.guardsPending = true
      return
    }
    runner.guardsPending = false

    var script = MenuModel.guardScript(runner._latestItems)
    if (!script) {
      runner.evaluated(({}), ({}), ({}))
      return
    }
    guardProc.collected = ""
    guardProc.command = ["bash", "-lc", script]
    guardProc.running = true
  }

  Process {
    id: guardProc
    property string collected: ""
    stdout: SplitParser {
      onRead: function(data) { guardProc.collected += data + "\n" }
    }
    onExited: function(exitCode, exitStatus) {
      // A batch that was killed rather than finished has only told us about
      // the rows it reached, and a row whose `when:` went unanswered shows.
      // Keep the last complete set rather than let a half-read one through.
      // A signal leaves the exit code at 0, so the status is what tells us.
      if (exitCode !== 0 || exitStatus !== 0) {
        if (runner.guardsPending) Qt.callLater(function() { runner.evaluate(runner._latestItems) })
        return
      }

      var parsed = MenuLayout.parseGuardOutput(guardProc.collected)
      runner.evaluated(parsed.whenResults, parsed.checkedResults, parsed.disabledResults)
      // Run the evaluation that had to stand aside. Deferred by a turn so the
      // process is settled before its command is set again.
      if (runner.guardsPending) Qt.callLater(function() { runner.evaluate(runner._latestItems) })
    }
  }
}
