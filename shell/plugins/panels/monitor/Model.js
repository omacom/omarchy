function clampBrightness(value) {
  var n = Number(value)
  if (!isFinite(n)) return 1
  return Math.max(1, Math.min(100, Math.round(n)))
}

// One relative step. A write we already issued steps from the percent it will
// land on: the hardware still shows the previous level, and reading it again
// would undo the notch. Otherwise a reading taken now wins over the cached
// percent, which is only a fallback when that reading failed. `live` and
// `cached` are -1 when there is no such number. The target is -1 when there
// is nothing to step from.
function brightnessStep(writePending, pending, live, cached, delta) {
  var base = -1
  if (writePending) {
    var chosen = Number(pending)
    if (isFinite(chosen)) base = Math.max(0, Math.min(100, Math.round(chosen)))
  }
  if (base < 0 && typeof live === "number" && isFinite(live) && live >= 0)
    base = Math.max(0, Math.min(100, Math.round(live)))
  if (base < 0) {
    var known = Number(cached)
    if (isFinite(known) && known >= 0) base = Math.max(0, Math.min(100, Math.round(known)))
  }
  if (base < 0) return { base: -1, target: -1 }
  return { base: base, target: clampBrightness(base + delta) }
}

// The stdout of a brightness read: a single percent, or -1 when it is not.
function parseBrightnessReading(text) {
  var line = String(text == null ? "" : text).trim()
  if (!/^[0-9]+$/.test(line)) return -1
  var n = parseInt(line, 10)
  if (!isFinite(n)) return -1
  return Math.max(0, Math.min(100, n))
}

// The focused-display line from omarchy-monitor-state. An empty or unexpected
// line keeps the level already shown for this same display, so a racy read
// cannot bounce it to zero. A different display does not inherit that level:
// the command prints a blank line when a display has no brightness control,
// and it never prints "unavailable". "unavailable" still means no control.
function focusedBrightness(line, sameDisplay) {
  var text = String(line == null ? "" : line).trim()
  if (text === "unavailable") return { available: false, percent: 0, keep: false }
  if (!/^[0-9]+$/.test(text)) {
    if (sameDisplay === false) return { available: false, percent: 0, keep: false }
    return { available: true, percent: 0, keep: true }
  }
  return {
    available: true,
    percent: Math.max(0, Math.min(100, parseInt(text, 10))),
    keep: false
  }
}

// The focused brightness fields after one state read. A read that started
// before the latest write finished cannot change the level. If focus moved
// during that write, the previous display's level is dropped anyway: the
// next empty reading would otherwise see the same focused name and keep it.
function focusedStateAfterRead(previousAvailable, previousPercent, previousFocused, nextFocused, line, accept, confirmed) {
  var focusChanged = String(nextFocused || "") !== String(previousFocused || "")
  if (!accept) {
    if (!focusChanged) return { available: !!previousAvailable, percent: previousPercent }
    if (typeof confirmed === "number") return { available: true, percent: confirmed }
    return { available: false, percent: 0 }
  }
  var focused = focusedBrightness(line, !focusChanged)
  if (focused.keep) return { available: !!previousAvailable, percent: previousPercent }
  return { available: focused.available, percent: focused.available ? focused.percent : 0 }
}

// How a relative step uses the external brightness read already under way.
// `running` is that process, and `settled` means its stdout callback has run.
// `accepted` means the read is still the one a result may apply. A canceled
// read stays `running` until it exits; the next step waits (`hold`) instead
// of starting another command on that same process. A second notch for the
// display already being read is `accumulate`. A notch for some other display
// during a live read is `drop`.
function brightnessProbeAction(state) {
  var running = !!(state && state.running)
  var settled = !!(state && state.settled)
  if (!running && settled) return "start"
  if (state && state.accepted && state.sameMonitor) return "accumulate"
  if (state && state.accepted) return "drop"
  if (state && state.holding && state.heldSame) return "accumulate"
  return "hold"
}

// Stdout from one read applies only while that read is still the one in
// flight. `issued` is the token stored on the process when it started.
// Canceling advances `current` and does not rewrite `issued`.
function brightnessProbeCurrent(issued, current, accepted) {
  return !!accepted && issued === current
}

// The percent a relative step for `monitor` builds on while a write is in
// flight or queued: the latest target for that display. A write for another
// display does not name it, so the caller reads the live level instead. The
// queue wins over the running write when both name the display.
function pendingBrightnessTarget(writeMonitor, writePercent, queued, monitor) {
  for (var i = 0; queued && i < queued.length; i++) {
    var item = queued[i]
    if (item && item.monitor === monitor) {
      var queuedPercent = Number(item.percent)
      if (isFinite(queuedPercent)) return Math.max(0, Math.min(100, Math.round(queuedPercent)))
    }
  }
  if (writeMonitor === monitor) {
    var writeTarget = Number(writePercent)
    if (isFinite(writeTarget)) return Math.max(0, Math.min(100, Math.round(writeTarget)))
  }
  return -1
}

// The level a state read leaves on screen. `reported` is null when this
// display's read failed, which falls back to `confirmed`, the last level a
// read or a successful write proved, so a transient failure does not bounce
// it. An optimistic level from a write that never succeeded is not kept
// instead: it was never the display's real level. A non-numeric confirmed
// level means there is none.
function mergeBrightnessLevel(previous, reported, accept, confirmed) {
  var known = typeof previous === "number" && isFinite(previous) ? previous : null
  if (!accept) return known
  if (typeof reported === "number" && isFinite(reported))
    return Math.max(0, Math.min(100, Math.round(reported)))
  if (typeof confirmed === "number" && isFinite(confirmed))
    return Math.max(0, Math.min(100, Math.round(confirmed)))
  return null
}

function normalizeScale(scale) {
  var n = parseFloat(String(scale || ""))
  if (!isFinite(n)) return ""
  return String(Math.round(n * 100) / 100)
}

function gcd(a, b) {
  while (b) {
    var remainder = a % b
    a = b
    b = remainder
  }
  return a
}

function cleanScale(scale, width, height) {
  var requested = Number(scale)
  var modeWidth = Number(width)
  var modeHeight = Number(height)
  if (!isFinite(requested) || !isFinite(modeWidth) || !isFinite(modeHeight)
      || requested <= 0 || modeWidth <= 0 || modeHeight <= 0) return ""

  var divisor = gcd(Math.round(modeWidth * 120), Math.round(modeHeight * 120))
  var scaleUnits = Math.round(requested * 120)
  if (scaleUnits > divisor) scaleUnits = divisor
  while (divisor % scaleUnits !== 0) scaleUnits++
  return normalizeScale(scaleUnits / 120)
}

function matchingScaleIndex(scales, currentScale, width, height) {
  var current = Number(currentScale)
  if (!Array.isArray(scales) || !isFinite(current)) return -1

  var bestIndex = -1
  var bestDistance = Infinity
  var normalizedCurrent = normalizeScale(current)
  for (var i = 0; i < scales.length; i++) {
    if (cleanScale(scales[i], width, height) !== normalizedCurrent) continue

    var distance = Math.abs(Number(scales[i]) - current)
    if (distance < bestDistance) {
      bestIndex = i
      bestDistance = distance
    }
  }
  return bestIndex
}

function availableScales(scales, width, height) {
  if (!Array.isArray(scales) || Number(width) <= 0 || Number(height) <= 0) return scales || []

  var byEffectiveScale = {}
  for (var i = 0; i < scales.length; i++) {
    var requested = Number(scales[i])
    var effective = Number(cleanScale(requested, width, height))

    if (!isFinite(requested) || !isFinite(effective)) continue

    var key = normalizeScale(effective)
    var existing = byEffectiveScale[key]
    if (!existing || Math.abs(requested - effective) < existing.distance) {
      byEffectiveScale[key] = {
        value: String(scales[i]),
        index: i,
        distance: Math.abs(requested - effective)
      }
    }
  }

  return Object.keys(byEffectiveScale)
    .map(function(key) { return byEffectiveScale[key] })
    .sort(function(a, b) { return a.index - b.index })
    .map(function(candidate) { return candidate.value })
}

// The obvious resolutions for a display, smallest first so the row reads like a
// slider: its native one, then the smaller modes with the same shape down to
// 1080p, so nothing comes out stretched. Odd legacy and tiled modes stay out,
// and the list stops at a handful. Advertised UHD stays selectable beside
// cinema 4K, and the current resolution always shows so the panel can mark it.
var RESOLUTION_LIMIT = 5
var RESOLUTION_MIN_HEIGHT = 1080

function resolutionOptions(availableModes, width, height) {
  if (!Array.isArray(availableModes)) return []

  var sizes = {}
  for (var i = 0; i < availableModes.length; i++) {
    var match = /^(\d+)x(\d+)@/.exec(String(availableModes[i]))
    if (!match) continue
    var w = Number(match[1])
    var h = Number(match[2])
    if (w > 0 && h > 0) sizes[w + "x" + h] = { w: w, h: h }
  }

  var all = Object.keys(sizes).map(function(key) { return sizes[key] })
  if (all.length === 0) return []
  all.sort(function(a, b) { return b.w * b.h - a.w * a.h || b.w - a.w })

  var native = all[0]
  var aspect = native.w / native.h
  // A display can advertise both cinema and UHD 4K. Keep UHD available after
  // switching to the wider mode, whose aspect ratio would otherwise hide it.
  var keepUhd = native.w === 4096 && native.h === 2160 && sizes["3840x2160"]
  var options = all.filter(function(size) {
    return size.h >= RESOLUTION_MIN_HEIGHT && Math.abs(size.w / size.h - aspect) < 0.01
  }).slice(0, keepUhd ? RESOLUTION_LIMIT - 1 : RESOLUTION_LIMIT).map(function(size) { return size.w + "x" + size.h })
  if (keepUhd) options.push("3840x2160")

  var current = Number(width) + "x" + Number(height)
  if (sizes[current] && options.indexOf(current) < 0) options.push(current)
  options.sort(function(a, b) { return sizes[b].w * sizes[b].h - sizes[a].w * sizes[a].h })
  return options.reverse()
}

// Short pill label: the names people know (4K, 1440p), else the height.
function resolutionLabel(resolution) {
  var match = /^(\d+)x(\d+)$/.exec(String(resolution))
  if (!match) return String(resolution)
  var w = Number(match[1])
  var h = Number(match[2])
  if (h >= 4320) return "8K"
  if (w >= 6000) return "6K"
  if (w >= 5120 && h >= 2880) return "5K"
  if (w >= 5120 && h >= 2160) return "5K2K"
  if (w === 4096 && h === 2160) return "DCI 4K"
  if (w >= 3840 && h >= 2160) return "4K"
  return h + "p"
}

// The refresh rates a display offers at its current resolution, slowest first:
// one per whole rate, since a 59.94 and a 60 are the same choice, keeping the
// exact rate the mode advertises, from 60Hz up. Offered only when one of them
// is faster than 60Hz; otherwise there's nothing worth choosing between.
var REFRESH_MIN = 59.5

function refreshOptions(availableModes, width, height) {
  if (!Array.isArray(availableModes)) return []

  var prefix = Number(width) + "x" + Number(height) + "@"
  var rates = {}
  for (var i = 0; i < availableModes.length; i++) {
    var mode = String(availableModes[i])
    if (mode.indexOf(prefix) !== 0) continue
    var rate = parseFloat(mode.slice(prefix.length))
    if (!(rate >= REFRESH_MIN)) continue
    var whole = Math.round(rate)
    if (!rates[whole] || rate > rates[whole]) rates[whole] = rate
  }

  var wholes = Object.keys(rates).map(Number).sort(function(a, b) { return a - b })
  if (wholes.length < 2 || wholes[wholes.length - 1] <= 60) return []
  return wholes.map(function(whole) {
    return { label: String(whole), rate: String(Number(rates[whole].toFixed(2))) }
  })
}

// ---- Layout ----
// Rects are { name, x, y, w, h } in Hyprland's layout space: logical pixels,
// after each display's scale.

// A display's footprint in the layout: its mode divided by its scale, turned on
// its side when it's rotated a quarter turn.
function logicalRect(display) {
  var scale = Number(display.scale) || 1
  var w = Math.round(Number(display.width) / scale)
  var h = Math.round(Number(display.height) / scale)
  if (Number(display.transform) % 2 === 1) {
    var turned = w
    w = h
    h = turned
  }
  return { name: String(display.name), x: Number(display.x) || 0, y: Number(display.y) || 0, w: w, h: h }
}

// A plain copy: an array handed through a QML property is no longer one
// Array.isArray or the array methods accept.
function copyRects(rects) {
  var list = []
  for (var i = 0; rects && i < rects.length; i++)
    list.push({ name: rects[i].name, x: rects[i].x, y: rects[i].y, w: rects[i].w, h: rects[i].h })
  return list
}

function overlaps(a, b) {
  return a.x < b.x + b.w && b.x < a.x + a.w && a.y < b.y + b.h && b.y < a.y + a.h
}

function layoutBounds(rects) {
  var bounds = { x: Infinity, y: Infinity, right: -Infinity, bottom: -Infinity }
  for (var i = 0; i < rects.length; i++) {
    bounds.x = Math.min(bounds.x, rects[i].x)
    bounds.y = Math.min(bounds.y, rects[i].y)
    bounds.right = Math.max(bounds.right, rects[i].x + rects[i].w)
    bounds.bottom = Math.max(bounds.bottom, rects[i].y + rects[i].h)
  }
  bounds.w = bounds.right - bounds.x
  bounds.h = bounds.bottom - bounds.y
  return bounds
}

// Shift the layout so it starts at 0x0, as Hyprland's own does.
function normalizeLayout(rects) {
  var bounds = layoutBounds(rects)
  return rects.map(function(rect) {
    return { name: rect.name, x: rect.x - bounds.x, y: rect.y - bounds.y, w: rect.w, h: rect.h }
  })
}

// Along an edge it shares with another display: keep at least a pixel of the
// edge shared, and take the other's start, center or end when within snap.
function alignAlong(pos, size, start, length, snap) {
  var aligned = Math.round(Math.max(start - size + 1, Math.min(start + length - 1, pos)))
  var targets = [start, start + (length - size) / 2, start + length - size]
  var best = aligned
  var bestDistance = snap
  for (var i = 0; i < targets.length; i++) {
    var distance = Math.abs(aligned - targets[i])
    if (distance <= bestDistance) {
      best = Math.round(targets[i])
      bestDistance = distance
    }
  }
  return best
}

// Where a display dropped with its corner at (x, y) lands: against a side of
// one of the others, at the spot nearest the drop that overlaps nothing.
// Returns the whole layout, normalized, or null when nothing fits.
function dropDisplay(rects, name, x, y, snap) {
  var all = copyRects(rects)
  var moving = null
  var others = []
  for (var i = 0; i < all.length; i++) {
    if (all[i].name === name) moving = all[i]
    else others.push(all[i])
  }
  if (!moving || others.length === 0) return null

  var best = null
  var bestDistance = Infinity
  for (var j = 0; j < others.length; j++) {
    var other = others[j]
    var alongY = alignAlong(y, moving.h, other.y, other.h, snap)
    var alongX = alignAlong(x, moving.w, other.x, other.w, snap)
    var candidates = [
      { x: other.x - moving.w, y: alongY },
      { x: other.x + other.w, y: alongY },
      { x: alongX, y: other.y - moving.h },
      { x: alongX, y: other.y + other.h }
    ]
    for (var c = 0; c < candidates.length; c++) {
      var placed = { name: name, x: candidates[c].x, y: candidates[c].y, w: moving.w, h: moving.h }
      if (others.some(function(rect) { return overlaps(placed, rect) })) continue
      var distance = Math.hypot(placed.x - x, placed.y - y)
      if (distance < bestDistance) {
        best = placed
        bestDistance = distance
      }
    }
  }
  if (!best) return null

  return normalizeLayout(all.map(function(rect) { return rect.name === name ? best : rect }))
}

// Move a display to one side of all the others, centered along it.
function placeDisplay(rects, name, side) {
  var all = copyRects(rects)
  var moving = null
  for (var i = 0; i < all.length; i++)
    if (all[i].name === name) moving = all[i]
  var others = all.filter(function(rect) { return rect.name !== name })
  if (!moving || others.length === 0) return null

  var bounds = layoutBounds(others)
  var centerX = Math.round(bounds.x + (bounds.w - moving.w) / 2)
  var centerY = Math.round(bounds.y + (bounds.h - moving.h) / 2)
  var point = side === "left" ? { x: bounds.x - moving.w, y: centerY }
    : side === "right" ? { x: bounds.right, y: centerY }
    : side === "above" ? { x: centerX, y: bounds.y - moving.h }
    : { x: centerX, y: bounds.bottom }
  return dropDisplay(all, name, point.x, point.y, Infinity)
}

// Whether two layouts put every display in the same place.
function sameLayout(a, b) {
  if (!a || !b || a.length !== b.length) return false
  for (var i = 0; i < a.length; i++) {
    var match = null
    for (var j = 0; j < b.length; j++)
      if (b[j].name === a[i].name) match = b[j]
    if (!match || match.x !== a[i].x || match.y !== a[i].y) return false
  }
  return true
}

// What to call a display: the built-in panel by what it is, since laptops
// report a panel code as its model, and any other by its model, else its make,
// else its connector.
function displayTitle(display, builtInLabel) {
  var name = String((display && display.name) || "")
  if (/^(eDP|LVDS|DSI)-/.test(name)) return builtInLabel || "Built-in Display"
  var model = String(display.model || "").trim()
  if (model && !/^(0x)?[0-9a-f]+$/i.test(model)) return model
  return String(display.make || "").trim() || name
}

// What the display is: its mode, its refresh rate, and its pixel density, as in
// "1920×1200 · 60 Hz · 161 ppi". The density comes from the physical size in mm
// the display's EDID reports, and is left out when that size can't be trusted:
// none at all (projectors, VMs, and EDIDs that only give an aspect ratio), a
// size whose shape doesn't match the mode's (the two axes then disagree on the
// density), or a TV's made-up figure (outside 50-600 ppi).
// fmt is an optional formatNumber(value, decimals) from the QML side
// (I18n.formatNumber); without it plain digits stand.
function displaySpecs(display, fmt) {
  var format = typeof fmt === "function" ? fmt : function(value) { return String(value) }
  var parts = []
  if (!display) return ""

  var width = Number(display.width)
  var height = Number(display.height)
  if (width > 0 && height > 0) parts.push(format(width) + "×" + format(height))

  var refresh = Math.round(Number(display.refreshRate))
  if (refresh > 0) parts.push(format(refresh) + " Hz")

  var ppi = pixelDensity(width, height, Number(display.physicalWidth), Number(display.physicalHeight))
  if (ppi > 0) parts.push(format(ppi) + " ppi")

  return parts.join(" · ")
}

function pixelDensity(width, height, physicalWidth, physicalHeight) {
  if (!(width > 0 && height > 0 && physicalWidth > 0 && physicalHeight > 0)) return 0
  var across = width / (physicalWidth / 25.4)
  var down = height / (physicalHeight / 25.4)
  if (Math.abs(across - down) / Math.max(across, down) > 0.1) return 0
  var ppi = Math.round((across + down) / 2)
  return ppi >= 50 && ppi <= 600 ? ppi : 0
}

function parseDisplays(raw) {
  var displays = []
  try {
    displays = raw ? JSON.parse(String(raw)) : []
  } catch (e) {
    displays = []
  }
  if (!Array.isArray(displays)) displays = []

  var count = 0
  for (var i = 0; i < displays.length; i++) {
    if (displays[i] && displays[i].enabled) count++
  }

  return {
    displays: displays,
    enabledDisplayCount: count
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    clampBrightness: clampBrightness,
    brightnessStep: brightnessStep,
    parseBrightnessReading: parseBrightnessReading,
    focusedBrightness: focusedBrightness,
    focusedStateAfterRead: focusedStateAfterRead,
    brightnessProbeAction: brightnessProbeAction,
    brightnessProbeCurrent: brightnessProbeCurrent,
    pendingBrightnessTarget: pendingBrightnessTarget,
    mergeBrightnessLevel: mergeBrightnessLevel,
    normalizeScale: normalizeScale,
    cleanScale: cleanScale,
    matchingScaleIndex: matchingScaleIndex,
    availableScales: availableScales,
    resolutionOptions: resolutionOptions,
    resolutionLabel: resolutionLabel,
    refreshOptions: refreshOptions,
    displayTitle: displayTitle,
    logicalRect: logicalRect,
    copyRects: copyRects,
    normalizeLayout: normalizeLayout,
    dropDisplay: dropDisplay,
    placeDisplay: placeDisplay,
    sameLayout: sameLayout,
    displaySpecs: displaySpecs,
    parseDisplays: parseDisplays
  }
}
