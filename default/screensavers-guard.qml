import QtQuick
import Quickshell
import Quickshell.Wayland

// Watches for the user coming back while a screensaver is up, from outside its
// sandbox, so one that hangs or holds on to the input is still dismissed.
ShellRoot {
  IdleMonitor {
    property bool wasIdle: false

    enabled: true
    timeout: 1
    respectInhibitors: false
    onIsIdleChanged: {
      if (isIdle) {
        wasIdle = true
      } else if (wasIdle) {
        console.log("SCREENSAVER_INPUT")
        Qt.quit()
      }
    }
  }
}
