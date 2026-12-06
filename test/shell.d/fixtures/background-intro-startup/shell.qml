import QtQuick
import Quickshell
import "services"

// Verifies that on a fresh login (startupPending === true), BackgroundIntro
// waits until desktopReady becomes true before starting introProc, starts it
// only once even if desktopReady flaps, and starts immediately at load when
// desktopReady is already true.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var failures: []
  property bool resultWritten: false
  property bool readyTriggered: false

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function writeResult() {
    if (resultWritten) return
    resultWritten = true
    beforeReadyTimer.stop()
    afterReadyTimer.stop()
    settleTimer.stop()
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures,
      deferredIntroStarted: deferredIntro.introStarted,
      deferredStartupSettled: deferredIntro.startupSettled,
      readyAtLoadIntroStarted: readyAtLoadIntro.introStarted,
      readyAtLoadStartupSettled: readyAtLoadIntro.startupSettled
    })
    if (resultPath) {
      Quickshell.execDetached(["bash", "-c", 'printf "%s" "$1" > "$2"', "_", payload, resultPath])
    }
  }

  QtObject {
    id: fakeBgService
    property bool suspended: false
    property bool ready: true
  }

  QtObject {
    id: deferredRegistry
    property bool scanning: true
    property var installedPlugins: ({})
    signal pluginsChanged()
    function resolveEnabledId() { return "" }
    function isEnabled() { return false }
  }

  QtObject {
    id: deferredHost
    property var services: ({ "omarchy.background": fakeBgService })
    property bool pluginReloading: false
    property var pluginRegistry: deferredRegistry
    property var bar: null
    function firstPartyServiceFor(id) {
      return id === "omarchy.background" ? fakeBgService : null
    }
  }

  QtObject {
    id: readyHost
    property var services: ({ "omarchy.background": fakeBgService })
    property bool pluginReloading: false
    property var pluginRegistry: null
    property var bar: ({})
    function firstPartyServiceFor(id) {
      return id === "omarchy.background" ? fakeBgService : null
    }
  }

  BackgroundIntro {
    id: deferredIntro
    host: deferredHost
    onStartupSettledChanged: {
      if (startupSettled && root.readyTriggered && !settleTimer.running) {
        afterReadyTimer.stop()
        // Flapping desktopReady must not start introProc a second time.
        deferredHost.pluginReloading = true
        deferredHost.pluginReloading = false
        settleTimer.start()
      }
    }
  }

  BackgroundIntro {
    id: readyAtLoadIntro
    host: readyHost
  }

  Timer {
    id: beforeReadyTimer
    interval: 200
    running: true
    repeat: false
    onTriggered: {
      root.assertTrue(deferredIntro.startupPending, "fresh login starts with startupPending true")
      root.assertTrue(!deferredIntro.desktopReady, "desktopReady stays false while plugins are scanning and bar is absent")
      root.assertTrue(!deferredIntro.introStarted, "intro does not start before desktopReady on fresh login")
      root.assertTrue(!deferredIntro.startupSettled, "startup does not settle before desktopReady on fresh login")
      root.assertTrue(readyAtLoadIntro.introStarted, "intro starts at load when desktopReady is already true")
      root.assertTrue(readyAtLoadIntro.startupSettled, "startup settles when desktopReady is already true at load")

      // Finishing plugin scanning alone is not enough while bar is still null.
      deferredRegistry.scanning = false
      root.assertTrue(!deferredIntro.desktopReady, "desktopReady stays false until bar is present")
      root.assertTrue(!deferredIntro.introStarted, "intro still waits when bar is absent")

      root.readyTriggered = true
      afterReadyTimer.start()
      deferredHost.bar = ({})
      if (deferredIntro.startupSettled && !settleTimer.running) {
        afterReadyTimer.stop()
        deferredHost.pluginReloading = true
        deferredHost.pluginReloading = false
        settleTimer.start()
      }
    }
  }

  Timer {
    id: afterReadyTimer
    interval: 2000
    repeat: false
    onTriggered: {
      root.fail("deferred login intro did not start and settle within 2000ms after desktopReady became true")
      root.writeResult()
    }
  }

  Timer {
    id: settleTimer
    interval: 200
    repeat: false
    onTriggered: {
      root.assertTrue(deferredIntro.desktopReady, "desktopReady is true after reload flap")
      root.assertTrue(deferredIntro.introStarted, "deferred intro marked started after desktopReady")
      root.assertTrue(deferredIntro.startupSettled, "deferred intro settled after desktopReady")
      root.writeResult()
    }
  }
}
