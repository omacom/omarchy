function secondsFromConfig(value, fallback) {
  var n = Number(value)
  if (!isFinite(n) || n < 0) return fallback
  return Math.floor(n)
}

// Skip the animated idle screensaver on battery or in power-saver so idle
// periods wait straight for lock/DPMS-off instead of rendering an animation.
function shouldSuppressScreensaver(onBattery, powerProfile) {
  return !!onBattery || String(powerProfile || "").trim() === "power-saver"
}

function effectiveScreensaverTimeout(configuredSeconds, suppressed) {
  if (suppressed) return 0
  return configuredSeconds > 0 ? configuredSeconds : 0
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

if (typeof module !== "undefined") {
  module.exports = {
    secondsFromConfig: secondsFromConfig,
    shouldSuppressScreensaver: shouldSuppressScreensaver,
    effectiveScreensaverTimeout: effectiveScreensaverTimeout,
    firstIdleTimeout: firstIdleTimeout,
    delayAfterFirstIdle: delayAfterFirstIdle
  }
}
