import QtQuick
import Quickshell
import Quickshell.Io
import "Commons" as Commons
import "plugins/menu" as MenuPlugin

ShellRoot {
  id: root

  QtObject {
    id: fakeShell
    property var appLibrary: null
    function answerProviderEntries() {
      return [{ id: "test.menu", url: Qt.resolvedUrl("Provider.qml") }]
    }
  }

  MenuPlugin.Menu {
    id: menu
    shell: fakeShell
    manifest: ({ id: "test.menu" })
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  // Whether the open menu draws this text, wherever its card sits in the tree.
  function shows(item, text) {
    if (!item || item.visible === false) return false
    if (item.text === text) return true
    var kids = item.contentItem ? [item.contentItem] : (item.children || [])
    for (var i = 0; i < kids.length; i++) if (shows(kids[i], text)) return true
    return false
  }

  function menuShows(text) {
    for (var i = 0; i < menu.data.length; i++) if (shows(menu.data[i], text)) return true
    return false
  }

  property var seen: ({ providers: 0, pluginNeutral: false, pluginCalculation: false, numberCalculation: false })

  // Polls, since the card shows only once the compositor has a screen for it.
  Timer {
    interval: 100
    running: true
    repeat: true
    property int tries: 0
    onTriggered: {
      var neutral = Commons.I18n.t("menu.answer.hint.plugin")
      var calculation = Commons.I18n.t("menu.answer.hint.number")
      if (tries++ === 0) {
        menu.loadAnswerProviders()
        root.seen.providers = menu.answerProviders.length
        menu.opened = true
        menu.filterText = "vol "
      } else if (menu.filterText === "vol ") {
        root.seen.pluginNeutral = root.menuShows(neutral)
        root.seen.pluginCalculation = root.menuShows(calculation)
        if (root.seen.pluginNeutral && !root.seen.pluginCalculation) menu.filterText = "8 + "
      } else {
        root.seen.numberCalculation = root.menuShows(calculation)
      }
      if (!root.seen.numberCalculation && tries < 100) return
      running = false
      root.seen.ok = root.seen.providers === 1 && root.seen.numberCalculation
      result.setText(JSON.stringify(root.seen))
    }
  }
}
