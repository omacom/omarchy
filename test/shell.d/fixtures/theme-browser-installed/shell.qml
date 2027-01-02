import QtQuick
import Quickshell
import Quickshell.Io

// Opens the real ThemeBrowser.qml against a fixture HOME whose one user theme
// is hidden, with omarchyPath pointed at a fake root whose omarchy-theme-list
// is the real binary. The browser only counts the hidden theme as installed
// when its installedProc reads the list with --all (without it the binary
// filters the hidden theme out) and --folders (without it the list holds
// display names, which never match a folder name). This exercises that wiring
// end to end rather than grepping the QML source for the flag.
ShellRoot {
  id: root

  readonly property string browserUrl: Quickshell.env("OMARCHY_QML_THEME_BROWSER_URL")
  readonly property string fakeOmarchy: Quickshell.env("OMARCHY_QML_FAKE_OMARCHY")
  readonly property string hiddenTheme: Quickshell.env("OMARCHY_QML_HIDDEN_THEME")

  property var failures: []
  property var browser: null
  property int ticks: 0

  function fail(message) {
    failures.push(String(message))
  }

  function finish() {
    poll.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  Item { id: host }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  Timer {
    interval: 1
    running: true
    repeat: false
    onTriggered: {
      var component = Qt.createComponent(root.browserUrl, Component.PreferSynchronous)
      if (component.status !== Component.Ready) {
        root.fail("ThemeBrowser.qml failed to load: " + component.errorString())
        root.finish()
        return
      }

      root.browser = component.createObject(host, { omarchyPath: root.fakeOmarchy })
      if (!root.browser) {
        root.fail("ThemeBrowser.qml failed to instantiate: " + component.errorString())
        root.finish()
        return
      }

      root.browser.open({})
      poll.start()
    }
  }

  Timer {
    id: poll
    interval: 100
    repeat: true
    onTriggered: {
      root.ticks += 1
      // installed starts empty and onStreamFinished reassigns it, so a
      // non-empty list means the list process has answered.
      if (root.browser.installed.length > 0) {
        if (root.browser.installed.indexOf(root.hiddenTheme) === -1)
          root.fail("a hidden theme counts as installed, got " + JSON.stringify(root.browser.installed))
        root.finish()
      } else if (root.ticks >= 100) {
        root.fail("the browser never populated its installed list")
        root.finish()
      }
    }
  }
}
