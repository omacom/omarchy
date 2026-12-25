.pragma library

// Shared state and command queue across every mounted omarchy.mv7plus bar
// widget (one per monitor), so mute icons, panel controls, and hotplug state
// never diverge between displays and rapid writes never duplicate HID traffic.

var listeners = []
var leader = null
var pendingCmds = []
var currentCmd = null
var running = false

var state = {
  deviceConnected: false,
  deviceError: "",
  autoLevel: true,
  gainDb: 28.0,
  micMuted: false,
  hpfMode: 0,
  limiterOn: false,
  compressorMode: 0,
  denoiserOn: false,
  popperStopperOn: false,
  tonePct: 0,
  reverbOutputOn: false,
  reverbType: 0,
  reverbIntensity: 0,
  reverbMonitorOn: false,
  micLevel: 100,
  playbackLevel: 100
}

// Last values the microphone itself reported, restored when a write fails.
var confirmed = Object.assign({}, state)

var FIELD_MAP = [
  ["auto_level", "autoLevel", "bool"],
  ["gain_db", "gainDb", "num"],
  ["mute", "micMuted", "bool"],
  ["hpf", "hpfMode", "num"],
  ["limiter", "limiterOn", "bool"],
  ["compressor", "compressorMode", "num"],
  ["denoiser", "denoiserOn", "bool"],
  ["popper_stopper", "popperStopperOn", "bool"],
  ["tone_pct", "tonePct", "num"],
  ["reverb_output", "reverbOutputOn", "bool"],
  ["reverb_type", "reverbType", "num"],
  ["reverb_intensity", "reverbIntensity", "num"],
  ["reverb_monitor", "reverbMonitorOn", "bool"],
  ["mic_level", "micLevel", "num"],
  ["playback_level", "playbackLevel", "num"]
]

var CLI_KEY_MAP = {
  "mode": "auto_level",
  "gain": "gain_db",
  "mute": "mute",
  "hpf": "hpf",
  "limiter": "limiter",
  "compressor": "compressor",
  "denoiser": "denoiser",
  "popper": "popper_stopper",
  "tone": "tone_pct",
  "reverb": "reverb_output",
  "reverb type": "reverb_type",
  "reverb intensity": "reverb_intensity",
  "reverb monitor": "reverb_monitor",
  "monitor mic": "mic_level",
  "monitor playback": "playback_level"
}

function cmdKey(args) {
  if (!args || args.length === 0) return ""
  if (args[0] === "status" || args[0] === "preset") return args[0]
  if (args.length >= 2) {
    var two = args[0] + " " + args[1]
    if (CLI_KEY_MAP[two]) return CLI_KEY_MAP[two]
  }
  return CLI_KEY_MAP[args[0]] || args[0]
}

function isLeader(panel) {
  return leader === panel
}

function register(panel) {
  if (listeners.indexOf(panel) < 0) listeners.push(panel)
  if (!leader) leader = panel
  panel.syncFromStore(state)
}

function unregister(panel) {
  listeners = listeners.filter(function(p) { return p !== panel })
  if (leader === panel) {
    var wasRunning = running
    running = false
    leader = listeners.length > 0 ? listeners[0] : null
    if (wasRunning) restoreConfirmed()
    if (leader) {
      if (wasRunning || (leader.pipewireHasMv7 && !state.deviceConnected)) {
        enqueue(["status"], leader)
      } else if (pendingCmds.length > 0) {
        drainNext()
      }
    }
  }
}

function broadcast() {
  for (var i = 0; i < listeners.length; i++) {
    listeners[i].syncFromStore(state)
  }
}

function setOptimistic(prop, value) {
  state[prop] = value
  broadcast()
}

function hasPendingWrite(key) {
  for (var i = 0; i < pendingCmds.length; i++) {
    var k = cmdKey(pendingCmds[i])
    if (k === "preset" || k === key) return true
  }
  return false
}

function execute(args) {
  running = true
  currentCmd = args
  leader.execCli(args)
}

function enqueue(args, runner) {
  if (!leader) leader = runner
  if (running) {
    var slot = cmdKey(args)
    pendingCmds = pendingCmds.filter(function(c) { return cmdKey(c) !== slot })
    pendingCmds.push(args)
    return
  }
  execute(args)
}

function drainNext() {
  if (!leader || running || pendingCmds.length === 0) return
  execute(pendingCmds.shift())
}

// Returns true when the microphone reported the value the current command set.
function applySnapshot(raw) {
  var trimmed = String(raw || "").trim()
  if (!trimmed) return false
  var data
  try {
    data = JSON.parse(trimmed)
  } catch (e) {
    return false
  }
  state.deviceConnected = Boolean(data.connected)
  state.deviceError = data.error ? String(data.error) : ""
  if (!state.deviceConnected) {
    broadcast()
    return false
  }
  var st = data.state
  var hasState = Boolean(st && typeof st === "object")
  if (hasState) {
    // Merge every field that has no newer write waiting in the queue so full
    // preset snapshots are never discarded when a follow-up set is queued.
    for (var i = 0; i < FIELD_MAP.length; i++) {
      var key = FIELD_MAP[i][0]
      var prop = FIELD_MAP[i][1]
      var kind = FIELD_MAP[i][2]
      if (st[key] === null || st[key] === undefined) continue
      confirmed[prop] = kind === "bool" ? Number(st[key]) !== 0 : Number(st[key])
      if (hasPendingWrite(key)) continue
      state[prop] = confirmed[prop]
    }
  }
  broadcast()
  var expected = cmdKey(currentCmd)
  if (expected === "status") return hasState
  if (expected === "preset") expected = "mute"
  return hasState && st[expected] !== null && st[expected] !== undefined
}

function restoreConfirmed() {
  // A failed write may still have unmuted the mic. Show it live until it reports
  // otherwise: a mic wrongly shown as muted is the dangerous mistake.
  var key = cmdKey(currentCmd)
  if (key === "mute" || key === "preset") confirmed.micMuted = false
  // A queued preset shows no values of its own, so only a queued write to the
  // same control keeps its optimistic value.
  var queued = pendingCmds.map(cmdKey)
  for (var i = 0; i < FIELD_MAP.length; i++) {
    if (queued.indexOf(FIELD_MAP[i][0]) < 0) state[FIELD_MAP[i][1]] = confirmed[FIELD_MAP[i][1]]
  }
  broadcast()
}

function finishExec(raw) {
  var wasStatus = cmdKey(currentCmd) === "status"
  running = false
  if (!applySnapshot(raw)) {
    restoreConfirmed()
    // The write may still have reached the microphone, so read it back once.
    if (state.deviceConnected && !wasStatus && !hasPendingWrite("status")) pendingCmds.push(["status"])
  }
  drainNext()
}

function markDisconnected() {
  state.deviceConnected = false
  state.deviceError = ""
  pendingCmds = []
  broadcast()
}
