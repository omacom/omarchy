import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Mounts the real DockWindow and toggles activated on real child and grandchild
// modal dialog QtObjects while the parent toplevel remains inactive, verifying
// that the parent app slot's live indicator binding stays in the focused state.
ShellRoot {
  id: root

  property var failures: []
  property var dockWindow: null
  property int tries: 0

  function check(cond, msg) { if (!cond) failures = failures.concat([String(msg)]) }

  function findSlot(item, targetKey) {
    if (!item) return null
    if (item.key === targetKey && item.indicator !== undefined) return item
    if (item.contentItem) {
      var hit = findSlot(item.contentItem, targetKey)
      if (hit) return hit
    }
    var list = item.data || item.children || []
    for (var i = 0; i < list.length; i++) {
      if (list[i] === item || list[i] === item.contentItem) continue
      var found = findSlot(list[i], targetKey)
      if (found) return found
    }
    return null
  }

  function finish() {
    poll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
    quitter.start()
  }

  QtObject {
    id: fakeParent
    property string appId: "app.test"
    property bool activated: false
    property var parent: null
  }

  QtObject {
    id: fakeChild
    property string appId: "app.test"
    property bool activated: false
    property var parent: fakeParent
  }

  QtObject {
    id: fakeGrandchild
    property string appId: "app.test"
    property bool activated: false
    property var parent: fakeChild
  }

  QtObject {
    id: fakeBar
    property var activePopout: null
    property string position: "top"
    property bool barHidden: false
    function barSizeFor() { return 36 }
  }

  QtObject {
    id: fakeShell
    property var bar: fakeBar
    property var appLibrary: null
    property var shellConfig: ({ dock: { position: "bottom", visibility: "always", background: "glassy" } })
    property var defaultsConfig: ({ dock: { pinned: [] } })
    function summon() { return true }
    function hide() { return true }
  }

  ListModel {
    id: fakeItemModel
    ListElement { key: "app.test" }
  }

  QtObject {
    id: fakeDock
    property var shell: fakeShell
    property var appLibrary: null
    property string position: "bottom"
    property bool vertical: false
    property string visibility: "always"
    property string background: "glassy"
    property bool inBar: false
    property bool externalDragging: false
    property bool appGridOpen: false
    property var modes: ({})
    property string moveEdge: ""
    property var moveScreen: null
    property int moveSlotSize: 0
    property var itemModel: fakeItemModel
    property var mockItem: ({
      key: "app.test",
      pinned: true,
      windows: [{
        workspaceId: dockWindow ? dockWindow.workspaceId : -1,
        minimized: false,
        toplevel: fakeParent,
        dialogs: [fakeChild, fakeGrandchild]
      }]
    })
    function isFloating() { return true }
    function isLaunching() { return false }
    function readMode() {}
    function itemFor(k) { return k === "app.test" ? mockItem : null }
    function iconFor() { return "" }
    function nameFor() { return "Test App" }
    function entryFor() { return null }
    function launch() {}
    function activate() {}
    function openApps() {}
    function closeApps() {}
    function moveOrder() {}
    function moveItem() {}
    function pin() {}
    function pinAt() {}
    function setPinned() {}
    function unpin() {}
    function quit() {}
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/dock/DockWindow.qml")
    if (comp.status !== Component.Ready) {
      check(false, "DockWindow.qml loads: " + comp.errorString())
      finish()
      return
    }
    var props = { dock: fakeDock }
    if (Quickshell.screens.length > 0) props.screen = Quickshell.screens[0]
    dockWindow = comp.createObject(root, props)
    if (!dockWindow) {
      check(false, "DockWindow instance creates")
      finish()
      return
    }
    poll.start()
  }

  Timer {
    id: poll
    interval: 50
    repeat: true
    onTriggered: {
      root.tries++
      var slot = root.findSlot(root.dockWindow, "app.test")
      if (!slot) {
        if (root.tries >= 40) {
          root.check(false, "DockWindow renders appSlot for app.test")
          root.finish()
        }
        return
      }

      root.check(slot.indicator.state === "here", "inactive parent and dialogs start in 'here' state, got: " + slot.indicator.state)

      fakeChild.activated = true
      root.check(slot.indicator.state === "focused", "active modal child dialog moves real DockWindow indicator to 'focused', got: " + slot.indicator.state)

      fakeChild.activated = false
      root.check(slot.indicator.state === "here", "deactivating child dialog returns indicator to 'here', got: " + slot.indicator.state)

      fakeGrandchild.activated = true
      root.check(slot.indicator.state === "focused", "active modal grandchild dialog keeps indicator in 'focused', got: " + slot.indicator.state)

      fakeGrandchild.activated = false
      fakeParent.activated = true
      root.check(slot.indicator.state === "focused", "active parent window keeps indicator in 'focused', got: " + slot.indicator.state)

      root.finish()
    }
  }

  Timer {
    id: quitter
    interval: 50
    onTriggered: Qt.quit()
  }
}
