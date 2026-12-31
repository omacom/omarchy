import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string monitorCallsPath: Quickshell.env("OMARCHY_QML_TEST_MONITOR_CALLS")
  readonly property string audioCallsPath: Quickshell.env("OMARCHY_QML_TEST_AUDIO_CALLS")
  readonly property string airpodsStartsPath: Quickshell.env("OMARCHY_QML_TEST_AIRPODS_STARTS")

  property var failures: []
  property bool finished: false
  property var bluetoothPanel: null
  property var monitorPanel: null
  property var audioPanel: null
  property var elsewhenPanel: null
  property int stage: 0
  property int ticks: 0
  property int monitorCallsBefore: 0
  property int audioCallsBefore: 0
  property int airpodsStartsBefore: 0

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " (expected " + expected + ", got " + actual + ")")
  }

  function lineCount(fileView) {
    fileView.reload()
    var raw = String(fileView.text() || "").trim()
    if (raw === "") return 0
    return raw.split("\n").length
  }

  FileView {
    id: resultFile
    path: root.resultPath
    atomicWrites: true
  }

  FileView {
    id: monitorCallsFile
    path: root.monitorCallsPath
    blockAllReads: true
    printErrors: false
  }

  FileView {
    id: audioCallsFile
    path: root.audioCallsPath
    blockAllReads: true
    printErrors: false
  }

  FileView {
    id: airpodsStartsFile
    path: root.airpodsStartsPath
    blockAllReads: true
    printErrors: false
  }

  // The reader holds this lock for its entire lifetime, including the sleep.
  Process {
    id: readerStopped
    command: ["flock", "-w", "1", root.airpodsStartsPath, "true"]
    onExited: function(code) {
      root.assertEqual(code, 0, "the original AirPods reader exits while locked")
      root.stage = 55
    }
  }

  function finish() {
    if (finished) return
    finished = true
    driverTimer.stop()
    if (bluetoothPanel) bluetoothPanel.close()
    if (monitorPanel) monitorPanel.close()
    if (audioPanel) audioPanel.close()
    if (elsewhenPanel) elsewhenPanel.close()
    resultFile.setText(JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    }))
    exitTimer.start()
  }

  Timer {
    id: exitTimer
    interval: 100
    onTriggered: Qt.quit()
  }

  QtObject {
    id: mockAdapter
    property bool enabled: true
    property bool discovering: false
    property bool pairable: false
  }

  QtObject {
    id: mockAdapterSource
    property var defaultAdapter: mockAdapter
  }

  QtObject {
    id: mockShell
    property bool sessionLocked: false
    property var bar: mockBar
    function firstPartyServiceFor(id) { return null }
    function updateEntryInline(moduleName, settings) {}
  }

  QtObject {
    id: mockBar
    property bool vertical: false
    property string position: "top"
    property bool barHidden: false
    property bool sessionLocked: false
    property int barSize: 28
    property string omarchyPath: root.rootPath
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color barForeground: "white"
    property color background: "black"
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    property var activePopout: null
    property var layoutConfig: null
    property var shell: mockShell
    function barSizeFor(name) { return barSize }
    function popoutAlignOf(key) { return "" }
    function run(command) {}
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function requestPopout(owner) { activePopout = owner }
    function releasePopout(owner) { if (activePopout === owner) activePopout = null }
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
    function switchPanelFrom(owner, dir) { return false }
    function moduleWidgets(name) {
      if (name === "omarchy.bluetooth" && root.bluetoothPanel) return [root.bluetoothPanel]
      return []
    }
  }

  PanelWindow {
    id: barWindow
    visible: true
    implicitWidth: 400
    implicitHeight: 40
    color: "black"

    Item {
      id: barHost
      anchors.fill: parent
    }
  }

  Timer {
    id: driverTimer
    interval: 100
    repeat: true
    onTriggered: root.step()
  }

  function step() {
    ticks++
    if (ticks > 120) {
      fail("timed out at stage " + stage)
      finish()
      return
    }

    if (stage === 0) {
      // 1. Bluetooth panel: pauses discovery + phrases on lock without blocking
      // synchronously, stops adapter inquiry via discoveryStop, and resumes on unlock.
      assertTrue(bluetoothPanel !== null, "bluetooth/Panel.qml mounts")
      if (!bluetoothPanel) { finish(); return }

      bluetoothPanel.open()
      stage = 1
      ticks = 0
      return
    }

    if (stage === 1) {
      if (!bluetoothPanel.phraseTimerRunning || !mockAdapter.discovering) {
        if (ticks >= 20) {
          fail("bluetooth panel did not start discovery and phrases when opened unlocked")
          finish()
        }
        return
      }
      assertEqual(bluetoothPanel.owesDiscoveryStop, true, "bluetooth owns discovery stop after starting scan")

      // Lock pauses discoveryRetry and phrases synchronously while deferring
      // the BlueZ StopDiscovery write through discoveryStop.
      mockBar.sessionLocked = true
      assertEqual(bluetoothPanel.discoveryRetryRunning, false, "bluetooth discoveryRetry stops on lock")
      assertEqual(bluetoothPanel.phraseTimerRunning, false, "bluetooth phraseTimer stops on lock")
      assertEqual(bluetoothPanel.discoveryStopRunning, true, "bluetooth arms discoveryStop on lock")
      assertEqual(mockAdapter.discovering, true, "bluetooth does not write StopDiscovery synchronously on lock")

      // Brief lock -> unlock cancels discoveryStop without disturbing the scan.
      mockBar.sessionLocked = false
      assertEqual(bluetoothPanel.discoveryStopRunning, false, "brief lock/unlock cancels discoveryStop")
      assertEqual(mockAdapter.discovering, true, "brief lock/unlock keeps active scan running")

      // Sustained lock lets discoveryStop end BlueZ inquiry.
      mockBar.sessionLocked = true
      stage = 2
      ticks = 0
      return
    }

    if (stage === 2) {
      if (mockAdapter.discovering) {
        if (ticks >= 20) {
          fail("bluetooth discoveryStop did not stop adapter discovery while locked")
          finish()
        }
        return
      }
      assertEqual(bluetoothPanel.owesDiscoveryStop, false, "bluetooth clears discovery debt once stopped")
      assertEqual(bluetoothPanel.discoveryStopRunning, false, "bluetooth discoveryStop stops once inquiry ends")

      // Unlock resumes discovery and phrases while panel stays open.
      mockBar.sessionLocked = false
      assertEqual(bluetoothPanel.discoveryRetryRunning, true, "bluetooth restarts discoveryRetry on unlock")
      assertEqual(bluetoothPanel.phraseTimerRunning, true, "bluetooth resumes phraseTimer on unlock")
      stage = 25
      ticks = 0
      return
    }

    if (stage === 25) {
      if (!mockAdapter.discovering) {
        if (ticks >= 10) {
          fail("bluetooth did not resume discovery on unlock")
          finish()
        }
        return
      }
      assertEqual(mockAdapter.discovering, true, "bluetooth resumes discovery on unlock")

      // Opening while locked must never start discovery or phrases.
      bluetoothPanel.close()
      mockAdapter.discovering = false
      bluetoothPanel.owesDiscoveryStop = false
      mockBar.sessionLocked = true
      bluetoothPanel.open()
      assertEqual(bluetoothPanel.discoveryRetryRunning, false, "bluetooth opened while locked does not start discoveryRetry")
      assertEqual(mockAdapter.discovering, false, "bluetooth opened while locked leaves adapter idle")
      assertEqual(bluetoothPanel.phraseTimerRunning, false, "bluetooth opened while locked does not run phrases")
      bluetoothPanel.close()
      mockBar.sessionLocked = false
      assertEqual(mockAdapter.discovering, false, "unlocking after closing bluetooth does not start discovery")

      // 2. Monitor panel: pauses 5s state poll on lock and refreshes once immediately on unlock.
      assertTrue(monitorPanel !== null, "monitor/Panel.qml mounts")
      if (!monitorPanel) { finish(); return }
      monitorPanel.open()
      stage = 3
      ticks = 0
      return
    }

    if (stage === 3) {
      if (!monitorPanel.pollTimerRunning || lineCount(monitorCallsFile) < 1) {
        if (ticks >= 20) {
          fail("monitor panel did not start polling when opened unlocked")
          finish()
        }
        return
      }
      mockBar.sessionLocked = true
      assertEqual(monitorPanel.pollTimerRunning, false, "monitor pollTimer stops on lock")
      monitorCallsBefore = lineCount(monitorCallsFile)

      // Unlock must trigger an immediate deferred refresh well before the 5s poll interval.
      mockBar.sessionLocked = false
      assertEqual(monitorPanel.pollTimerRunning, true, "monitor pollTimer resumes on unlock")
      stage = 4
      ticks = 0
      return
    }

    if (stage === 4) {
      if (lineCount(monitorCallsFile) <= monitorCallsBefore) {
        if (ticks >= 15) {
          fail("monitor panel did not run deferred refresh within 1.5s of unlock")
          finish()
        }
        return
      }
      monitorPanel.close()
      mockBar.sessionLocked = true
      monitorCallsBefore = lineCount(monitorCallsFile)
      monitorPanel.open()
      assertEqual(monitorPanel.pollTimerRunning, false, "monitor opened while locked does not start pollTimer")
      stage = 45
      ticks = 0
      return
    }

    if (stage === 45) {
      // Wait past any async child-process launch so a stray omarchy-monitor-state
      // spawn while open and locked would be recorded in the call log.
      if (ticks < 4) return
      assertEqual(lineCount(monitorCallsFile), monitorCallsBefore, "monitor opened while locked spawns no state reads")
      monitorPanel.close()
      mockBar.sessionLocked = false
      stage = 46
      ticks = 0
      return
    }

    if (stage === 46) {
      if (ticks < 3) return
      assertEqual(lineCount(monitorCallsFile), monitorCallsBefore, "unlocking after closing monitor spawns no deferred state reads")

      // 3. Audio panel: pauses availability polling on lock and resumes on unlock.
      assertTrue(audioPanel !== null, "audio/Panel.qml mounts")
      if (!audioPanel) { finish(); return }
      // A VM without a microphone still has a typed PipeWire dummy output.
      if (!audioPanel.inputPeakNode) audioPanel.inputPeakNode = audioPanel.sink
      audioPanel.open()
      stage = 5
      ticks = 0
      return
    }

    if (stage === 5) {
      if (!audioPanel.availabilityPollRunning || lineCount(audioCallsFile) < 2
          || lineCount(airpodsStartsFile) < 1 || audioPanel.airpodsState.mode !== "anc") {
        if (ticks >= 20) {
          fail("audio panel did not start availability polling and AirPods link when opened unlocked")
          finish()
        }
        return
      }
      assertEqual(audioPanel.inputPeakEnabled, true, "audio monitors a live PipeWire node before lock")
      mockBar.sessionLocked = true
      assertEqual(audioPanel.inputPeakEnabled, false, "audio stops monitoring on lock")
      assertEqual(audioPanel.availabilityPollRunning, false, "audio availabilityPoll stops on lock")
      assertEqual(audioPanel.airpodsState.mode, undefined, "audio airpodsLink clears state and stops on lock")
      audioCallsBefore = lineCount(audioCallsFile)
      airpodsStartsBefore = lineCount(airpodsStartsFile)

      stage = 54
      readerStopped.running = true
      return
    }

    if (stage === 55) {
      mockBar.sessionLocked = false
      assertEqual(audioPanel.inputPeakEnabled, true, "audio resumes monitoring after unlock")
      assertEqual(audioPanel.availabilityPollRunning, true, "audio availabilityPoll resumes on unlock")
      stage = 6
      ticks = 0
      return
    }

    if (stage === 6) {
      if (lineCount(audioCallsFile) < audioCallsBefore + 2
          || lineCount(airpodsStartsFile) <= airpodsStartsBefore
          || audioPanel.airpodsState.mode !== "anc") {
        if (ticks >= 15) {
          fail("audio panel did not refresh availability and restart omarchy-audio-airpods within 1.5s of unlock")
          finish()
        }
        return
      }
      audioPanel.close()
      assertEqual(audioPanel.inputPeakEnabled, false, "audio stops monitoring on close")
      mockBar.sessionLocked = true
      audioCallsBefore = lineCount(audioCallsFile)
      airpodsStartsBefore = lineCount(airpodsStartsFile)
      audioPanel.open()
      assertEqual(audioPanel.inputPeakEnabled, false, "opening audio while locked leaves monitoring off")
      assertEqual(audioPanel.availabilityPollRunning, false, "audio opened while locked does not start availabilityPoll")
      stage = 65
      ticks = 0
      return
    }

    if (stage === 65) {
      // Wait past any async child-process launch so a stray availability or
      // AirPods spawn while open and locked would be recorded in the call logs.
      if (ticks < 4) return
      assertEqual(lineCount(audioCallsFile), audioCallsBefore, "audio opened while locked spawns no availability probes")
      assertEqual(lineCount(airpodsStartsFile), airpodsStartsBefore, "audio opened while locked spawns no AirPods link")
      audioPanel.close()
      mockBar.sessionLocked = false
      stage = 66
      ticks = 0
      return
    }

    if (stage === 66) {
      if (ticks < 3) return
      assertEqual(lineCount(audioCallsFile), audioCallsBefore, "unlocking after closing audio spawns no availability probes")
      assertEqual(lineCount(airpodsStartsFile), airpodsStartsBefore, "unlocking after closing audio spawns no AirPods link")

      // 4. Elsewhen panel: pauses 1s clock, 5m refresh, 15m facts, and globe visibility on lock.
      assertTrue(elsewhenPanel !== null, "elsewhen/Panel.qml mounts")
      if (!elsewhenPanel) { finish(); return }
      elsewhenPanel.open()
      stage = 7
      ticks = 0
      return
    }

    if (stage === 7) {
      if (!elsewhenPanel.clockTimerRunning) {
        if (ticks >= 20) {
          fail("elsewhen panel did not start clockTimer when opened unlocked")
          finish()
        }
        return
      }
      assertEqual(elsewhenPanel.refreshTimerRunning, true, "elsewhen refreshTimer runs while open unlocked")
      assertEqual(elsewhenPanel.factsTimerRunning, true, "elsewhen factsTimer runs while open unlocked")
      elsewhenPanel.setGlobeMode(true, false)
      stage = 8
      ticks = 0
      return
    }

    if (stage === 8) {
      if (!elsewhenPanel.globeLoader || !elsewhenPanel.globeLoader.item?.visible) {
        if (ticks >= 20) {
          fail("elsewhen globeLoader did not become visible in globe mode")
          finish()
        }
        return
      }
      mockBar.sessionLocked = true
      assertEqual(elsewhenPanel.clockTimerRunning, false, "elsewhen clockTimer stops on lock")
      assertEqual(elsewhenPanel.refreshTimerRunning, false, "elsewhen refreshTimer stops on lock")
      assertEqual(elsewhenPanel.factsTimerRunning, false, "elsewhen factsTimer stops on lock")
      assertEqual(elsewhenPanel.globeLoader.item.visible, false, "the loaded globe hides on lock")
      elsewhenPanel.nowMs = 0

      mockBar.sessionLocked = false
      assertEqual(elsewhenPanel.clockTimerRunning, true, "elsewhen clockTimer resumes on unlock")
      assertEqual(elsewhenPanel.refreshTimerRunning, true, "elsewhen refreshTimer resumes on unlock")
      assertEqual(elsewhenPanel.factsTimerRunning, true, "elsewhen factsTimer resumes on unlock")
      assertEqual(elsewhenPanel.globeLoader.item.visible, true, "the loaded globe returns on unlock")
      assertTrue(elsewhenPanel.nowMs > 0, "unlock immediately resyncs the clock")

      elsewhenPanel.close()
      mockBar.sessionLocked = true
      elsewhenPanel.open()
      assertEqual(elsewhenPanel.clockTimerRunning, false, "elsewhen opened while locked does not start clockTimer")
      assertEqual(elsewhenPanel.refreshTimerRunning, false, "elsewhen opened while locked does not start refreshTimer")
      assertEqual(elsewhenPanel.factsTimerRunning, false, "elsewhen opened while locked does not start factsTimer")
      elsewhenPanel.close()
      mockBar.sessionLocked = false
      finish()
    }
  }

  Component.onCompleted: {
    Style.reduceMotionOverride = true

    var btComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/panels/bluetooth/Panel.qml", Component.PreferSynchronous)
    assertEqual(btComp.status, Component.Ready, "bluetooth/Panel.qml compiles: " + btComp.errorString())
    if (btComp.status === Component.Ready) {
      bluetoothPanel = btComp.createObject(barHost, { bar: mockBar, adapterSource: mockAdapterSource })
    }

    var monComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/panels/monitor/Panel.qml", Component.PreferSynchronous)
    assertEqual(monComp.status, Component.Ready, "monitor/Panel.qml compiles: " + monComp.errorString())
    if (monComp.status === Component.Ready) {
      monitorPanel = monComp.createObject(barHost, { bar: mockBar })
    }

    var audioComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/panels/audio/Panel.qml", Component.PreferSynchronous)
    assertEqual(audioComp.status, Component.Ready, "audio/Panel.qml compiles: " + audioComp.errorString())
    if (audioComp.status === Component.Ready) {
      audioPanel = audioComp.createObject(barHost, { bar: mockBar, airpodsAddressOverride: "AA:BB:CC:DD:EE:FF" })
    }

    var elseComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/panels/elsewhen/Panel.qml", Component.PreferSynchronous)
    assertEqual(elseComp.status, Component.Ready, "elsewhen/Panel.qml compiles: " + elseComp.errorString())
    if (elseComp.status === Component.Ready) {
      elsewhenPanel = elseComp.createObject(barHost, { bar: mockBar })
    }

    driverTimer.start()
  }
}
