// Pure logic for the Screenrecord overlay. Plain functions so tests load this
// file in Node alongside QML.

function parsePrefs(raw) {
  var prefs = {}
  var text = String(raw || "").trim()
  if (!text) return prefs
  try {
    var data = JSON.parse(text)
    if (!data || typeof data !== "object" || Array.isArray(data)) return prefs
    if (data.targetMode === "region" || data.targetMode === "screen" || data.targetMode === "portal") {
      prefs.targetMode = data.targetMode
    }
    if (typeof data.desktopAudio === "boolean") prefs.desktopAudio = data.desktopAudio
    if (typeof data.micAudio === "boolean") prefs.micAudio = data.micAudio
    if (typeof data.selectedMicName === "string") prefs.selectedMicName = data.selectedMicName
    if (data.cameraSize === "small" || data.cameraSize === "medium" || data.cameraSize === "large") {
      prefs.cameraSize = data.cameraSize
    }
    if (typeof data.cameraDevice === "string") prefs.cameraDevice = data.cameraDevice
  } catch (e) {
    return {}
  }
  return prefs
}

function serializePrefs(state) {
  var payload = {
    targetMode: state.targetMode || "region",
    desktopAudio: !!state.desktopAudio,
    micAudio: !!state.micAudio,
    selectedMicName: String(state.selectedMicName || ""),
    cameraSize: state.cameraSize || "medium",
    cameraDevice: String(state.cameraDevice || "")
  }
  return JSON.stringify(payload, null, 2) + "\n"
}

function compactMicLabel(label) {
  var s = String(label || "").replace(/\s+(Mono|Stereo|Analog|Digital)\b.*$/i, "").trim()
  if (!s) return ""
  return s.length > 22 ? s.slice(0, 21) + "…" : s
}

function resolveSelectedMicName(selectedMicName, micNames, defaultMicName) {
  var names = Array.isArray(micNames) ? micNames : []
  var selected = String(selectedMicName || "")
  if (selected && names.indexOf(selected) !== -1) return selected
  var fallback = String(defaultMicName || "")
  if (fallback && (names.length === 0 || names.indexOf(fallback) !== -1)) return fallback
  return names.length > 0 ? String(names[0] || "") : fallback
}

function cleanWebcamLabel(raw) {
  var s = String(raw || "").replace(/\s*\(usb-[^)]*\)\s*:?\s*$/i, "").replace(/:+$/, "").trim()
  var parts = s.split(": ")
  if (parts.length === 2 && parts[0] === parts[1]) s = parts[0]
  return s.length > 26 ? s.slice(0, 25) + "…" : s
}

function parseWebcams(stdoutText) {
  var list = []
  var lines = String(stdoutText || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i].trim()
    if (!line) continue
    var match = line.match(/^(\S+)\s+(.+)$/)
    if (match) {
      list.push({ device: match[1], label: cleanWebcamLabel(match[2]) })
    } else {
      list.push({ device: line, label: line })
    }
  }
  return list
}

function buildRecorderCommand(opts) {
  var argv = []
  if (opts.targetMode === "portal") {
    argv.push("env", "OMARCHY_SCREENRECORD_USE_PORTAL=true")
  }
  argv.push("omarchy-capture-screenrecording")
  if (opts.targetMode === "screen") argv.push("--fullscreen")
  if (opts.desktopAudio) argv.push("--with-desktop-audio")
  if (opts.micAudio) {
    argv.push("--with-microphone-audio")
    if (opts.micDevice) argv.push("--microphone-device=" + opts.micDevice)
  }
  if (opts.cameraEnabled && opts.hasWebcams) {
    argv.push("--with-webcam")
    if (opts.cameraDevice) argv.push("--webcam-device=" + opts.cameraDevice)
    argv.push("--webcam-size=" + (opts.cameraSize || "medium"))
  }
  return argv
}

function needsCountdown(targetMode, micAudio, cameraEnabled, skipCountdown) {
  return !skipCountdown && targetMode === "screen" && !!(micAudio || cameraEnabled)
}

function contrastRatio(lumA, lumB) {
  var hi = Math.max(lumA, lumB)
  var lo = Math.min(lumA, lumB)
  return (hi + 0.05) / (lo + 0.05)
}

// Returns 0 when candidateA has equal or stronger WCAG contrast against bg,
// or 1 when candidateB does.
function pickContrastIndex(bgLum, lumA, lumB) {
  return contrastRatio(bgLum, lumA) >= contrastRatio(bgLum, lumB) ? 0 : 1
}

if (typeof module !== "undefined") {
  module.exports = {
    parsePrefs: parsePrefs,
    serializePrefs: serializePrefs,
    compactMicLabel: compactMicLabel,
    resolveSelectedMicName: resolveSelectedMicName,
    cleanWebcamLabel: cleanWebcamLabel,
    parseWebcams: parseWebcams,
    buildRecorderCommand: buildRecorderCommand,
    needsCountdown: needsCountdown,
    contrastRatio: contrastRatio,
    pickContrastIndex: pickContrastIndex
  }
}
