import QtQuick
import Quickshell
import qs.Commons

// Repeating a launch keeps its deadline. A different app or a launch after
// the deadline gets a fresh one. The library's 2s delay and 15s timeout are
// shortened to 100ms and 2s so the test can check the real timers quickly.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property int timeoutMs: 2000
  property var failures: []
  property var library: null
  property int phase: 0
  property real firstLaunch: 0
  property real secondLaunch: 0
  property real thirdLaunch: 0
  property real fourthLaunch: 0
  property real differentLaunch: 0
  property real openedAt: 0
  property real closedAt: 0
  property real deadline: 0

  function fail(message) {
    failures.push(String(message))
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    var payload = JSON.stringify({ ok: failures.length === 0, failures: failures })
    if (resultPath) Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
  }

  function finish() {
    poll.stop()
    writeResult()
  }

  function timerWithInterval(owner, interval) {
    for (var i = 0; i < owner.data.length; i++) {
      var child = owner.data[i]
      if (child && child.interval === interval && "triggeredOnStart" in child) return child
    }
    return null
  }

  QtObject {
    id: mockShell
    function summon(id, payloadJson) { return true }
    function hide(id) { return true }
  }

  Item { id: host }

  Connections {
    target: root.library
    function onLaunchOsdOpenChanged() {
      if (root.library.launchOsdOpen) root.openedAt = Date.now()
      else root.closedAt = Date.now()
    }
  }

  function setUp() {
    var component = Qt.createComponent(rootPath + "/shell/services/AppLibrary.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) {
      fail("app library failed to load: " + component.errorString())
      return false
    }
    library = component.createObject(host, { shell: mockShell })
    if (!library) {
      fail("app library failed to instantiate: " + component.errorString())
      return false
    }
    var delay = timerWithInterval(library, 2000)
    var timeout = timerWithInterval(library, 15000)
    if (!delay || !timeout) {
      fail("app library launch timers not found")
      return false
    }
    delay.interval = 100
    timeout.interval = timeoutMs
    return true
  }

  Timer {
    id: poll
    interval: 25
    running: true
    repeat: true
    onTriggered: {
      var now = Date.now()
      if (root.phase === 0) {
        if (!root.setUp()) return root.finish()
        root.deadline = now + 10000
        root.firstLaunch = now
        root.library.beginLaunchFeedback("first-app", "First")
        root.phase = 1
        return
      }
      if (now > root.deadline) {
        root.fail("the launch OSD did not open and close within 10s (phase " + root.phase + ")")
        return root.finish()
      }

      if (root.phase === 1 && root.openedAt > 0 && now - root.firstLaunch >= root.timeoutMs / 2) {
        // Halfway through the first deadline, launch again.
        root.secondLaunch = now
        root.library.beginLaunchFeedback("first-app", "First")
        root.phase = 2
      } else if (root.phase === 2 && root.closedAt > 0) {
        // Closed at the first launch's deadline, not the second's.
        var sinceFirst = root.closedAt - root.firstLaunch
        var sinceSecond = root.closedAt - root.secondLaunch
        if (sinceFirst < root.timeoutMs * 0.9 || sinceSecond >= root.timeoutMs * 0.9)
          root.fail("a repeat launch did not keep the first deadline (closed " + sinceFirst + "ms after the first launch, " + sinceSecond + "ms after the second)")
        root.openedAt = 0
        root.closedAt = 0
        root.thirdLaunch = now
        root.library.beginLaunchFeedback("first-app", "First")
        root.phase = 3
      } else if (root.phase === 3 && root.closedAt > 0) {
        var freshDuration = root.closedAt - root.thirdLaunch
        if (root.openedAt === 0 || freshDuration < root.timeoutMs * 0.9)
          root.fail("a launch after expiry did not get a fresh deadline (closed after " + freshDuration + "ms)")
        root.openedAt = 0
        root.closedAt = 0
        root.fourthLaunch = now
        root.library.beginLaunchFeedback("first-app", "First")
        root.phase = 4
      } else if (root.phase === 4 && root.openedAt > 0 && now - root.fourthLaunch >= root.timeoutMs * 0.75) {
        // Distinct desktop entries can have the same display name.
        root.differentLaunch = now
        root.library.beginLaunchFeedback("second-app", "First")
        root.phase = 5
      } else if (root.phase === 5 && root.closedAt > 0) {
        var lasted = root.closedAt - root.differentLaunch
        if (lasted < root.timeoutMs * 0.9)
          root.fail("a different app did not get a fresh deadline (closed after " + lasted + "ms)")
        root.finish()
      }
    }
  }
}
