// What omarchy-user-add panel / omarchy-user-helper session prints, as the
// panel reads it. Every line crosses a pipe from a subprocess, so only known
// events and values are accepted.

var MAX_PEOPLE = 32
var HELLO_MODES = ["plain", "encrypted"]
var NAME_RESULTS = ["ok", "taken", "home", "invalid"]
var PASSWORD_RESULTS = ["ok", "short", "used", "opens-disk"]
var CONFIRM_RESULTS = ["ok", "mismatch"]
var WORK_STEPS = ["account", "disklock", "key", "login"]
var DEMO_SCENARIOS = ["plain", "encrypted", "disklock", "unfinished", "wrong", "taken", "used", "mismatch", "fail", "auto"]

function parseEvent(line) {
  var trimmed = String(line || "").trim()
  if (trimmed === "") return null
  var parts = trimmed.split(" ")
  var kind = parts[0]
  var value = parts.length > 1 ? parts[1] : ""
  var bare = ["unfinished", "wrong", "done"].indexOf(kind) !== -1
  if (parts.length !== (bare ? 1 : 2)) return null

  switch (kind) {
  case "unfinished":
  case "wrong":
  case "done":
    return { kind: kind, value: "" }
  case "disklock":
  case "ask":
    if (!/^[0-9]+$/.test(value)) return null
    var count = parseInt(value, 10)
    return count >= 0 && count <= MAX_PEOPLE ? { kind: kind, value: count } : null
  case "hello":
    return HELLO_MODES.indexOf(value) !== -1 ? { kind: kind, value: value } : null
  case "name":
    return NAME_RESULTS.indexOf(value) !== -1 ? { kind: kind, value: value } : null
  case "password":
    return PASSWORD_RESULTS.indexOf(value) !== -1 ? { kind: kind, value: value } : null
  case "confirm":
    return CONFIRM_RESULTS.indexOf(value) !== -1 ? { kind: kind, value: value } : null
  case "step":
    return WORK_STEPS.indexOf(value) !== -1 ? { kind: kind, value: value } : null
  case "fail":
    return /^[a-z][a-z-]*$/.test(value) ? { kind: kind, value: value } : null
  }
  return null
}

function stepProgress(step, encrypted) {
  switch (step) {
  case "account": return 0.3
  case "disklock": return 0.5
  case "key": return 0.7
  case "login": return 0.9
  case "done": return 1.0
  }
  return encrypted ? 0 : 0
}

function sanitizeUsername(raw) {
  return String(raw || "")
    .toLowerCase()
    .replace(/[^a-z0-9_-]/g, "")
    .replace(/^[^a-z_]+/, "")
    .slice(0, 32)
}

function validDemoScenario(name) {
  var value = String(name || "").trim()
  if (value === "") return "encrypted"
  return DEMO_SCENARIOS.indexOf(value) !== -1 ? value : ""
}

if (typeof module !== "undefined") {
  module.exports = {
    MAX_PEOPLE: MAX_PEOPLE,
    DEMO_SCENARIOS: DEMO_SCENARIOS,
    parseEvent: parseEvent,
    stepProgress: stepProgress,
    sanitizeUsername: sanitizeUsername,
    validDemoScenario: validDemoScenario
  }
}
