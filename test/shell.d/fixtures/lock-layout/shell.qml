import QtQuick
import Quickshell
import qs.Commons

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property var positions: ["top-left", "top", "top-right", "left", "center", "right", "bottom-left", "bottom", "bottom-right"]
  property var failures: []

  function check(condition, message) {
    if (!condition && failures.length < 20) failures.push(message)
  }

  function find(item, name) {
    if (item.objectName === name) return item
    for (var i = 0; i < item.children.length; i++) {
      var found = find(item.children[i], name)
      if (found) return found
    }
    return null
  }

  function box(view, name) {
    var item = find(view, name)
    if (!item || !item.visible) return null
    return item.mapToItem(view, 0, 0, item.width, item.height)
  }

  // A column places its items on the next frame, which this doesn't wait for.
  function settle(item) {
    for (var i = 0; i < item.children.length; i++) settle(item.children[i])
    if (item.forceLayout) item.forceLayout()
  }

  function inside(view, rect) {
    return rect.x >= -1 && rect.y >= -1 && rect.x + rect.width <= view.width + 1 && rect.y + rect.height <= view.height + 1
  }

  function overlap(a, b) {
    return a.x < b.x + b.width - 1 && b.x < a.x + a.width - 1 && a.y < b.y + b.height - 1 && b.y < a.y + a.height - 1
  }

  function run() {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/lock/LockView.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) return check(false, component.errorString())

    var sizes = [[1920, 1080], [1366, 768], [1280, 800], [1280, 720], [1080, 1920], [1350, 2400], [3440, 1440], [800, 600], [640, 400]]
    for (var s = 0; s < sizes.length; s++) {
      var view = component.createObject(host, { width: sizes[s][0], height: sizes[s][1], shellValues: ({}) })
      var where = sizes[s].join("x")

      // With nothing set the lock screen is the one it has always been.
      var field = box(view, "lockField")
      check(Math.abs(field.x + field.width / 2 - view.width / 2) <= 1 && Math.abs(field.y + field.height / 2 - view.height / 2) <= 1, where + ": the field is centered by default")
      check(!find(view, "lockDecorations").active, where + ": nothing is built around the field by default")

      for (var f = 0; f < positions.length; f++) {
        for (var p = 0; p < positions.length; p++) {
          var others = { "lock-screen.field": positions[f], "lock-screen.clock-size": "large", "lock-screen.image-size": "1", "lock-screen.clock-format": "12h" }
          others["lock-screen.clock"] = positions[p]
          others["lock-screen.date"] = positions[p]
          others["lock-screen.image"] = positions[(p + 4) % 9]
          view.shellValues = others
          settle(view)

          var context = where + " field " + positions[f] + ", clock " + positions[p] + ": "
          field = box(view, "lockField")
          check(inside(view, field), context + "the field is on screen")
          check(field.width === view.fieldWidth && field.height === view.fieldHeight, context + "the field keeps its size")
          var names = ["lockClock", "lockDate", "lockImage"]
          for (var n = 0; n < names.length; n++) {
            // The clock and the image are in different cells, each with its own copy of every item.
            var rects = visibleBoxes(view, view, names[n])
            check(rects.length === 1, context + names[n] + " shows once, not " + rects.length)
            for (var r = 0; r < rects.length; r++) {
              check(inside(view, rects[r]), context + names[n] + " is on screen, not at " + rects[r])
              check(rects[r].height > (names[n] === "lockImage" ? 0 : 8), context + names[n] + " is big enough to see")
              check(!overlap(field, rects[r]), context + names[n] + " leaves the field clear")
            }
          }
        }
      }

      view.shellValues = { "lock-screen.field": "bottom-right" }
      view.fingerprintConfigured = true
      view.fingerprintUnavailable = true
      var notice = box(view, "fingerprintUnavailableNotice")
      check(notice && inside(view, notice) && !overlap(notice, box(view, "lockField")), where + ": the fingerprint notice is on screen, clear of the field")

      if (view.width >= 1280 && view.width > view.height) {
        view.shellValues = { "lock-screen.field": "bottom-left" }
        check(box(view, "lockField").x < view.width * 0.1, where + ": a landscape display has a left side")
      }

      if (view.height > view.width) {
        view.shellValues = { "lock-screen.field": "left" }
        field = box(view, "lockField")
        check(Math.abs(field.x + field.width / 2 - view.width / 2) <= 1, where + ": a portrait display has one column")
      }

      // Values nobody meant, as a stranger's theme may carry.
      view.shellValues = { "lock-screen.field": "-9999", "lock-screen.clock": "../../etc", "lock-screen.image": "file:///etc/passwd", "lock-screen.clock-size": "constructor", "lock-screen.dim": "900", "lock-screen.blur": "nan" }
      field = box(view, "lockField")
      check(Math.abs(field.y + field.height / 2 - view.height / 2) <= 1, where + ": an unknown position is the default one")
      check(!find(view, "lockDecorations").active, where + ": unknown positions show nothing")
      check(view.layout.clockScale === 0.6, where + ": an unknown clock size is the default one")
      check(view.layout.dim === 1 && view.layout.blur === 1, where + ": numbers are clamped")
      check(find(view, "lockField").parent.children.length > 0 && view.inputEnabled, where + ": the field still takes a password")

      Style.fontOverrides = { heading: 400 }
      view.shellValues = { "lock-screen.field": positions[(s * 2) % 9] }
      check(inside(view, box(view, "lockField")), where + ": huge text leaves the field on screen")
      Style.fontOverrides = {}

      view.shellValues = { "lock-screen.clock": "top" }
      view.loadBackground = false
      check(!find(view, "lockDecorations").active, where + ": nothing is drawn while the lock is not showing")
      view.destroy()
    }
  }

  function visibleBoxes(view, item, name) {
    if (!item.visible) return []
    if (item.objectName === name) return [item.mapToItem(view, 0, 0, item.width, item.height)]
    var found = []
    for (var i = 0; i < item.children.length; i++) found = found.concat(visibleBoxes(view, item.children[i], name))
    return found
  }

  // The image loads in its own time, so where it lands is checked after.
  property var imageViews: []

  function placeImages() {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/lock/LockView.qml", Component.PreferSynchronous)
    var spots = ["0 0", "1 1", "0.5 0.5", "0.9 1", "7 9999", "center", "bottom-right"]
    var made = []
    for (var i = 0; i < spots.length; i++) {
      made.push(component.createObject(host, { width: 1920, height: 1080, shellValues: { "lock-screen.image": spots[i], "lock-screen.image-size": i % 2 ? "0.3" : "1" } }))
    }
    imageViews = made
  }

  function checkImages() {
    for (var i = 0; i < imageViews.length; i++) {
      var view = imageViews[i]
      var where = "image at " + view.shellValues["lock-screen.image"] + ": "
      settle(view)
      var rects = visibleBoxes(view, view, "lockImage")
      check(rects.length === 1 && rects[0].width > 50 && rects[0].height > 10, where + "it shows")
      check(rects.length === 1 && inside(view, rects[0]), where + "all of it is on screen")

      var layers = find(view, "lockField").parent.children
      var order = 0
      for (var j = 0; j < layers.length; j++) {
        if (layers[j].objectName === "lockDecorations") order = -1
        else if (layers[j].objectName === "lockField" && order === -1) order = 1
      }
      check(order > 0, where + "the field is drawn over it")
      check(view.layout.image || (box(view, "lockField").y === 506), where + "the field stays where it was")
    }
  }

  Item { id: host }

  Timer {
    running: true
    interval: 200
    onTriggered: {
      try {
        root.run()
        root.placeImages()
      } catch (error) {
        root.failures.push(String(error))
      }
      imageTimer.start()
    }
  }

  Timer {
    id: imageTimer
    interval: 1500
    onTriggered: {
      try {
        root.checkImages()
      } catch (error) {
        root.failures.push(String(error))
      }
      var payload = JSON.stringify({ ok: root.failures.length === 0, failures: root.failures })
      Quickshell.execDetached(["bash", "-c", "printf '%s' \"$1\" >\"$2\"", "_", payload, root.resultPath])
    }
  }
}
