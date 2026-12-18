function text(value) {
  return String(value || "").toLowerCase()
}

function itemNamed(item, name) {
  if (!item) return false
  return text(item.id).indexOf(name) !== -1
    || text(item.title).indexOf(name) !== -1
    || text(item.tooltipTitle).indexOf(name) !== -1
}

function entryId(entry) {
  if (typeof entry === "string") return entry
  if (entry && typeof entry === "object") {
    var id = entry.id
    if (id !== undefined && id !== null && String(id) !== "") return String(id)
  }
  return ""
}

function layoutHasWidget(layout, id) {
  var sections = ["left", "centerBegin", "center", "centerEnd", "right", "tray"]
  for (var s = 0; s < sections.length; s++) {
    var entries = layout && layout[sections[s]]
    if (!Array.isArray(entries)) continue
    for (var i = 0; i < entries.length; i++) {
      if (entryId(entries[i]) === id) return true
    }
  }
  return false
}

// A bar widget that stands in for an app's tray item takes its place: the app's
// own icon would only show the same thing twice.
var widgetsForTrayItems = [
  { widget: "omarchy.dropbox", item: "dropbox" },
  { widget: "superwhisper.panel", item: "superwhisper" }
]

// LocalSend's item shows no state, offers only Open and Quit, and its primary
// click is a no-op, so Share > Receive is the whole surface. Hiding it by hand
// doesn't stick either: LocalSend picks a fresh tray id every launch.
function ownedByOmarchy(item, layout) {
  if (itemNamed(item, "localsend")) return true
  for (var i = 0; i < widgetsForTrayItems.length; i++) {
    var owner = widgetsForTrayItems[i]
    if (itemNamed(item, owner.item) && layoutHasWidget(layout, owner.widget)) return true
  }
  return false
}

// Whether a double-click's second click activates the item again. Wine turns
// two activates in quick succession into a double-click, which Windows apps
// like Battle.net need before they reopen, so Wine items (Ids "wine-...") get
// it. A native app that toggles its window on each activate, like qBittorrent,
// would open and hide again, so it gets one.
function activatesOnDoubleClick(item) {
  return !!item && !item.onlyMenu && String(item.id || "").indexOf("wine-") === 0
}

// The stretch of the tray section, from `start` and `length` long along the
// bar, that the drawer's clip, from `clipStart` and `clipLength` long, shows:
// { start, length }, or null while it shows none of it. An empty section
// shows once it is within a pixel of the clip's edge, as the drawer eases to
// rest.
function shownSpan(clipStart, clipLength, start, length) {
  var from = Math.max(start, clipStart)
  var to = Math.min(start + length, clipStart + clipLength)
  if (to < from) {
    if (from - to > 1) return null
    from = to
  }
  return { start: from, length: to - from }
}

// Symbolic icons ship a fixed fill (light or dark) that the host is meant
// to recolor to its foreground; detect them by the freedesktop "-symbolic"
// name suffix so they can be tinted instead of rendered as-is.
function iconIsSymbolic(icon) {
  var name = String(icon || "").split("?")[0]
  return name.slice(-9) === "-symbolic"
}

// Inspect an RGBA pixel buffer (4 bytes per pixel) to decide whether a tray
// icon is a flat monochrome glyph that should be tinted to match the bar or
// popup foreground. Any saturated pixel (chroma > 28) opts out so full-color
// logos and monochrome icons with colored status badges stay untouched. A wide
// luminance spread across opaque pixels (> 0.25) also opts out so two-tone
// black-and-white badges are not flattened into solid squares.
function isMonochromePixels(data) {
  if (!data || !data.length || data.length < 4) return false

  var opaque = 0
  var strong = 0
  var opaqueMinLum = 1
  var opaqueMaxLum = 0
  var strongMinLum = 1
  var strongMaxLum = 0

  for (var i = 0; i + 3 < data.length; i += 4) {
    var a = data[i + 3]
    if (a < 64) continue

    var r = data[i]
    var g = data[i + 1]
    var b = data[i + 2]
    var maxCh = r > g ? (r > b ? r : b) : (g > b ? g : b)
    var minCh = r < g ? (r < b ? r : b) : (g < b ? g : b)
    if (maxCh - minCh > 28) return false

    if (a < 128) continue
    opaque++
    var lum = (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255
    if (lum < opaqueMinLum) opaqueMinLum = lum
    if (lum > opaqueMaxLum) opaqueMaxLum = lum

    if (a >= 220) {
      strong++
      if (lum < strongMinLum) strongMinLum = lum
      if (lum > strongMaxLum) strongMaxLum = lum
    }
  }

  if (opaque === 0) return false
  var minLum = strong > 0 ? strongMinLum : opaqueMinLum
  var maxLum = strong > 0 ? strongMaxLum : opaqueMaxLum
  return (maxLum - minLum) <= 0.25
}

if (typeof module !== "undefined") {
  module.exports = {
    shownSpan: shownSpan,
    itemNamed: itemNamed,
    entryId: entryId,
    layoutHasWidget: layoutHasWidget,
    ownedByOmarchy: ownedByOmarchy,
    activatesOnDoubleClick: activatesOnDoubleClick,
    iconIsSymbolic: iconIsSymbolic,
    isMonochromePixels: isMonochromePixels
  }
}
