import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import "plugins/agents" as Agents

ShellRoot {
  id: test
  property bool narrow: false
  property var failures: []

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  function finish() {
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  function resetRows(item) {
    if (!item) return []
    if (item.window && item.window.resetAt && item.resetMs > 0) return [item]
    var rows = []
    for (var child of Array.from(item.children || [])) rows = rows.concat(resetRows(child))
    return rows
  }

  Item {
    Agents.Panel {
      id: panel
      Component.onCompleted: {
        open()
        check.start()
      }
    }
  }

  Timer {
    id: check
    interval: 100
    repeat: true
    property int attempts: 0
    onTriggered: {
      var rows = test.resetRows(panel.column)
      if (rows.length !== 2) {
        if (++attempts < 50) return
        test.failures.push("expected two live limit rows, got " + rows.length)
      } else {
        if (Commons.I18n.language !== "de") test.failures.push("expected German display language")
        var elided = false
        for (var row of rows) {
          var items = Array.from(row.children)
          var reset = items.find(item => item.text === panel.formatDuration(row.resetMs))
          var meter = items.find(item => item.markers !== undefined)
          if (!reset || !meter) {
            test.failures.push("reset label or meter missing for " + row.window.title)
          } else if (test.narrow) {
            elided = elided || reset.truncated
            if (meter.width + 0.5 < Style.space(20) || (!reset.truncated && reset.implicitWidth > reset.width))
              test.failures.push("reset time crowds out the meter in narrow row " + row.window.title
                + " (meter width " + meter.width + ", reset width " + reset.width
                + ", natural width " + reset.implicitWidth + ", truncated " + reset.truncated + ")")
          } else if (reset.implicitWidth > reset.width || reset.truncated || reset.width !== panel.valueColumnWidth) {
            test.failures.push("reset time does not fit the shared column in " + row.window.title)
          }
        }
        if (test.narrow && !elided) test.failures.push("narrow layout did not exercise elision")
        if (!test.narrow && test.failures.length === 0) {
          test.narrow = true
          Style.applyShellValues({ "spacing.scale": "0.5", "font.body-small": "24" })
          return
        }
      }
      stop()
      test.finish()
    }
  }
}
