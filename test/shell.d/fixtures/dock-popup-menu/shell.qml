import QtQuick
import QtTest
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons as Commons

// Exercises the real DockMenu PopupWindow on a live layer surface: centered
// anchoring on settings and app slots, submenu open and click action, direct
// app <-> settings menu switching, close-time anchor latching, and dismissal.
ShellRoot {
  id: root

  property var failures: []
  property var movedTo: []
  property var pinnedCalls: []
  property var launched: []
  property var quitCalls: []
  property int closedCount: 0
  property var dockMenu: null
  property int step: 0
  property int tries: 0

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

  function findRowByText(item, label) {
    if (!item) return null
    if (item.visible && typeof item.text === "string" && item.text === label && typeof item.triggered === "function") return item
    if (item.contentItem) {
      var hit = findRowByText(item.contentItem, label)
      if (hit) return hit
    }
    var list = item.data || item.children || []
    for (var i = 0; i < list.length; i++) {
      if (list[i] === item || list[i] === item.contentItem) continue
      var found = findRowByText(list[i], label)
      if (found) return found
    }
    return null
  }

  function finish() {
    poll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  QtObject {
    id: fakeDock
    readonly property string visibility: "always"
    readonly property string background: "auto"
    readonly property var modes: ({ 1: "dwindle" })
    function entryFor(item) { return item ? { id: item.key } : null }
    function launch(item) { root.launched.push(item ? item.key : "") }
    function setPinned(key, pinned) { root.pinnedCalls.push([key, pinned]) }
    function quit(item) { root.quitCalls.push(item ? item.key : "") }
  }

  PanelWindow {
    id: fakeDockWindow

    property var dock: fakeDock
    property string position: "bottom"
    property bool vertical: false
    property bool contentShown: true
    property int gap: 4
    property int workspaceId: 1
    property string barEdge: "top"
    property real bodyX: 40
    property real bodyY: 20
    property real bodyWidth: 320
    property real bodyHeight: 52
    property var menuItem: null
    property Item menuSlot: null
    property bool settingsMenu: false

    function origin() { return Qt.point(600, 1040) }
    function openMenu(item, slot) {
      settingsMenu = false
      menuItem = item
      menuSlot = slot
    }
    function openSettingsMenu(slot) {
      menuItem = null
      settingsMenu = true
      menuSlot = slot
    }
    function closeMenu() {
      menuItem = null
      settingsMenu = false
      menuSlot = null
      root.closedCount++
    }
    function moveTo(edge) { root.movedTo.push(String(edge)) }
    function setLayout(mode) { root.movedTo.push("layout:" + String(mode)) }

    visible: true
    color: "transparent"
    WlrLayershell.namespace: "omarchy-dock-test"
    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors.bottom: true
    implicitWidth: 400
    implicitHeight: 77

    Item {
      id: appsSlot
      x: 40
      y: 20
      width: 52
      height: 52
    }

    Item {
      id: appSlot
      x: 248
      y: 20
      width: 52
      height: 52
    }
  }

  TestCase { id: tc; name: "dock-popup-menu"; when: false }
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/dock/DockMenu.qml")
    if (comp.status !== Component.Ready) {
      check(false, "DockMenu.qml loads: " + comp.errorString())
      finish()
      return
    }
    dockMenu = comp.createObject(root, { dockWindow: fakeDockWindow })
  }

  Timer {
    id: poll
    interval: 60
    repeat: true
    running: true
    onTriggered: {
      if (!root.dockMenu) return
      try {
        if (root.step === 0) {
          if (root.tries === 0) fakeDockWindow.openSettingsMenu(appsSlot)
          if (!root.dockMenu.visible || !root.dockMenu.revealed) {
            if (++root.tries >= 40) { root.check(false, "settings menu revealed"); root.finish() }
            return
          }
          var expectedSettingsX = Math.round(66 - root.dockMenu.menuWidth / 2)
          root.check(root.dockMenu.latchedSettings === true, "settings menu latches settings mode")
          root.check(root.dockMenu.anchor.rect.x === expectedSettingsX, "settings menu centers over apps slot: got " + root.dockMenu.anchor.rect.x + ", expected " + expectedSettingsX)
          root.check(root.dockMenu.implicitWidth > root.dockMenu.menuWidth, "settings menu reserves submenu width")

          var posRow = root.findRowByText(root.dockMenu, Commons.I18n.t("dock.position"))
          root.check(!!posRow, "position row is visible in settings menu")
          if (!posRow) { root.finish(); return }
          tc.mouseClick(posRow, posRow.width / 2, posRow.height / 2, Qt.LeftButton)
          root.check(root.dockMenu.openSubmenu === "position" && root.dockMenu.submenuVisible, "clicking position row opens position submenu")
          root.step = 1
          return
        }

        if (root.step === 1) {
          var leftRow = root.findRowByText(root.dockMenu, Commons.I18n.t("dock.positionLeft"))
          root.check(!!leftRow && leftRow.width > 0 && leftRow.height > 0, "left choice is laid out in position submenu")
          if (!leftRow) { root.finish(); return }

          var anchorXBeforeClose = root.dockMenu.anchor.rect.x
          var widthBeforeClose = root.dockMenu.implicitWidth
          tc.mouseClick(leftRow, leftRow.width / 2, leftRow.height / 2, Qt.LeftButton)
          root.check(JSON.stringify(root.movedTo) === '["left"]', "clicking submenu choice triggers moveTo: " + JSON.stringify(root.movedTo))
          root.check(!root.dockMenu.visible && root.closedCount === 1, "submenu choice closes the menu")
          root.check(root.dockMenu.latchedSettings === true && root.dockMenu.anchor.rect.x === anchorXBeforeClose && root.dockMenu.implicitWidth === widthBeforeClose,
            "closing menu keeps anchor and width latched (x=" + root.dockMenu.anchor.rect.x + " vs " + anchorXBeforeClose + ")")

          fakeDockWindow.openMenu({ key: "app-a", pinned: true, windows: [{}] }, appSlot)
          root.tries = 0
          root.step = 2
          return
        }

        if (root.step === 2) {
          if (!root.dockMenu.visible || !root.dockMenu.revealed) {
            if (++root.tries >= 40) { root.check(false, "app context menu revealed"); root.finish() }
            return
          }
          root.check(root.dockMenu.latchedSettings === false, "app menu clears settings latch")
          root.check(root.dockMenu.anchor.rect.x === 274, "app menu centers over app slot: got " + root.dockMenu.anchor.rect.x)
          root.check(root.dockMenu.implicitWidth === root.dockMenu.menuWidth, "app menu reserves no submenu width")

          // Switch directly from app menu to settings menu while open, then back.
          fakeDockWindow.openSettingsMenu(appsSlot)
          var switchedX = Math.round(66 - root.dockMenu.menuWidth / 2)
          root.check(root.dockMenu.latchedSettings === true && root.dockMenu.anchor.rect.x === switchedX,
            "switching app -> settings updates latch and anchor: got " + root.dockMenu.anchor.rect.x)

          fakeDockWindow.openMenu({ key: "app-a", pinned: true, windows: [{}] }, appSlot)
          root.check(root.dockMenu.latchedSettings === false && root.dockMenu.anchor.rect.x === 274,
            "switching settings -> app restores app anchor: got " + root.dockMenu.anchor.rect.x)
          root.step = 3
          return
        }

        if (root.step === 3) {
          var unpinRow = root.findRowByText(root.dockMenu, Commons.I18n.t("dock.removeFromDock"))
          root.check(!!unpinRow && unpinRow.width > 0 && unpinRow.height > 0, "removeFromDock row is laid out in app menu")
          if (!unpinRow) { root.finish(); return }
          tc.mouseClick(unpinRow, unpinRow.width / 2, unpinRow.height / 2, Qt.LeftButton)
          root.check(JSON.stringify(root.pinnedCalls) === '[["app-a",false]]', "clicking removeFromDock unpins app: " + JSON.stringify(root.pinnedCalls))
          root.check(!root.dockMenu.visible, "app menu action closes the menu")

          // Outside dismissal closes without running any action.
          fakeDockWindow.openMenu({ key: "app-b", pinned: false, windows: [] }, appSlot)
          fakeDockWindow.closeMenu()
          root.check(!root.dockMenu.visible && root.launched.length === 0 && root.quitCalls.length === 0 && root.pinnedCalls.length === 1,
            "outside dismissal closes menu without invoking actions")
          root.finish()
        }
      } catch (e) {
        root.check(false, "threw: " + e)
        root.finish()
      }
    }
  }
}
