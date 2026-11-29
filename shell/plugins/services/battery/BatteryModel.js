function batteryPercentage(device) {
  if (!device || !device.isPresent) return -1
  return Math.round(Number(device.percentage || 0) * 100)
}

// Read the battery's own state, not UPower.onBattery: a dock or charger that supplies less than
// the machine draws keeps onBattery false while the battery drains.
function isDischarging(device, dischargingState) {
  return !!(device && device.isPresent && device.state === dischargingState)
}

function shouldWarnLowBattery(device, dischargingState, threshold, alreadyNotified) {
  var level = batteryPercentage(device)
  if (level < 0) return { level: level, notify: false, notifiedLowBattery: !!alreadyNotified }

  var low = isDischarging(device, dischargingState) && level <= threshold
  return {
    level: level,
    notify: low && !alreadyNotified,
    notifiedLowBattery: level <= threshold && !!(alreadyNotified || low)
  }
}

function parseActiveProfile(text) {
  // busctl --json=short prints {"type":"s","data":"balanced"}; an empty or
  // malformed reply (daemon not running) reads as no active profile.
  try {
    return String(JSON.parse(text).data || "").trim()
  } catch (e) {
    return ""
  }
}

function profileAfterRead(current, replyText, signalsAtStart, signalsNow) {
  // A change signal that arrived during the read is newer than its reply.
  return signalsAtStart === signalsNow ? parseActiveProfile(replyText) : current
}

// Re-arm the hardware charge limit after a one-time top-up to 100% once the
// battery finishes charging or external power is unplugged.
function shouldRearmChargeLimit(topUpOnce, device, onBattery, wasOnBattery, fullyChargedState) {
  if (!topUpOnce) return false
  if (wasOnBattery === false && onBattery === true) return true
  if (onBattery || !device || !device.isPresent) return false
  return device.state === fullyChargedState || batteryPercentage(device) >= 100
}

// Line power just arrived. Ignore a flap shorter than this: USB-C PD
// renegotiation and the first UPower reading at startup both look like a
// plug-in if the machine was only "on battery" for a moment.
var chargerAnnounceMinMs = 2000

function shouldAnnounceChargerConnected(wasOnBattery, onBattery, batteryPresent, onBatteryForMs) {
  if (!batteryPresent) return false
  if (wasOnBattery !== true || onBattery !== false) return false
  return onBatteryForMs >= chargerAnnounceMinMs
}

// A qualified plug stays pending across a power blip shorter than
// chargerAnnounceMinMs. Returning to AC while it is still pending announces
// again. Staying on battery through that window drops it: the charger is out.
function stepChargerAnnounce(state, onBattery, batteryPresent, nowMs) {
  var sinceMs = state && state.sinceMs != null ? state.sinceMs : -1
  var pending = !!(state && state.pending)
  var wasOnBattery = !!(state && state.onBattery)
  var announce = false

  if (!batteryPresent) {
    return { onBattery: !!onBattery, sinceMs: -1, pending: false, announce: false }
  }

  if (wasOnBattery && !onBattery) {
    var elapsed = sinceMs < 0 ? -1 : nowMs - sinceMs
    if (pending || elapsed >= chargerAnnounceMinMs) {
      pending = true
      announce = true
    }
    sinceMs = -1
  } else if (!wasOnBattery && onBattery) {
    if (sinceMs < 0) sinceMs = nowMs
  } else if (onBattery && pending && sinceMs >= 0 && nowMs - sinceMs >= chargerAnnounceMinMs) {
    pending = false
  } else if (onBattery && sinceMs < 0) {
    sinceMs = nowMs
  }

  return { onBattery: !!onBattery, sinceMs: sinceMs, pending: pending, announce: announce }
}

if (typeof module !== "undefined") {
  module.exports = {
    batteryPercentage: batteryPercentage,
    isDischarging: isDischarging,
    shouldWarnLowBattery: shouldWarnLowBattery,
    parseActiveProfile: parseActiveProfile,
    profileAfterRead: profileAfterRead,
    shouldRearmChargeLimit: shouldRearmChargeLimit,
    chargerAnnounceMinMs: chargerAnnounceMinMs,
    shouldAnnounceChargerConnected: shouldAnnounceChargerConnected,
    stepChargerAnnounce: stepChargerAnnounce
  }
}
