.pragma library

// Shared state and command queue across every mounted omarchy.mv7plus bar
// widget (one per monitor), so mute icons, panel controls, and hotplug state
// never diverge between displays and rapid writes never duplicate HID traffic.

var listeners = []
var leader = null
var pendingCmds = []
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
  playbackLevel: 100,
  ledMode: "live",
  ledBrightness: 4,
  ledLiveTheme: 0,
  ledSolidTheme: 0,
  ledSolidColor: "#b2ff33",
  ledPulsingColor: "#b2ff33",
  ledSolidFollowTheme: false,
  ledPulsingFollowTheme: false,
  ledStateLoaded: false,
  ledFollowInferred: false
}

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
  ["playback_level", "playbackLevel", "num"],
  ["led_mode", "ledMode", "str"],
  ["led_brightness", "ledBrightness", "num"],
  ["led_live_theme", "ledLiveTheme", "num"],
  ["led_solid_theme", "ledSolidTheme", "num"],
  ["led_solid_color", "ledSolidColor", "str"],
  ["led_pulsing_color", "ledPulsingColor", "str"]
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
  "monitor playback": "playback_level",
  "led off": "led_mode",
  "led mode": "led_mode",
  "led brightness": "led_brightness",
  "led palette": "led_live_theme",
  "led theme": "led_live_theme",
  "led color": "led_color"
}

function cmdKey(args) {
  if (!args || args.length === 0) return ""
  if (args[0] === "status" || args[0] === "preset") return args[0]
  if (args[0] === "led" && args[1] === "color" && args.length >= 3
      && (args[2] === "solid" || args[2] === "pulsing")) {
    return "led_color_" + args[2]
  }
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

function setOptimisticBatch(patch) {
  for (var k in patch) {
    if (Object.prototype.hasOwnProperty.call(patch, k)) {
      state[k] = patch[k]
    }
  }
  broadcast()
}

function isLedKey(key) {
  return key.indexOf("led_") === 0
}

function hasPendingWrite(key) {
  for (var i = 0; i < pendingCmds.length; i++) {
    var k = cmdKey(pendingCmds[i])
    if (k === "preset" || k === key) return true
    if (isLedKey(key) && (k === "led_mode" || k === "led_color")) return true
    if (k === "led_color_solid" && (key === "led_mode" || key === "led_solid_theme" || key === "led_solid_color")) return true
    if (k === "led_color_pulsing" && key === "led_pulsing_color") return true
  }
  return false
}

function enqueue(args, runner) {
  if (!leader) leader = runner
  if (running) {
    var slot = cmdKey(args)
    pendingCmds = pendingCmds.filter(function(c) { return cmdKey(c) !== slot })
    pendingCmds.push(args)
    return
  }
  running = true
  leader.execCli(args)
}

function drainNext() {
  if (!leader || running || pendingCmds.length === 0) return
  var next = pendingCmds.shift()
  running = true
  leader.execCli(next)
}

function applySnapshot(raw) {
  var trimmed = String(raw || "").trim()
  if (!trimmed) return
  var data
  try {
    data = JSON.parse(trimmed)
  } catch (e) {
    return
  }
  state.deviceConnected = Boolean(data.connected)
  state.deviceError = data.error ? String(data.error) : ""
  if (!state.deviceConnected) {
    broadcast()
    return
  }
  var st = data.state
  if (st && typeof st === "object") {
    // Merge every field that has no newer write waiting in the queue so full
    // preset snapshots are never discarded when a follow-up set is queued.
    for (var i = 0; i < FIELD_MAP.length; i++) {
      var key = FIELD_MAP[i][0]
      var prop = FIELD_MAP[i][1]
      var kind = FIELD_MAP[i][2]
      if (st[key] === null || st[key] === undefined) continue
      if (isLedKey(key)) state.ledStateLoaded = true
      if (hasPendingWrite(key)) continue
      if (kind === "bool") state[prop] = Number(st[key]) !== 0
      else if (kind === "str") state[prop] = String(st[key])
      else state[prop] = Number(st[key])
    }
  }
  broadcast()
}

function finishExec(raw) {
  running = false
  applySnapshot(raw)
  drainNext()
}

function markDisconnected() {
  state.deviceConnected = false
  state.deviceError = ""
  state.ledStateLoaded = false
  state.ledFollowInferred = false
  pendingCmds = []
  broadcast()
}
