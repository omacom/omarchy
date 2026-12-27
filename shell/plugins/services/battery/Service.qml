import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import qs.Commons
import "BatteryModel.js" as BatteryModel

Item {
  id: root

  property var shell: null
  property string omarchyPath: Quickshell.env("OMARCHY_PATH")

  readonly property int batteryThreshold: 10
  property string pendingPowerSource: ""
  // Follows power-profiles-daemon's change signals, so nothing polls it.
  // Quickshell never attaches that listener if the daemon failed when the
  // shell started, so a one-off read on startup, on a power source change and
  // after omarchy-powerprofiles-set (which asks for it over IPC) recovers.
  property string activePowerProfile: ""
  property bool powerProfileReadPending: false
  property int powerProfileSignals: 0
  property int powerProfileReadSignals: 0
  property int chargeLimitSignals: 0
  property bool lastOnBattery: UPower.onBattery
  property int lastDeviceState: UPower.displayDevice ? UPower.displayDevice.state : -1
  // Shared across every monitor's Power widget so plugging in AC or
  // hot-plugging an external display never leaves monitors disagreeing on
  // charging vs. threshold state, and charge-limit refreshes spawn one status
  // probe instead of one per monitor.
  property bool chargeRateFresh: true
  property var batteryInfo: ({})
  property string activeChargeLimit: ""
  property bool batteryInfoRefreshPending: false
  property int chargeLimitOverrideSignals: 0
  property int batteryInfoReadSignals: 0

  readonly property string stateDir: {
    var stateHome = Quickshell.env("XDG_STATE_HOME")
    if (!stateHome) stateHome = Quickshell.env("HOME") + "/.local/state"
    return stateHome + "/omarchy/battery"
  }
  readonly property string topUpOncePath: stateDir + "/top-up-once"
  readonly property bool topUpOnce: topUpOnceFile.text.trim().length > 0
  onTopUpOnceChanged: if (topUpOnce) checkTopUpOnceRearm()

  PersistentProperties {
    id: persisted
    reloadableId: "omarchy-battery"
    property bool notifiedLowBattery: false
  }

  WatchedFile {
    id: topUpOnceFile
    path: root.topUpOncePath
  }

  // Hourly screen-on, plugged-in and battery level tallies for the power
  // panel's last 24 hours (BatteryModel.recordUsage). Tallied in memory on the
  // battery check below and saved when the hour, power source, screen or
  // whole-percent level changes (or every 5 minutes), so a compositor tear-down
  // on shutdown does not drop an unfinished hour of charging or usage.
  // omarchy-brightness-display reports the screen turning off and on.
  property var usage: ({})
  property var usageHeld: null
  property real usageSavedAt: 0
  property real usageSavedLevel: -1
  property bool screenOn: true

  FileView {
    id: usageFile
    path: root.stateDir + "/usage.json"
    blockLoading: true
    atomicWrites: true
    printErrors: false
  }

  function recordUsage(save) {
    if (batteryPercentage() < 0) return
    var level = Math.round(UPower.displayDevice.percentage * 1000) / 10
    if (!usageHeld) usage = BatteryModel.parseUsage(usageFile.text())

    var now = { at: Math.floor(Date.now() / 1000), plugged: !UPower.onBattery, screenOn: screenOn, level: level }
    var persist = BatteryModel.shouldSaveUsage(usageSavedAt, usageSavedLevel, now, save)
    usage = BatteryModel.recordUsage(usage, usageHeld, now, 90)
    usageHeld = now
    if (persist) {
      usageSavedAt = now.at
      usageSavedLevel = now.level
      usageFile.setText(JSON.stringify(usage) + "\n")
    }
  }

  function setScreenOn(on) {
    if (screenOn === on) return
    screenOn = on
    recordUsage(true)
  }

  function batteryPercentage() {
    return BatteryModel.batteryPercentage(UPower.displayDevice)
  }

  function isDischarging() {
    return BatteryModel.isDischarging(UPower.displayDevice, UPowerDeviceState.Discharging)
  }

  function checkBattery() {
    var state = BatteryModel.shouldWarnLowBattery(UPower.displayDevice, UPowerDeviceState.Discharging, batteryThreshold, persisted.notifiedLowBattery)
    persisted.notifiedLowBattery = state.notifiedLowBattery
    if (state.notify) sendLowBatteryWarning(state.level)
  }

  function sendLowBatteryWarning(level) {
    if (warningProcess.running) return
    warningProcess.command = [
      "omarchy-battery-low",
      String(level)
    ]
    warningProcess.running = true
  }

  function applyPowerProfile() {
    pendingPowerSource = UPower.onBattery ? "battery" : "ac"
    if (!powerProfileProcess.running) runPendingPowerProfile()
  }

  function runPendingPowerProfile() {
    powerProfileProcess.command = ["omarchy-powerprofiles-set", pendingPowerSource]
    pendingPowerSource = ""
    powerProfileProcess.running = true
  }

  function refreshPowerProfile() {
    // A read already running may have sampled the profile before the change
    // this refresh is for, so run another once it finishes.
    if (powerProfileReadProcess.running) {
      powerProfileReadPending = true
      return
    }
    powerProfileReadPending = false
    powerProfileReadSignals = powerProfileSignals
    powerProfileReadProcess.running = true
  }

  function refreshChargeLimit() {
    topUpOnceFile.reread()
    chargeLimitSignals++
    checkTopUpOnceRearm()
    refreshBatteryInfo()
  }

  function updateBatteryInfo(raw) {
    var next = BatteryModel.parseBatteryInfo(raw)
    // Keep last known good data if a refresh briefly returns nothing — happens
    // around AC plug/unplug events.
    if (Object.keys(next).length === 0) return
    batteryInfo = next
    activeChargeLimit = BatteryModel.chargeLimitAfterRead(
      activeChargeLimit,
      next.limit_state,
      batteryInfoReadSignals,
      chargeLimitOverrideSignals
    )
  }

  function setActiveChargeLimit(mode) {
    if (!mode) return
    chargeLimitOverrideSignals++
    activeChargeLimit = mode
  }

  function refreshBatteryInfo() {
    if (batteryPercentage() < 0) return
    if (batteryInfoProcess.running) {
      batteryInfoRefreshPending = true
      return
    }
    batteryInfoRefreshPending = false
    batteryInfoReadSignals = chargeLimitOverrideSignals
    batteryInfoProcess.running = true
  }

  function rearmChargeLimit() {
    if (chargeLimitProcess.running) return
    chargeLimitProcess.command = ["omarchy-battery-limit", "on"]
    chargeLimitProcess.running = true
  }

  function checkTopUpOnceRearm() {
    if (!topUpOnce) return
    if (BatteryModel.shouldRearmChargeLimit(topUpOnce, UPower.displayDevice, UPower.onBattery, UPower.onBattery, UPowerDeviceState.FullyCharged))
      rearmChargeLimit()
  }

  function profileName(profile) {
    switch (profile) {
      case PowerProfile.PowerSaver: return "power-saver"
      case PowerProfile.Performance: return "performance"
      default: return "balanced"
    }
  }

  Process { id: warningProcess }

  // No exit handler: a successful omarchy-battery-limit refreshes the shell
  // itself, and re-checking after a failed one would retry it in a tight loop.
  Process { id: chargeLimitProcess }

  // False from the moment external power arrives until the battery has had
  // time to report a charge rate measured with it. Some batteries refresh
  // the rate only every half minute, and until then it reads 0 W.
  Timer {
    id: chargeRateSettle
    interval: 90000
    onTriggered: root.chargeRateFresh = true
  }

  Process {
    id: batteryInfoProcess
    command: ["omarchy-battery-status", "--shell"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.updateBatteryInfo(text)
    }
    onExited: {
      // Deferred: the process still reports running while it signals exit.
      if (root.batteryInfoRefreshPending) Qt.callLater(root.refreshBatteryInfo)
    }
  }

  // Wait briefly on unplug before re-arming a one-time top-up so USB-C PD
  // power-role renegotiation glitches don't cancel a charge early.
  Timer {
    id: topUpRearmDebounce
    interval: 2000
    onTriggered: {
      if (root.topUpOnce && UPower.onBattery) root.rearmChargeLimit()
    }
  }

  Process {
    id: powerProfileProcess
    onExited: {
      if (root.pendingPowerSource !== "") root.runPendingPowerProfile()
      root.refreshPowerProfile()
    }
  }

  Process {
    id: powerProfileReadProcess
    // Read the property straight from the daemon rather than via
    // `powerprofilesctl get`. That is a PyGObject script, and spawning a Python
    // interpreter for it trips a CPython 3.14 shutdown race
    // (python/cpython#124619): the GLib D-Bus worker thread re-enters the
    // interpreter after finalization and the process dies with SIGSEGV.
    command: ["busctl", "--json=short", "get-property", "net.hadess.PowerProfiles", "/net/hadess/PowerProfiles", "net.hadess.PowerProfiles", "ActiveProfile"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.activePowerProfile = BatteryModel.profileAfterRead(root.activePowerProfile, text, root.powerProfileReadSignals, root.powerProfileSignals)
    }
    onExited: {
      // Deferred: the process still reports running while it signals exit.
      if (root.powerProfileReadPending) Qt.callLater(root.refreshPowerProfile)
    }
  }

  Connections {
    target: PowerProfiles
    function onProfileChanged() {
      root.powerProfileSignals++
      root.activePowerProfile = root.profileName(PowerProfiles.profile)
    }
  }

  ShellIpc {
    target: "battery"

    function refreshPowerProfile(): void { root.refreshPowerProfile() }
    function refreshChargeLimit(): void { root.refreshChargeLimit() }
    function screen(state: string): void { root.setScreenOn(state !== "off") }
  }

  Timer {
    interval: 30000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      root.checkBattery()
      root.recordUsage(false)
    }
  }

  Connections {
    target: UPower
    function onOnBatteryChanged() {
      var wasOnBattery = root.lastOnBattery
      root.lastOnBattery = UPower.onBattery
      root.chargeRateFresh = UPower.onBattery
      if (UPower.onBattery) chargeRateSettle.stop()
      else chargeRateSettle.restart()
      root.recordUsage(true)
      root.checkBattery()
      root.applyPowerProfile()
      root.refreshPowerProfile()
      if (root.topUpOnce) {
        if (!wasOnBattery && UPower.onBattery) topUpRearmDebounce.restart()
        else if (!UPower.onBattery) {
          topUpRearmDebounce.stop()
          root.checkTopUpOnceRearm()
        }
      }
    }
  }

  Connections {
    target: UPower.displayDevice
    function onStateChanged() {
      var prevState = root.lastDeviceState
      var nextState = UPower.displayDevice ? UPower.displayDevice.state : -1
      root.lastDeviceState = nextState
      if (!UPower.onBattery && nextState === UPowerDeviceState.Charging && prevState !== UPowerDeviceState.Charging) {
        root.chargeRateFresh = false
        chargeRateSettle.restart()
      }
      root.checkTopUpOnceRearm()
    }
    function onPercentageChanged() {
      root.checkTopUpOnceRearm()
      root.recordUsage(false)
    }
  }

  Component.onCompleted: {
    root.refreshPowerProfile()
    root.checkTopUpOnceRearm()
  }

  Component.onDestruction: root.recordUsage(true)
}
