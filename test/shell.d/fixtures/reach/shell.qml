import QtQuick
import Quickshell
import "plugins/panels/circle" as Circle

ShellRoot {
  Circle.Reach {
    foreground: "white"
    dim: "gray"
    urgent: "red"
    fontFamily: "monospace"
    onArrangingChanged: if (arranging) moveTo("spark", rowCount)
    Component.onCompleted: {
      // The state file outlives Reach, so the row alone doesn't mean it's on.
      applyStatus(JSON.stringify({ me: "desk", screens: ["desk", "laptop"], circle: { peers: [{ name: "spark", online: true, nearby: true }] } }))
      if (active || arranging || tiles.length !== 3) {
        Quickshell.execDetached(["sh", "-c", 'echo \'{"ok":false,"error":"stale service state"}\' > "$OMARCHY_QML_TEST_RESULT"'])
      }
    }
  }
}
