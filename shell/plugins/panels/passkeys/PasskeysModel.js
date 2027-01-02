// Pure helpers for omarchy.passkeys confirmation and management UI.
// Safe to load directly under Node in automated tests.

function cleanText(text, max) {
  var limit = typeof max === "number" && max > 0 ? max : 120
  var s = String(text === undefined || text === null ? "" : text)
    .replace(/[\u0009-\u000d]/g, " ")
    .replace(/[\u0000-\u0008\u000e-\u001f\u007f-\u009f\u200e\u200f\u202a-\u202e\u2066-\u2069]/g, "")
    .replace(/\s+/g, " ")
    .trim()
  if (s.length > limit) {
    return s.substring(0, limit - 1) + "…"
  }
  return s
}

function shortHexId(b64) {
  var raw = ""
  if (typeof Qt !== "undefined" && Qt && typeof Qt.atob === "function") {
    try {
      raw = Qt.atob(String(b64 || ""))
    } catch (e) {
      raw = ""
    }
  } else if (typeof Buffer !== "undefined") {
    raw = Buffer.from(String(b64 || ""), "base64").toString("latin1")
  }
  var hex = ""
  for (var i = 0; i < Math.min(6, raw.length); i++) {
    var h = (raw.charCodeAt(i) & 0xff).toString(16)
    hex += h.length < 2 ? "0" + h : h
  }
  return hex
}

function normalizeKeysSpec(spec) {
  return String(spec || "")
    .toLowerCase()
    .split(/[+, ]+/)
    .filter(function(part) { return part.length > 0 })
    .join("+")
}

function validKeysSpec(spec) {
  var norm = normalizeKeysSpec(spec)
  var parts = norm ? norm.split("+") : []
  if (parts.length < 2 || parts.length > 4) return false
  var seen = {}
  for (var i = 0; i < parts.length; i++) {
    var k = parts[i]
    if (!/^[a-z0-9]{1,12}$/.test(k) || k === "esc" || seen[k]) return false
    seen[k] = true
  }
  return true
}

function parseJsonLine(line) {
  var s = String(line || "").trim()
  if (!s) return null
  try {
    var obj = JSON.parse(s)
    return obj && typeof obj === "object" ? obj : null
  } catch (e) {
    return null
  }
}

function describeOp(prompt, tr) {
  var t = typeof tr === "function" ? tr : function(_, fallback) { return fallback }
  if (!prompt || typeof prompt !== "object") return ""
  var rp = cleanText(prompt.rp || "", 80)
  var op = String(prompt.op || "")
  switch (op) {
  case "sign-in":
    return rp ? t("passkeys.opSignIn", "Sign in to %1").replace("%1", rp) : t("passkeys.opSignInGeneric", "Sign in with a passkey")
  case "register":
    return rp ? t("passkeys.opRegister", "Create passkey for %1").replace("%1", rp) : t("passkeys.opRegisterGeneric", "Create a passkey")
  case "unlock":
    return rp ? t("passkeys.opUnlock", "Use passkey for %1").replace("%1", rp) : t("passkeys.opUnlockGeneric", "Unlock passkeys")
  case "manage":
    return t("passkeys.opManage", "View or manage passkeys")
  case "set-pin":
    return t("passkeys.opSetPin", "Set passkey PIN")
  case "change-pin":
    return t("passkeys.opChangePin", "Change passkey PIN")
  case "reset":
    return t("passkeys.opReset", "Reset all passkeys")
  case "select":
    return t("passkeys.opSelect", "Select this security key")
  case "exclude":
    return rp ? t("passkeys.opExclude", "Check existing passkey for %1").replace("%1", rp) : t("passkeys.opConfirm", "Confirm passkey request")
  }
  return t("passkeys.opConfirm", "Confirm passkey request")
}

function formatDate(unixSeconds) {
  var sec = Number(unixSeconds)
  if (!isFinite(sec) || sec <= 0) return ""
  var d = new Date(sec * 1000)
  function two(n) { return n < 10 ? "0" + n : String(n) }
  return two(d.getDate()) + "-" + two(d.getMonth() + 1) + "-" + d.getFullYear() + " " + two(d.getHours()) + ":" + two(d.getMinutes())
}

if (typeof module !== "undefined") {
  module.exports = {
    cleanText: cleanText,
    shortHexId: shortHexId,
    normalizeKeysSpec: normalizeKeysSpec,
    validKeysSpec: validKeysSpec,
    parseJsonLine: parseJsonLine,
    describeOp: describeOp,
    formatDate: formatDate
  }
}
