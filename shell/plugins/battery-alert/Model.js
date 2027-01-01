function percentage(device) {
  if (!device || !device.isPresent) return -1
  var value = Number(device.percentage)
  return isFinite(value) && value >= 0 ? value * 100 : -1
}

function isDischarging(device, dischargingState) {
  return !!(device && device.isPresent && device.state === dischargingState)
}

function isCharging(device, chargingState) {
  return !!(device && device.isPresent && device.state === chargingState)
}

function isCritical(device, dischargingState, thresholdPercent) {
  var level = percentage(device)
  return level >= 0 && level < thresholdPercent && isDischarging(device, dischargingState)
}

function startedCharging(wasCharging, device, chargingState) {
  return !wasCharging && isCharging(device, chargingState)
}

if (typeof module !== "undefined") {
  module.exports = {
    percentage: percentage,
    isDischarging: isDischarging,
    isCharging: isCharging,
    isCritical: isCritical,
    startedCharging: startedCharging
  }
}
