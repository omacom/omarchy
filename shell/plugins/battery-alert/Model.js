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

function batteryHealthPercent(status) {
  var lines = String(status || "").split(/\r?\n/)
  for (var i = 0; i < lines.length; i++) {
    if (lines[i].indexOf("health\t") !== 0) continue
    var value = Number(lines[i].slice(7).replace(/%$/, ""))
    return isFinite(value) && value >= 1 && value <= 100 ? Math.round(value) : -1
  }
  return -1
}

function healthAdviceKey(percent) {
  if (!isFinite(percent) || percent < 1 || percent > 100) return "unavailable"
  return percent < 80 ? "degraded" : "good"
}

function shouldShow(batteryCritical, previewMode, dismissed) {
  return previewMode || (batteryCritical && !dismissed)
}

function shouldLatchDismissal(previewMode, batteryCritical) {
  return !previewMode || batteryCritical
}

if (typeof module !== "undefined") {
  module.exports = {
    percentage: percentage,
    isDischarging: isDischarging,
    isCharging: isCharging,
    isCritical: isCritical,
    startedCharging: startedCharging,
    batteryHealthPercent: batteryHealthPercent,
    healthAdviceKey: healthAdviceKey,
    shouldShow: shouldShow,
    shouldLatchDismissal: shouldLatchDismissal
  }
}
