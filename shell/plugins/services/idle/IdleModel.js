function secondsFromConfig(value, fallback) {
  var n = Number(value)
  if (!isFinite(n) || n < 0) return fallback
  return Math.floor(n)
}

// 0 means the action is disabled, not "fire immediately". min(0, 300) would
// otherwise make IdleMonitor report idle as soon as an inhibitor is released.
function firstIdleTimeout(screensaverSeconds, lockSeconds) {
  var times = []
  if (screensaverSeconds > 0) times.push(screensaverSeconds)
  if (lockSeconds > 0) times.push(lockSeconds)
  if (times.length === 0) return 0
  var min = times[0]
  for (var i = 1; i < times.length; i++) {
    if (times[i] < min) min = times[i]
  }
  return min
}

function delayAfterFirstIdle(timeoutSeconds, firstIdleSeconds) {
  if (!(timeoutSeconds > 0)) return 0
  var delay = timeoutSeconds - firstIdleSeconds
  return delay > 0 ? delay : 0
}

function parsePresenceState(text) {
  var value = String(text || "").trim()
  if (value === "present" || value === "absent") return value
  return ""
}

function presenceDimDelay(dimSeconds, lockSeconds) {
  if (!(dimSeconds > 0) || !(lockSeconds > dimSeconds)) return 0
  return dimSeconds
}

function shouldPresenceLock(state, seenPresent, walkAwayEnabled, idleEnabled, lockEnabled, compositorIdle) {
  return state === "absent" && !!seenPresent && !!walkAwayEnabled && !!idleEnabled && !!lockEnabled && !!compositorIdle
}

if (typeof module !== "undefined") {
  module.exports = {
    secondsFromConfig: secondsFromConfig,
    firstIdleTimeout: firstIdleTimeout,
    delayAfterFirstIdle: delayAfterFirstIdle,
    parsePresenceState: parsePresenceState,
    presenceDimDelay: presenceDimDelay,
    shouldPresenceLock: shouldPresenceLock
  }
}
