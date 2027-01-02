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
  property bool lowBatteryClearPending: false
  property bool lowBatteryWarningShown: false
  property int lowBatteryClearAttempts: 0
  property bool powerProfileReadPending: false
  property int powerProfileSignals: 0
  property int powerProfileReadSignals: 0
  property int chargeLimitSignals: 0
  property bool lastOnBattery: UPower.onBattery
  property var batteryStatus: ({})
  property bool batteryStatusPending: false

  function refreshBatteryStatus() {
    if (batteryStatusProc.running) {
      batteryStatusPending = true
      return
    }
    batteryStatusPending = false
    batteryStatusProc.running = true
  }

  function parseBatteryStatus(raw) {
    var next = {}
    var lines = String(raw || "").split("\n")
    for (var i = 0; i < lines.length; i++) {
      var idx = lines[i].indexOf("\t")
      if (idx <= 0) continue
      next[lines[i].substring(0, idx)] = lines[i].substring(idx + 1).trim()
    }
    return next
  }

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
  // whole-percent level changes. It also saves on clock jumps and every five
  // minutes to preserve the unfinished hour across shutdown.
  // omarchy-brightness-display reports the screen turning off and on.
  property var usage: ({})
  property var usageHeld: null
  property var usageSaved: null
  property bool screenOn: true

  FileView {
    id: usageFile
    path: root.stateDir + "/usage.json"
    blockLoading: true
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: uptimeFile
    path: "/proc/uptime"
    printErrors: false
    preload: false
    blockAllReads: true
  }

  function recordUsage(save) {
    if (batteryPercentage() < 0) return
    var level = Math.round(UPower.displayDevice.percentage * 1000) / 10
    if (!usageHeld) usage = BatteryModel.parseUsage(usageFile.text())

    uptimeFile.reload()
    var now = { at: Math.floor(Date.now() / 1000), boot: BatteryModel.parseUptime(uptimeFile.text()), plugged: !UPower.onBattery, screenOn: screenOn, level: level }
    var record = BatteryModel.recordUsage(usage, usageHeld, now, 90, usageSaved, save)
    usage = record.history
    usageHeld = now
    if (record.persist) {
      usageSaved = now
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
    var wasNotified = persisted.notifiedLowBattery
    persisted.notifiedLowBattery = state.notifiedLowBattery
    // The latch holds while charging below the threshold, but the warning
    // itself is stale as soon as the battery stops discharging.
    if (state.notifiedLowBattery && BatteryModel.isDischarging(UPower.displayDevice, UPowerDeviceState.Discharging)) {
      root.lowBatteryWarningShown = true
      root.lowBatteryClearPending = false
    } else if (root.lowBatteryWarningShown || (wasNotified && !state.notifiedLowBattery)) {
      root.lowBatteryWarningShown = false
      root.lowBatteryClearPending = true
      root.lowBatteryClearAttempts = 3
    }
    if (state.notify) {
      // Let an in-flight dismissal finish before posting a new warning.
      // Leave the latch unset so its exit handler can recheck current power.
      if (clearWarningProcess.running) persisted.notifiedLowBattery = false
      else sendLowBatteryWarning(state.level)
    }
    // Dismissal can precede notification insertion or time out silently, so
    // retry it a few times on the existing poll.
    if (root.lowBatteryClearPending && !clearWarningProcess.running) {
      if (root.lowBatteryClearAttempts > 0) {
        root.lowBatteryClearAttempts--
        clearLowBatteryWarning()
      } else {
        root.lowBatteryClearPending = false
      }
    }
  }

  function sendLowBatteryWarning(level) {
    if (warningProcess.running) return
    warningProcess.command = [
      "omarchy-battery-low",
      String(level)
    ]
    warningProcess.running = true
  }

  function clearLowBatteryWarning() {
    if (clearWarningProcess.running) return
    clearWarningProcess.command = [
      "omarchy-battery-low",
      "--dismiss"
    ]
    clearWarningProcess.running = true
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
  Process {
    id: clearWarningProcess
    onExited: if (!root.lowBatteryClearPending) root.checkBattery()
  }

  // No exit handler: a successful omarchy-battery-limit refreshes the shell
  // itself, and re-checking after a failed one would retry it in a tight loop.
  Process { id: chargeLimitProcess }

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
      root.checkTopUpOnceRearm()
      root.checkBattery()
    }
    function onPercentageChanged() {
      root.checkTopUpOnceRearm()
      root.recordUsage(false)
    }
  }

  Process {
    id: batteryStatusProc
    command: ["omarchy-battery-status", "--shell"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var next = root.parseBatteryStatus(text)
        if (Object.keys(next).length > 0) root.batteryStatus = next
      }
    }
    onExited: {
      if (root.batteryStatusPending) Qt.callLater(root.refreshBatteryStatus)
    }
  }

  Component.onCompleted: {
    root.refreshPowerProfile()
    root.checkTopUpOnceRearm()
    root.refreshBatteryStatus()
  }

  Component.onDestruction: root.recordUsage(true)
}
