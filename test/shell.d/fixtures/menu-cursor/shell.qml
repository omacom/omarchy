import QtQuick
import Quickshell
import Quickshell.Io

// Drive the real menu through app updates and a menu file reload.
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
  FileView { id: source; path: Quickshell.env("MENU_FIXTURE"); atomicWrites: true }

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
          menu.open(JSON.stringify({ menu: "root" }))
          menu.setFilter("delta")
          root.tries = 0
          return
        case 4:
          if (!menu.item("fonts.delta") || !menu.item("other.delta")) {
            if (++root.tries < 50) { root.step--; return }
            root.check(false, "both providers load for the search")
            break
          }
          menu.open(JSON.stringify({ menu: "fonts" }))
          menu.select(1)
          root.check(root.cursorId() === "fonts.delta", "cursor starts on Delta: " + root.cursorId())
          source.setText('{ "fonts": { "label": "Updated Fonts", "provider": "fonts" }, "other": { "label": "Other Fonts", "provider": "fonts", "when": "false" } }\n')
          root.tries = 0
          return
        case 5:
          if (!menu.item("fonts.alpha")) {
            if (++root.tries < 50) { root.step--; return }
            root.check(false, "the fonts provider refreshes after the menu file save")
            break
          }
          root.check(root.cursorId() === "fonts.delta", "a menu file save keeps the cursor on Delta: " + root.cursorId())
          root.check(!menu.item("other.delta"), "a menu file save drops cached rows from the other provider")
          break
        }
      } catch (e) {
        root.check(false, "threw: " + e)
      }
      root.finish()
    }
  }
}
