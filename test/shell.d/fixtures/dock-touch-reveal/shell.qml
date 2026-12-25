import QtQuick
import QtTest
import Quickshell
import Quickshell.Io

// Exercises DockWindow's touch tap reveal, second-tap dismiss, touch auto-hide
// timeout, and pointer hover immunity without breaking pointer hover.
ShellRoot {
  id: root

  property var failures: []
  property var dockWindow: null
  property var edgeTrigger: null
  property var edgeHover: null
  property var bodyHover: null
  property var touchHideTimer: null
  property var appsSlot: null
  property int tries: 0

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

  function findByPredicate(item, predicate) {
    if (!item) return null
    if (predicate(item)) return item
    if (item.contentItem) {
      var hit = findByPredicate(item.contentItem, predicate)
      if (hit) return hit
    }
    var list = item.data || item.children || item.resources || []
    for (var i = 0; i < list.length; i++) {
      if (list[i] === item || list[i] === item.contentItem) continue
      var found = findByPredicate(list[i], predicate)
      if (found) return found
    }
    return null
  }

  function finish() {
    waitReady.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  function tap(item, x, y) {
    var seq = tc.touchEvent(item)
    seq.press(0, item, x, y)
    seq.commit()
    seq.release(0, item, x, y)
    seq.commit()
  }

  function tapEdge() {
    var content = dockWindow.contentItem
    tap(content, Math.round(content.width / 2), content.height - 2)
  }

  function waitUntil(predicate, maxMs) {
    var deadline = Date.now() + maxMs
    while (!predicate() && Date.now() < deadline) tc.wait(30)
    return predicate()
  }

  function slotClearOfEdge() {
    if (!dockWindow || !appsSlot || !dockWindow.contentItem) return false
    var pt = appsSlot.mapToItem(dockWindow.contentItem, Math.round(appsSlot.width / 2), Math.round(appsSlot.height / 2))
    return pt.x >= 0 && pt.x < dockWindow.width && pt.y >= 0 && pt.y < dockWindow.height - dockWindow.edgeDepth
  }

  ListModel { id: fakeItems }

  QtObject {
    id: fakeDock
    readonly property string position: "bottom"
    readonly property bool vertical: false
    readonly property string visibility: "hidden"
    readonly property string background: "none"
    readonly property var itemModel: fakeItems
    readonly property var modes: ({})
    readonly property var shell: null
    property string moveEdge: ""
    property var moveScreen: null
    property real moveLength: 0
    property real moveThickness: 0
    function isFloating() { return true }
    function readMode() {}
    function itemFor() { return null }
    function iconFor() { return "" }
    function isLaunching() { return false }
    function entryFor() { return null }
    property int openedApps: 0
    function openApps() { openedApps++ }
  }

  TestCase { id: tc; name: "dock-touch-reveal"; when: false }
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/dock/DockWindow.qml")
    if (comp.status !== Component.Ready) { check(false, "DockWindow.qml loads: " + comp.errorString()); finish(); return }
    dockWindow = comp.createObject(root, { dock: fakeDock, screen: Quickshell.screens[0] })
    if (!dockWindow) { check(false, "DockWindow instantiates"); finish(); return }
    waitReady.start()
  }

  Timer {
    id: waitReady
    interval: 50
    repeat: true
    onTriggered: {
      if (!root.dockWindow || root.dockWindow.width <= 0 || root.dockWindow.height <= 0) {
        if (++root.tries >= 40) { root.check(false, "DockWindow sized"); root.finish() }
        return
      }
      var trigger = root.findByPredicate(root.dockWindow, function(o) {
        return o.hasOwnProperty("margin") && o.hasOwnProperty("depth") && o.hasOwnProperty("length")
      })
      if (!trigger) {
        if (++root.tries >= 40) { root.check(false, "edgeTrigger found"); root.finish() }
        return
      }
      var hover = null
      var res = trigger.resources || trigger.data || []
      for (var i = 0; i < res.length; i++) {
        if (res[i].hasOwnProperty("hovered")) hover = res[i]
      }
      var timers = []
      var winData = root.dockWindow.data || []
      for (var j = 0; j < winData.length; j++) {
        if (winData[j].hasOwnProperty("interval") && winData[j].hasOwnProperty("repeat") && winData[j].interval === 3000) {
          timers.push(winData[j])
        }
      }
      root.edgeTrigger = trigger
      root.edgeHover = hover
      root.bodyHover = root.findByPredicate(root.dockWindow, function(o) {
        return o.hasOwnProperty("hovered") && o.hasOwnProperty("acceptedDevices") && o !== hover
      })
      root.appsSlot = root.findByPredicate(root.dockWindow, function(o) {
        return o.hasOwnProperty("pressed") && o.hasOwnProperty("dragged") && o.hasOwnProperty("displayedShift")
      })
      root.touchHideTimer = timers.length > 0 ? timers[0] : null
      waitReady.stop()
      runTest()
    }
  }

  function runTest() {
    try {
      tc.wait(50)
      check(dockWindow.autohide && dockWindow.tucked && !dockWindow.revealed, "autohide dock starts tucked")
      check(edgeHover !== null && bodyHover !== null && appsSlot !== null, "handlers and appsSlot found")
      check(touchHideTimer !== null, "touchHideTimer exists so touch reveal does not stay stuck open")
      if (touchHideTimer) touchHideTimer.interval = 1000

      tapEdge()
      check(dockWindow.revealed && !dockWindow.tucked, "first touch tap reveals the autohide dock")
      check(!edgeHover.hovered && !bodyHover.hovered, "touch tap does not leave spurious hover active")

      check(waitUntil(slotClearOfEdge, 700), "dock slides the slot into view before the second tap")
      tapEdge()
      check(!dockWindow.revealed && dockWindow.tucked && fakeDock.openedApps === 0,
        "tapping the same screen-edge point dismisses the revealed dock without opening apps")

      touchHideTimer.interval = 120
      tapEdge()
      check(dockWindow.revealed, "touch tap reveals dock again before auto-hide check")

      autoHideWait.start()
    } catch (e) {
      check(false, "threw: " + e)
      finish()
    }
  }

  Timer {
    id: autoHideWait
    interval: 250
    onTriggered: {
      try {
        root.check(!root.dockWindow.revealed && root.dockWindow.tucked, "touch-revealed dock auto-hides after timeout without hover leave")

        // Held touch on a slot keeps the dock open past the timeout, then restarts on release.
        root.touchHideTimer.interval = 2000
        root.tapEdge()
        root.check(root.waitUntil(function() { return root.dockWindow.revealed && root.slotClearOfEdge() }, 1500), "revealed dock slides slot into view")
        root.touchHideTimer.interval = 150
        var slotX = Math.round(root.appsSlot.width / 2)
        var hold = tc.touchEvent(root.appsSlot)
        hold.press(0, root.appsSlot, slotX, 4)
        hold.commit()
        root.check(root.appsSlot.pressed && root.dockWindow.revealed && root.touchHideTimer.running, "held touch presses the revealed slot before timeout")
        root.check(root.waitUntil(function() { return !root.touchHideTimer.running }, 1000), "touch timeout expires while the slot is held")
        root.check(root.appsSlot.pressed && root.dockWindow.revealed && !root.dockWindow.tucked, "dock stays revealed while touch is held past timeout")
        var openedBeforeRelease = fakeDock.openedApps
        var leave = tc.touchEvent(root.appsSlot)
        leave.move(0, root.appsSlot, slotX, -1)
        leave.commit()
        var rel = tc.touchEvent(root.appsSlot)
        rel.release(0, root.appsSlot, slotX, -1)
        rel.commit()
        root.check(root.touchHideTimer.running && fakeDock.openedApps === openedBeforeRelease, "releasing outside the slot restarts the touch timeout without opening apps")
        root.check(root.waitUntil(function() { return !root.dockWindow.revealed && root.dockWindow.tucked }, 1500), "dock auto-hides after held touch is released without clicking")

        // Tapping an app slot via touch must also auto-hide cleanly (must not stick bodyHover).
        root.touchHideTimer.interval = 2000
        root.tapEdge()
        root.check(root.waitUntil(function() { return root.dockWindow.revealed && root.slotClearOfEdge() }, 1500), "dock slides slot into view before tap")
        root.tap(root.appsSlot, Math.round(root.appsSlot.width / 2), Math.round(root.appsSlot.height / 2))
        root.check(root.waitUntil(function() { return !root.dockWindow.revealed && root.dockWindow.tucked }, 1500), "dock auto-hides after tapping appsSlot (bodyHover=" + root.bodyHover.hovered + ")")

        // Pointer hover path: hover reveals, and clicking inside edgeTrigger while hovered must not toggle off.
        tc.mouseMove(root.edgeTrigger, Math.round(root.edgeTrigger.width / 2), Math.round(root.edgeTrigger.height / 2))
        root.check(root.waitUntil(function() { return root.edgeHover.hovered && root.dockWindow.revealed }, 500), "pointer hover reveals the dock (edgeHover=" + root.edgeHover.hovered + " rev=" + root.dockWindow.revealed + ")")
        var content = root.dockWindow.contentItem
        tc.mouseClick(content, Math.round(content.width / 2), content.height - 2, Qt.LeftButton)
        tc.mouseClick(content, Math.round(content.width / 2), content.height - 2, Qt.LeftButton)
        root.check(root.dockWindow.revealed, "two mouse clicks while hovered do not toggle the dock off")
      } catch (e) {
        root.check(false, "threw in autoHideWait: " + e)
      }
      root.finish()
    }
  }
}
