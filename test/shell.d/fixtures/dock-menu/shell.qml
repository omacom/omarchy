import QtQuick
import QtTest
import Quickshell
import Quickshell.Io

// Exercises the app grid's context menu, dock dragging, and touch scrolling.
ShellRoot {
  id: root

  property var failures: []
  property var launched: []
  property var appGrid: null
  property int tries: 0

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
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  QtObject {
    id: fakeLibrary
    signal appsChanged()
    signal removalNeedsTerminal()
    readonly property var entries: ["alpha", "beta", "gamma", "delta"]
      .concat(Array.from({ length: 56 }, function(_, i) { return "app-" + i }))
      .map(function(id) { return { id: id, name: id, icon: "" } })
    function refreshIcons() {}
    function refreshVersions() {}
    function sortedEntries(query) {
      return entries.filter(function(e) { return e.id.includes(query) }).map(function(e) { return { entry: e } })
    }
    function iconSource() { return "" }
    function entryName(e) { return e ? e.name : "" }
    function version() { return "" }
    function launch(id) { root.launched.push(String(id)) }
    function remove() {}
  }

  QtObject {
    id: fakeDock
    property string droppedApp: ""
    function moveExternalDrag() {}
    function dropExternalDrag(screen, x, y, app) { droppedApp = app }
    function endExternalDrag() {}
  }

  TestCase { id: tc; name: "dock-menu"; when: false }
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/dock/AppGrid.qml")
    if (comp.status !== Component.Ready) { check(false, "AppGrid.qml loads: " + comp.errorString()); finish(); return }
    appGrid = comp.createObject(root, { appLibrary: fakeLibrary })
    appGrid.open()
    poll.start()
  }

  Timer {
    id: poll
    interval: 100
    repeat: true
    onTriggered: {
      var grid = root.findItem(root.appGrid, "appGrid")
      var menu = root.findItem(root.appGrid, "appGridMenu")
      var cell0 = grid ? grid.itemAtIndex(0) : null
      var cell3 = grid ? grid.itemAtIndex(3) : null
      if (!cell0 || !cell3 || !menu) {
        if (++root.tries >= 30) { root.check(false, "AppGrid cells and menu ready"); root.finish() }
        return
      }
      poll.stop()
      try {
        tc.mouseClick(cell0, 10, 10, Qt.RightButton)
        root.check(root.appGrid.menuEntry && root.appGrid.menuEntry.id === "alpha" && root.appGrid.selectedIndex === 0 && menu.visible, "right-click opens alpha menu")
        tc.mouseMove(cell3, cell3.width / 2, cell3.height / 2)
        root.check(root.appGrid.selectedIndex === 0, "hover while menu open keeps alpha selected")

        tc.mouseClick(cell3, cell3.width / 2, cell3.height / 2, Qt.LeftButton)
        root.check(root.appGrid.menuEntry === null && root.launched.length === 0 && root.appGrid.selectedIndex === 3, "left-click dismisses without launching and selects delta")

        tc.mouseClick(cell0, 10, 10, Qt.RightButton)
        tc.mouseClick(cell3, cell3.width / 2, cell3.height / 2, Qt.RightButton)
        root.check(root.appGrid.menuEntry && root.appGrid.menuEntry.id === "delta" && root.appGrid.selectedIndex === 3, "right-click switches menu and selection to delta")

        tc.mouseClick(menu, 2, 2, Qt.LeftButton)
        root.check(root.appGrid.menuEntry && root.appGrid.menuEntry.id === "delta" && root.launched.length === 0, "menu padding click is swallowed")

        root.appGrid.select(-1)
        root.check(!menu.visible && root.appGrid.selectedIndex === 2, "moving the selection dismisses the menu")
        tc.mouseClick(cell3, 10, 10, Qt.RightButton)
        tc.mouseClick(cell0, 10, 10, Qt.LeftButton)
        tc.mouseClick(cell3, cell3.width / 2, cell3.height / 2, Qt.LeftButton)
        root.check(JSON.stringify(root.launched) === '["delta"]', "normal click after dismiss launches delta: " + JSON.stringify(root.launched))

        root.appGrid.dock = fakeDock
        root.appGrid.open()
        tc.wait(300)
        tc.mousePress(grid, 30, 30)
        tc.mouseMove(grid, 30, 70, -1, Qt.LeftButton)
        tc.mouseMove(grid, 30, 120, -1, Qt.LeftButton)
        root.check(root.appGrid.dragging && root.appGrid.dragEntry.id === "alpha", "mouse drag picks up the app")
        tc.mouseRelease(grid, 30, 120)
        root.check(!root.appGrid.opened && fakeDock.droppedApp === "alpha", "mouse release drops the app to the dock")
        root.appGrid.dock = null

        root.appGrid.open()
        tc.wait(300)
        tc.mouseClick(grid.itemAtIndex(0), 10, 10, Qt.RightButton)
        root.check(menu.visible, "app menu is open before scrolling")
        var start = grid.contentY
        var swipe = tc.touchEvent(grid)
        swipe.press(0, grid, 30, 280).commit()
        for (var y = 260; y >= 80; y -= 20) {
          tc.wait(20)
          swipe.move(0, grid, 30, y).commit()
        }
        root.check(!root.appGrid.dragging && grid.contentY > start, "touch swipe over an app scrolls the grid without picking up an icon")
        root.check(!menu.visible, "scrolling the grid dismisses the app menu")
        swipe.release(0, grid, 30, 80).commit()
        root.check(root.appGrid.opened && root.launched.length === 1, "touch swipe leaves the launcher open without launching an app")

        grid.cancelFlick()
        grid.positionViewAtBeginning()
        grid.forceLayout()
        tc.mouseClick(grid.itemAtIndex(0), 10, 10, Qt.RightButton)
        root.check(menu.visible && menu.entry.id === "alpha", "reopened alpha menu")
        root.appGrid.setFilter("b")
        root.check(!menu.visible && grid.count === 1 && root.appGrid.apps[0].id === "beta", "search dismisses the old app's menu")
      } catch (e) {
        root.check(false, "threw: " + e)
      }
      root.finish()
    }
  }
}
