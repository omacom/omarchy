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

  Timer {
    interval: 200
    running: true
    onTriggered: {
      menu.loadAnswerProviders()
      menu.opened = true
      menu.filterText = "vol "
      check.start()
    }
  }

  Timer {
    id: check
    interval: 300
    property var seen: ({})
    onTriggered: {
      var neutral = Commons.I18n.t("menu.answer.hint.plugin")
      var calculation = Commons.I18n.t("menu.answer.hint.number")
      if (menu.filterText === "vol ") {
        seen = { providers: menu.answerProviders.length, pluginNeutral: root.menuShows(neutral), pluginCalculation: root.menuShows(calculation) }
        menu.filterText = "8 + "
        start()
        return
      }
      seen.numberCalculation = root.menuShows(calculation)
      seen.ok = seen.providers === 1 && seen.pluginNeutral && !seen.pluginCalculation && seen.numberCalculation
      result.setText(JSON.stringify(seen))
    }
  }
}
