function batteryPercentage(device) {
  if (!device || !device.isPresent) return -1
  return Math.round(Number(device.percentage || 0) * 100)
}

// Read the battery's own state, not UPower.onBattery: a dock or charger that supplies less than
// the machine draws keeps onBattery false while the battery drains.
function isDischarging(device, dischargingState) {
  return !!(device && device.isPresent && device.state === dischargingState)
}

// Warn once at each threshold the battery falls to while discharging. warnedAt is the lowest
// threshold already warned at (0 for none). Charging does not re-arm it, so an AC flap at a
// threshold warns once; climbing back above a threshold re-arms that one and those below it.
function shouldWarnLowBattery(device, dischargingState, thresholds, warnedAt) {
  var warned = Number(warnedAt) || 0
  var level = batteryPercentage(device)
  if (level < 0) return { level: level, notify: false, warnedAt: warned }

  // The lowest threshold the level is at or under, or 0 when above them all.
  var reached = 0
  for (var i = 0; i < thresholds.length; i++)
    if (level <= thresholds[i] && (!reached || thresholds[i] < reached)) reached = thresholds[i]

  if (warned && level > warned) warned = reached

  var notify = isDischarging(device, dischargingState) && reached > 0 && (!warned || reached < warned)
  if (notify) warned = reached
  return { level: level, notify: notify, warnedAt: warned }
}

function shouldDismissLowBatteryWarning(device, dischargingState, warningVisible, recoveryThreshold) {
  if (!warningVisible || !device || !device.isPresent) return false
  return !isDischarging(device, dischargingState) || batteryPercentage(device) > recoveryThreshold
}

function shouldRearmLowBatteryWarning(device, dischargingState) {
  return !!(device && device.isPresent && !isDischarging(device, dischargingState))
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

// Usage history for the power panel: one tally per hour the shell saw, keyed
// by the hour's start in epoch seconds (hours of UTC, so a zone offset by half
// an hour sees them run 14:30 to 15:30), holding the seconds the screen was
// on, the seconds on external power, the battery used (every drop between
// records, so a dip that is charged back within the hour still counts), and
// the last battery level.
function parseUsage(text) {
  try {
    var parsed = JSON.parse(text)
    return parsed && typeof parsed === "object" && !Array.isArray(parsed) ? parsed : {}
  } catch (e) {
    return {}
  }
}

// `held` is what has been true since the last record and `now` what is true at
// this one: { at, plugged, screenOn, level }, at in epoch seconds.
// Records further apart than maxGap span a suspend: the screen was off for
// it, and it was on external power only if it was at both ends.
function recordUsage(hours, held, now, maxGap) {
  var current = now.at - now.at % 3600
  var oldest = current - 23 * 3600
  var next = {}
  for (var key in hours) if (Number(key) >= oldest && Number(key) <= current) next[key] = hours[key]

  var slept = held && now.at - held.at > maxGap
  var plugged = held && held.plugged && (!slept || now.plugged)
  var screenOn = held && held.screenOn && !slept
  if (plugged || screenOn) {
    var end
    for (var t = Math.max(held.at, oldest); t < now.at; t = end) {
      var start = t - t % 3600
      end = Math.min(start + 3600, now.at)
      var hour = next[start] || { screen: 0, plugged: 0 }
      next[start] = {
        screen: hour.screen + (screenOn ? end - t : 0),
        plugged: hour.plugged + (plugged ? end - t : 0),
        used: hour.used,
        level: hour.level
      }
    }
  }

  var last = next[current] || { screen: 0, plugged: 0 }
  next[current] = {
    screen: last.screen,
    plugged: last.plugged,
    // A drop since a record older than the window is mostly older drain.
    used: (last.used || 0) + (held && held.at >= oldest ? Math.max(0, held.level - now.level) : 0),
    level: now.level
  }
  return next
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
    shouldDismissLowBatteryWarning: shouldDismissLowBatteryWarning,
    shouldRearmLowBatteryWarning: shouldRearmLowBatteryWarning,
    parseActiveProfile: parseActiveProfile,
    profileAfterRead: profileAfterRead,
    shouldRearmChargeLimit: shouldRearmChargeLimit,
    parseUsage: parseUsage,
    recordUsage: recordUsage,
    chargerAnnounceMinMs: chargerAnnounceMinMs,
    shouldAnnounceChargerConnected: shouldAnnounceChargerConnected,
    stepChargerAnnounce: stepChargerAnnounce
  }
}
