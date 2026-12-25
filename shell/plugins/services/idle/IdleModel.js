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

// Stay Awake can end on its own. The end time is whole Unix seconds, and 0
// means it stays on until turned off.
function stayAwakeUntilFor(minutes, nowMs) {
  var n = Math.floor(Number(minutes))
  if (!isFinite(n) || n <= 0) return 0
  return Math.floor(nowMs / 1000) + n * 60
}

// Read from a file and handed to a shell command, so anything but a plain
// count of seconds this side of 2100 reads as no end time.
function parseStayAwakeUntil(text) {
  var value = String(text === undefined || text === null ? "" : text).trim()
  if (!/^[0-9]{1,10}$/.test(value)) return 0
  var n = Number(value)
  return n > 0 && n < 4102444800 ? n : 0
}

function stayAwakeExpired(untilSeconds, nowMs) {
  return untilSeconds > 0 && untilSeconds * 1000 <= nowMs
}

// What the saved state asks for: "end" when its end time has passed (the
// shell was down, or the machine off, when it came), "clear" for an end time
// left behind after Stay Awake was turned off elsewhere, else "keep".
function stayAwakeStateAction(enabled, untilSeconds, nowMs) {
  if (enabled && stayAwakeExpired(untilSeconds, nowMs)) return "end"
  if (!enabled && untilSeconds > 0) return "clear"
  return "keep"
}

// A timer only ends the Stay Awake it was set for: an older one firing after
// a newer choice (another end time, or until turned off) leaves it alone.
function stayAwakeTimerCurrent(stayAwake, untilSeconds, firedUntilSeconds) {
  return !!stayAwake && untilSeconds > 0 && untilSeconds === firedUntilSeconds
}

if (typeof module !== "undefined") {
  module.exports = {
    secondsFromConfig: secondsFromConfig,
    firstIdleTimeout: firstIdleTimeout,
    delayAfterFirstIdle: delayAfterFirstIdle,
    stayAwakeUntilFor: stayAwakeUntilFor,
    parseStayAwakeUntil: parseStayAwakeUntil,
    stayAwakeExpired: stayAwakeExpired,
    stayAwakeStateAction: stayAwakeStateAction,
    stayAwakeTimerCurrent: stayAwakeTimerCurrent
  }
}
