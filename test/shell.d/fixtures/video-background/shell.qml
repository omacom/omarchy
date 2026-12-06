import QtQuick
import Quickshell
import "plugins/background" as Background
import "services"

ShellRoot {
  id: root

  function writeResult() {
    deadline.stop()
    var result = {
      ok: background.suspended && !intro.cover,
      suspended: background.suspended,
      cover: intro.cover
    }
    Quickshell.execDetached(["bash", "-c", 'printf "%s\n" "$1" > "$2"', "_",
      JSON.stringify(result), Quickshell.env("OMARCHY_QML_TEST_RESULT")])
  }

  QtObject {
    id: shell
    property var services: ({ "omarchy.background": background })
    function firstPartyServiceFor(id) { return services[id] }
  }

  Background.Background {
    id: background
    onSuspendedChanged: if (suspended && !intro.cover) root.writeResult()
  }

  BackgroundIntro {
    id: intro
    host: shell
    onCoverChanged: if (!cover && background.suspended) root.writeResult()
  }

  Timer {
    id: deadline
    interval: 3000
    running: true
    onTriggered: root.writeResult()
  }
}
