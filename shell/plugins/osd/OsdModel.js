function clamp(value, min, max) {
  return Math.max(min, Math.min(max, value))
}

// The widest glyph `iconFor` can return. The progress OSD sizes its icon
// column to it so the bar keeps its place as the icon changes.
var widestIcon = ""

function iconFor(name, percent, port) {
  var n = String(name || "").toLowerCase()
  if (n === "volume-muted" || n === "volume-mute" || n === "muted" || n === "mute") return ""
  if (port?.headphones && /^(volume|volume-(low|medium|high))$/.test(n)) return port.airpods?.earbuds ? "󱡏" : "󰋋"
  if (n === "volume-low") return ""
  if (n === "volume-medium") return ""
  if (n === "volume-high" || n === "volume") return ""
  if (n === "microphone-muted" || n === "microphone-off" || n === "mic-muted" || n === "mic-off") return "󰍭"
  if (n === "microphone" || n === "mic") return "󰍬"
  if (n === "camera-off" || n === "camera-muted" || n === "camera-disabled") return "󰗟"
  if (n === "camera" || n === "webcam") return "󰄀"
  if (n === "keyboard") return "󰌌"
  if (n === "brightness" || n === "display") return "󰍹"
  if (n === "touchpad") return "󰟸"
  if (n === "touch" || n === "touchscreen") return "󰝁"
  if (n === "reboot" || n === "restart") return "󰜉"
  if (n === "shutdown" || n === "power" || n === "poweroff") return "󰐥"
  if (n === "power-profile-power-saver") return "󰌪"
  if (n === "power-profile-balanced") return "󰊚"
  if (n === "power-profile-performance") return "󰓅"
  if (n === "logout" || n === "sign-out" || n === "leave") return "󰍃"
  if (n === "media" || n === "player") return "󰝚"
  if (n === "media-source" || n === "player-source") return "󰝚"
  if (n === "media-play" || n === "player-play") return "󰐊"
  if (n === "media-pause" || n === "player-pause") return "󰏤"
  if (n === "media-next" || n === "player-next") return "󰒭"
  if (n === "media-previous" || n === "player-previous") return "󰒮"
  if (n.length > 0) return name
  if (percent <= 0) return ""
  if (percent <= 33) return ""
  if (percent <= 66) return ""
  return ""
}

// fmt(value) writes the percentage in the display language; QML passes
// I18n.formatNumber, and without it the digits stay as they are.
function stateForShow(iconName, rawMessage, rawValue, rawMax, rawDuration, fmt, port) {
  var number = typeof fmt === "function" ? fmt : function(v) { return String(v) }
  var maxValue = Math.max(1, parseInt(rawMax || "100", 10))
  var parsedValue = parseInt(rawValue || "0", 10)
  var hasProgress = rawValue !== "" && !isNaN(parsedValue) && rawMessage === ""
  var value = hasProgress ? clamp(parsedValue, 0, maxValue) : 0
  // Keep values above maxValue on the label so boosted audio sinks still read
  // e.g. 125% while the bar stays clamped to maxValue.
  var percent = hasProgress ? Math.max(0, Math.round(parsedValue * 100 / maxValue)) : -1
  var parsedDuration = parseInt(rawDuration || "1200", 10)

  return {
    iconKey: String(iconName || "").toLowerCase(),
    maxValue: maxValue,
    hasProgress: hasProgress,
    value: value,
    percent: percent,
    message: String(rawMessage || (hasProgress ? number(percent) + "%" : "")),
    icon: iconFor(iconName, percent, hasProgress ? port : undefined),
    duration: isNaN(parsedDuration) ? 1200 : Math.max(0, parsedDuration)
  }
}

// Maximum time an OSD may stay visible on the lock screen. Sticky (0 ms)
// payloads are rejected while locked so nothing lingers over the prompt.
var LOCK_MAX_DURATION_MS = 3000

function isLockProgressKey(key) {
  return key === "volume"
    || key === "volume-low"
    || key === "volume-medium"
    || key === "volume-high"
    || key === "volume-muted"
    || key === "volume-mute"
    || key === "muted"
    || key === "mute"
    || key === "brightness"
    || key === "display"
    || key === "keyboard"
}

function isLockStatusMessageKey(key) {
  return key === "microphone"
    || key === "mic"
    || key === "microphone-muted"
    || key === "microphone-off"
    || key === "mic-muted"
    || key === "mic-off"
    || key === "camera"
    || key === "webcam"
    || key === "camera-off"
    || key === "camera-muted"
    || key === "camera-disabled"
    || key === "touchpad"
    || key === "touch"
    || key === "touchscreen"
    || key === "power-profile-power-saver"
    || key === "power-profile-balanced"
    || key === "power-profile-performance"
}

function isLockIconOnlyKey(key) {
  return key === "volume"
    || key === "volume-low"
    || key === "volume-medium"
    || key === "volume-high"
    || key === "volume-muted"
    || key === "volume-mute"
    || key === "muted"
    || key === "mute"
    || key === "media"
    || key === "player"
    || key === "media-source"
    || key === "player-source"
    || key === "media-play"
    || key === "player-play"
    || key === "media-pause"
    || key === "player-pause"
    || key === "media-next"
    || key === "player-next"
    || key === "media-previous"
    || key === "player-previous"
}

// Sanitize an OSD state for display on the lock surface. Allowlists by
// `iconKey` (never by resolved glyph, since unknown keys pass through raw text)
// so hardware adjustments stay visible without leaking track titles, device
// names, app launches, or arbitrary messages. Returns null to suppress.
function lockState(state, fmt) {
  if (!state || state.duration <= 0) return null
  var key = String(state.iconKey || "").toLowerCase()
  var duration = Math.min(state.duration, LOCK_MAX_DURATION_MS)
  var number = typeof fmt === "function" ? fmt : function(v) { return String(v) }

  if (state.hasProgress) {
    if (!isLockProgressKey(key)) return null
    var maxValue = Math.max(1, state.maxValue)
    var value = clamp(state.value, 0, maxValue)
    var percent = (typeof state.percent === "number" && isFinite(state.percent) && state.percent >= 0)
      ? Math.round(state.percent)
      : Math.round(value * 100 / maxValue)
    return {
      iconKey: key,
      maxValue: maxValue,
      hasProgress: true,
      value: value,
      message: number(percent) + "%",
      icon: state.icon,
      duration: duration
    }
  }

  if (isLockStatusMessageKey(key)) {
    return {
      iconKey: key,
      maxValue: state.maxValue,
      hasProgress: false,
      value: 0,
      message: state.message,
      icon: state.icon,
      duration: duration
    }
  }

  if (isLockIconOnlyKey(key)) {
    return {
      iconKey: key,
      maxValue: state.maxValue,
      hasProgress: false,
      value: 0,
      message: "",
      icon: state.icon,
      duration: duration
    }
  }

  return null
}

if (typeof module !== "undefined") {
  module.exports = {
    LOCK_MAX_DURATION_MS: LOCK_MAX_DURATION_MS,
    widestIcon: widestIcon,
    iconFor: iconFor,
    stateForShow: stateForShow,
    lockState: lockState
  }
}
