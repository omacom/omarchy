import QtQuick
import Quickshell
import Quickshell.Io
import "services"

// Hands the real BackgroundSwitch a theme switch with an intro and waits for
// the stubs to log the intro, Hyprland's reload and T3 Code's retint.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string logPath: Quickshell.env("OMARCHY_QML_TEST_LOG")

  QtObject {
    id: fakeBackground
    property string currentBackground: ""
    property string displayedBackground: ""
    property bool suspended: false
    function setBackground(path, immediate) { currentBackground = path }
  }

  QtObject {
    id: fakeIntro
    property string themeToken: ""
    property bool revealing: false
    property string themeBackground: ""
    property var backgroundService: fakeBackground
    signal coverPresented()
    function themeCoverStatus(token) { return "ready" }
    function finishTheme(token) { if (token === themeToken) themeToken = "" }
  }

  BackgroundSwitch {
    id: backgroundSwitch
    intro: fakeIntro
  }

  Process {
    id: waitForRetint
    command: ["bash", "-c", 'for _ in {1..50}; do grep -qx t3code "$1" && exit 0; sleep 0.1; done; exit 1', "_", root.logPath]
    onExited: function(exitCode) {
      var payload = JSON.stringify({ ok: exitCode === 0, failures: exitCode === 0 ? [] : ["T3 Code was not retinted after the reload"] })
      Quickshell.execDetached(["bash", "-c", 'printf "%s" "$1" > "$2"', "_", payload, root.resultPath])
    }
  }

  Timer {
    running: true
    interval: 50
    onTriggered: {
      fakeIntro.themeToken = "theme-1"
      backgroundSwitch.play("theme-1", "/tmp/still.webp", "/tmp/intro.mp4", "true")
      waitForRetint.running = true
    }
  }
}
