import QtQuick
import QtTest
import Quickshell
import Quickshell.Io

// Drives the real menu through applySelected: a Remove row asks in the
// ConfirmDialog first, Enter on the preselected Cancel runs nothing, Escape
// cancels, and only confirming runs the action. A row whose own picker
// confirms stays immediate, and a non-Remove row is never intercepted.
ShellRoot {
  id: root

  property var failures: []
  property var menu: null
  property var dialog: null
  property int tries: 0
  property int stage: -1
  property string home: Quickshell.env("HOME")
  readonly property string markerChrome: home + "/removed-chrome"
  readonly property string markerWebapp: home + "/removed-webapp"
  readonly property string markerSystem: home + "/ran-system"
  readonly property string menuPath: home + "/fixture-menu.jsonc"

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

  function finish() {
    poll.stop()
    delay.stop()
    filePoll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  function fail(msg) { check(false, msg); finish() }

  // Runs the next stage after a pause, so an action that must NOT have run
  // has had time to leave its marker.
  function delayNext(ms) { delay.ms = ms; delay.restart() }

  function pollFile(path, want, msg) {
    filePoll.target = path
    filePoll.want = want
    filePoll.msg = msg
    filePoll.ticks = 0
    filePoll.restart()
  }

  Timer {
    id: delay
    property int ms: 300
    interval: ms
    repeat: false
    onTriggered: root.next()
  }

  Timer {
    id: filePoll
    property string target: ""
    property bool want: true
    property string msg: ""
    property int ticks: 0
    interval: 150
    repeat: true
    onTriggered: {
      ticks += 1
      if (fileProbe.running) return
      fileProbe.target = target
      fileProbe.running = true
    }
  }

  Process {
    id: fileProbe
    property string target: ""
    command: ["test", "-e", fileProbe.target]
    onExited: function(exitCode) {
      var present = exitCode === 0
      if (present === filePoll.want) {
        filePoll.stop()
        root.next()
      } else if (filePoll.ticks > 30) {
        filePoll.stop()
        root.fail(filePoll.msg + ": marker " + (filePoll.want ? "missing" : "present"))
      }
    }
  }

  Timer {
    id: poll
    interval: 100
    repeat: true
    onTriggered: {
      if (!root.menu || !root.menu.rowsLoaded ||
          !root.menu.item("remove.browser.chrome") || !root.menu.item("remove.webapp")) {
        if (++root.tries >= 80) root.fail("menu loads the fixture rows")
        return
      }
      poll.stop()
      try {
        root.dialog = root.findItem(root.menu, "deleteConfirm")
        if (!root.dialog) { root.fail("the menu has a deleteConfirm dialog"); return }
        root.next()
      } catch (e) { root.fail("threw: " + e) }
    }
  }

  function next() { runStage(stage + 1) }

  function runStage(index) {
    stage = index
    try {
      if (stage === 0) {
        // A Remove row asks first, with Cancel preselected, and runs nothing.
        menu.applySelected("remove.browser.chrome", "touch " + markerChrome)
        check(menu.deleteConfirmOpen, "a Remove row opens the confirm dialog")
        check(dialog.selectedIndex === 0, "the dialog preselects Cancel")
        check(dialog.opened && dialog.visible, "the dialog is shown")
        check(String(dialog.message).indexOf("Chrome") >= 0, "the dialog names the row: " + dialog.message)
        check(JSON.stringify(dialog.borderSpec) === JSON.stringify(menu.borderSpec), "the dialog carries the menu theme border")
        var handled = dialog.handleKey({ key: Qt.Key_Return, text: "\r" })
        check(handled === true, "Return is handled by the dialog")
        check(!menu.deleteConfirmOpen && menu.removeTarget === null, "Enter on the preselected Cancel closes the dialog")
        delayNext(400)
      } else if (stage === 1) {
        pollFile(markerChrome, false, "Enter on Cancel runs nothing")
      } else if (stage === 2) {
        // Escape cancels and leaves the action unrun.
        menu.applySelected("remove.browser.chrome", "touch " + markerChrome)
        check(menu.deleteConfirmOpen && dialog.selectedIndex === 0, "a second Remove row asks again with Cancel")
        check(dialog.handleKey({ key: Qt.Key_Escape, text: "" }) === true, "Escape is handled by the dialog")
        check(!menu.deleteConfirmOpen && menu.removeTarget === null, "Escape closes the dialog and clears the target")
        delayNext(400)
      } else if (stage === 3) {
        pollFile(markerChrome, false, "Escape cancels without running the action")
      } else if (stage === 4) {
        // Confirming runs the action.
        menu.applySelected("remove.browser.chrome", "touch " + markerChrome)
        check(menu.deleteConfirmOpen, "a third Remove row asks again")
        dialog.selectedIndex = 1
        check(dialog.handleKey({ key: Qt.Key_Return, text: "\r" }) === true, "Return is handled by the dialog")
        check(!menu.deleteConfirmOpen, "confirming closes the dialog")
        pollFile(markerChrome, true, "confirming runs the Remove action")
      } else if (stage === 5) {
        // A row whose own picker confirms stays immediate.
        menu.applySelected("remove.webapp", "touch " + markerWebapp)
        check(!menu.deleteConfirmOpen, "an exempt picker row does not ask")
        pollFile(markerWebapp, true, "an exempt picker row runs at once")
      } else if (stage === 6) {
        // A row outside Remove is never intercepted.
        menu.applySelected("system", "touch " + markerSystem)
        check(!menu.deleteConfirmOpen, "a non-Remove row does not ask")
        pollFile(markerSystem, true, "a non-Remove row runs at once")
      } else {
        finish()
      }
    } catch (e) { fail("threw: " + e) }
  }

  TestCase { id: tc; name: "menu-remove-confirm"; when: false }
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }
  FileView { id: menuFile; path: root.menuPath; blockLoading: true }

  Component.onCompleted: {
    menuFile.setText(JSON.stringify({
      "remove": { "label": "Remove" },
      "remove.browser": { "label": "Browser" },
      "remove.browser.chrome": { "label": "Chrome", "action": "touch ignored" },
      "remove.webapp": { "label": "Web App", "action": "touch ignored" },
      "system": { "label": "System", "action": "touch ignored" }
    }))
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/menu/Menu.qml")
    if (comp.status !== Component.Ready) { fail("Menu.qml loads: " + comp.errorString()); return }
    menu = comp.createObject(root, { defaultMenuPath: menuPath })
    if (!menu) { fail("Menu.qml instantiates"); return }
    poll.start()
  }
}
