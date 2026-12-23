// Back off missing prompts and fast device errors; ordinary mismatches
// and a full scan window without a finger keep the normal swipe interval.
var MATCH_RETRY_MS = 250
var FAST_ERROR_MS = 2000
var NUDGE_COOLDOWN_MS = 2000
var IDLE_CLEAR_MS = 32000
var ERROR_RETRY_BASE_MS = 1000
// Leave enough idle time for fprintd to exit and clear a wedged claim.
var FPRINTD_IDLE_EXIT_MS = 30000
var ERROR_RETRY_CAP_MS = 40000
var UNAVAILABLE_AFTER = 3
// Abort before the D-Bus claim timeout, while allowing slow device opens.
var REACH_TIMEOUT_MS = 20000
// Monotonic timers pause across suspend; a wall-clock gap detects resume.
var SLEEP_GAP_MS = 2000
// Ignore transient misses while the asynchronous resume restart lands.
var RESUME_GRACE_MS = 5000
// A finger the reader reported but never released ends its scan here. The
// verdict or the finger leaving ends it first on a working reader; this is
// for a daemon that forgot to clear the status, so the icon can't pulse on.
var SCAN_TIMEOUT_MS = 5000
// A rejected finger shows for this long, then the icon waits again. Long
// enough to be seen after the hand has lifted, short enough that a wrong
// finger doesn't linger long after the next verdict.
var REJECT_SHOW_MS = 1200
// A bus restart can make gdbus exit at once. Back off quick exits so a
// broken watch cannot spin for the whole lock; steady runs reset the streak.
var MONITOR_QUICK_EXIT_MS = 1000
var MONITOR_RESTART_BASE_MS = 1000
var MONITOR_RESTART_CAP_MS = 60000
var MONITOR_RESTART_GRACE_EXITS = 4

function monitorRestartDelayMs(quickExits) {
  var exp = Math.max(0, quickExits - MONITOR_RESTART_GRACE_EXITS)
  return Math.min(MONITOR_RESTART_CAP_MS, MONITOR_RESTART_BASE_MS * Math.pow(2, exp))
}

function retryDelayMs(streak) {
  if (streak <= 0) return MATCH_RETRY_MS
  var delay = ERROR_RETRY_BASE_MS * Math.pow(2, streak - 1)
  return Math.min(delay, ERROR_RETRY_CAP_MS)
}

// Preserve the daemon idle window even under continuous user activity.
function shouldNudge(nowMs, lastNudgeMs, lastSettleMs, currentIntervalMs) {
  if (currentIntervalMs <= MATCH_RETRY_MS) return false
  var sinceNudge = nowMs - lastNudgeMs
  var sinceSettle = nowMs - lastSettleMs
  // A backward clock step cannot count as a completed idle window.
  if (sinceNudge >= 0 && sinceNudge < Math.max(NUDGE_COOLDOWN_MS, currentIntervalMs)) return false
  if (sinceSettle < 0) sinceSettle = 0
  if (currentIntervalMs >= ERROR_RETRY_CAP_MS && sinceSettle < IDLE_CLEAR_MS) return false
  return true
}


// A failed probe is unknown, so it cannot disable authentication for the lock.
function classifyProbe(text) {
  var s = String(text || "").trim()
  if (/^[ \t]*-[ \t]*#[0-9]+:/m.test(s)) return "yes"
  if (s === "no") return "no"
  if (/has no fingers enrolled/i.test(s)) return "no"
  return "unknown"
}

// Resume-time misses stay at the first tier while fprintd restarts.
function nextStreak(streak, usableAttempt, inResumeGrace) {
  if (usableAttempt) return 0
  if (inResumeGrace) return 1
  return streak + 1
}

// Event-loop stalls may also open the grace window; retries remain paced.
function spannedSleep(elapsedMs, expectedMs) {
  return elapsedMs > expectedMs + SLEEP_GAP_MS
}

function inResumeGrace(nowMs, resumedAtMs) {
  if (resumedAtMs <= 0) return false
  var elapsed = nowMs - resumedAtMs
  return elapsed >= 0 && elapsed < RESUME_GRACE_MS
}

// A few consecutive misses avoid reporting a single claim conflict.
function isUnavailable(streak) {
  return streak >= UNAVAILABLE_AFTER
}

// fprintd publishes the reader's finger status as the device's finger-present
// property, and `gdbus monitor` prints each change on one line:
//   /net/reactivated/Fprint/Device/0: org.freedesktop.DBus.Properties.PropertiesChanged
//     ('net.reactivated.Fprint.Device', {'finger-present': <true>}, @as [])
// True for a finger landing, false for one leaving, null for any other line.
function parseFingerPresent(line) {
  var text = String(line || "")
  if (text.indexOf("PropertiesChanged") === -1) return null
  var match = /'finger-present':\s*<(true|false)>/.exec(text)
  if (!match) return null
  return match[1] === "true"
}

// True when fprintd reports the reader is actively waiting for a finger,
// false when verification stops, null for any other line.
function parseFingerNeeded(line) {
  var text = String(line || "")
  if (text.indexOf("PropertiesChanged") === -1) return null
  var match = /'finger-needed':\s*<(true|false)>/.exec(text)
  if (!match) return null
  return match[1] === "true"
}

// Parse fprintd's VerifyStatus signal lines from `gdbus monitor`:
//   /net/reactivated/Fprint/Device/0: net.reactivated.Fprint.Device.VerifyStatus ('verify-match', true)
// Returns "match", "reject", "error", or null.
function parseVerifyStatus(line) {
  var text = String(line || "")
  if (text.indexOf("VerifyStatus") === -1) return null
  var match = /'(verify-[a-z0-9-]+)'/.exec(text)
  if (!match) return null
  var status = match[1]
  if (status === "verify-match") return "match"
  if (status === "verify-disconnected" || status === "verify-unknown-error") return "error"
  return "reject"
}

// True when fprintd exits or loses its D-Bus name, so indicators clear any
// active/scanning state instead of staying wedged.
function parseNameOwnerLost(line) {
  var text = String(line || "")
  if (text.indexOf("does not have an owner") !== -1) return true
  if (text.indexOf("NameOwnerChanged") !== -1 &&
      text.indexOf("net.reactivated.Fprint") !== -1 &&
      /,\s*''\)\s*$/.test(text)) {
    return true
  }
  return false
}

if (typeof module !== "undefined") {
  module.exports = {
    MATCH_RETRY_MS: MATCH_RETRY_MS,
    FAST_ERROR_MS: FAST_ERROR_MS,
    NUDGE_COOLDOWN_MS: NUDGE_COOLDOWN_MS,
    IDLE_CLEAR_MS: IDLE_CLEAR_MS,
    shouldNudge: shouldNudge,
    ERROR_RETRY_BASE_MS: ERROR_RETRY_BASE_MS,
    ERROR_RETRY_CAP_MS: ERROR_RETRY_CAP_MS,
    FPRINTD_IDLE_EXIT_MS: FPRINTD_IDLE_EXIT_MS,
    UNAVAILABLE_AFTER: UNAVAILABLE_AFTER,
    REACH_TIMEOUT_MS: REACH_TIMEOUT_MS,
    SLEEP_GAP_MS: SLEEP_GAP_MS,
    RESUME_GRACE_MS: RESUME_GRACE_MS,
    SCAN_TIMEOUT_MS: SCAN_TIMEOUT_MS,
    REJECT_SHOW_MS: REJECT_SHOW_MS,
    MONITOR_QUICK_EXIT_MS: MONITOR_QUICK_EXIT_MS,
    MONITOR_RESTART_BASE_MS: MONITOR_RESTART_BASE_MS,
    MONITOR_RESTART_CAP_MS: MONITOR_RESTART_CAP_MS,
    MONITOR_RESTART_GRACE_EXITS: MONITOR_RESTART_GRACE_EXITS,
    monitorRestartDelayMs: monitorRestartDelayMs,
    parseFingerPresent: parseFingerPresent,
    parseFingerNeeded: parseFingerNeeded,
    parseVerifyStatus: parseVerifyStatus,
    parseNameOwnerLost: parseNameOwnerLost,
    spannedSleep: spannedSleep,
    classifyProbe: classifyProbe,
    inResumeGrace: inResumeGrace,
    retryDelayMs: retryDelayMs,
    nextStreak: nextStreak,
    isUnavailable: isUnavailable
  }
}
