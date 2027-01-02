import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import qs.Commons
import qs.Ui
import "services"

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string batteryCallsPath: Quickshell.env("OMARCHY_QML_TEST_BATTERY_CALLS")
  readonly property string profileSetCallsPath: Quickshell.env("OMARCHY_QML_TEST_PROFILE_SET_CALLS")
  readonly property string dpmsStatePath: Quickshell.env("OMARCHY_QML_TEST_DPMS_STATE")
  readonly property string dpmsCallsPath: Quickshell.env("OMARCHY_QML_TEST_DPMS_CALLS")

  property var failures: []
  property bool finished: false
  property var batterySvc: null
  property var voiceItem: null
  property var powerPanel: null
  property var tailscalePanel: null
  property var dockWindow: null
  property int stage: 0
  property int ticks: 0
  property int callsBeforeHidden: 0
  property int profileSetBeforeSwitch: 0
  property int refreshCallsBeforeSwitch: 0
  property int dpmsCallsBeforeOff: 0

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " (expected " + expected + ", got " + actual + ")")
  }

  function findDescendant(node, predicate, seen) {
    if (!node) return null
    if (!seen) seen = []
    if (seen.indexOf(node) !== -1) return null
    seen.push(node)
    if (predicate(node)) return node
    var lists = []
    if (node.children) lists.push(node.children)
    if (node.resources) lists.push(node.resources)
    if (node.data) lists.push(node.data)
    if (node.contentItem && node.contentItem.length !== undefined) lists.push(node.contentItem)
    else if (node.contentItem) lists.push([node.contentItem])
    for (var i = 0; i < lists.length; i++) {
      for (var j = 0; j < lists[i].length; j++) {
        var hit = findDescendant(lists[i][j], predicate, seen)
        if (hit) return hit
      }
    }
    return null
  }

  function batteryCallCount() {
    batteryCallsFile.reload()
    var raw = (batteryCallsFile.text() || "").trim()
    return raw ? raw.split(/\r?\n/).length : 0
  }

  function profileSetCallCount() {
    profileSetCallsFile.reload()
    var raw = (profileSetCallsFile.text() || "").trim()
    return raw ? raw.split(/\r?\n/).length : 0
  }

  function dpmsCallCount() {
    dpmsCallsFile.reload()
    var raw = (dpmsCallsFile.text() || "").trim()
    return raw ? raw.split(/\r?\n/).length : 0
  }

  function finish() {
    if (finished) return
    finished = true
    driverTimer.stop()
    if (powerPanel) powerPanel.close()
    if (tailscalePanel) tailscalePanel.close()
    if (voiceItem) voiceItem.close()
    if (dockWindow) dockWindow.visible = false
    barWindow.visible = false
    Style.reduceMotionOverride = null
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    })
    if (resultPath) resultFile.setText(payload)
  }

  FileView {
    id: resultFile
    path: root.resultPath
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: batteryCallsFile
    path: root.batteryCallsPath
    blockAllReads: true
    printErrors: false
  }

  FileView {
    id: profileSetCallsFile
    path: root.profileSetCallsPath
    blockAllReads: true
    printErrors: false
  }

  FileView {
    id: dpmsStateFile
    path: root.dpmsStatePath
    blockAllReads: true
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: dpmsCallsFile
    path: root.dpmsCallsPath
    blockAllReads: true
    printErrors: false
  }

  Process {
    id: wakeInputProc
    command: ["wtype", "-k", "Shift_L"]
  }

  QtObject {
    id: mockBatteryService
    property bool screenOn: true
    property bool lastOnBattery: false
    property string activePowerProfile: "balanced"
    property int chargeLimitSignals: 0
    property int refreshPowerProfileCalls: 0
    property var usage: ({})
    function isDischarging() { return false }
    function refreshPowerProfile() { refreshPowerProfileCalls++ }
  }

  QtObject {
    id: mockPowerDevice
    property bool isPresent: true
    property int state: UPowerDeviceState.Charging
    property real percentage: 0.6
    property real changeRate: 15.0
    property int timeToFull: 1800
    property int timeToEmpty: 0
  }

  QtObject {
    id: mockPowerSource
    property var displayDevice: mockPowerDevice
    property bool onBattery: false
  }

  PluginFirstPartyServiceApi {
    id: scopedBatteryProxy
    ownerPluginId: "omarchy.voice"
    serviceId: "omarchy.battery"
    screenOn: mockBatteryService.screenOn !== false
    activePowerProfile: String(mockBatteryService.activePowerProfile || "")
    chargeLimitSignals: mockBatteryService.chargeLimitSignals
    _refreshPowerProfile: function() { mockBatteryService.refreshPowerProfile() }
  }

  PluginFirstPartyServiceApi {
    id: scopedMediaProxy
    ownerPluginId: "user.bar"
    serviceId: "omarchy.media"
    _refreshPowerProfile: function() { mockBatteryService.refreshPowerProfile() }
  }

  PluginShellApi {
    id: scopedVoiceShell
    pluginId: "omarchy.voice"
    sessionLocked: mockShell.sessionLocked
    _firstPartyServiceLookup: function(id) {
      return id === "omarchy.battery" ? scopedBatteryProxy : null
    }
  }

  PluginShellApi {
    id: scopedPowerShell
    pluginId: "user.power"
    sessionLocked: mockShell.sessionLocked
    _firstPartyServiceLookup: function(id) {
      return id === "omarchy.battery" ? scopedBatteryProxy : null
    }
  }

  PluginShellApi {
    id: scopedTailscaleShell
    pluginId: "user.tailscale"
    sessionLocked: mockShell.sessionLocked
    _firstPartyServiceLookup: function(id) {
      return id === "omarchy.battery" ? scopedBatteryProxy : null
    }
  }

  PluginShellApi {
    id: scopedBatteryOnlyShell
    pluginId: "user.power.legacy"
    _firstPartyServiceLookup: function(id) {
      return id === "omarchy.battery" ? scopedBatteryProxy : null
    }
  }

  PluginBarApi {
    id: clonedPowerBarApi
    pluginId: "user.power"
    moduleName: "user.power"
    shell: scopedBatteryOnlyShell
    foreground: "white"
    barForeground: "white"
    background: "black"
    urgent: "red"
    fontFamily: "monospace"
    position: "top"
    vertical: false
    barHidden: false
    sessionLocked: mockShell.sessionLocked
    barSize: 28
    foregroundAnimationEnabled: false
    _requestPopout: function(owner) { activePopout = owner }
    _releasePopout: function(owner) { if (activePopout === owner) activePopout = null }
  }

  QtObject {
    id: scopedBarWithoutLock
    property bool vertical: false
    property string position: "top"
    property bool barHidden: false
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
    property var shell: scopedPowerShell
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
  }

  PluginBarStateApi {
    id: scopedDockBar
    ownerPluginId: "user.dock"
    position: "top"
    barSize: 28
  }

  PluginShellApi {
    id: scopedDockShell
    pluginId: "user.dock"
    bar: scopedDockBar
    sessionLocked: mockShell.sessionLocked
    _firstPartyServiceLookup: function(id) {
      return id === "omarchy.battery" ? scopedBatteryProxy : null
    }
  }

  QtObject {
    id: mockShell
    property bool sessionLocked: false
    property bool startupDeferring: true
    property var bar: mockBar
    function firstPartyServiceFor(id) {
      if (id === "omarchy.battery") return mockBatteryService
      return null
    }
    function updateEntryInline(moduleName, settings) {}
  }

  QtObject {
    id: mockBar
    property bool vertical: false
    property string position: "top"
    property bool barHidden: false
    property bool sessionLocked: mockShell.sessionLocked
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
  }

  ListModel {
    id: dockItemsModel
    ListElement { key: "test-app" }
  }

  QtObject {
    id: mockDock
    property var shell: mockShell
    property var appLibrary: null
    property string position: "bottom"
    property bool vertical: false
    property bool inBar: false
    property string visibility: "always"
    property string background: "glassy"
    property var itemModel: dockItemsModel
    property bool appLaunching: true
    property var moveScreen: null
    property string moveEdge: ""
    property int moveSlotSize: 0
    property string layout: "tiling"
    readonly property var modes: []
    function isFloating(wsId) { return true }
    function itemFor(key) { return { key: key, pinned: true, windows: [] } }
    function isLaunching(key) { return appLaunching && key === "test-app" }
    function iconFor(item) { return "" }
    function entryFor(item) { return null }
    function activate(item) {}
    function launch(item) {}
    function newWindow(item) {}
    function quit(item) {}
    function keepInDock(item) {}
    function removeFromDock(item) {}
    function setPinned(key, pinned) {}
    function pinAt(key, index) {}
    function moveItem(from, to) {}
    function openApps() {}
    function readMode(key) { return "" }
    function positionBottom() {}
    function positionLeft() {}
    function positionRight() {}
    function positionTop() {}
    function visibilityAlways() {}
    function visibilityFirstApp() {}
    function visibilityHidden() {}
    function backgroundAuto() {}
    function backgroundClear() {}
    function backgroundGlassy() {}
    function layoutFloating() {}
    function layoutScrolling() {}
    function layoutTiling() {}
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
      // 1. Voice HUD: FrameAnimation and keyCaps infinite pulse must pause on
      // screen off and stop permanently on close even though close keeps keys.
      assertTrue(voiceItem !== null, "Voice.qml mounts")
      if (!voiceItem) { finish(); return }

      voiceItem.applyState(JSON.stringify({
        active: true,
        phase: "listening",
        keys: ["Super", "V"],
        your_turn: true
      }))
      assertEqual(voiceItem.opened, true, "Voice HUD opens")
      assertEqual(voiceItem.hudFrameRunning, true, "Voice HUD FrameAnimation runs while open and screen on")
      assertEqual(voiceItem.keyCapsPulseRunning, true, "Voice keyCaps pulse runs while open and screen on")

      mockBatteryService.screenOn = false
      assertEqual(voiceItem.hudFrameRunning, false, "Voice HUD FrameAnimation pauses when screen is off")
      assertEqual(voiceItem.keyCapsPulseRunning, false, "Voice keyCaps pulse pauses when screen is off")

      mockBatteryService.screenOn = true
      assertEqual(voiceItem.hudFrameRunning, true, "Voice HUD FrameAnimation resumes when screen returns")
      assertEqual(voiceItem.keyCapsPulseRunning, true, "Voice keyCaps pulse resumes when screen returns")

      voiceItem.close()
      assertEqual(voiceItem.opened, false, "Voice HUD closes")
      assertTrue(voiceItem.keys.length > 0 && voiceItem.yourTurn, "Voice close preserves keys and yourTurn for zoom-out")
      assertEqual(voiceItem.hudFrameRunning, false, "Voice HUD FrameAnimation stops on close")
      assertEqual(voiceItem.keyCapsPulseRunning, false, "Voice keyCaps pulse stops on close even with preserved keys")

      // 2. Power panel: charging pulse, 5s refresh timer, and phrase timer must
      // stop on screen off, lock, and close, and defer refreshes while hidden.
      assertTrue(powerPanel !== null, "power/Panel.qml mounts")
      if (!powerPanel) { finish(); return }
      powerPanel.open()
      stage = 1
      ticks = 0
      return
    }

    if (stage === 1) {
      if (!powerPanel.chargingPulseRunning) return
      assertEqual(powerPanel.chargingPulseRunning, true, "power charging pulse runs while charging, open, and screen on")
      assertEqual(powerPanel.refreshTimerRunning, true, "power 5s refresh timer runs while open and screen on")
      assertEqual(powerPanel.phraseTimerRunning, true, "power phrase timer runs while open and screen on")

      var barFill = findDescendant(powerPanel, function(n) { return ("chargingPulseRunning" in n) && ("batteryBarFill" in n) })
      assertTrue(barFill !== null && barFill.batteryBarFill !== null, "power panel exposes batteryBarFill")

      // Screen off while panel remains open
      mockBatteryService.screenOn = false
      assertEqual(powerPanel.chargingPulseRunning, false, "power charging pulse stops immediately on screen off")
      assertEqual(powerPanel.refreshTimerRunning, false, "power refresh timer stops on screen off")
      assertEqual(powerPanel.phraseTimerRunning, false, "power phrase timer stops on screen off")
      assertEqual(powerPanel.refreshDeferredWhileHidden, true, "power marks refresh deferred when display turns off while open")
      if (barFill && barFill.batteryBarFill) {
        assertEqual(barFill.batteryBarFill.opacity, 1.0, "power barFill opacity resets to 1.0 on stop")
      }
      callsBeforeHidden = batteryCallCount()

      // Screen back on triggers one deferred refresh and resumes animations
      mockBatteryService.screenOn = true
      assertEqual(powerPanel.chargingPulseRunning, true, "power charging pulse resumes when screen returns")
      assertEqual(powerPanel.refreshTimerRunning, true, "power refresh timer resumes when screen returns")
      assertEqual(powerPanel.phraseTimerRunning, true, "power phrase timer resumes when screen returns")
      assertEqual(powerPanel.refreshDeferredWhileHidden, false, "power clears deferred refresh once display returns")

      // Session lock stops animations and timers
      mockShell.sessionLocked = true
      assertEqual(powerPanel.chargingPulseRunning, false, "power charging pulse stops when session locks")
      assertEqual(powerPanel.refreshTimerRunning, false, "power refresh timer stops when session locks")
      assertEqual(powerPanel.phraseTimerRunning, false, "power phrase timer stops when session locks")
      mockShell.sessionLocked = false
      assertEqual(powerPanel.chargingPulseRunning, true, "power charging pulse resumes on unlock")

      // Closing stops pulse immediately (no alwaysRunToEnd tail)
      powerPanel.close()
      assertEqual(powerPanel.chargingPulseRunning, false, "power charging pulse stops immediately on close")
      assertEqual(powerPanel.refreshTimerRunning, false, "power refresh timer stops on close")
      assertEqual(powerPanel.phraseTimerRunning, false, "power phrase timer stops on close")
      assertEqual(powerPanel.refreshDeferredWhileHidden, false, "power clears deferred refresh on close")
      if (barFill && barFill.batteryBarFill) {
        assertEqual(barFill.batteryBarFill.opacity, 1.0, "power barFill opacity resets to 1.0 on close")
      }

      // Opening while locked defers refresh without spawning until unlock
      mockShell.sessionLocked = true
      stage = 2
      ticks = 0
      return
    }

    if (stage === 2) {
      // Wait for any in-flight batteryProc from stage 1 to finish before checking locked open.
      if (ticks < 3) return
      callsBeforeHidden = batteryCallCount()
      powerPanel.open()
      assertEqual(powerPanel.chargingPulseRunning, false, "power charging pulse stays stopped when opened while locked")
      assertEqual(powerPanel.refreshDeferredWhileHidden, true, "power defers refresh when opened while locked")
      stage = 3
      ticks = 0
      return
    }

    if (stage === 3) {
      if (ticks < 3) return
      assertEqual(batteryCallCount(), callsBeforeHidden, "power spawns no battery status refresh while opened under lock")
      mockShell.sessionLocked = false
      assertEqual(powerPanel.chargingPulseRunning, true, "power charging pulse starts when locked-open panel unlocks")
      assertEqual(powerPanel.refreshDeferredWhileHidden, false, "power clears deferred refresh on unlock")
      stage = 4
      ticks = 0
      return
    }

    if (stage === 4) {
      // Must observe the immediate deferred refresh well before the 5s refreshTimer can fire.
      if (batteryCallCount() < callsBeforeHidden + 1) {
        if (ticks >= 15) {
          fail("power did not run immediate deferred battery refresh after unlock (calls=" + batteryCallCount() + ", before=" + callsBeforeHidden + ")")
          finish()
        }
        return
      }
      assertEqual(batteryCallCount(), callsBeforeHidden + 1, "power runs one immediate deferred battery refresh after unlock")

      // Cloned power panel facade (PluginShellApi + PluginFirstPartyServiceApi):
      // activePowerProfile, chargeLimitSignals, screenOn, and refreshPowerProfile()
      // must all work without TypeError or missing-signal warnings.
      mockBar.shell = scopedPowerShell
      assertEqual(powerPanel.batteryService, scopedBatteryProxy, "cloned power panel receives PluginFirstPartyServiceApi battery proxy")
      assertEqual(typeof powerPanel.batteryService.refreshPowerProfile, "function", "battery proxy exposes refreshPowerProfile()")

      var callsBeforeNoop = mockBatteryService.refreshPowerProfileCalls
      scopedMediaProxy.refreshPowerProfile()
      assertEqual(mockBatteryService.refreshPowerProfileCalls, callsBeforeNoop, "non-battery proxy refreshPowerProfile() is a no-op")

      mockBatteryService.activePowerProfile = "power-saver"
      assertEqual(powerPanel.activeProfile, "power-saver", "cloned power panel tracks activePowerProfile through battery proxy")

      refreshCallsBeforeSwitch = mockBatteryService.refreshPowerProfileCalls
      profileSetBeforeSwitch = profileSetCallCount()
      powerPanel.setProfile("performance")
      stage = 5
      ticks = 0
      return
    }

    if (stage === 5) {
      if (mockBatteryService.refreshPowerProfileCalls < refreshCallsBeforeSwitch + 1) {
        if (ticks >= 20) {
          fail("cloned power panel profile switch did not invoke battery proxy refreshPowerProfile() (calls="
            + mockBatteryService.refreshPowerProfileCalls + ", before=" + refreshCallsBeforeSwitch
            + ", profileSetCalls=" + profileSetCallCount() + ")")
          finish()
        }
        return
      }
      assertEqual(profileSetCallCount(), profileSetBeforeSwitch + 1, "cloned power panel ran omarchy-powerprofiles-set")
      assertEqual(mockBatteryService.refreshPowerProfileCalls, refreshCallsBeforeSwitch + 1, "cloned power panel invoked battery proxy refreshPowerProfile() after profile switch")

      // Verify chargeLimitSignals and screenOn through PluginFirstPartyServiceApi
      mockBatteryService.screenOn = false
      assertEqual(powerPanel.chargingPulseRunning, false, "cloned power panel pauses charging pulse on screen off via proxy")
      powerPanel.refreshDeferredWhileHidden = false
      mockBatteryService.chargeLimitSignals++
      assertEqual(powerPanel.refreshDeferredWhileHidden, true, "cloned power panel receives chargeLimitSignalsChanged via battery proxy")
      mockBatteryService.screenOn = true
      assertEqual(powerPanel.chargingPulseRunning, true, "cloned power panel resumes charging pulse on screen on via proxy")
      assertEqual(powerPanel.refreshDeferredWhileHidden, false, "cloned power panel clears deferred refresh once screen returns")

      // Verify session lock pauses cloned power panel under PluginBarApi (built-in bar,
      // testing bar.sessionLocked even when bar.shell.sessionLocked is false) and under
      // a bar facade without bar.sessionLocked (testing bar.shell.sessionLocked).
      powerPanel.bar = clonedPowerBarApi
      assertEqual(clonedPowerBarApi.shell.sessionLocked, false, "legacy shell facade keeps sessionLocked=false")
      mockShell.sessionLocked = true
      assertEqual(powerPanel.displayActive, false, "cloned power panel displayActive stops on lock via PluginBarApi")
      assertEqual(powerPanel.chargingPulseRunning, false, "cloned power panel pauses charging pulse on lock via PluginBarApi")
      assertEqual(powerPanel.refreshTimerRunning, false, "cloned power panel pauses 5s refresh timer on lock via PluginBarApi")
      assertEqual(powerPanel.phraseTimerRunning, false, "cloned power panel pauses phrase timer on lock via PluginBarApi")
      mockShell.sessionLocked = false
      assertEqual(powerPanel.displayActive, true, "cloned power panel displayActive resumes on unlock via PluginBarApi")
      assertEqual(powerPanel.chargingPulseRunning, true, "cloned power panel resumes charging pulse on unlock via PluginBarApi")

      assertEqual("sessionLocked" in scopedBarWithoutLock, false, "scopedBarWithoutLock omits bar.sessionLocked")
      scopedBarWithoutLock.shell = scopedPowerShell
      powerPanel.bar = scopedBarWithoutLock
      mockShell.sessionLocked = true
      assertEqual(powerPanel.displayActive, false, "cloned power panel pauses displayActive on lock via bar.shell.sessionLocked")
      assertEqual(powerPanel.chargingPulseRunning, false, "cloned power panel pauses charging pulse on lock without bar.sessionLocked")
      assertEqual(powerPanel.refreshTimerRunning, false, "cloned power panel pauses 5s refresh timer on lock without bar.sessionLocked")
      assertEqual(powerPanel.phraseTimerRunning, false, "cloned power panel pauses phrase timer on lock without bar.sessionLocked")
      assertEqual(powerPanel.refreshDeferredWhileHidden, true, "cloned power panel defers refresh on lock without bar.sessionLocked")
      powerPanel.close()
      stage = 6
      ticks = 0
      return
    }

    if (stage === 6) {
      // Wait for any in-flight batteryProc from stage 5 to settle, then open
      // the cloned power panel while locked without bar.sessionLocked.
      if (ticks < 3) return
      callsBeforeHidden = batteryCallCount()
      powerPanel.open()
      assertEqual(powerPanel.displayActive, false, "cloned power panel stays inactive when opened locked without bar.sessionLocked")
      assertEqual(powerPanel.chargingPulseRunning, false, "cloned power panel keeps charging pulse stopped when opened locked without bar.sessionLocked")
      assertEqual(powerPanel.refreshTimerRunning, false, "cloned power panel keeps 5s refresh timer stopped when opened locked without bar.sessionLocked")
      assertEqual(powerPanel.refreshDeferredWhileHidden, true, "cloned power panel defers refresh when opened locked without bar.sessionLocked")
      stage = 7
      ticks = 0
      return
    }

    if (stage === 7) {
      if (ticks < 3) return
      assertEqual(batteryCallCount(), callsBeforeHidden, "cloned power panel spawns no omarchy-battery-status while locked without bar.sessionLocked")
      mockShell.sessionLocked = false
      assertEqual(powerPanel.displayActive, true, "cloned power panel becomes active on unlock without bar.sessionLocked")
      assertEqual(powerPanel.chargingPulseRunning, true, "cloned power panel starts charging pulse on unlock without bar.sessionLocked")
      assertEqual(powerPanel.refreshTimerRunning, true, "cloned power panel starts 5s refresh timer on unlock without bar.sessionLocked")
      assertEqual(powerPanel.refreshDeferredWhileHidden, false, "cloned power panel clears deferred refresh on unlock without bar.sessionLocked")
      stage = 8
      ticks = 0
      return
    }

    if (stage === 8) {
      if (batteryCallCount() < callsBeforeHidden + 1) {
        if (ticks >= 15) {
          fail("cloned power panel did not run deferred battery refresh after unlock (calls="
            + batteryCallCount() + ", before=" + callsBeforeHidden + ")")
          finish()
        }
        return
      }
      assertEqual(batteryCallCount(), callsBeforeHidden + 1, "cloned power panel runs one deferred battery refresh after unlock")

      powerPanel.bar = mockBar
      mockBar.shell = mockShell
      mockBatteryService.activePowerProfile = "balanced"
      powerPanel.close()

      // 3. Tailscale panel: account pulse, exit-node spinner, and phrase timer
      assertTrue(tailscalePanel !== null, "tailscale/Panel.qml mounts")
      if (!tailscalePanel) { finish(); return }
      tailscalePanel.open()
      stage = 9
      ticks = 0
      return
    }

    if (stage === 9) {
      var tsService = findDescendant(tailscalePanel, function(n) {
        return ("switchingAccountId" in n) && ("settingExitNodeId" in n) && ("accounts" in n)
      })
      if (!tsService || !tsService.active || tsService.accounts.length === 0 || tsService.tailnetExitNodes.length === 0) return

      tsService.switchingAccountId = "acc-1"
      tsService.settingExitNodeId = "exit-1"

      var accountRow = findDescendant(tailscalePanel, function(n) {
        return ("switchingAccount" in n) && ("pulseRunning" in n) && ("glyphOpacity" in n)
      })
      var exitRow = findDescendant(tailscalePanel, function(n) {
        return ("settingExitNode" in n) && ("spinRunning" in n) && ("glyphRotation" in n)
      })
      if (!accountRow || !exitRow) return

      assertEqual(tailscalePanel.phraseTimerRunning, true, "tailscale phrase timer runs while open and active")
      assertEqual(accountRow.pulseRunning, true, "tailscale account switch pulse runs while open and screen on")
      assertEqual(exitRow.spinRunning, true, "tailscale exit node spinner runs while open and screen on")

      // Screen off stops all three and resets static state
      mockBatteryService.screenOn = false
      assertEqual(tailscalePanel.phraseTimerRunning, false, "tailscale phrase timer stops on screen off")
      assertEqual(accountRow.pulseRunning, false, "tailscale account pulse stops on screen off")
      assertEqual(exitRow.spinRunning, false, "tailscale exit node spinner stops on screen off")
      assertEqual(accountRow.glyphOpacity, 0.45, "tailscale account glyph holds dimmed opacity while switching off-screen")
      assertEqual(exitRow.glyphRotation, 0, "tailscale exit node glyph rotation resets to 0 on screen off")

      mockBatteryService.screenOn = true
      assertEqual(accountRow.pulseRunning, true, "tailscale account pulse resumes on screen on")
      assertEqual(exitRow.spinRunning, true, "tailscale exit node spinner resumes on screen on")

      // Session lock stops all three
      mockShell.sessionLocked = true
      assertEqual(tailscalePanel.phraseTimerRunning, false, "tailscale phrase timer stops on session lock")
      assertEqual(accountRow.pulseRunning, false, "tailscale account pulse stops on session lock")
      assertEqual(exitRow.spinRunning, false, "tailscale exit node spinner stops on session lock")
      mockShell.sessionLocked = false
      assertEqual(accountRow.pulseRunning, true, "tailscale account pulse resumes on unlock")
      assertEqual(exitRow.spinRunning, true, "tailscale exit node spinner resumes on unlock")

      // Cloned tailscale panel on a bar facade without bar.sessionLocked reads bar.shell.sessionLocked
      scopedBarWithoutLock.shell = scopedTailscaleShell
      tailscalePanel.bar = scopedBarWithoutLock
      assertEqual(tailscalePanel.displayActive, true, "cloned tailscale panel is active while unlocked without bar.sessionLocked")
      mockShell.sessionLocked = true
      assertEqual(tailscalePanel.displayActive, false, "cloned tailscale panel pauses displayActive on lock via bar.shell.sessionLocked")
      assertEqual(tailscalePanel.phraseTimerRunning, false, "cloned tailscale phrase timer stops on lock without bar.sessionLocked")
      assertEqual(accountRow.pulseRunning, false, "cloned tailscale account pulse stops on lock without bar.sessionLocked")
      assertEqual(exitRow.spinRunning, false, "cloned tailscale exit node spinner stops on lock without bar.sessionLocked")
      mockShell.sessionLocked = false
      assertEqual(tailscalePanel.displayActive, true, "cloned tailscale panel resumes displayActive on unlock without bar.sessionLocked")
      assertEqual(accountRow.pulseRunning, true, "cloned tailscale account pulse resumes on unlock without bar.sessionLocked")
      assertEqual(exitRow.spinRunning, true, "cloned tailscale exit node spinner resumes on unlock without bar.sessionLocked")
      tailscalePanel.bar = mockBar

      // Closing panel while async switch/exit-node actions are still in flight
      tailscalePanel.close()
      assertEqual(tailscalePanel.phraseTimerRunning, false, "tailscale phrase timer stops on close")
      assertEqual(accountRow.pulseRunning, false, "tailscale account pulse stops on close with switch in flight")
      assertEqual(exitRow.spinRunning, false, "tailscale exit node spinner stops on close with exit node in flight")
      assertEqual(exitRow.glyphRotation, 0, "tailscale exit node glyph rotation resets to 0 on close")

      // Completing switch while closed restores opacity binding to 1.0
      tsService.switchingAccountId = ""
      tsService.settingExitNodeId = ""
      assertEqual(accountRow.glyphOpacity, 1.0, "tailscale account glyph opacity returns to 1.0 after switch finishes closed")

      // 4. DockWindow: launch pulse pauses when tucked, hidden, screen off, or locked
      assertTrue(dockWindow !== null, "DockWindow.qml mounts")
      stage = 10
      ticks = 0
      return
    }

    if (stage === 10) {
      var appSlot = findDescendant(dockWindow, function(n) {
        return ("launching" in n) && ("pulseRunning" in n) && ("pulse" in n)
      })
      if (!appSlot) return

      assertEqual(dockWindow.visible, true, "dock window is visible in always mode")
      assertEqual(dockWindow.contentShown, true, "dock content is shown in always mode")
      assertEqual(appSlot.launching, true, "dock app slot is in launching state")
      assertEqual(appSlot.pulseRunning, true, "dock launch pulse runs while visible and screen on")

      // Auto-hide / tucked dock stops launch pulse
      mockDock.visibility = "hidden"
      assertEqual(dockWindow.tucked, true, "dock becomes tucked in hidden visibility")
      assertEqual(appSlot.pulseRunning, false, "dock launch pulse stops while tucked off-screen")
      assertEqual(appSlot.pulse, 1, "dock app slot pulse opacity resets to 1 while tucked")

      // Hover-revealing a hidden dock resumes launch pulse
      dockWindow.revealed = true
      assertEqual(dockWindow.tucked, false, "dock untucks when revealed")
      assertEqual(appSlot.pulseRunning, true, "dock launch pulse resumes when hidden dock is revealed")
      dockWindow.revealed = false
      assertEqual(appSlot.pulseRunning, false, "dock launch pulse stops again when dock re-tucks")

      // Visible dock pauses on screen off and session lock
      mockDock.visibility = "always"
      assertEqual(appSlot.pulseRunning, true, "dock launch pulse runs again in always mode")
      mockBatteryService.screenOn = false
      assertEqual(appSlot.pulseRunning, false, "dock launch pulse stops when screen is off")
      assertEqual(appSlot.pulse, 1, "dock app slot pulse resets to 1 when screen is off")
      mockBatteryService.screenOn = true
      assertEqual(appSlot.pulseRunning, true, "dock launch pulse resumes when screen returns")

      mockShell.sessionLocked = true
      assertEqual(appSlot.pulseRunning, false, "dock launch pulse stops when session is locked")
      mockShell.sessionLocked = false
      assertEqual(appSlot.pulseRunning, true, "dock launch pulse resumes when session unlocks")

      // Cloned dock facade (PluginShellApi + PluginBarStateApi without bar.sessionLocked)
      assertEqual("sessionLocked" in scopedDockBar, false, "PluginBarStateApi omits sessionLocked")
      mockDock.shell = scopedDockShell
      assertEqual(appSlot.pulseRunning, true, "cloned dock launch pulse runs while unlocked and screen on")
      mockShell.sessionLocked = true
      assertEqual(appSlot.pulseRunning, false, "cloned dock launch pulse stops when session is locked")
      mockShell.sessionLocked = false
      assertEqual(appSlot.pulseRunning, true, "cloned dock launch pulse resumes when session unlocks")
      mockBatteryService.screenOn = false
      assertEqual(appSlot.pulseRunning, false, "cloned dock launch pulse stops when screen is off")
      mockBatteryService.screenOn = true
      assertEqual(appSlot.pulseRunning, true, "cloned dock launch pulse resumes when screen returns")
      mockDock.shell = mockShell

      // Dock visibility off stops launch pulse
      mockDock.visibility = "off"
      assertEqual(dockWindow.visible, false, "dock unmaps when visibility is off")
      assertEqual(appSlot.pulseRunning, false, "dock launch pulse stops when dock is off")

      // 5. Real battery/Service.qml: wait for the initial settle check to
      // finish and stop, then inject real compositor input (wtype) to prove
      // screenWakeMonitor restores screenOn on late input wake.
      assertTrue(batterySvc !== null, "battery/Service.qml mounts")
      if (!batterySvc) { finish(); return }
      dpmsStateFile.setText("false\n")
      stage = 11
      ticks = 0
      return
    }

    if (stage === 11) {
      dpmsStateFile.reload()
      if ((dpmsStateFile.text() || "").trim() !== "false") return
      dpmsCallsBeforeOff = dpmsCallCount()
      batterySvc.setScreenOn(false)
      assertEqual(batterySvc.screenOn, false, "battery service records screen off")
      stage = 12
      ticks = 0
      return
    }

    if (stage === 12) {
      // Wait for screenWakeMonitor (1s) to go idle AND for the one-shot
      // screenOffVerifyTimer + hyprctl probe to run and finish cleanly.
      if (!batterySvc.screenWakeIdle || batterySvc.screenOffVerifyRunning || dpmsCallCount() < dpmsCallsBeforeOff + 1) {
        if (ticks >= 40) {
          fail("battery service did not complete settle probe after screen off (idle="
            + batterySvc.screenWakeIdle + ", verifyRunning=" + batterySvc.screenOffVerifyRunning
            + ", dpmsCalls=" + dpmsCallCount() + ", before=" + dpmsCallsBeforeOff + ")")
          finish()
        }
        return
      }
      assertEqual(batterySvc.screenOn, false, "battery service keeps screenOn false while compositor reports DPMS off")
      // Flip stub DPMS to true while still idle and confirm no timer wakes it.
      dpmsStateFile.setText("true\n")
      stage = 13
      ticks = 0
      return
    }

    if (stage === 13) {
      dpmsStateFile.reload()
      if ((dpmsStateFile.text() || "").trim() !== "true") return
      if (ticks < 4) return
      assertEqual(batterySvc.screenOn, false, "battery service does not poll DPMS while idle and screen off")
      assertEqual(batterySvc.screenOffVerifyRunning, false, "screenOffVerifyTimer remains stopped while idle")
      assertEqual(batterySvc.screenWakeIdle, true, "screenWakeMonitor remains idle before compositor input")
      wakeInputProc.running = true
      stage = 14
      ticks = 0
      return
    }

    if (stage === 14) {
      if (!batterySvc.screenOn) {
        if (ticks >= 25) {
          fail("battery service did not restore screenOn after late compositor input woke screenWakeMonitor (idle="
            + batterySvc.screenWakeIdle + ")")
          finish()
        }
        return
      }
      assertEqual(batterySvc.screenOn, true, "battery service restores screenOn when late compositor input wakes screenWakeMonitor")

      // Verify stale generation guard: screen off arriving mid-read is not undone.
      var staleGen = batterySvc.screenStateGeneration
      batterySvc.setScreenOn(false)
      batterySvc.displayStateRequest = staleGen
      batterySvc.handleDisplayStateOutput('[{"name":"eDP-1","disabled":false,"dpmsStatus":true}]')
      assertEqual(batterySvc.screenOn, false, "stale DPMS-on reply cannot override a newer screen-off transition")

      finish()
    }
  }

  Component.onCompleted: {
    Style.reduceMotionOverride = false

    var battComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/battery/Service.qml", Component.PreferSynchronous)
    assertEqual(battComp.status, Component.Ready, "battery/Service.qml compiles: " + battComp.errorString())
    if (battComp.status === Component.Ready) {
      batterySvc = battComp.createObject(root, { shell: mockShell })
    }

    var voiceComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/voice/Voice.qml", Component.PreferSynchronous)
    assertEqual(voiceComp.status, Component.Ready, "Voice.qml compiles: " + voiceComp.errorString())
    if (voiceComp.status === Component.Ready) {
      voiceItem = voiceComp.createObject(root, { shell: scopedVoiceShell })
    }

    var powerComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/panels/power/Panel.qml", Component.PreferSynchronous)
    assertEqual(powerComp.status, Component.Ready, "power/Panel.qml compiles: " + powerComp.errorString())
    if (powerComp.status === Component.Ready) {
      powerPanel = powerComp.createObject(barHost, { bar: mockBar, powerSource: mockPowerSource })
    }

    var tsComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/panels/tailscale/Panel.qml", Component.PreferSynchronous)
    assertEqual(tsComp.status, Component.Ready, "tailscale/Panel.qml compiles: " + tsComp.errorString())
    if (tsComp.status === Component.Ready) {
      tailscalePanel = tsComp.createObject(barHost, { bar: mockBar })
    }

    var dockComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/dock/DockWindow.qml", Component.PreferSynchronous)
    assertEqual(dockComp.status, Component.Ready, "DockWindow.qml compiles: " + dockComp.errorString())
    if (dockComp.status === Component.Ready) {
      var props = { dock: mockDock }
      if (Quickshell.screens.length > 0) props.screen = Quickshell.screens[0]
      dockWindow = dockComp.createObject(root, props)
    }

    driverTimer.start()
  }
}
