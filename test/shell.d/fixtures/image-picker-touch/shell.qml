import QtQuick
import QtTest
import Quickshell
import Quickshell.Io
import qs.Commons

// Drives the image picker's carousel with touch events.
ShellRoot {
  id: root

  property var failures: []
  property var picker: null
  property int tries: 0
  property int beforeLift: -1

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

  function finish() {
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  // Drags a finger sideways from the middle of the front card, then lifts it
  // after `hold` ms. Returns the image selected as it lifts, not before: the
  // lift can deliver the last of the movement. `beforeLift` keeps the one from
  // just before, which a hold gives time to catch up.
  function swipe(surface, distance, hold) {
    var x = surface.width / 2, y = surface.height / 2
    var touch = tc.touchEvent(surface)
    touch.press(0, surface, x, y).commit()
    for (var i = 1; i <= 10; i++) {
      tc.wait(16)
      touch.move(0, surface, x + distance * i / 10, y).commit()
    }
    tc.wait(hold)
    beforeLift = picker.selectedIndex
    touch.release(0, surface, x + distance, y).commit()
    return picker.selectedIndex
  }

  TestCase { id: tc; name: "image-picker-touch"; when: false }
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/image-picker/ImagePicker.qml")
    if (comp.status !== Component.Ready) { check(false, "ImagePicker.qml loads: " + comp.errorString()); finish(); return }
    picker = comp.createObject(root, { omarchyPath: Quickshell.env("OMARCHY_PATH") })
    var rows = Array.from({ length: 20 }, function(_, i) { return "/missing/image-" + i + ".png" })
    // The nested compositor runs without animations; the settle needs them.
    Style.reduceMotionOverride = false
    picker.open(JSON.stringify({ imageRows: rows.join("\n"), selectedImage: rows[10] }))
    poll.start()
  }

  Timer {
    id: poll
    interval: 100
    repeat: true
    onTriggered: {
      if (!root.picker.layoutSettled) {
        if (++root.tries >= 30) { stop(); root.check(false, "picker reveals"); root.finish() }
        return
      }
      stop()
      try {
        var picker = root.picker
        var surface = Array.from(picker.data).find(function(item) { return item.shown === true }).contentItem

        var held = root.swipe(surface, -400, 200)
        root.check(root.beforeLift > 10, "a drag selects images as it passes them: " + root.beforeLift)
        root.check(held === root.beforeLift, "lifting a finger that stopped doesn't change the image: " + root.beforeLift + " -> " + held)
        root.check(picker.dragging, "letting go settles the carousel")
        tc.tryCompare(picker, "dragging", false, 2000)
        root.check(picker.selectedIndex === held, "a finger that stopped before lifting stays on its image: " + held + " -> " + picker.selectedIndex)

        // A stall on a busy host can turn a flick into a hold, so it gets a few
        // tries from the same image.
        var flicked
        for (var attempt = 0; attempt < 5; attempt++) {
          picker.select(10)
          flicked = root.swipe(surface, 400, 0)
          tc.tryCompare(picker, "dragging", false, 2000)
          if (picker.selectedIndex < flicked) break
        }
        root.check(picker.selectedIndex < flicked, "a flick carries on past the finger: " + flicked + " -> " + picker.selectedIndex)

        var before = picker.selectedIndex
        var nextSliceX = surface.width / 2 + picker.expandedWidth / 2 + picker.sliceWidth / 2
        tc.touchEvent(surface).press(0, surface, nextSliceX, surface.height / 2).commit().release(0, surface, nextSliceX, surface.height / 2).commit()
        root.check(picker.opened && picker.selectedIndex === before + 1, "a tap selects the slice under it: " + before + " -> " + picker.selectedIndex)
      } catch (e) {
        root.check(false, "threw: " + e)
      }
      root.finish()
    }
  }
}
