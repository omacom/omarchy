import QtQuick
import Quickshell.Services.UPower
import "BatteryChargeModel.js" as BatteryChargeModel

Item {
  id: root

  property bool initialized: false
  readonly property bool hasBatteryReading: {
    var device = UPower.displayDevice
    return !!(device && device.isPresent && device.state !== UPowerDeviceState.Unknown)
  }
  onHasBatteryReadingChanged: {
    if (hasBatteryReading && !initialized) Qt.callLater(root.initialize)
  }
  property bool chargeRateFresh: true
  property bool chargeThresholdConfirmed: false
  readonly property bool chargeThresholdReported: BatteryChargeModel.chargeThresholdActive(
    UPower.displayDevice, UPower.onBattery, root.upowerStates(), root.chargeRateFresh)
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
      UPower.displayDevice, UPower.onBattery, upowerStates(), chargeRateFresh, limitState)
  }

  // Let the first complete reading through when the shell starts on AC.
  function initialize() {
    if (initialized || !hasBatteryReading) return
    initialized = true
    chargeThresholdConfirmed = chargeThresholdReported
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
    interval: 30000
    onTriggered: root.chargeThresholdConfirmed = root.chargeThresholdReported
  }

  // Ignore the rate measured before plug-in until UPower has refreshed it.
  Timer {
    id: chargeRateSettle
    interval: 90000
    onTriggered: root.chargeRateFresh = true
  }

  Connections {
    target: UPower
    function onOnBatteryChanged() {
      root.chargeRateFresh = UPower.onBattery
      if (UPower.onBattery) {
        chargeRateSettle.stop()
      } else {
        root.initialized = true
        root.chargeThresholdConfirmed = false
        chargeThresholdConfirmation.stop()
        chargeRateSettle.restart()
      }
      if (root.initialized) root.confirmChargeThreshold()
    }
  }

  Component.onCompleted: Qt.callLater(root.initialize)
}
