.pragma library

var MAX_MODES = 10
var MAX_TEXT_LEN = 48

function clampText(value, maxLen) {
  var limit = maxLen || MAX_TEXT_LEN
  var str = value === undefined || value === null ? "" : String(value)
  str = str.replace(/[\r\n\t]+/g, " ").trim()
  if (str.length > limit) return str.slice(0, limit)
  return str
}

function parsePayload(payloadJson) {
  var raw = {}
  try {
    raw = JSON.parse(payloadJson || "{}")
  } catch (e) {
    raw = {}
  }
  if (!raw || typeof raw !== "object") raw = {}

  var modes = []
  if (Array.isArray(raw.modes)) {
    var count = Math.min(raw.modes.length, MAX_MODES)
    for (var i = 0; i < count; i++) {
      var item = raw.modes[i]
      if (!item || typeof item !== "object") continue
      modes.push({
        id: clampText(item.id, 32),
        label: clampText(item.label || item.id, 32),
        icon: clampText(item.icon || "󰓅", 8)
      })
    }
  }

  var idx = Number(raw.selectedIndex)
  if (!isFinite(idx) || idx < 0) idx = 0
  idx = modes.length > 0 ? Math.floor(idx) % modes.length : 0

  var duration = Number(raw.duration)
  if (!isFinite(duration) || duration < 0) duration = 1400
  if (duration > 10000) duration = 10000

  return {
    active: !!raw.active,
    menuOpen: !!raw.menuOpen && modes.length > 0,
    selectedIndex: idx,
    modeId: clampText(raw.modeId, 32),
    modeLabel: clampText(raw.modeLabel || raw.modeId, 32),
    modeIcon: clampText(raw.modeIcon || "󰓅", 8),
    appClass: clampText(raw.appClass, 32),
    event: clampText(raw.event, 24),
    modes: modes,
    duration: Math.round(duration)
  }
}

function radialItemPosition(index, count, centerX, centerY, radius) {
  if (count <= 0) return { x: centerX, y: centerY }
  var angle = -Math.PI / 2 + (index * 2 * Math.PI / count)
  return {
    x: centerX + Math.cos(angle) * radius,
    y: centerY + Math.sin(angle) * radius
  }
}
