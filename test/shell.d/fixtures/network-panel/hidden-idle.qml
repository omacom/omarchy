import QtQuick
import Quickshell
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import "mocks"
import "network" as Network

// Verifies that omarchy.network pauses its periodic timers and releases active
// Wi-Fi scanning when the bar is hidden or the session is locked, and resumes
// cleanly on unlock/show.
ShellRoot {
  id: test
  property bool failed: false
  property int checksBefore: 0
  property var listed: ({ values: [NetworkMock.network] })

  Component.onCompleted: Style.reduceMotionOverride = false

  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  QtObject {
    id: mockBar
    property color foreground: Commons.Color.foreground
    property color barForeground: Commons.Color.foreground
    property color urgent: Commons.Color.urgent
    property string fontFamily: Style.font.family
    property string position: "top"
    property int barSize: 24
    property bool vertical: false
    property bool barHidden: false
    property bool sessionLocked: false
    property bool foregroundAnimationEnabled: false
    property var activePopout: null
    function requestPopout(owner) { activePopout = owner }
    function releasePopout(owner) { activePopout = null }
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
    function hideTooltip(target) {}
    function showTooltip(target, text) {}
  }

  Item {
    Network.Panel {
      id: panel
      bar: mockBar
    }
  }

  Timer {
    interval: 250
    running: true
    onTriggered: {
      // 1. activeApSignalPoll pauses when bar is hidden (closed) or locked.
      NetworkMock.wifi.networks = { values: [] }
      Qt.callLater(test.checkSignalPoll)
    }
  }

  function checkSignalPoll() {
    check(panel.testApPoll.running, "activeApSignalPoll runs while bar is visible and unlocked")
    mockBar.barHidden = true
    check(!panel.testApPoll.running, "activeApSignalPoll pauses while bar is hidden and panel is closed")
    mockBar.barHidden = false
    check(panel.testApPoll.running, "activeApSignalPoll resumes when bar becomes visible")
    mockBar.sessionLocked = true
    check(!panel.testApPoll.running, "activeApSignalPoll pauses while session is locked")
    mockBar.sessionLocked = false
    check(panel.testApPoll.running, "activeApSignalPoll resumes on unlock")

    // Restore listed network so signal poll stops cleanly.
    NetworkMock.wifi.networks = listed
    check(!panel.testApPoll.running, "activeApSignalPoll stops once listed signal returns")

    // 2. connectivityPoll pauses while locked and runs one deferred check on unlock.
    NetworkMock.connectivity = NetworkConnectivity.Portal
    check(panel.testPoll.running, "connectivityPoll runs when restricted and unlocked")
    checksBefore = NetworkMock.checks
    mockBar.sessionLocked = true
    check(!panel.testPoll.running, "connectivityPoll pauses when session locks")
    check(NetworkMock.checks === checksBefore, "locking does not recheck connectivity")
    mockBar.sessionLocked = false
    check(panel.testPoll.running, "connectivityPoll resumes on unlock")
    check(NetworkMock.checks === checksBefore + 1, "unlock triggers one immediate connectivity check")
    NetworkMock.connectivity = NetworkConnectivity.Full
    check(!panel.testPoll.running, "connectivityPoll stops when Full connectivity returns")

    // 3. Open panel timers and Wi-Fi scanner pause on lock and resume on unlock.
    panel.open()
    openSettled.start()
  }

  Timer {
    id: openSettled
    interval: 350
    onTriggered: {
      test.check(panel.opened && panel.panelVisibleActive, "network panel opens while unlocked")
      test.check(panel.testBandPoll.running, "bandPoll runs while open and unlocked")
      test.check(panel.testDetailsPoll.running, "detailsPoll runs while open and unlocked")
      test.check(panel.testPhraseTimer.running, "connectionPhraseTimer runs while open and unlocked")
      test.check(NetworkMock.wifi.scannerEnabled, "Wi-Fi scanner enables when panel opens unlocked")

      // Bar hidden while panel is open still allows activeApSignalPoll.
      NetworkMock.wifi.networks = { values: [] }
      mockBar.barHidden = true
      test.check(panel.testApPoll.running, "activeApSignalPoll stays active while panel is open over hidden bar")

      test.checksBefore = NetworkMock.checks
      mockBar.sessionLocked = true
      test.check(!panel.testApPoll.running, "activeApSignalPoll stops on lock even when panel is open")
      test.check(!panel.testBandPoll.running, "bandPoll stops on lock")
      test.check(!panel.testDetailsPoll.running, "detailsPoll stops on lock")
      test.check(!panel.testPhraseTimer.running, "connectionPhraseTimer stops on lock")
      test.check(NetworkMock.wifi.scannerEnabled, "lock does not write scannerEnabled synchronously inside beginLock")
      test.check(NetworkMock.checks === test.checksBefore, "open panel defers refresh while locked")

      // A same-turn lock -> unlock must leave the queued releaseScannerIfLocked
      // callback a no-op once Qt.callLater flushes.
      mockBar.sessionLocked = false
      briefUnlockSettled.start()
    }
  }

  Timer {
    id: briefUnlockSettled
    interval: 50
    onTriggered: {
      test.check(NetworkMock.wifi.scannerEnabled, "unlocking before Qt.callLater flushes keeps Wi-Fi scanner running")
      mockBar.sessionLocked = true
      lockSettled.start()
    }
  }

  Timer {
    id: lockSettled
    interval: 100
    onTriggered: {
      test.check(!NetworkMock.wifi.scannerEnabled, "Wi-Fi scanner stops on the deferred turn while locked")

      // Unlock resumes open panel timers and deferred refresh.
      mockBar.barHidden = false
      NetworkMock.wifi.networks = test.listed
      test.checksBefore = NetworkMock.checks
      mockBar.sessionLocked = false
      test.check(NetworkMock.checks === test.checksBefore + 1, "open panel refreshes once on unlock")
      test.check(panel.testBandPoll.running, "bandPoll resumes on unlock")
      test.check(panel.testDetailsPoll.running, "detailsPoll resumes on unlock")
      test.check(panel.testPhraseTimer.running, "connectionPhraseTimer resumes on unlock")
      unlockSettled.start()
    }
  }

  Timer {
    id: unlockSettled
    interval: 250
    onTriggered: {
      test.check(NetworkMock.wifi.scannerEnabled, "Wi-Fi scanner re-enables after unlock while panel stays open")
      panel.close()
      test.check(!panel.opened && NetworkMock.wifi.scannerEnabled, "close fade still holds the scanner when the session locks")
      mockBar.sessionLocked = true
      test.checksBefore = NetworkMock.checks
      panel.open()
      test.check(NetworkMock.checks === test.checksBefore, "opening panel while locked defers refresh")
      test.check(!panel.testBandPoll.running && !panel.testDetailsPoll.running, "panel opened while locked does not start polling timers")
      lockedOpenSettled.start()
    }
  }

  Timer {
    id: lockedOpenSettled
    interval: 100
    onTriggered: {
      test.check(!NetworkMock.wifi.scannerEnabled, "panel opened while locked does not keep or enable Wi-Fi scanner")
      panel.close()
      lockedClosedSettled.start()
    }
  }

  Timer {
    id: lockedClosedSettled
    interval: 250
    onTriggered: {
      // Opening from a fully closed state while locked must never enable scanning.
      panel.open()
      test.check(NetworkMock.checks === test.checksBefore, "reopening closed panel while locked defers refresh")
      test.check(!NetworkMock.wifi.scannerEnabled, "opening closed panel while locked does not enable Wi-Fi scanner")
      panel.close()
      mockBar.sessionLocked = false
      test.check(NetworkMock.checks === test.checksBefore, "closing while locked cancels the unlock refresh")
      test.check(!NetworkMock.wifi.scannerEnabled, "unlocking after closing does not re-enable Wi-Fi scanner")
      if (!test.failed) console.log("RESULT pass")
      done.start()
    }
  }

  Timer { id: done; interval: 200; onTriggered: Qt.quit() }
}
