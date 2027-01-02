var BUILTIN_EFFECTS = {
  halo: "effects/HaloEffect.qml",
  ribbons: "effects/RibbonsEffect.qml",
  bars: "effects/BarsEffect.qml",
  blocks: "effects/BlocksEffect.qml",
  orb: "effects/OrbEffect.qml",
  clippy: "effects/ClippyEffect.qml",
  omi: "effects/OmiEffect.qml"
}

var SCREEN_KEPT_SECS = 10 * 60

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

function prefsFromConfig(configJson) {
  var defaults = { effect: "auto", subtitles: false, muted: false }
  if (typeof configJson !== "string" || configJson.trim() === "") {
    return defaults
  }
  try {
    var decoded = JSON.parse(configJson)
    if (!decoded || typeof decoded !== "object" || Array.isArray(decoded)) {
      return defaults
    }
    return {
      effect: typeof decoded.effect === "string" ? normalizeEffectName(decoded.effect) : "auto",
      subtitles: decoded.subtitles === true,
      muted: decoded.muted === true
    }
  } catch (e) {
    return defaults
  }
}

function effectFromConfig(configJson) {
  return prefsFromConfig(configJson).effect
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
  var userText = active ? String(parsed.user_text || "").trim() : ""
  var assistantText = String(parsed.assistant_text || "")
  var command = String(parsed.command || "")
  var directory = String(parsed.directory || "")
  var muted = parsed.muted === true
  var isFiller = parsed.filler === true
  var confirmation = active && typeof parsed.confirmation === "string" && (assistantText + command + directory).trim() !== ""
    ? parsed.confirmation.trim()
    : ""
  // What Omi says is heard, not shown in the reply box, unless it can't be spoken, is muted, or asks for approval.
  var replyText = active && (parsed.text_reply === true || muted || confirmation !== "") ? assistantText : ""
  var spokenText = active ? assistantText.trim() : ""
  var effect = typeof parsed.effect === "string" && parsed.effect.trim() !== ""
    ? normalizeEffectName(parsed.effect)
    : ""

  return {
    opened: active,
    phase: phase,
    bgTasks: Math.max(0, Number(parsed.bg_tasks || 0) || 0),
    userText: userText,
    spokenText: spokenText,
    isFiller: isFiller,
    speechStartedAtMs: number(parsed.speech_started_at_ms, 0, 0, Infinity),
    speechWordStartsMs: Array.isArray(parsed.speech_word_starts_ms) ? parsed.speech_word_starts_ms.map(Number) : [],
    muted: muted,
    replyText: replyText,
    rightToLeft: parsed.right_to_left === true,
    effect: effect,
    voiceMatch: active ? String(parsed.voice_match || "") : "",
    enrolling: active && parsed.enrolling ? parsed.enrolling : null,
    unknownVoices: active ? number(parsed.unknown_voices, 0, 0, Infinity) : 0,
    keys: active && Array.isArray(parsed.keys) ? parsed.keys.map(String) : [],
    yourTurn: parsed.your_turn === true,
    confirmation: confirmation,
    command: command,
    directory: directory
  }
}

function parseSpeakers(jsonText) {
  var stored = null
  try {
    stored = JSON.parse(jsonText)
  } catch (e) {}
  var speakers = stored && Array.isArray(stored.speakers) ? stored.speakers : []
  return {
    enabled: !!stored && stored.enabled === true,
    sensitivity: stored && ["relaxed", "strict"].indexOf(stored.sensitivity) >= 0 ? stored.sensitivity : "normal",
    list: speakers.filter(speaker => speaker && speaker.id && speaker.name)
      .map(speaker => ({ id: String(speaker.id), name: String(speaker.name), enabled: speaker.enabled !== false }))
  }
}

// The word being said, which never goes back when the timing is put right.
function spokenWord(startsMs, elapsedMs, previous) {
  var word = previous
  while (word + 1 < startsMs.length && startsMs[word + 1] <= elapsedMs) word++
  return word
}

// A long sentence is shown a page at a time, turned after punctuation where there is some.
function wordPage(words, current, size) {
  var start = 0
  while (true) {
    // A few words more stay on the page rather than having one to themselves.
    var end = words.length - start <= size + 3 ? words.length : start + size
    if (end < words.length) {
      for (var i = end - 1; i >= start + Math.floor(size / 2); i--) {
        if (/[,;:.!?…—،؛؟]$/.test(words[i])) {
          end = i + 1
          break
        }
      }
    }
    if (current < end || end >= words.length) return { start: start, words: words.slice(start, end) }
    start = end
  }
}

// Omi goes on with all of it while she is open. After that, what came from the screen goes.
function parseHistory(jsonText, opened, nowSecs) {
  if (typeof jsonText !== "string" || jsonText.trim() === "") {
    return []
  }
  var parsed
  try {
    parsed = JSON.parse(jsonText)
  } catch (e) {
    return []
  }
  if (!parsed || typeof parsed !== "object" || !Array.isArray(parsed.history)) {
    return []
  }
  var raw = parsed.history
  var beforeScreen = typeof parsed.before_screen === "number" ? parsed.before_screen : raw.length
  var screenAt = typeof parsed.screen_at === "number" ? parsed.screen_at : 0
  var now = typeof nowSecs === "number" ? nowSecs : (Date.now() / 1000)
  if (!opened && screenAt > 0 && (now - screenAt) >= SCREEN_KEPT_SECS) {
    raw = raw.slice(0, Math.max(0, beforeScreen))
  }
  var out = []
  for (var i = 0; i < raw.length; i++) {
    var item = raw[i]
    if (!item || typeof item !== "object") continue
    var role = item.role === "user" ? "user" : (item.role === "assistant" ? "assistant" : "")
    var content = String(item.content || "").trim()
    if (!role || !content) continue
    var at = typeof item.at === "number" && isFinite(item.at) ? item.at : 0
    out.push({ role: role, content: content, at: at })
  }
  return out
}

function _parseNotificationList(jsonText) {
  if (typeof jsonText !== "string" || jsonText.trim() === "") {
    return []
  }
  try {
    var parsed = JSON.parse(jsonText)
    if (Array.isArray(parsed)) return parsed
    if (parsed && typeof parsed === "object" && Array.isArray(parsed.entries)) return parsed.entries
    if (parsed && typeof parsed === "object" && Array.isArray(parsed.items)) return parsed.items
    return []
  } catch (e) {
    return []
  }
}

// Only what Omi sent: another app's message may well mention her.
function isOmiNotification(entry) {
  if (!entry || typeof entry !== "object" || entry.app !== "omarchy-action") return false
  return entry.glyph === "\ue900"
    || String(entry.execArgv || "").indexOf('"omarchy-voice"') >= 0
    || entry.summary === "Omarchy Timer"
}

function filterOmiNotifications(liveJson, historyJson) {
  var raw = _parseNotificationList(liveJson).concat(_parseNotificationList(historyJson))
  var seen = {}
  var out = []
  for (var i = 0; i < raw.length; i++) {
    var e = raw[i]
    if (!isOmiNotification(e)) continue
    var ts = Number(e.closed_ts || e.ts || 0)
    var summary = String(e.summary || "").trim()
    var body = String(e.body || "").trim()
    var key = String(e.key || (summary + "|" + body + "|" + ts))
    if (seen[key]) continue
    seen[key] = true
    out.push({
      key: key,
      summary: summary || "Omi",
      body: body,
      ts: isFinite(ts) && ts > 0 ? ts : 0
    })
  }
  out.sort(function(a, b) { return b.ts - a.ts })
  return out
}

function formatTime(epochSecs, formatNum) {
  var n = Number(epochSecs || 0)
  if (!isFinite(n) || n <= 0) return ""
  var d = new Date(n * 1000)
  var hh = d.getHours()
  var mm = d.getMinutes()
  var pad = function(v) {
    var raw = v < 10 ? ("0" + String(v)) : String(v)
    if (typeof formatNum === "function") {
      var zero = String(formatNum(0))
      var formatted = String(formatNum(v))
      return v < 10 ? (zero + formatted) : formatted
    }
    return raw
  }
  return pad(hh) + ":" + pad(mm)
}

if (typeof module !== "undefined") {
  module.exports = {
    BUILTIN_EFFECTS: BUILTIN_EFFECTS,
    normalizePhase: normalizePhase,
    normalizeEffectName: normalizeEffectName,
    prefsFromConfig: prefsFromConfig,
    effectFromConfig: effectFromConfig,
    effectSource: effectSource,
    number: number,
    nearestHue: nearestHue,
    stateFromPayload: stateFromPayload,
    parseSpeakers: parseSpeakers,
    spokenWord: spokenWord,
    wordPage: wordPage,
    parseHistory: parseHistory,
    isOmiNotification: isOmiNotification,
    filterOmiNotifications: filterOmiNotifications,
    formatTime: formatTime
  }
}
