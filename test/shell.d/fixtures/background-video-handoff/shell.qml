import QtQuick
import Quickshell
import "services"

ShellRoot {
  id: test
  property var services: ({ "omarchy.background": background })
  function firstPartyServiceFor(id) { return services[id] || null }

  QtObject { id: background; property bool suspended: true; property bool ready: true }
  BackgroundIntro {
    id: intro
    host: test
    onThemeTokenChanged: {
      if (themeToken === "" && deadline.running) {
        deadline.stop()
        test.finish(true)
      }
    }
  }

  function finish(opened) {
    var result = JSON.stringify({ ok: opened })
    Quickshell.execDetached(["bash", "-c", 'printf "%s" "$1" > "$2"', "_", result, Quickshell.env("OMARCHY_QML_TEST_RESULT")])
  }

  Component.onCompleted: {
    intro.prepareTheme(Quickshell.env("OMARCHY_QML_TEST_SNAPSHOT"), "switch", "", "")
    deadline.start()
    intro.finishTheme("switch", true, "/media/new.mp4")
  }

  // Fail before the production fallback can open the cover.
  Timer { id: deadline; interval: 4000; onTriggered: test.finish(false) }
}
