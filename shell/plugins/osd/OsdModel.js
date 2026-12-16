function clamp(value, min, max) {
  return Math.max(min, Math.min(max, value))
}

// The widest glyph `iconFor` can return. The progress OSD sizes its icon
// column to it so the bar keeps its place as the icon changes.
var widestIcon = ""

function iconFor(name, percent) {
  var n = String(name || "").toLowerCase()
  if (n === "volume-muted" || n === "volume-mute" || n === "muted" || n === "mute") return ""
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

// Whether an OSD shows the output volume, and so can carry the output's
// Bluetooth badge. The volume keys and omarchy-audio-output-volume send a
// volume-* name; the audio panel's scroll wheel sends the speaker or headphone
// glyph itself.
var outputVolumeGlyphs = [iconFor("volume-muted"), iconFor("volume-low"), iconFor("volume-medium"), iconFor("volume-high"), "󰋋"]

function isOutputVolume(name) {
  var n = String(name || "")
  var key = n.toLowerCase()
  if (key.indexOf("volume") === 0 || key === "muted" || key === "mute") return true
  return outputVolumeGlyphs.indexOf(n) !== -1
}

// fmt(value) writes the percentage in the display language; QML passes
// I18n.formatNumber, and without it the digits stay as they are.
function stateForShow(iconName, rawMessage, rawValue, rawMax, rawProgressText, rawDuration, fmt) {
  var number = typeof fmt === "function" ? fmt : function(v) { return String(v) }
  var maxValue = Math.max(1, parseInt(rawMax || "100", 10))
  var parsedValue = parseInt(rawValue || "0", 10)
  var hasProgress = rawValue !== "" && !isNaN(parsedValue) && rawMessage === ""
  var value = hasProgress ? clamp(parsedValue, 0, maxValue) : 0
  var percent = hasProgress ? Math.round(value * 100 / maxValue) : -1
  var parsedDuration = parseInt(rawDuration || "1200", 10)

  return {
    iconKey: String(iconName || "").toLowerCase(),
    maxValue: maxValue,
    hasProgress: hasProgress,
    value: value,
    message: String(rawMessage || (hasProgress ? (rawProgressText || number(percent) + "%") : "")),
    icon: iconFor(iconName, percent),
    duration: isNaN(parsedDuration) ? 1200 : Math.max(0, parsedDuration)
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    widestIcon: widestIcon,
    iconFor: iconFor,
    isOutputVolume: isOutputVolume,
    stateForShow: stateForShow
  }
}
