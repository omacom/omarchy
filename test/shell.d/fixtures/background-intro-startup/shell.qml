import QtQuick
import Quickshell
import "services"

ShellRoot {
  QtObject {
    id: fakeHost
    property bool pluginReloading: false
    property var pluginRegistry: null
    property var bar: ({})
  }

  BackgroundIntro {
    host: fakeHost

    onStartupSettledChanged: {
      if (!startupSettled) return
      const ok = !fakeHost.pluginReloading
      const payload = JSON.stringify({
        ok: ok,
        failures: ok ? [] : ["The intro process exited before the desktop was ready"]
      })
      Quickshell.execDetached(["bash", "-c", 'printf "%s" "$1" > "$2"', "_",
        payload, Quickshell.env("OMARCHY_QML_TEST_RESULT")])
    }
  }

  Component.onCompleted: fakeHost.pluginReloading = true

  Timer {
    interval: 750
    running: true
    onTriggered: fakeHost.pluginReloading = false
  }
}
