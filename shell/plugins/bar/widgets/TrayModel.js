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

// Quickshell can keep a StatusNotifierItem after the watcher has already
// dropped it, which happens when an app with two tray items on one connection
// exits and only the last unregister is signalled. An item whose id or title
// is absent from the watcher's current list is stale.
function registeredEntryMatches(entry, value) {
  if (!value) return false
  if (entry === value) return true
  return entry.length > value.length && entry.slice(-(value.length + 1)) === "/" + value
}

function hasGenericRegistration(registered) {
  for (var i = 0; i < registered.length; i++) {
    var entry = String(registered[i] || "")
    if (entry.slice(-19) === "/StatusNotifierItem") return true
  }
  return false
}

function itemStillRegistered(item, registered) {
  if (registered == null) return true
  if (registered.length === 0) return false
  var id = String(item && item.id || "")
  var title = String(item && (item.title || item.tooltipTitle) || "")
  for (var i = 0; i < registered.length; i++) {
    var entry = String(registered[i] || "")
    if (registeredEntryMatches(entry, id)) return true
    if (title && registeredEntryMatches(entry.toLowerCase(), title.toLowerCase())) return true
  }
  // A generic /StatusNotifierItem path does not carry the published Id, so an
  // unmatched item cannot be proven stale while such a path is still listed.
  return hasGenericRegistration(registered)
}

function parseRegisteredItems(text) {
  var raw = String(text || "")
  if (/^as 0\b/.test(raw.trim())) return []
  var matches = raw.match(/"[^"]+"/g) || []
  var items = []
  for (var i = 0; i < matches.length; i++) {
    items.push(matches[i].slice(1, -1))
  }
  return items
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

if (typeof module !== "undefined") {
  module.exports = {
    shownSpan: shownSpan,
    itemNamed: itemNamed,
    entryId: entryId,
    layoutHasWidget: layoutHasWidget,
    ownedByOmarchy: ownedByOmarchy,
    activatesOnDoubleClick: activatesOnDoubleClick,
    itemStillRegistered: itemStillRegistered,
    parseRegisteredItems: parseRegisteredItems
  }
}
