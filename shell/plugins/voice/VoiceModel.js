function normalizePhase(raw) {
  var phase = String(raw || "idle").toLowerCase().trim()
  if (phase === "listening" || phase === "thinking" || phase === "speaking" || phase === "error") {
    return phase
  }
  return "idle"
}

function labelForPhase(phase) {
  var p = normalizePhase(phase)
  if (p === "listening") return "Listening"
  if (p === "thinking") return "Thinking"
  if (p === "speaking") return "Speaking"
  if (p === "error") return "Voice Error"
  return "Idle"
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
  } else if (payloadJson && typeof payloadJson === "object" && !Array.isArray(payloadJson)) {
    parsed = payloadJson
  }

  var active = parsed.active === true
  var phase = active ? normalizePhase(parsed.phase || "listening") : "idle"
  var userText = String(parsed.user_text || "")
  var assistantText = String(parsed.assistant_text || "")

  return {
    opened: active,
    phase: phase,
    label: labelForPhase(phase),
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
