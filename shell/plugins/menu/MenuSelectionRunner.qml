import Quickshell.Io
import QtQuick
import "MenuModel.js" as MenuModel

// Queues immediate multi-select `--on-change` commands so rapid toggles or
// reopened pickers with the same changeKey never drop an in-flight save.
Item {
  id: runner
  visible: false

  property int requestSerial: 0
  property string dmenuChangeKey: ""
  property var dmenuOptions: []
  property var dmenuOnChange: []
  property var dmenuSelected: []
  property bool dmenuActive: false

  signal applied(var nextSelected)
  signal failed()

  function requestedSelection() {
    return selectionProc.requestedSelection()
  }

  function enqueue(values) {
    selectionProc.enqueue(values)
  }

  Process {
    id: selectionProc
    property int serial: 0
    property string changeKey: ""
    property var selected: []
    property var queue: []
    property string collected: ""

    function requestedSelection() {
      for (var i = queue.length - 1; i >= 0; i--) {
        if (queue[i].key === runner.dmenuChangeKey) return queue[i].selected
      }
      if (running && changeKey === runner.dmenuChangeKey) return selected
      return runner.dmenuSelected
    }

    function enqueue(values) {
      var nextSelected = MenuModel.dmenuSelections(runner.dmenuOptions, values, true)
      queue = queue.concat([{
        serial: runner.requestSerial, key: runner.dmenuChangeKey, selected: nextSelected,
        command: runner.dmenuOnChange.concat([JSON.stringify(nextSelected)])
      }])
      if (!running) startNext()
    }

    function startNext() {
      if (queue.length === 0) return
      var change = queue[0]
      queue = queue.slice(1)
      serial = change.serial
      changeKey = change.key
      selected = change.selected
      collected = ""
      command = change.command
      running = true
    }

    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: selectionProc.collected = text
    }
    onExited: function(exitCode) {
      if (changeKey === runner.dmenuChangeKey && runner.dmenuActive && runner.dmenuOnChange.length > 0) {
        if (exitCode === 0) {
          var appliedValue = selected
          if (collected.trim()) {
            try { appliedValue = JSON.parse(collected) } catch (error) { appliedValue = runner.dmenuSelected }
          }
          if (Array.isArray(appliedValue))
            runner.applied(MenuModel.dmenuSelections(runner.dmenuOptions, appliedValue, true))
          else
            runner.applied(runner.dmenuSelected)
        } else {
          runner.failed()
        }
      }
      startNext()
    }
  }
}
