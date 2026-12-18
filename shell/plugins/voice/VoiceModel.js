var BUILTIN_EFFECTS = {
  halo: "effects/HaloEffect.qml",
  ribbons: "effects/RibbonsEffect.qml"
}

function normalizePhase(raw) {
  var phase = String(raw || "idle").toLowerCase().trim()
  if (phase === "listening" || phase === "thinking" || phase === "speaking" || phase === "error") {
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

function translator(tr) {
  return typeof tr === "function" ? tr : function(key, english) { return english }
}

function labelForPhase(phase, tr) {
  var t = translator(tr)
  var p = normalizePhase(phase)
  if (p === "listening") return t("voice.listening", "Listening")
  if (p === "thinking") return t("voice.thinking", "Thinking")
  if (p === "speaking") return t("voice.speaking", "Speaking")
  if (p === "error") return t("voice.error", "Voice Error")
  return t("voice.idle", "Idle")
}

function labelForState(phase, micState, tr) {
  var p = normalizePhase(phase)
  if (p === "listening") {
    var t = translator(tr)
    if (micState === "missing") return t("voice.micMissing", "No microphone")
    if (micState === "muted") return t("voice.micMuted", "Mic muted")
  }
  return labelForPhase(p, tr)
}

function truncateCaption(raw, maxLen) {
  var limit = maxLen > 0 ? maxLen : 160
  var text = String(raw || "").replace(/\s+/g, " ").trim()
  if (text.length <= limit) return text
  return text.slice(0, limit - 1).trim() + "…"
}

function captionForState(phase, userText, assistantText) {
  var p = normalizePhase(phase)
  var user = truncateCaption(userText, 160)
  var assistant = truncateCaption(assistantText, 200)
  if (p === "speaking" || p === "error") {
    return assistant || user
  }
  return user || assistant
}

function stateFromPayload(payloadJson, tr) {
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
  var userText = String(parsed.user_text || "")
  var assistantText = String(parsed.assistant_text || "")
  var replyText = active && parsed.text_reply === true && phase !== "error" ? assistantText : ""
  var effect = typeof parsed.effect === "string" && parsed.effect.trim() !== ""
    ? normalizeEffectName(parsed.effect)
    : ""

  return {
    opened: active,
    phase: phase,
    label: labelForPhase(phase, tr),
    bgTasks: Math.max(0, Number(parsed.bg_tasks || 0) || 0),
    caption: replyText === "" ? captionForState(phase, userText, assistantText) : "",
    replyText: replyText,
    rightToLeft: parsed.right_to_left === true,
    effect: effect,
    confirmation: active && typeof parsed.confirmation === "string" ? parsed.confirmation : "",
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
    labelForPhase: labelForPhase,
    labelForState: labelForState,
    truncateCaption: truncateCaption,
    captionForState: captionForState,
    stateFromPayload: stateFromPayload
  }
}
