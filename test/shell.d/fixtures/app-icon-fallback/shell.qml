import QtQuick
import Quickshell
import Quickshell.Io

// Drives DockAppIcon through a failed primary and through changing fallback
// sources, checking that a visible icon is retained and fades rather than
// blanking or snapping.
ShellRoot {
  id: root

  property var failures: []
  property var icon: null
  property int phase: 0
  property int ticks: 0
  property bool sawReplacementFade: false
  property bool sawErrorFallbackFade: false
  property bool heldPreviousDuringErrorFallback: false

  readonly property string validA: "file://" + Quickshell.env("OMARCHY_PATH") + "/icon.png"
  readonly property string validB: "file://" + Quickshell.env("OMARCHY_PATH") + "/default/plymouth/logo.png"
  readonly property string missing: "file://" + Quickshell.env("OMARCHY_PATH") + "/missing-dock-icon.png"

  function check(cond, msg) { if (!cond) failures.push(String(msg)) }

  function endsWith(value, suffix) {
    var text = value.toString().split("?")[0]
    return text.slice(text.length - suffix.length) === suffix
  }

  function findItem(item, name) {
    if (!item) return null
    if (item.objectName === name) return item
    var list = item.children || []
    for (var i = 0; i < list.length; i++) {
      var found = findItem(list[i], name)
      if (found) return found
    }
    return null
  }

  function finish() {
    poll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  function tick() {
    if (++ticks > 500) {
      check(false, "dock icon fallback transitions settle")
      finish()
      return
    }
    if (!icon) return
    var current = findItem(icon, "dockIconCurrent")
    var previous = findItem(icon, "dockIconPrevious")
    if (!current || !previous) return

    if (phase === 0) {
      if (!icon.usingFallback || current.status !== Image.Ready || !endsWith(current.source, "/icon.png")
          || current.opacity !== 1 || previous.source.toString() !== "") return
      icon.fallbackSource = root.validB
      check(endsWith(previous.source, "/icon.png"), "a replacement fallback preserves the visible fallback in previous")
      check(endsWith(current.source, "/default/plymouth/logo.png"), "a changed fallback loads in the current icon")
      check(current.opacity === 0, "a changed fallback starts transparent over the previous icon")
      phase = 1
    } else if (phase === 1) {
      if (endsWith(previous.source, "/icon.png")) {
        if (current.opacity < 1) sawReplacementFade = true
      } else if (previous.source.toString() === "") {
        if (current.status === Image.Ready && current.opacity === 1) {
          check(sawReplacementFade, "a changed fallback fades in over the previous icon")
          phase = 2
          icon.source = root.validA
          icon.fallbackSource = ""
        }
      }
    } else if (phase === 2) {
      if (icon.usingFallback || current.status !== Image.Ready || !endsWith(current.source, "/icon.png")
          || current.opacity !== 1 || previous.source.toString() !== "") return
      phase = 3
      icon.fallbackSource = root.validB
      icon.source = root.missing
    } else if (phase === 3) {
      if (icon.usingFallback && endsWith(previous.source, "/icon.png")) {
        heldPreviousDuringErrorFallback = true
        if (current.opacity < 1) sawErrorFallbackFade = true
      }
      if (icon.usingFallback && current.status === Image.Ready && current.opacity === 1
          && endsWith(current.source, "/default/plymouth/logo.png") && previous.source.toString() === "") {
        check(heldPreviousDuringErrorFallback, "a failed primary keeps the visible icon as previous fallback")
        check(sawErrorFallbackFade, "a failed primary fades its fallback in over the previous icon")
        check(icon.usingFallback && endsWith(current.source, "/default/plymouth/logo.png"), "a failed primary ends on its fallback icon")
        finish()
      }
    }
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }
  Timer { id: poll; interval: 20; repeat: true; onTriggered: root.tick() }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/dock/DockAppIcon.qml")
    if (comp.status !== Component.Ready) { check(false, "DockAppIcon.qml loads: " + comp.errorString()); finish(); return }
    icon = comp.createObject(root, {
      width: 32,
      height: 32,
      iconSize: 32,
      source: root.missing,
      fallbackSource: root.validA
    })
    poll.start()
  }
}
