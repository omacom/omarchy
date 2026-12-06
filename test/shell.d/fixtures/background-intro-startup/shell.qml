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
      const failures = []
      if (fakeHost.pluginReloading) failures.push("The intro process exited before the desktop was ready")
      if (!startupPending) failures.push("The intro process did not run before the startup timeout")
      const payload = JSON.stringify({
        ok: failures.length === 0,
        failures: failures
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
