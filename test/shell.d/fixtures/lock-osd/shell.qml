import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []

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

  property int lockVisibleTransitions: 0
  property int desktopVisibleTransitions: 0
  readonly property bool desktopShown: Commons.OsdState.opened && !Commons.OsdState.sessionLocked
  onDesktopShownChanged: if (desktopShown) desktopVisibleTransitions += 1

  Item {
    id: lockSurfaceHost
    width: 800
    height: 600

    OsdCard {
      id: lockOsd
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Style.space(67)
      shown: Commons.OsdState.opened && Commons.OsdState.sessionLocked
      visible: shown
      onVisibleChanged: if (visible) root.lockVisibleTransitions += 1
    }
  }

  Timer {
    interval: 1
    running: true
    repeat: false
    onTriggered: {
      try {
        var osdComp = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/osd/Osd.qml", Component.PreferSynchronous)
        if (osdComp.status !== Component.Ready) {
          root.fail("Osd.qml failed to load: " + osdComp.errorString())
          root.writeResult()
          return
        }

        var osd = osdComp.createObject(root)
        if (!osd) {
          root.fail("Osd.qml failed to instantiate: " + osdComp.errorString())
          root.writeResult()
          return
        }

        var lockComp = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/lock/LockView.qml", Component.PreferSynchronous)
        if (lockComp.status !== Component.Ready) {
          root.fail("LockView.qml failed to load: " + lockComp.errorString())
          root.writeResult()
          return
        }

        var lockView = lockComp.createObject(lockSurfaceHost, { width: 800, height: 600, loadBackground: false, z: -1 })
        if (!lockView) {
          root.fail("LockView.qml failed to instantiate: " + lockComp.errorString())
          root.writeResult()
          return
        }

        // Unlocked desktop: arbitrary OSD opens desktop state, lock card stays hidden.
        Commons.OsdState.setSessionLocked(false)
        root.assertTrue(osd.open(JSON.stringify({ icon: "󱓞", message: "Launching Firefox", duration: 2000 })), "unlocked open returns true")
        root.assertTrue(Commons.OsdState.opened, "unlocked OSD opens shared state")
        root.assertTrue(!lockOsd.visible, "lock OSD card stays hidden while unlocked")

        // Locking clears any pre-lock OSD before flipping sessionLocked so it never pulses onto the lock card.
        var lockPulsesBefore = root.lockVisibleTransitions
        Commons.OsdState.setSessionLocked(true)
        root.assertTrue(!Commons.OsdState.opened, "locking clears in-flight pre-lock OSD")
        root.assertTrue(!lockOsd.visible, "lock OSD card stays hidden right after locking")
        root.assertTrue(root.lockVisibleTransitions === lockPulsesBefore, "locking never pulses pre-lock OSD onto lock card")

        // Hardware volume OSD while locked shows on the lock card and never steals input.
        root.assertTrue(osd.open(JSON.stringify({ icon: "volume-high", value: 65, duration: 1200 })), "locked volume open returns true")
        root.assertTrue(Commons.OsdState.opened, "locked volume OSD opens shared state")
        root.assertTrue(lockOsd.visible && lockOsd.opacity === 1, "lock OSD card is visible while locked")
        root.assertTrue(!lockOsd.enabled, "lock OSD card has enabled=false so it never steals focus or hover")
        root.assertTrue(lockOsd.LayoutMirroring.enabled === Commons.I18n.rightToLeft && lockOsd.LayoutMirroring.childrenInherit, "lock OSD card mirrors for right-to-left locales")
        root.assertTrue(lockOsd.width > 0 && lockOsd.height > 0, "lock OSD card has non-zero geometry")
        root.assertTrue(Commons.OsdState.message === "65%" && Commons.OsdState.hasProgress, "lock volume OSD displays 65% progress")

        // Verify the bottom-anchored OSD card does not overlap the centered password field at 800x600.
        var fieldBottom = (lockSurfaceHost.height + lockView.fieldHeight) / 2
        root.assertTrue(lockOsd.y > fieldBottom, "lock OSD card sits below the centered password field (" + lockOsd.y + " > " + fieldBottom + ")")

        // Brightness and keyboard backlight also render on lock.
        osd.open(JSON.stringify({ icon: "brightness", value: 40, duration: 1200 }))
        root.assertTrue(lockOsd.visible && Commons.OsdState.message === "40%", "locked display brightness OSD renders")
        osd.open(JSON.stringify({ icon: "keyboard", value: 80, duration: 1200 }))
        root.assertTrue(lockOsd.visible && Commons.OsdState.message === "80%", "locked keyboard backlight OSD renders")

        // Media and output-switch OSDs strip free text to icon-only on lock.
        osd.open(JSON.stringify({ icon: "media-pause", message: "Secret Track", duration: 1200 }))
        root.assertTrue(lockOsd.visible && Commons.OsdState.message === "", "locked media OSD strips track title")
        osd.open(JSON.stringify({ icon: "volume-high", message: "AirPods Pro", duration: 1200 }))
        root.assertTrue(lockOsd.visible && Commons.OsdState.message === "", "locked output switch strips device name")

        // Disallowed/sticky OSDs are ignored while locked and do not open the card.
        osd.close()
        root.assertTrue(!lockOsd.visible, "close hides lock OSD card")
        root.assertTrue(osd.open(JSON.stringify({ icon: "󱓞", message: "Launching Signal", duration: 2000 })), "disallowed locked payload still returns true")
        root.assertTrue(!Commons.OsdState.opened && !lockOsd.visible, "disallowed OSD does not open on lock")
        osd.open(JSON.stringify({ icon: "volume-high", value: 50, duration: 0 }))
        root.assertTrue(!Commons.OsdState.opened && !lockOsd.visible, "sticky OSD does not open on lock")

        // Unlocking clears any active lock OSD before flipping sessionLocked so OverlayWindow never pulses on unlock.
        osd.open(JSON.stringify({ icon: "volume-muted", value: 0, duration: 1200 }))
        root.assertTrue(lockOsd.visible, "muted OSD is visible before unlock")
        var desktopPulsesBefore = root.desktopVisibleTransitions
        Commons.OsdState.setSessionLocked(false)
        root.assertTrue(!Commons.OsdState.opened && !lockOsd.visible, "unlocking clears active lock OSD")
        root.assertTrue(root.desktopVisibleTransitions === desktopPulsesBefore, "unlocking never pulses lock OSD onto desktop overlay")

        // Auto-hide timer closes the OSD automatically when its duration elapses.
        osd.open(JSON.stringify({ icon: "volume-high", value: 50, duration: 25 }))
        root.assertTrue(Commons.OsdState.opened, "short-duration OSD opens")
        root.testOsd = osd
      } catch (e) {
        root.fail("unexpected exception: " + e)
      }

      expiryCheckTimer.start()
    }
  }

  property var testOsd: null

  Timer {
    id: expiryCheckTimer
    interval: 80
    repeat: false
    onTriggered: {
      root.assertTrue(!Commons.OsdState.opened, "hideTimer closes OSD automatically after duration")
      if (root.testOsd) {
        root.testOsd.open(JSON.stringify({ icon: "volume-high", value: 50, duration: 1200 }))
        root.assertTrue(Commons.OsdState.opened, "OSD open before plugin destruction")
        root.testOsd.destroy()
      }
      destroyCheckTimer.start()
    }
  }

  Timer {
    id: destroyCheckTimer
    interval: 20
    repeat: false
    onTriggered: {
      root.assertTrue(!Commons.OsdState.opened, "destroying Osd plugin closes OsdState")
      root.writeResult()
    }
  }
}
