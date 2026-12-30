var BUILTIN_EFFECTS = {
  halo: "effects/HaloEffect.qml",
  ribbons: "effects/RibbonsEffect.qml"
}

function normalizePhase(raw) {
  var phase = String(raw || "idle").toLowerCase().trim()
  if (phase === "listening" || phase === "thinking" || phase === "speaking") {
    return phase
  }
  return "idle"
}

function normalizeEffectName(raw) {
  var name = String(raw || "halo").trim()
  if (/^[A-Za-z0-9][A-Za-z0-9_-]{0,31}$/.test(name)) {
    var lower = name.toLowerCase()
    if (Object.prototype.hasOwnProperty.call(BUILTIN_EFFECTS, lower)) {
      return lower
    }
    return name
  }
  return "halo"
}

function effectFromConfig(configJson) {
  if (typeof configJson !== "string" || configJson.trim() === "") {
    return "halo"
  }
  try {
    var decoded = JSON.parse(configJson)
    if (decoded && typeof decoded === "object" && !Array.isArray(decoded) && typeof decoded.effect === "string") {
      return normalizeEffectName(decoded.effect)
    }
  } catch (e) {
    return "halo"
  }
  return "halo"
}

function effectSource(name, userEffectsDir) {
  var clean = normalizeEffectName(name)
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
  var confirmation = active && typeof parsed.confirmation === "string" ? parsed.confirmation : ""
  // What Omi says is heard, not shown, unless it can't be spoken or asks for approval.
  var replyText = active && (parsed.text_reply === true || confirmation !== "") ? String(parsed.assistant_text || "") : ""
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
    confirmation: confirmation,
    command: String(parsed.command || ""),
    directory: String(parsed.directory || "")
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    BUILTIN_EFFECTS: BUILTIN_EFFECTS,
    normalizePhase: normalizePhase,
    normalizeEffectName: normalizeEffectName,
    effectFromConfig: effectFromConfig,
    effectSource: effectSource,
    stateFromPayload: stateFromPayload
  }
}
