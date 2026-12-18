import QtQuick
import QtTest
import Quickshell
import Quickshell.Io

ShellRoot {
  id: root

  property var failures: []
  property var picker: null
  property int tries: 0
  property int phase: 0
  property var hiddenIds: []

  QtObject {
    id: mockShell
    function hide(id) { root.hiddenIds = root.hiddenIds.concat([id]) }
  }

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

  TestCase { id: tc; name: "emojis-favorites"; when: false }
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }
  FileView {
    id: savedFavorites
    path: root.picker ? root.picker.favoritesPath : ""
    printErrors: false
    onLoaded: {
      if (root.phase === 4) {
        try {
          var saved = JSON.parse(text())
          root.check(JSON.stringify(saved) === JSON.stringify(["🎉", "🔥"]), "favorites persisted after record and remove: " + JSON.stringify(saved))
        } catch (e) {
          root.check(false, "saved favorites JSON valid: " + e)
        }
        root.check(JSON.stringify(root.hiddenIds) === JSON.stringify(["omarchy.emojis"]), "deferred dismiss calls shell.hide after FileView.onSaved: " + JSON.stringify(root.hiddenIds))
        root.finish()
      }
    }
    onLoadFailed: function(error) {
      if (root.phase === 4) {
        root.check(false, "saved favorites file readable: " + error)
        root.finish()
      }
    }
  }

  Component.onCompleted: {
    var path = Quickshell.env("OMARCHY_PATH")
    var comp = Qt.createComponent("file://" + path + "/shell/plugins/emojis/Emojis.qml")
    if (comp.status !== Component.Ready) { check(false, "Emojis.qml loads: " + comp.errorString()); finish(); return }
    picker = comp.createObject(root, { omarchyPath: path, shell: mockShell, manifest: { id: "omarchy.emojis" } })
    picker.open("{}")
    poll.start()
  }

  Timer {
    id: poll
    interval: 100
    repeat: true
    onTriggered: {
      var grid = root.findItem(root.picker, "emojiGrid")
      if (!grid || !root.picker.emojisLoaded || !root.picker.favoritesLoaded) {
        if (++root.tries >= 30) { root.check(false, "Emojis and favorites ready"); root.finish() }
        return
      }

      if (root.phase === 0) {
        root.check(root.picker.favoritesWritable === true, "first run with missing favorites file is writable")
        root.picker.recordFavorite("🔥")
        root.picker.recordFavorite("👍")
        root.picker.recordFavorite("🎉")
        root.picker.setFilter("fire")
        root.check(root.picker.showFavorites === false, "favorites section hides while filtering")
        root.phase = 1
        return
      }

      if (root.phase === 1) {
        root.picker.setFilter("")
        root.phase = 2
        return
      }

      if (root.phase === 2) {
        root.check(root.picker.showFavorites === true, "favorites section returns when filter clears")
        root.check(root.picker.favoriteCount === 3, "all three recorded favorites render: " + root.picker.favoriteCount)
        root.check(grid.originY < 0, "favorites header shifts GridView originY above zero: " + grid.originY)
        root.check(Math.abs(grid.contentY - grid.originY) <= 1, "clearing filter keeps Favorites scrolled into view: contentY=" + grid.contentY + " originY=" + grid.originY)

        root.picker.selectedIndex = 1
        root.picker.removeFavoriteAt(1)
        root.check(root.picker.favoriteCount === 2, "removing favorite drops count to 2: " + root.picker.favoriteCount)
        root.check(root.picker.selectedIndex === 1, "removing middle favorite keeps cursor on next favorite: " + root.picker.selectedIndex)
        root.picker.dismiss()
        root.check(root.picker.opened === false, "dismiss hides overlay while save is in flight")
        root.check(root.hiddenIds.length === 0, "shell.hide waits for FileView.onSaved before unloading overlay")
        root.phase = 3
        return
      }

      if (root.phase === 3) {
        if (root.hiddenIds.length === 0) {
          if (++root.tries >= 30) { root.check(false, "FileView.onSaved triggers deferred shell.hide"); root.finish() }
          return
        }
        root.phase = 4
        savedFavorites.reload()
      }
    }
  }
}
