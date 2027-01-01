import QtQuick
import Quickshell
import Quickshell.Io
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

  Timer {
    interval: 200
    running: true
    onTriggered: {
      menu.loadAnswerProviders()
      var own = menu.answerProviders.length
      var plugin = menu.answerHintText("plugin")
      var number = menu.answerHintText("number")
      menu.opened = true
      menu.filterText = "vol "
      var hint = menu.answerPending ? menu.answerPending.hint : ""
      result.setText(JSON.stringify({
        ok: own === 1 && hint === "plugin" && plugin === "Keep typing…" && number === "Keep typing the calculation…",
        own: own, hint: hint, plugin: plugin, number: number
      }))
    }
  }
}
