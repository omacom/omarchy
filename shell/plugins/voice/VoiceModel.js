function normalizePhase(raw) {
  var phase = String(raw || "idle").toLowerCase().trim()
  if (phase === "listening" || phase === "thinking" || phase === "speaking" || phase === "error") {
    return phase
  }
  return "idle"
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

  return {
    opened: active,
    phase: phase,
    label: labelForPhase(phase, tr),
    bgTasks: Math.max(0, Number(parsed.bg_tasks || 0) || 0),
    caption: captionForState(phase, userText, assistantText)
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    normalizePhase: normalizePhase,
    labelForPhase: labelForPhase,
    truncateCaption: truncateCaption,
    captionForState: captionForState,
    stateFromPayload: stateFromPayload
  }
}
