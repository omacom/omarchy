import QtQuick
import QtTest
import Quickshell
import Quickshell.Io

// Drives AppGrid with QtTest touch and mouse events to verify that vertical
// touch swipes scroll the grid without starting a dock drag, touch taps launch
// apps, touch press-and-hold arms a dock drag, and mouse drags still drag out
// to the dock immediately.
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
    readonly property var entries: {
      var list = []
      for (var i = 0; i < 60; i++) list.push({ id: "app-" + i, name: "App " + i, icon: "" })
      return list
    }
    function refreshIcons() {}
    function refreshVersions() {}
    function sortedEntries() { return entries.map(function(e) { return { entry: e } }) }
    function iconSource() { return "" }
    function entryName(e) { return e ? e.name : "" }
    function version() { return "" }
    function launch(id) { root.launched.push(String(id)) }
    function remove() {}
  }

  TestCase { id: tc; name: "dock-touch-scroll"; when: false }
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
      var cell0 = grid ? grid.itemAtIndex(0) : null
      if (!cell0 || grid.contentHeight <= grid.height) {
        if (++root.tries >= 30) { root.check(false, "scrollable AppGrid ready"); root.finish() }
        return
      }
      poll.stop()
      try {
        var cx = Math.round(grid.width / 2)
        var startY = Math.round(grid.height - 40)

        // 1. Vertical touch swipe over a cell scrolls the grid instead of starting a dock drag.
        var touch = tc.touchEvent(grid)
        touch.press(0, grid, cx, startY)
        touch.commit()
        for (var s = 1; s <= 10; s++) {
          tc.wait(10)
          touch.move(0, grid, cx, startY - s * 24)
          touch.commit()
        }
        root.check(!root.appGrid.dragging, "touch swipe did not start a dock drag")
        touch.release(0, grid, cx, startY - 240)
        touch.commit()
        root.check(grid.contentY > 0, "touch swipe scrolled the app grid (contentY=" + grid.contentY + ")")
        root.check(root.launched.length === 0, "touch swipe did not launch an app")

        grid.cancelFlick()
        grid.contentY = 0
        tc.wait(30)

        // 2. A sideways swipe stays in the grid, and a drifting tap still launches.
        var cell2 = grid.itemAtIndex(2)
        var tx = Math.round(cell2.width / 2)
        var ty = Math.round(cell2.height / 2)
        var swipe = tc.touchEvent(cell2)
        swipe.press(0, cell2, tx - 30, ty)
        swipe.commit()
        tc.wait(20)
        swipe.move(0, cell2, tx + 30, ty)
        swipe.commit()
        tc.wait(450)
        root.check(!root.appGrid.dragging, "a sideways swipe does not turn into a dock drag")
        swipe.release(0, cell2, tx + 30, ty)
        swipe.commit()
        root.check(root.appGrid.opened && root.launched.length === 0, "a sideways swipe does not launch or close the grid")

        var tap = tc.touchEvent(cell2)
        tap.press(0, cell2, tx, ty)
        tap.commit()
        tc.wait(20)
        tap.move(0, cell2, tx + 2, ty)
        tap.commit()
        tap.release(0, cell2, tx + 2, ty)
        tap.commit()
        root.check(JSON.stringify(root.launched) === '["app-2"]', "touch tap launches app-2: " + JSON.stringify(root.launched))

        // 3. Touch press-and-hold arms a dock drag.
        root.appGrid.open()
        tc.wait(50)
        var cell3 = grid.itemAtIndex(3)
        var hold = tc.touchEvent(cell3)
        hold.press(0, cell3, tx, ty)
        hold.commit()
        tc.tryVerify(function() { return root.appGrid.dragging }, 2000, "touch press-and-hold starts a dock drag")
        root.check(root.appGrid.dragEntry && root.appGrid.dragEntry.id === "app-3", "touch press-and-hold drags app-3")
        var dragStartY = root.appGrid.dragPoint.y
        hold.move(0, cell3, tx, ty + 75)
        hold.commit()
        root.check(root.appGrid.dragging && root.appGrid.dragPoint.y > dragStartY + 50, "movement after the hold keeps dragging toward the dock")
        hold.release(0, cell3, tx, ty + 75)
        hold.commit()
        root.check(!root.appGrid.dragging, "touch release ends the dock drag")

        // 4. Mouse drag still starts a dock drag immediately (desktop regression guard).
        root.appGrid.open()
        tc.wait(50)
        var cell1 = grid.itemAtIndex(1)
        var mx = Math.round(cell1.width / 2)
        var my = Math.round(cell1.height / 2)
        tc.mousePress(cell1, mx, my, Qt.LeftButton)
        tc.mouseMove(cell1, mx + 30, my + 30, 10, Qt.LeftButton)
        root.check(root.appGrid.dragging && root.appGrid.dragEntry && root.appGrid.dragEntry.id === "app-1", "mouse drag starts a dock drag immediately")
        tc.mouseRelease(cell1, mx + 30, my + 30, Qt.LeftButton)
        root.check(!root.appGrid.dragging, "mouse release ends the dock drag")

        // 5. Slow mouse click held past pressAndHoldInterval still launches the app.
        root.appGrid.open()
        tc.wait(50)
        var cell4 = grid.itemAtIndex(4)
        tc.mousePress(cell4, mx, my, Qt.LeftButton)
        tc.wait(400)
        tc.mouseRelease(cell4, mx, my, Qt.LeftButton)
        root.check(root.launched.indexOf("app-4") !== -1, "slow left mouse click launches app-4: " + JSON.stringify(root.launched))

        // 6. Slow right mouse click held past pressAndHoldInterval still opens the context menu.
        root.appGrid.open()
        tc.wait(50)
        var cell5 = grid.itemAtIndex(5)
        tc.mousePress(cell5, mx, my, Qt.RightButton)
        tc.wait(400)
        tc.mouseRelease(cell5, mx, my, Qt.RightButton)
        root.check(root.appGrid.menuEntry && root.appGrid.menuEntry.id === "app-5", "slow right mouse click opens menu for app-5")
      } catch (e) {
        root.check(false, "threw: " + e)
      }
      root.finish()
    }
  }
}
