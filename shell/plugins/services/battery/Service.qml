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
  readonly property string powerSource: {
    var device = UPower.displayDevice
    var known = device && device.isPresent && device.state !== undefined && device.state !== UPowerDeviceState.Unknown
    return (known ? device.state === UPowerDeviceState.Discharging : UPower.onBattery) ? "battery" : "ac"
  }
  property bool powerSourceReady: false
  onPowerSourceChanged: if (powerSourceReady) root.applyPowerProfile()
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
  property bool chargerAnnounceOnBattery: UPower.onBattery
  property double chargerOnBatterySinceMs: -1
  property bool chargerAnnouncePending: false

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
  // battery check below and saved when the hour, the power source or the
  // screen changes, so the disk is written a few times an hour at most.
  // omarchy-brightness-display reports the screen turning off and on.
  property var usage: ({})
  property var usageHeld: null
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
    var newHour = !usageHeld || Math.floor(now.at / 3600) !== Math.floor(usageHeld.at / 3600)
    usage = BatteryModel.recordUsage(usage, usageHeld, now, 90)
    usageHeld = now
    if (save || newHour) usageFile.setText(JSON.stringify(usage) + "\n")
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
    pendingPowerSource = powerSource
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

  function refreshChargeLimitState() {
    topUpOnceFile.reread()
    chargeLimitSignals++
  }

  function refreshChargeLimit() {
    refreshChargeLimitState()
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

  function applyChargerAnnounce(nowMs) {
    var present = !!(UPower.displayDevice && UPower.displayDevice.isPresent)
    var next = BatteryModel.stepChargerAnnounce({
      onBattery: root.chargerAnnounceOnBattery,
      sinceMs: root.chargerOnBatterySinceMs,
      pending: root.chargerAnnouncePending
    }, UPower.onBattery, present, nowMs)
    root.chargerAnnounceOnBattery = next.onBattery
    root.chargerOnBatterySinceMs = next.sinceMs
    root.chargerAnnouncePending = next.pending
    if (next.announce) chargerAnnounceDebounce.restart()
    else if (UPower.onBattery) chargerAnnounceDebounce.stop()
    if (next.pending && UPower.onBattery) chargerAnnounceExpire.restart()
    else chargerAnnounceExpire.stop()
  }

  function sendChargerConnected() {
    root.chargerAnnouncePending = false
    if (chargerAnnounceProcess.running) return
    chargerAnnounceProcess.command = ["omarchy-battery-plugged"]
    chargerAnnounceProcess.running = true
  }

  Process { id: warningProcess }

  Process { id: chargerAnnounceProcess }

  // Confirm the plug survived a moment, so a double signal does not toast twice.
  // A blip back to battery during this wait must not drop the confirmation:
  // applyChargerAnnounce keeps it pending and restarts this timer if AC returns.
  Timer {
    id: chargerAnnounceDebounce
    interval: 500
    onTriggered: {
      if (UPower.onBattery) return
      if (!UPower.displayDevice || !UPower.displayDevice.isPresent) return
      root.sendChargerConnected()
    }
  }

  // A pending confirmation dies only if the machine stays on battery this long.
  Timer {
    id: chargerAnnounceExpire
    interval: BatteryModel.chargerAnnounceMinMs
    onTriggered: {
      if (!UPower.onBattery) return
      root.applyChargerAnnounce(Date.now())
    }
  }

  Process {
    id: chargeLimitProcess
    // A failed write leaves the marker in place. Refresh the readout, but
    // wait for another battery event or explicit refresh before trying again.
    onExited: root.refreshChargeLimitState()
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
      root.recordUsage(true)
      root.checkBattery()
      root.refreshPowerProfile()
      if (root.topUpOnce) {
        if (!wasOnBattery && UPower.onBattery) topUpRearmDebounce.restart()
        else if (!UPower.onBattery) {
          topUpRearmDebounce.stop()
          root.checkTopUpOnceRearm()
        }
      }
      root.applyChargerAnnounce(Date.now())
    }
  }

  Connections {
    target: UPower.displayDevice
    function onStateChanged() { root.checkTopUpOnceRearm() }
    function onPercentageChanged() {
      root.checkTopUpOnceRearm()
      root.recordUsage(false)
    }
  }

  Component.onCompleted: {
    root.powerSourceReady = true
    root.applyPowerProfile()
    if (UPower.onBattery) root.chargerOnBatterySinceMs = Date.now()
    root.refreshPowerProfile()
    root.checkTopUpOnceRearm()
  }

  Component.onDestruction: root.recordUsage(true)
}
