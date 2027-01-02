function batteryPercentage(device) {
  if (!device || !device.isPresent) return -1
  return Math.round(Number(device.percentage || 0) * 100)
}

// Read the battery's own state, not UPower.onBattery: a dock or charger that supplies less than
// the machine draws keeps onBattery false while the battery drains.
function isDischarging(device, dischargingState) {
  return !!(device && device.isPresent && device.state === dischargingState)
}

function shouldWarnLowBattery(device, dischargingState, threshold, alreadyNotified, recoveryThreshold) {
  var level = batteryPercentage(device)
  if (level < 0) return { level: level, notify: false, notifiedLowBattery: !!alreadyNotified }

  var discharging = isDischarging(device, dischargingState)
  var low = discharging && level <= threshold
  var notified = level <= threshold && !!(alreadyNotified || low)
  // Keep the latch while discharging below the recovery threshold so a warning
  // still on screen is not duplicated by readings hovering near the warning
  // threshold. Charging clears it; the dismiss flow re-arms after an automatic
  // dismissal.
  if (discharging && alreadyNotified && level <= recoveryThreshold) notified = true
  return {
    level: level,
    notify: low && !alreadyNotified,
    notifiedLowBattery: notified
  }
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

// Seconds since boot (CLOCK_BOOTTIME): advances through suspend, ignores clock steps.
function parseUptime(text) {
  var seconds = parseFloat(text)
  return isFinite(seconds) && seconds >= 0 ? Math.floor(seconds) : -1
}

// `held` is what has been true since the last record and `now` what is true at
// this one: { at, boot, plugged, screenOn, level }, with `at` in epoch seconds
// and optional `boot` in CLOCK_BOOTTIME seconds from /proc/uptime.
// Records further apart than maxGap span a suspend: the screen was off for
// it, and it was on external power only if it was at both ends. When wall time
// diverges from CLOCK_BOOTTIME by more than maxGap, the system clock jumped
// (e.g. NTP sync after a stale RTC on first boot), so drop pre-jump buckets
// and credit only the real elapsed boot time.
function recordUsage(hours, held, now, maxGap, saved, force) {
  var current = now.at - now.at % 3600
  var oldest = current - 23 * 3600
  var hasBoot = !!(held && typeof held.boot === "number" && held.boot >= 0 && typeof now.boot === "number" && now.boot >= 0)
  var wallDelta = held ? now.at - held.at : 0
  var elapsed = hasBoot ? Math.max(0, now.boot - held.boot) : wallDelta
  var jumped = hasBoot && Math.abs(wallDelta - elapsed) > maxGap

  var next = {}
  if (!jumped) {
    for (var key in hours) if (Number(key) >= oldest && Number(key) <= current) next[key] = hours[key]
  }

  var slept = held && elapsed > maxGap
  var plugged = held && held.plugged && (!slept || now.plugged)
  var screenOn = held && held.screenOn && !slept
  var since = now.at - elapsed
  if (held && elapsed > 0 && (plugged || screenOn)) {
    var end
    for (var t = Math.max(since, oldest); t < now.at; t = end) {
      var start = t - t % 3600
      end = Math.min(start + 3600, now.at)
      var hour = next[start] || { screen: 0, plugged: 0 }
      next[start] = {
        screen: Math.min(3600, hour.screen + (screenOn ? end - t : 0)),
        plugged: Math.min(3600, hour.plugged + (plugged ? end - t : 0)),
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
    used: (last.used || 0) + (held && since >= oldest ? Math.max(0, held.level - now.level) : 0),
    level: now.level
  }
  return { history: next, persist: shouldSaveUsage(saved, now, force || jumped) }
}

// Persist whenever the battery level moves by at least 1 percentage point,
// the hour rolls over, the clock steps backward, or 5 minutes pass so a Wayland
// disconnect on shutdown cannot drop up to an hour of charging or usage
// (without jitter-writing at x.5% rounding boundaries).
function shouldSaveUsage(saved, now, force) {
  if (force || !saved) return true
  if (now.at < saved.at) return true
  if (Math.floor(now.at / 3600) !== Math.floor(saved.at / 3600)) return true
  if (Math.abs(now.level - saved.level) >= 1) return true
  return now.at - saved.at >= 300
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
    parseUptime: parseUptime,
    recordUsage: recordUsage,
    shouldSaveUsage: shouldSaveUsage
  }
}
