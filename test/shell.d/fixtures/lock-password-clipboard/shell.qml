import QtQuick
import QtTest
import Quickshell
import qs.Commons

// Drives real copy and cut shortcuts into the revealed lock password field and
// checks that nothing reaches the clipboard. Runs on the offscreen platform, so
// the clipboard it reads and writes is the test's own, never the desktop's.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string sentinel: "clipboard-sentinel"
  property var failures: []
  property var view: null
  property var input: null
  property int waits: 0

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    })

    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  // Reading the clipboard through a paste keeps this on Qt's own clipboard,
  // the one TextInput's copy and cut write to.
  function clipboard() {
    probe.text = ""
    probe.paste()
    return probe.text
  }

  function setClipboard(value) {
    probe.text = value
    probe.selectAll()
    probe.copy()
    probe.deselect()
  }

  function findByObjectName(node, name) {
    if (!node) return null
    if (node.objectName === name) return node
    var kids = node.children || []
    for (var i = 0; i < kids.length; i++) {
      var found = findByObjectName(kids[i], name)
      if (found) return found
    }
    return null
  }

  FloatingWindow {
    id: window
    implicitWidth: 800
    implicitHeight: 600
    visible: true
    color: "black"

    Item {
      id: host
      anchors.fill: parent

      TextInput {
        id: probe
        visible: false
      }

      TextInput {
        id: control
        width: 100
        height: 20
      }

      TestEvent {
        id: events
      }
    }
  }

  function setUp() {
    var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/lock/LockView.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error("LockView failed to load: " + component.errorString())
    view = component.createObject(host, { width: 800, height: 600, loadBackground: false })
    if (!view) throw new Error("LockView failed to instantiate: " + component.errorString())
    view.passwordTextEdited.connect(function(password) { view.passwordText = password })
    view.passwordVisibleEdited.connect(function(visible) { view.passwordVisible = visible })
    input = findByObjectName(view, "passwordInput")
    if (!input) throw new Error("the password field exposes no objectName")
  }

  function run() {
    setClipboard(root.sentinel)
    assertTrue(clipboard() === root.sentinel, "the offscreen clipboard round-trips, got " + JSON.stringify(clipboard()))

    // Control: the same shortcut on an ordinary field does reach the clipboard,
    // so a clipboard that stays put below means the guard held, not that the
    // keys went nowhere. It runs before the lock view exists, because the view
    // pulls focus back to its own field whenever focus moves.
    control.text = "control-text"
    control.forceActiveFocus()
    assertTrue(control.activeFocus, "the control field takes focus")
    events.keyClick(Qt.Key_A, Qt.ControlModifier, -1)
    assertTrue(control.selectedText === "control-text", "Ctrl+A selects the control field, got " + JSON.stringify(control.selectedText))
    events.keyClick(Qt.Key_C, Qt.ControlModifier, -1)
    assertTrue(clipboard() === "control-text", "Ctrl+C copies from an ordinary field, got " + JSON.stringify(clipboard()))

    setUp()

    view.passwordText = "hunter2"
    view.passwordVisible = true
    input.forceActiveFocus()
    assertTrue(input.activeFocus, "the password field takes focus")
    assertTrue(input.echoMode === TextInput.Normal, "the password is revealed, got " + input.echoMode)

    var shortcuts = [
      { name: "Ctrl+C", key: Qt.Key_C, modifiers: Qt.ControlModifier },
      { name: "Ctrl+X", key: Qt.Key_X, modifiers: Qt.ControlModifier },
      { name: "Ctrl+Insert", key: Qt.Key_Insert, modifiers: Qt.ControlModifier },
      { name: "Shift+Delete", key: Qt.Key_Delete, modifiers: Qt.ShiftModifier },
      { name: "Copy", key: Qt.Key_Copy, modifiers: Qt.NoModifier },
      { name: "Cut", key: Qt.Key_Cut, modifiers: Qt.NoModifier }
    ]
    for (var i = 0; i < shortcuts.length; i++) {
      var shortcut = shortcuts[i]
      // Each row starts whole, so a leaking cut cannot fail the rows after it.
      view.passwordText = "hunter2"
      setClipboard(root.sentinel)
      input.forceActiveFocus()
      events.keyClick(Qt.Key_A, Qt.ControlModifier, -1)
      assertTrue(input.selectedText === "hunter2", "Ctrl+A selects the revealed password before " + shortcut.name + ", got " + JSON.stringify(input.selectedText))
      events.keyClick(shortcut.key, shortcut.modifiers, -1)
      assertTrue(clipboard() === root.sentinel, shortcut.name + " keeps the revealed password off the clipboard, got " + JSON.stringify(clipboard()))
      assertTrue(view.passwordText === "hunter2", shortcut.name + " leaves the typed password alone, got " + JSON.stringify(view.passwordText))
    }
  }

  // Keys only reach the field once the offscreen window is shown, which
  // happens after the first event loop turns.
  Timer {
    interval: 50
    running: true
    repeat: true
    onTriggered: {
      root.waits += 1
      if (!window.backingWindowVisible && root.waits < 100) return
      stop()
      try {
        root.run()
      } catch (error) {
        root.fail("lock password clipboard fixture threw: " + error)
      } finally {
        root.writeResult()
      }
    }
  }
}
