import QtQuick
import QtTest
import Quickshell
import Quickshell.Io

// Moves the pointer over Clipboard's rows, with the preview below the list and
// beside it.
ShellRoot {
  id: root

  property var failures: []
  property var picker: null
  property var list: null
  property int tries: 0
  property int step: 0

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

  function findItem(item, name) {
    if (!item) return null
    if (item.objectName === name) return item
    if (item.contentItem) { var hit = findItem(item.contentItem, name); if (hit) return hit }
    var list = item.data || item.children || []
    for (var i = 0; i < list.length; i++) {
      if (list[i] === item || list[i] === item.contentItem) continue
      var found = findItem(list[i], name)
      if (found) return found
    }
    return null
  }

  function hoverRow(index, x) {
    var row = list.itemAtIndex(index)
    tc.mouseMove(row, x, Math.round(row.height / 2))
  }

  function finish() {
    poll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  TestCase { id: tc; name: "clipboard-pointer"; when: false }
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  Component.onCompleted: {
    var path = Quickshell.env("OMARCHY_PATH")
    var comp = Qt.createComponent("file://" + path + "/shell/plugins/clipboard/Clipboard.qml")
    if (comp.status !== Component.Ready) { check(false, "Clipboard.qml loads: " + comp.errorString()); finish(); return }
    picker = comp.createObject(root, { omarchyPath: path })
    picker.cardWidth = 340
    picker.open("{}")
    poll.start()
  }

  property var steps: [
    function() {
      root.check(root.picker.stacked, "a narrow card puts the preview below the list")
      root.hoverRow(0, 40)
      root.hoverRow(0, 50)
      root.hoverRow(1, 50)
      root.hoverRow(2, 50)
      tc.mouseMove(root.list, 50, root.list.height + 40)
    },
    function() {
      root.check(root.picker.selectedIndex === 0, "crossing rows to the preview keeps the first one selected: " + root.picker.selectedIndex)
      root.hoverRow(1, 60)
      root.hoverRow(1, 70)
    },
    function() {
      root.check(root.picker.selectedIndex === 1, "resting on a row selects it: " + root.picker.selectedIndex)
      root.hoverRow(2, 80)
      root.picker.selectAbsolute(0)
    },
    function() {
      root.check(root.picker.selectedIndex === 0, "a key press wins over a row the pointer had just reached: " + root.picker.selectedIndex)
      root.picker.cardWidth = 875
    },
    function() {
      root.hoverRow(1, 40)
      root.hoverRow(1, 60)
      root.check(root.picker.selectedIndex === 1, "with the preview beside the list, a row is selected at once: " + root.picker.selectedIndex)
    }
  ]

  Timer {
    id: poll
    // Longer than the clipboard's own wait for a resting pointer.
    interval: 300
    repeat: true
    onTriggered: {
      if (!root.list) {
        var list = root.findItem(root.picker, "clipboardList")
        if (list && list.count === 4 && list.itemAtIndex(2)) root.list = list
        else if (++root.tries >= 30) { root.check(false, "clipboard rows ready"); root.finish() }
        return
      }
      try {
        root.steps[root.step++]()
      } catch (e) {
        root.check(false, "threw: " + e)
        root.step = root.steps.length
      }
      if (root.step >= root.steps.length) root.finish()
    }
  }
}
