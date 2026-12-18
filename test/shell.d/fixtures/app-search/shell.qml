import QtQuick
import Quickshell
import Quickshell.Io
import "services"

ShellRoot {
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); preload: false }

  AppLibrary {
    id: library
    deferStartupScans: true
    Component.onCompleted: {
      for (const child of data) {
        if (!(child instanceof FileView)) continue
        child.saveFailed.connect(function() {
          if (child.path === library.frecencyPath) result.setText('{"ok":true}')
        })
      }
      recordUsage("app:firefox")
    }
  }
}
