import QtQuick
import QtTest
import Quickshell
import Quickshell.Io
import qs.Commons

// Constrain the available space independently of the test display's scale.
ShellRoot {
  id: root

  property var panel: null
  property string changed: ""
  property bool closed: false

  FloatingWindow { id: host; implicitWidth: 420; implicitHeight: 320 }
  TestCase { id: tc; name: "dock-preferences"; when: false }
  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }
  QtObject {
    id: dock
    readonly property var prefs: ({ size: 48, zoom: 130, opacity: 35, motion: true })
    function changeOption(key, value) { root.changed = key }
  }

  function finish(error) {
    result.setText(JSON.stringify({ ok: !error, error: error }))
  }

  Component.onCompleted: {
    var path = Quickshell.env("OMARCHY_PATH") + "/shell/plugins/dock/DockPreferences.qml"
    var component = Qt.createComponent("file://" + path)
    if (component.status !== Component.Ready) return finish(component.errorString())
    panel = component.createObject(host.contentItem, { dock: dock, availableHeight: 240 })
    if (!panel) return finish("Could not load dock preferences")
    panel.done.connect(function() { root.closed = true })
    check.start()
  }

  Timer {
    id: check
    interval: 200
    onTriggered: {
      var p = root.panel
      if (p.height > p.availableHeight || p.fullHeight <= p.height) return root.finish("Panel did not fit")
      var x = p.width / 2
      for (var i = 0; i < 8; i++) tc.mouseWheel(p, x, p.height / 2, 0, -120)
      tc.mouseClick(p, x, p.height - p.contentBottomInset - Style.spacing.popupRowHeight / 2, Qt.LeftButton)
      if (root.changed !== p.toggles[p.toggles.length - 1]) return root.finish("Cannot reach last option")
      tc.mouseClick(p, p.width - p.contentRightInset - p.rowHeight / 2, p.contentTopInset + p.rowHeight / 2, Qt.LeftButton)
      root.finish(root.closed ? "" : "Close button scrolled out of reach")
    }
  }
}
