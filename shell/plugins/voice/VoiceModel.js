var BUILTIN_EFFECTS = {
  halo: "effects/HaloEffect.qml",
  ribbons: "effects/RibbonsEffect.qml",
  bars: "effects/BarsEffect.qml",
  blocks: "effects/BlocksEffect.qml",
  orb: "effects/OrbEffect.qml",
  clippy: "effects/ClippyEffect.qml",
  omi: "effects/OmiEffect.qml"
}

function normalizePhase(raw) {
  var phase = String(raw || "idle").toLowerCase().trim()
  if (phase === "listening" || phase === "thinking" || phase === "speaking") {
    return phase
  }
  return "idle"
}

function normalizeEffectName(raw) {
  var name = String(raw || "auto").trim()
  if (/^[A-Za-z0-9][A-Za-z0-9_-]{0,31}$/.test(name)) {
    var lower = name.toLowerCase()
    if (lower === "auto" || Object.prototype.hasOwnProperty.call(BUILTIN_EFFECTS, lower)) {
      return lower
    }
    return name
  }
  return "auto"
}

function effectFromConfig(configJson) {
  if (typeof configJson !== "string" || configJson.trim() === "") {
    return "auto"
  }
  try {
    var decoded = JSON.parse(configJson)
    if (decoded && typeof decoded === "object" && !Array.isArray(decoded) && typeof decoded.effect === "string") {
      return normalizeEffectName(decoded.effect)
    }
  } catch (e) {
    return "auto"
  }
  return "auto"
}

function number(value, fallback, least, most) {
  var n = parseFloat(value)
  return isFinite(n) ? Math.max(least, Math.min(most, n)) : fallback
}

// The index of the hue nearest to the given one, or -1 when there is none. Hues go from 0 to 1 around the color wheel, and a gray's is below 0.
function nearestHue(hue, hues) {
  var nearest = -1
  var least = 1
  for (var i = 0; hue >= 0 && i < hues.length; i++) {
    var apart = Math.abs(hue - hues[i])
    apart = Math.min(apart, 1 - apart)
    if (hues[i] >= 0 && apart < least) {
      nearest = i
      least = apart
    }
  }
  return nearest
}

// `auto` is the theme's shape, from its [omi] section, which can only name a built-in one.
function effectSource(name, userEffectsDir, themeShape) {
  var clean = normalizeEffectName(name)
  if (clean === "auto") {
    clean = normalizeEffectName(themeShape)
    userEffectsDir = ""
  }
  if (Object.prototype.hasOwnProperty.call(BUILTIN_EFFECTS, clean)) {
    return BUILTIN_EFFECTS[clean]
  }
  var dir = String(userEffectsDir || "").replace(/\/+$/, "")
  if (dir !== "" && dir.charAt(0) === "/") {
    return "file://" + (dir + "/" + clean + ".qml").split("/").map(encodeURIComponent).join("/")
  }
  return BUILTIN_EFFECTS.halo
}

function stateFromPayload(payloadJson) {
  var parsed = {}
  if (typeof payloadJson === "string" && payloadJson.trim() !== "") {
    try {
      var decoded = JSON.parse(payloadJson)
      if (decoded && typeof decoded === "object" && !Array.isArray(decoded)) {
        parsed = decoded
      }
    } catch (e) {
      parsed = {}
    }
  }

  var active = parsed.active === true
  var phase = active ? normalizePhase(parsed.phase || "listening") : "idle"
  var assistantText = String(parsed.assistant_text || "")
  var command = String(parsed.command || "")
  var directory = String(parsed.directory || "")
  var confirmation = active && typeof parsed.confirmation === "string" && (assistantText + command + directory).trim() !== ""
    ? parsed.confirmation.trim()
    : ""
  // What Omi says is heard, not shown, unless it can't be spoken or asks for approval.
  var replyText = active && (parsed.text_reply === true || confirmation !== "") ? assistantText : ""
  var effect = typeof parsed.effect === "string" && parsed.effect.trim() !== ""
    ? normalizeEffectName(parsed.effect)
    : ""

  return {
    opened: active,
    phase: phase,
    bgTasks: Math.max(0, Number(parsed.bg_tasks || 0) || 0),
    replyText: replyText,
    rightToLeft: parsed.right_to_left === true,
    effect: effect,
    keys: active && Array.isArray(parsed.keys) ? parsed.keys.map(String) : [],
    yourTurn: parsed.your_turn === true,
    confirmation: confirmation,
    command: command,
    directory: directory
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    BUILTIN_EFFECTS: BUILTIN_EFFECTS,
    normalizePhase: normalizePhase,
    normalizeEffectName: normalizeEffectName,
    effectFromConfig: effectFromConfig,
    effectSource: effectSource,
    number: number,
    nearestHue: nearestHue,
    stateFromPayload: stateFromPayload
  }
}
