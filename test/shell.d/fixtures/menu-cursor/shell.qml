import QtQuick
import Quickshell
import Quickshell.Io

// Opens the real menu on a submenu fed by the apps provider, moves the cursor,
// then changes the app list under it the way an install or an uninstall does.
ShellRoot {
  id: root

  property var failures: []
  property var menu: null
  property int tries: 0
  property int step: 0
  property string picked: ""

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

  function cursorId() {
    var row = menu.displayRows[menu.selectedIndex]
    return menu.cursorActive && row ? row.itemId : ""
  }

  function finish() {
    poll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  QtObject {
    id: fakeLibrary
    signal appsChanged()
    signal removalNeedsTerminal()
    property var ids: ["beta", "delta", "gamma"]
    function setApps(next) { ids = next; appsChanged() }
    function sortedEntries() { return ids.map(function(id) { return { entry: { id: id, name: id, icon: "" } } }) }
    function entryName(entry) { return entry.name }
    function entrySubtext() { return "" }
    function iconSource() { return "" }
    function refreshIcons() {}
    function launch() {}
    function remove() {}
  }

  QtObject {
    id: fakeShell
    property var appLibrary: fakeLibrary
    function summon() { return false }
  }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/menu/Menu.qml")
    if (comp.status !== Component.Ready) { check(false, "Menu.qml loads: " + comp.errorString()); finish(); return }
    menu = comp.createObject(root, {
      shell: fakeShell,
      defaultMenuPath: Quickshell.env("MENU_FIXTURE"),
      userMenuPath: Quickshell.env("MENU_FIXTURE") + ".missing"
    })
    poll.start()
  }

  // One step per tick: the menu merges an app list change a turn after it.
  Timer {
    id: poll
    interval: 100
    repeat: true
    onTriggered: {
      var menu = root.menu
      if (root.step === 0 && (!menu.rowsLoaded || !menu.item("apps"))) {
        if (++root.tries >= 30) { root.check(false, "menu loads its rows"); root.finish() }
        return
      }
      try {
        switch (root.step++) {
        case 0:
          menu.open(JSON.stringify({ menu: "apps" }))
          menu.select(1)
          root.check(root.cursorId() === "apps.delta", "cursor starts on delta: " + root.cursorId())
          fakeLibrary.setApps(["alpha", "beta", "delta", "gamma"])
          return
        case 1:
          root.check(root.cursorId() === "apps.delta", "an app installed above the cursor leaves it on delta: " + root.cursorId())
          fakeLibrary.setApps(["alpha", "beta", "gamma"])
          fakeLibrary.setApps(["alpha", "beta", "delta", "gamma"])
          return
        case 2:
          root.check(root.cursorId() === "apps.delta", "an app that blinks out and back in a rescan keeps the cursor: " + root.cursorId())
          for (var i = 0; i < 4 && root.cursorId() !== "apps.gamma"; i++) menu.select(1)
          fakeLibrary.setApps(["alpha", "beta", "delta"])
          return
        case 3:
          root.check(root.cursorId() === "apps.delta", "removing the last app moves the cursor to the row before it: " + root.cursorId())
          menu.setFilter("a")
          menu.select(1)
          root.picked = root.cursorId()
          menu.setFilter("a ")
          root.check(root.picked && root.cursorId() === root.picked, "a trailing space keeps the cursor on " + root.picked + ": " + root.cursorId())
          break
        }
      } catch (e) {
        root.check(false, "threw: " + e)
      }
      root.finish()
    }
  }
}
