pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import "BatteryChargeModel.js" as BatteryChargeModel

Singleton {
  id: root

  property var batteryDevice: UPower.displayDevice
  property bool onBattery: UPower.onBattery
  property int confirmationDelay: 30000

  property bool initialized: false
  readonly property bool hasBatteryReading: {
    var device = root.batteryDevice
    return !!(device && device.isPresent && device.state !== UPowerDeviceState.Unknown)
  }
  onHasBatteryReadingChanged: {
    if (hasBatteryReading && !initialized) Qt.callLater(root.initialize)
  }
  property bool chargeRateFresh: true
  property bool chargeThresholdConfirmed: false
  readonly property bool chargeThresholdReported: BatteryChargeModel.chargeThresholdActive(
    root.batteryDevice, root.onBattery, root.upowerStates(), root.chargeRateFresh)
  onChargeThresholdReportedChanged: if (initialized) root.confirmChargeThreshold()

  function upowerStates() {
    return {
      Charging: UPowerDeviceState.Charging,
      Discharging: UPowerDeviceState.Discharging,
      FullyCharged: UPowerDeviceState.FullyCharged,
      PendingCharge: UPowerDeviceState.PendingCharge
    }
  }

  function active(limitState) {
    return chargeThresholdConfirmed && BatteryChargeModel.chargeThresholdActive(
      root.batteryDevice, root.onBattery, upowerStates(), chargeRateFresh, limitState)
  }

  // On startup, a battery already waiting to charge can show its hold
  // immediately. Confirm other readings after the device has settled.
  function initialize() {
    if (initialized || !hasBatteryReading) return
    initialized = true
    if (chargeThresholdReported && root.batteryDevice.state === UPowerDeviceState.PendingCharge)
      chargeThresholdConfirmed = true
    else
      confirmChargeThreshold()
  }

  function confirmChargeThreshold() {
    if (!chargeThresholdReported) {
      chargeThresholdConfirmation.stop()
      chargeThresholdConfirmed = false
    } else if (!chargeThresholdConfirmed && !chargeThresholdConfirmation.running) {
      chargeThresholdConfirmation.start()
    }
  }

  Timer {
    id: chargeThresholdConfirmation
    interval: root.confirmationDelay
    onTriggered: root.chargeThresholdConfirmed = root.chargeThresholdReported
  }

  // Ignore the rate measured before plug-in until UPower has refreshed it.
  Timer {
    id: chargeRateSettle
    interval: 90000
    onTriggered: root.chargeRateFresh = true
  }

  onOnBatteryChanged: {
    root.chargeRateFresh = root.onBattery
    if (root.onBattery) {
      chargeRateSettle.stop()
    } else {
      root.initialized = true
      root.chargeThresholdConfirmed = false
      chargeThresholdConfirmation.stop()
      chargeRateSettle.restart()
    }
    if (root.initialized) root.confirmChargeThreshold()
  }

  Component.onCompleted: Qt.callLater(root.initialize)
}
