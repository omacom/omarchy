import QtQuick
import Quickshell
import Quickshell.Io
import "services"

ShellRoot {
  id: root

  property int changes: 0
  property int confirmCount: 0
  property bool loadedOnce: false
  property int minAfterLoad: -1

  ShortcutList {
    id: list
    path: Quickshell.env("OMARCHY_TEST_SHORTCUTS_FILE")
    retryInterval: 40
    slowRetryInterval: 80
    fastRetryLimit: 4
    confirmInterval: Number(Quickshell.env("OMARCHY_TEST_CONFIRM_MS") || 50)
    onShortcutsChanged: {
      root.changes++
      if (root.loadedOnce) {
        if (shortcuts.length < root.minAfterLoad) root.minAfterLoad = shortcuts.length
      } else if (shortcuts.length > 0) {
        root.loadedOnce = true
        root.minAfterLoad = shortcuts.length
      }
      root.report()
    }
    onRecoveringChanged: root.report()
    onConfirmingShrinkChanged: {
      if (confirmingShrink) root.confirmCount++
      root.report()
    }
    onActiveRetryIntervalChanged: root.report()
  }

  function names() {
    var out = []
    for (var i = 0; i < list.shortcuts.length; i++) out.push(list.shortcuts[i].name)
    return out
  }

  function report() {
    result.setText(JSON.stringify({
      changes: root.changes,
      confirmCount: root.confirmCount,
      minAfterLoad: root.minAfterLoad,
      recovering: list.recovering,
      confirmingShrink: list.confirmingShrink,
      activeRetryInterval: list.activeRetryInterval,
      names: root.names()
    }))
  }

  Component.onCompleted: report()

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_TEST_RESULT")
    preload: false
    printErrors: false
    blockWrites: true
  }
}
