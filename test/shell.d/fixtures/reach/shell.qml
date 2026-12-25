import QtQuick
import Quickshell
import "plugins/panels/reach" as Reach

ShellRoot {
  Reach.Panel {
    Component.onCompleted: {
      // A late file reload after systemd reported a stop must only update the row.
      available = true
      running = false
      applyStatus(JSON.stringify({ running: true, me: "desk", screens: ["desk", "laptop"] }))
      if (active || arranging || tiles.length !== 2) {
        Quickshell.execDetached(["sh", "-c", 'echo \'{"ok":false,"error":"stale service state"}\' > "$OMARCHY_QML_TEST_RESULT"'])
        return
      }

      running = true
      editRow("spark", "right")
    }
  }
}
