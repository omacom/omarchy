// The bar's sections in the order they run along it, and tray, drawn inside
// the tray's drawer, as Util.barSections has them. The center box sits in
// the middle of the bar, holding whatever the center section does as one
// centered group; centerBegin and centerEnd hang off its two edges.
var sections = ["left", "centerBegin", "center", "centerEnd", "right", "tray"]
var centerSections = ["centerBegin", "center", "centerEnd"]

function isPlainObject(value) {
  return !!value && typeof value === "object" && !Array.isArray(value)
}

function normalizePosition(value) {
  var next = String(value || "").trim()
  return /^(top|bottom|left|right)$/.test(next) ? next : "top"
}

function entrySettings(entry) {
  if (!isPlainObject(entry)) return {}
  var copy = {}
  for (var key in entry) {
    if (key === "id") continue
    copy[key] = entry[key]
  }
  return copy
}

function entryId(entry) {
  if (typeof entry === "string") return entry
  if (isPlainObject(entry)) {
    var id = entry["id"]
    if (id !== undefined && id !== null && String(id) !== "") return String(id)
  }
  return ""
}

function moduleString(entry, key, fallback) {
  var settings = entrySettings(entry)
  var value = settings[key]
  return value === undefined || value === null ? fallback : String(value)
}

// Panel tabbing and positional hotkeys take the center as one section: the
// box and the two sections hanging off it, in the order they read.
function navigationRegions(region) {
  var name = String(region || "")
  return centerSections.indexOf(name) !== -1 ? centerSections.slice() : [name]
}

// Which end of the bar a panel's section aligns to: "start" for left (and a
// tray sitting there), "end" for right (and a tray sitting there), or "" for
// center sections whose cards anchor under their own icon.
function popoutAlign(region, trayHostRegion) {
  var name = String(region === "tray" ? (trayHostRegion || "") : (region || ""))
  if (name === "left") return "start"
  if (name === "right") return "end"
  return ""
}

// The edge the widget at `index` of the `count` in a section grows from: the
// section's own, or for the first and last of several, `firstEdge` and
// `lastEdge` where given. By the layout's order, so a widget hiding itself
// or a drag doesn't turn its neighbour around.
function slotEdge(count, index, fixedEdge, firstEdge, lastEdge) {
  if (count < 2) return fixedEdge
  if (firstEdge && index === 0) return firstEdge
  if (lastEdge && index === count - 1) return lastEdge
  return fixedEdge
}

function expandPath(value, home) {
  var path = String(value || "")
  if (path === "") return ""
  if (path.indexOf("~/") === 0) return home + path.substring(1)
  if (path.indexOf("$HOME/") === 0) return home + path.substring(5)
  return path
}

function customModuleSafeName(name) {
  var value = String(name || "")
  return value !== "" && value.indexOf("..") === -1 && value[0] !== "/"
}

function customModuleType(entry) {
  var settings = entrySettings(entry)
  var type = String(settings.type || "")
  if (type) return type
  if (settings.exec) return "command"
  if (settings.source) return "qml"
  return ""
}

function customModulePath(entry, home, configDir) {
  var settings = entrySettings(entry)
  var name = entryId(entry)
  var source = settings.source ? expandPath(settings.source, home) : ""
  if (!source && customModuleSafeName(name))
    source = String(configDir || "") + "/bar/modules/" + String(name) + ".qml"
  return source
}

// A widget's slot can be on a bar without being drawn: the widget has hidden
// itself, or a drag has folded its slot away. Panel routing has to pick a
// drawn one — it is the only one that can anchor a popup, carry the
// open-panel mark, or be found again by switchPanelFrom — and fall back to
// an undrawn one only when nothing is on screen.
function isDrawnSlot(slot) {
  return !!slot && slot.visible === true && slot.enabled !== false && slot.width > 0 && slot.height > 0
}

function pickDrawnSlot(slots) {
  var placeholder = null
  var list = slots || []
  for (var i = 0; i < list.length; i++) {
    if (!list[i]) continue
    if (isDrawnSlot(list[i])) return list[i]
    if (!placeholder) placeholder = list[i]
  }
  return placeholder
}

// A bar surface is built per monitor, so a panel hotkey has several live
// copies of the same widget to route to, and the panel opens on whichever
// monitor's copy answers. Candidates are `{ slot, screenName, opened }`.
//
// An open copy wins first: hide and toggle have to reach the panel the user
// can actually see, wherever it was opened from. Otherwise the focused
// monitor's copy wins, so a summon lands where the user is working instead of
// on whichever output registered its slot first. Neither narrowing applies on
// a single monitor, or when the focused output has no bar of its own.
function pickPanelSlot(candidates, focusedScreen) {
  var rows = Array.isArray(candidates) ? candidates : []
  var pool = rows.filter(function(row) { return row && row.opened === true })
  if (pool.length === 0) {
    pool = rows.filter(function(row) { return row && isDrawnSlot(row.slot) })
    if (pool.length === 0) pool = rows.filter(function(row) { return !!row })
  }

  var focused = String(focusedScreen || "")
  if (focused) {
    var onFocused = pool.filter(function(row) { return row.screenName === focused })
    if (onFocused.length > 0) pool = onFocused
  }

  return pickDrawnSlot(pool.map(function(row) { return row.slot }))
}

// Resolve a pointer anywhere along the bar to the closest insertion edge.
// Requiring the pointer to sit inside another widget makes the empty space
// around a centered group a dead zone, even though it visually reads as the
// most natural place to drop.
function nearestDropTarget(candidates, point, vertical) {
  var axis = vertical ? Number(point && point.y) : Number(point && point.x)
  var nearest = nearestEdge(candidates, axis, vertical)
  return nearest ? nearest.target : null
}

function nearestEdge(candidates, axis, vertical) {
  var rows = Array.isArray(candidates) ? candidates : []
  if (!isFinite(axis)) return null

  var best = null
  for (var i = 0; i < rows.length; i++) {
    var row = rows[i]
    if (!row || !row.slot) continue

    var start = Number(vertical ? row.y : row.x)
    // A widget lifted out by a drag has no room left, but still answers at
    // the point it left, so the pointer can put it back.
    var size = Number(vertical ? row.height : row.width)
    if (!isFinite(start) || !isFinite(size) || size < 0) continue

    var beforeDistance = Math.abs(axis - start)
    var afterDistance = Math.abs(axis - (start + size))
    var after = afterDistance < beforeDistance
    var distance = after ? afterDistance : beforeDistance
    if (!best || distance < best.distance)
      best = { target: { slot: row.slot, after: after }, distance: distance }
  }
  return best
}

// A drop over the room the dragged widget (`source`, a candidate's slot)
// still holds, which puts it back, or null off it.
function ownRoomTarget(rows, axis, vertical, source) {
  var own = source ? rows.filter(function(row) { return row && row.slot === source })[0] : null
  if (!own) return null
  var start = Number(vertical ? own.y : own.x)
  var size = Number(vertical ? own.height : own.width)
  return size > 0 && axis >= start && axis <= start + size ? { slot: source, after: false } : null
}

// nearestDropTarget for a bar that draws the center box, given as where a
// drop lands in it ({ x, y, width, height }, centerDropZone). Over the box, a
// drop lands among the widgets it holds, or in it when it holds none. Off it,
// those widgets are out of reach, and the box's outer edges stand for the
// inner ends of centerBegin and centerEnd, which may be empty. A drop at the
// end of a section rather than beside a widget comes back as
// { region, after }: after its last widget, or before its first. Over the
// room the dragged widget (`source`, a candidate's slot) still holds, a drop
// puts it back, so a widget picked up beside an empty box, whose reach
// covers its inner end, isn't thrown into it as the drag starts. Where
// centerBegin's inner end isn't at the box, as around a display notch,
// `beginEdge` gives where it is along the bar. Within that gap, the
// facing edge of the box can also receive a drop. `allowBegin`, `allowEnd`,
// and `allowBox` can be false when crowding hides a center section, keeping
// drops out of hidden sections while still respecting the notch boundary.
function centerDropTarget(candidates, box, point, vertical, source, beginEdge, allowBegin, allowEnd, allowBox) {
  var rows = Array.isArray(candidates) ? candidates : []
  if (!box) return nearestDropTarget(rows, point, vertical)
  var axis = vertical ? Number(point && point.y) : Number(point && point.x)
  var start = Number(vertical ? box.y : box.x)
  var end = start + Number(vertical ? box.height : box.width)
  if (!isFinite(axis) || !isFinite(start) || !isFinite(end)) return null

  var own = ownRoomTarget(rows, axis, vertical, source)
  if (own) return own

  var canBox = allowBox !== false
  var canBegin = allowBegin !== false
  var canEnd = allowEnd !== false
  if (canBox && axis >= start && axis <= end) {
    var inside = nearestEdge(rows.filter(function(row) { return row && row.region === "center" }), axis, vertical)
    return inside ? inside.target : { region: "center", after: true }
  }

  if (axis < start) {
    var leftOutside = nearestEdge(rows.filter(function(row) {
      return row && row.region !== "center" && row.region !== "centerEnd" && (canBegin || row.region !== "centerBegin")
    }), axis, vertical)
    var begin = typeof beginEdge === "number" && isFinite(beginEdge) ? beginEdge : start
    var beginDistance = Math.abs(axis - begin)
    if (canBox && axis > begin && (!canBegin || start - axis < beginDistance)) {
      if (leftOutside && leftOutside.distance <= start - axis) return leftOutside.target
      var centerStart = nearestEdge(rows.filter(function(row) { return row && row.region === "center" }), start, vertical)
      return centerStart ? centerStart.target : { region: "center", after: false }
    }
    if (!canBegin) return leftOutside ? leftOutside.target : null
    return leftOutside && leftOutside.distance <= beginDistance ? leftOutside.target : { region: "centerBegin", after: true }
  }
  var rightOutside = nearestEdge(rows.filter(function(row) {
    return row && row.region !== "center" && row.region !== "centerBegin" && (canEnd || row.region !== "centerEnd")
  }), axis, vertical)
  if (!canEnd) return rightOutside ? rightOutside.target : null
  var endDistance = Math.abs(axis - end)
  return rightOutside && rightOutside.distance <= endDistance ? rightOutside.target : { region: "centerEnd", after: false }
}

// The stretch of the bar over which a drop lands in the center box: the box
// ({ x, y, width, height }), or where it is shorter along the bar than
// `reach`, that length centered on it, so an empty box, which takes no room,
// can still be hit.
function centerDropZone(box, reach, vertical) {
  if (!box) return null
  var length = Number(vertical ? box.height : box.width)
  var grown = Math.max(length, Number(reach) || 0)
  var shift = (length - grown) / 2
  return vertical
    ? { x: box.x, y: box.y + shift, width: box.width, height: grown }
    : { x: box.x + shift, y: box.y, width: grown, height: box.height }
}

// The stretch of the bar over which a drop lands in the tray's drawer
// section ({ x, y, width, height }): the section and half of `reach`, the
// bar's thickness, past either end of it, so an empty section, which takes no
// room, is hit across the bar's thickness, as the empty center box is. The
// section grows from one end as room opens in it, and the stretch with it,
// so it always covers where it reached before. It stops that same half short
// of the tray's own ends (`tray`, where given), so a drop there lands beside
// the tray even where the section reaches them, with no pinned icons between;
// the stretch then runs on inward for the bar's thickness, as far as the
// tray allows.
function sectionDropZone(section, reach, vertical, tray) {
  if (!section) return null
  var pad = (Number(reach) || 0) / 2
  var start = (vertical ? section.y : section.x) - pad
  var end = (vertical ? section.y + section.height : section.x + section.width) + pad
  if (tray) {
    var low = (vertical ? tray.y : tray.x) + pad
    var high = Math.max(low, (vertical ? tray.y + tray.height : tray.x + tray.width) - pad)
    if (start < low) {
      start = low
      end = Math.max(end, Math.min(low + pad * 2, high))
    }
    if (end > high) {
      end = high
      start = Math.max(low, Math.min(start, high - pad * 2))
    }
  }
  return vertical
    ? { x: section.x, y: start, width: section.width, height: end - start }
    : { x: start, y: section.y, width: end - start, height: section.height }
}

// A drop over the tray's drawer section, given as where a drop lands in it
// (sectionDropZone): among the widgets in the section, or in it when it holds
// none. Over the room the dragged widget (`source`) still holds, it goes
// back. Null off the section, where the widgets in it are out of reach.
function traySectionDropTarget(candidates, zone, point, vertical, source) {
  if (!zone) return null
  var rows = Array.isArray(candidates) ? candidates : []
  var axis = vertical ? Number(point && point.y) : Number(point && point.x)
  var start = Number(vertical ? zone.y : zone.x)
  var end = start + Number(vertical ? zone.height : zone.width)
  if (!isFinite(axis) || !isFinite(start) || !isFinite(end) || axis < start || axis > end) return null

  var own = ownRoomTarget(rows, axis, vertical, source)
  if (own) return own

  var inside = nearestEdge(rows.filter(function(row) { return row && row.region === "tray" }), axis, vertical)
  return inside ? inside.target : { region: "tray", after: true }
}

// Where a drop opens room for the dragged widget (`source`, { key, region }):
// its section, and the index there of the widget the room goes before, or
// the section's length for its end, among the keys each section shows
// (`sections`, layoutWidgets). A place counts back over the widgets that
// draw nothing (missing from `drawn`, a set of keys, when given) and over the
// dragged widget, so after one widget and before the next drawn one are the
// same place, and the room cannot jump between the two as the pointer
// crosses it; either side of the dragged widget is where it already is,
// `home`. No drop, the pointer off the bar, is home too.
function dropRoom(drop, source, sections, drawn) {
  var keys = sections || {}
  function place(region, index) {
    var list = keys[region] || []
    while (index > 0 && (list[index - 1] === source.key || (drawn && !drawn[list[index - 1]]))) index--
    return index
  }
  var home = { region: source.region, index: place(source.region, (keys[source.region] || []).indexOf(source.key)), home: true }
  if (!drop || (drop.slot && drop.slot.widgetKey === source.key)) return home

  var region = drop.slot ? drop.slot.region : drop.region
  var list = keys[region] || []
  var index = drop.after ? list.length : 0
  if (drop.slot) {
    var at = list.indexOf(drop.slot.widgetKey)
    if (at === -1) return home
    index = at + (drop.after ? 1 : 0)
  }
  index = place(region, index)
  return { region: region, index: index, home: region === home.region && index === home.index }
}

// An entry as JSON with its keys in order, so a config written back with its
// keys sorted (omarchy-shell-config does) reads as the same entry.
function entryJson(value) {
  if (Array.isArray(value)) return "[" + value.map(entryJson).join(",") + "]"
  if (isPlainObject(value))
    return "{" + Object.keys(value).sort().map(function(key) { return JSON.stringify(key) + ":" + entryJson(value[key]) }).join(",") + "}"
  var json = JSON.stringify(value)
  return json === undefined ? "null" : json
}

// Every widget on the bar, under a key it keeps wherever it moves, so that a
// widget moved to another section can be handed over rather than built again.
// `memo` holds the last layout's widgets. A move the bar writes itself sets
// `memo.expected` to the keys each section will show, so every widget keeps
// its own key, even beside another of the same id and settings. A layout
// written from elsewhere says nothing of which widget went where, so it is
// matched by entry: one that hasn't changed keeps its widget, and its entry
// object, so the widget hears of nothing; one whose settings changed takes a
// widget of its id the layout no longer needs, and is updated in place.
// Either looks in the entry's own section first, and there at the widget in
// the entry's place, so entries with one id don't trade widgets when one of
// them changes.
// Anything else is a new widget under a new key, as is a custom module whose
// entry changed, since it reads its entry directly and has to be rebuilt to
// pick a change up. Gives back the keys each section shows, in order, every
// key in a fixed order, and each key's entry. A widget the layout has just
// dropped keeps its entry there too, as it was, so it isn't handed empty
// settings on its way out. Maps keyed by id have no prototype, so an id like
// "constructor" is just an id.
function layoutWidgets(layout, memo) {
  var source = isPlainObject(layout) ? layout : {}
  var state = memo || {}
  var previous = state.widgets || Object.create(null)
  var planned = []
  for (var s = 0; s < sections.length; s++) {
    var list = Array.isArray(source[sections[s]]) ? source[sections[s]] : []
    for (var i = 0; i < list.length; i++)
      planned.push({ section: sections[s], index: i, id: entryId(list[i]), json: entryJson(list[i]), entry: list[i], custom: !!customModuleType(list[i]), key: "" })
  }

  var byId = Object.create(null)
  for (var old in previous) (byId[previous[old].id] || (byId[previous[old].id] = [])).push(old)
  var taken = Object.create(null)
  var expected = state.expected
  state.expected = null
  if (expected) planned.forEach(function(plan) {
    var key = (expected[plan.section] || [])[plan.index]
    var widget = key ? previous[key] : null
    if (!widget || taken[key] || widget.id !== plan.id || ((plan.custom || widget.custom) && widget.json !== plan.json)) return
    taken[key] = true
    plan.key = key
  })
  function take(fits) {
    planned.forEach(function(plan) {
      var keys = (plan.key ? [] : byId[plan.id] || []).filter(function(key) { return !taken[key] && fits(plan, previous[key]) })
      var inPlace = keys.filter(function(key) { return previous[key].section === plan.section && previous[key].index === plan.index })
      var key = inPlace[0] || keys[0]
      if (!key) return
      taken[key] = true
      plan.key = key
    })
  }
  take(function(plan, widget) { return widget.json === plan.json && widget.section === plan.section && widget.index === plan.index })
  take(function(plan, widget) { return widget.json === plan.json && widget.section === plan.section })
  take(function(plan, widget) { return widget.json === plan.json })
  take(function(plan, widget) { return !plan.custom && !widget.custom && widget.section === plan.section })
  take(function(plan, widget) { return !plan.custom && !widget.custom })

  var next = Object.create(null)
  var bySection = {}
  var entries = Object.create(null)
  for (var r = 0; r < sections.length; r++) bySection[sections[r]] = []
  for (var gone in previous) entries[gone] = previous[gone].entry
  planned.forEach(function(plan) {
    if (!plan.key) plan.key = plan.id + "#" + (state.serial = (state.serial || 0) + 1)
    var kept = previous[plan.key]
    var entry = kept && kept.json === plan.json ? kept.entry : plan.entry
    next[plan.key] = { id: plan.id, json: plan.json, entry: entry, custom: plan.custom, section: plan.section, index: plan.index }
    bySection[plan.section].push(plan.key)
    entries[plan.key] = entry
  })
  state.widgets = next
  return { sections: bySection, keys: Object.keys(next).sort(), entries: entries }
}

// The rows a section's model shows: one per widget, under its key
// (layoutWidgets), and a spacer before the widget at each index in `places`,
// or after the last for the section's length. A row holds nothing but its
// key and what kind it is, so a row comes back from `memo` as the same
// object for as long as it is shown, and a rebuilt layout signals only the
// rows added, moved and removed.
function sectionRows(keys, places, memo) {
  var list = Array.isArray(keys) ? keys : []
  var gaps = (Array.isArray(places) ? places : []).slice().sort(function(a, b) { return a - b })
  var state = memo || {}
  var cache = state.rows || Object.create(null)
  var next = Object.create(null)
  var rows = []

  function show(key, row) {
    next[key] = cache[key] || row
    rows.push(next[key])
  }

  var g = 0
  for (var i = 0; i <= list.length; i++) {
    for (; g < gaps.length && gaps[g] <= i; g++)
      show("room:" + gaps[g], { key: "room:" + gaps[g], kind: "spacer", place: gaps[g] })
    if (i === list.length) break
    show(String(list[i]), { key: String(list[i]), kind: "widget" })
  }
  state.rows = next
  return rows
}

// One frame of the room moving: every place but the target gives up `step`
// of the whole room, and the target holds what is left. A move crossfades
// the place left behind into the new one, however far apart, and the places
// together always hold the whole room, so a section keeps its length even
// when the target changes again before the last move has finished. Shares
// are keyed "region:index" (dropRoom); a place that has given up all of it
// is dropped.
function fadeShares(shares, target, step) {
  var next = {}
  var others = 0
  for (var key in shares || {}) {
    if (key === target) continue
    var share = Number(shares[key]) - step
    if (share > 0) {
      next[key] = share
      others += share
    }
  }
  if (target) next[target] = Math.max(0, 1 - others)
  return next
}

// The length each place takes of a room `extent` long, in whole pixels, since
// a layout places its items on whole pixels: the room's rounded length shared
// out by largest remainder, so the places add up to it exactly.
function roomLengths(extent, shares) {
  var places = Object.keys(shares || {})
  var raw = places.map(function(place) { return Number(extent) * Number(shares[place]) })
  var lengths = {}
  var total = Math.round(raw.reduce(function(sum, value) { return sum + value }, 0))
  var given = 0
  for (var i = 0; i < places.length; i++) {
    lengths[places[i]] = Math.floor(raw[i])
    given += lengths[places[i]]
  }
  var byRemainder = places.map(function(place, at) { return at })
  byRemainder.sort(function(a, b) { return (raw[b] - Math.floor(raw[b])) - (raw[a] - Math.floor(raw[a])) })
  for (var r = 0; r < total - given; r++) lengths[places[byRemainder[r]]]++
  return lengths
}

// The bar leaves out layout entries that aren't widgets, so it counts a
// section by the widgets in it. Where the widget the bar draws at `index`
// sits among a section's raw entries, or past them all for one past the last
// widget; -1 for an index further out than that.
function rawEntryIndex(entries, index, normalize) {
  var widgets = 0
  for (var i = 0; i < entries.length; i++) {
    if (!normalize(entries[i])) continue
    if (widgets === index) return i
    widgets++
  }
  return index === widgets ? entries.length : -1
}

function entryNormalizer(normalizeEntry) {
  return typeof normalizeEntry === "function" ? normalizeEntry : function(entry) { return entryId(entry) ? entry : null }
}

// Moves a dragged widget's entry in a shell config. `move` is
// { from: { region, index, id }, to: { region, index } }, with indexes into
// the sections as the bar draws them (rawEntryIndex) and `to.index` -1 for
// the end of the section. An entry at `from` that doesn't have the dragged
// widget's id leaves the config alone. Returns whether the layout changed.
function moveEntry(config, move, normalizeEntry) {
  var normalize = entryNormalizer(normalizeEntry)
  if (!isPlainObject(config) || !move || !move.from || !move.to) return false
  if (sections.indexOf(move.from.region) === -1 || sections.indexOf(move.to.region) === -1) return false
  if (!isPlainObject(config.bar)) config.bar = {}
  if (!isPlainObject(config.bar.layout)) config.bar.layout = {}
  var layout = config.bar.layout
  if (!Array.isArray(layout[move.from.region])) layout[move.from.region] = []
  if (!Array.isArray(layout[move.to.region])) layout[move.to.region] = []

  var fromEntries = layout[move.from.region]
  var toEntries = layout[move.to.region]
  var fromIndex = rawEntryIndex(fromEntries, Number(move.from.index), normalize)
  if (fromIndex < 0 || fromIndex >= fromEntries.length || entryId(normalize(fromEntries[fromIndex])) !== String(move.from.id)) return false

  var toIndex = Number(move.to.index) >= 0 ? rawEntryIndex(toEntries, Number(move.to.index), normalize) : toEntries.length
  if (toIndex < 0) toIndex = toEntries.length
  var sameSection = fromEntries === toEntries
  if (sameSection && fromIndex < toIndex) toIndex -= 1
  if (sameSection && fromIndex === toIndex) return false

  var entry = fromEntries.splice(fromIndex, 1)[0]
  toEntries.splice(toIndex, 0, entry)
  return true
}

// Drops a widget dragged off the bar from a shell config. `from` is
// { region, index, id }, as moveEntry's. Just the layout entry goes, the way
// a move only moves it: a clone dragged off vanishes rather than bringing
// back the widget it shadows, as disabling it in settings would. Returns
// whether the layout changed.
function removeEntry(config, from, normalizeEntry) {
  var normalize = entryNormalizer(normalizeEntry)
  if (!isPlainObject(config) || !from || sections.indexOf(from.region) === -1) return false
  var layout = isPlainObject(config.bar) && isPlainObject(config.bar.layout) ? config.bar.layout : null
  var entries = layout && Array.isArray(layout[from.region]) ? layout[from.region] : null
  if (!entries) return false

  var index = rawEntryIndex(entries, Number(from.index), normalize)
  if (index < 0 || index >= entries.length || entryId(normalize(entries[index])) !== String(from.id)) return false
  entries.splice(index, 1)
  return true
}

// How far a point sits outside a bar strip `width` by `height` at the
// origin, in pixels. Zero anywhere over the strip, so a drag along the bar
// never arms removal; past it, the straight-line distance to the nearest
// edge, so escaping by a corner takes the same pull as going straight off.
function dragDistanceOutside(point, width, height) {
  var x = Number(point && point.x)
  var y = Number(point && point.y)
  var w = Number(width)
  var h = Number(height)
  if (!isFinite(x) || !isFinite(y) || !isFinite(w) || !isFinite(h)) return 0

  var dx = x < 0 ? -x : (x > w ? x - w : 0)
  var dy = y < 0 ? -y : (y > h ? y - h : 0)
  return Math.sqrt(dx * dx + dy * dy)
}

// Display cutouts (a camera notch at the top of a laptop panel) are described
// by the platform's own package, in /usr/share/omarchy-platform/display-cutouts.json:
//
//   { "panels": [ { "connector": "eDP", "width": 3024, "height": 1964, "top": 64, "cutoutWidth": 370 } ] }
//
// A panel matches a screen whose connector name starts with `connector` and
// whose mode is width x height physical pixels; `top` is how many physical rows
// at its top the cutout covers, and the optional `cutoutWidth` how many
// physical columns, centered on the panel. Anything malformed is dropped; a
// malformed cutoutWidth alone is left out.
function parseCutouts(text) {
  var parsed
  try {
    parsed = JSON.parse(String(text || ""))
  } catch (error) {
    return []
  }
  var panels = parsed && Array.isArray(parsed.panels) ? parsed.panels : []
  var cutouts = []
  for (var i = 0; i < panels.length; i++) {
    var panel = panels[i] || {}
    var width = Number(panel.width)
    var height = Number(panel.height)
    var top = Number(panel.top)
    if (typeof panel.connector !== "string" || panel.connector === "") continue
    if (!(width > 0) || !(height > 0) || !(top > 0) || top >= height) continue
    var cutout = { connector: panel.connector, width: width, height: height, top: top }
    var cutoutWidth = Number(panel.cutoutWidth)
    if (cutoutWidth > 0 && cutoutWidth < width) cutout.cutoutWidth = cutoutWidth
    cutouts.push(cutout)
  }
  return cutouts
}

// The described panel this screen is, as { panel, scale } where scale turns
// the panel's physical pixels into logical ones, or null. `mode` is the
// output's physical mode as Hyprland reports it ({ width, height, transform }).
// Qt's devicePixelRatio is a whole number even at a fractional scale, so the
// logical size times it rebuilds the mode only at whole scales; that stands in
// just until Hyprland's answer arrives. A mode Hyprland reports that matches no
// panel has no cutout.
function cutoutPanel(cutouts, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode) {
  var name = String(screenName || "")
  var logical = Number(logicalWidth)
  var logicalTall = Number(logicalHeight)
  if (!(logical > 0) || !(logicalTall > 0)) return null
  var width = Number(mode && mode.width)
  var height = Number(mode && mode.height)
  if (width > 0 && height > 0) {
    // Turned a quarter or upside down, the cutout is on another edge.
    var transform = Number(mode.transform) || 0
    if (transform !== 0 && transform !== 4) return null
    if ((width > height) !== (logical > logicalTall)) return null
  } else {
    var scale = Number(devicePixelRatio) > 0 ? Number(devicePixelRatio) : 1
    width = Math.round(logical * scale)
    height = Math.round(logicalTall * scale)
  }
  var list = Array.isArray(cutouts) ? cutouts : []
  for (var i = 0; i < list.length; i++) {
    var panel = list[i]
    if (name.indexOf(panel.connector) !== 0) continue
    // Logical sizes are rounded, so a rebuilt mode can be a couple of pixels off.
    if (Math.abs(width - panel.width) <= 4 && Math.abs(height - panel.height) <= 4)
      return { panel: panel, scale: logical / width }
  }
  return null
}

// The cutout at the top of this screen, in logical pixels, or 0.
function cutoutTop(cutouts, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode) {
  var match = cutoutPanel(cutouts, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode)
  return match ? Math.ceil(match.panel.top * match.scale) : 0
}

// The height a top bar on this screen must reach to cover its cutout, or a
// calibrated [bar] notch-height in its place. A screen without a cutout, or a
// bar on another edge, has no floor, so a calibration never reaches an
// external monitor.
function notchFloor(cutouts, position, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode, calibrated) {
  if (position !== "top") return 0
  var top = cutoutTop(cutouts, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode)
  if (!(top > 0)) return 0
  return Number(calibrated) > 0 ? Math.round(Number(calibrated)) : top
}

// How wide, in logical pixels, the cutout in the middle of a top bar on this
// screen is: its described cutoutWidth, or a calibrated [bar] notch-width in
// its place, or 0 where neither says. Like the floor, a calibration reaches
// only a screen with a cutout. The bar splits its center sections around
// this span, centerBegin ending at its left edge and the center box starting
// at its right one.
function notchSpan(cutouts, position, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode, calibrated) {
  if (position !== "top") return 0
  var match = cutoutPanel(cutouts, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode)
  if (!match) return 0
  var calibratedSpan = Math.round(Number(calibrated))
  if (calibratedSpan > 0 && calibratedSpan < Number(logicalWidth)) return calibratedSpan
  return match.panel.cutoutWidth > 0 ? Math.ceil(match.panel.cutoutWidth * match.scale) : 0
}

// A crowded section yields to the outer widgets on its own side, never
// crossing into the cutout. Keep the clock box if only centerEnd won't fit.
function notchFit(leftRoom, rightRoom, beginWidth, boxWidth, endWidth) {
  return {
    begin: beginWidth <= leftRoom,
    box: boxWidth <= rightRoom,
    end: boxWidth + endWidth <= rightRoom
  }
}

// A cutout of unknown width covers the middle of a top bar, so that bar draws
// its center sections beside the right one. One of known width splits them
// around it instead (notchSpan).
function centerBesideRight(cutouts, position, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode, calibratedWidth) {
  return position === "top" && cutoutTop(cutouts, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode) > 0
    && !(notchSpan(cutouts, position, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode, calibratedWidth) > 0)
}

// Whether a top bar can't tell its floor yet: Hyprland hasn't reported the
// screen's mode, the logical size times Qt's ratio matched no panel (as at a
// fractional scale), and a described panel's connector matches the screen, so
// the mode may still bring a cutout. Such a bar waits for the mode before it
// maps rather than guess a floor. A screen no entry's connector matches never
// waits.
function cutoutPending(cutouts, position, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode) {
  if (position !== "top") return false
  if (Number(mode && mode.width) > 0 && Number(mode && mode.height) > 0) return false
  var name = String(screenName || "")
  var list = Array.isArray(cutouts) ? cutouts : []
  var described = false
  for (var i = 0; i < list.length; i++) {
    if (name.indexOf(list[i].connector) === 0) described = true
  }
  return described && !(cutoutTop(cutouts, screenName, logicalWidth, logicalHeight, devicePixelRatio, mode) > 0)
}

// How far a cutout reaches into a top bar that sits `margin` below the screen
// edge: the floor less the margin, and nothing once the margin clears it.
function notchReach(floor, margin) {
  var reach = Number(floor) - Math.max(0, Number(margin) || 0)
  return reach > 0 ? reach : 0
}

// The bar's thickness on the screen with this name, from the sizes a bar
// publishes by screen name, or `fallback` (its configured size) for a screen
// it has none for.
function barSizeFor(sizes, screenName, fallback) {
  var name = String(screenName || "")
  var size = sizes && Object.prototype.hasOwnProperty.call(sizes, name) ? Number(sizes[name]) : 0
  return size > 0 ? size : fallback
}

// Only a real fullscreen window covering the output takes the bar's clicks.
// Scrolling keeps fullscreen flags on columns outside the viewport.
function fullscreenOn(toplevels, workspaceId, hasFullscreen, specialWorkspaceName, screen) {
  if (!specialWorkspaceName && !hasFullscreen) return false
  var list = toplevels || []
  for (var i = 0; i < list.length; i++) {
    var toplevel = list[i]
    if (!toplevel || !toplevel.workspace) continue
    if (specialWorkspaceName) {
      if (toplevel.workspace.name !== specialWorkspaceName) continue
    } else if (toplevel.workspace.id !== workspaceId) continue
    var ipc = toplevel.lastIpcObject
    if (!ipc || (Number(ipc.fullscreen) & 2) === 0 || !ipc.at || !ipc.size) continue
    // IPC geometry rounds logical pixels at fractional scales.
    if (ipc.at[0] <= screen.x + 1 && ipc.at[1] <= screen.y + 1
        && ipc.at[0] + ipc.size[0] >= screen.x + screen.width - 1
        && ipc.at[1] + ipc.size[1] >= screen.y + screen.height - 1) return true
  }
  return false
}

// Floating bar. `setting` is bar.floating from shell.json: true, false, or
// unset. Unset, a theme's [bar] margin decides, and is used as given. Without
// a theme margin the bar floats inside the space a flush bar already has:
// half of Hyprland's gaps_out from the screen edge, so the gap is the same on
// both sides of the bar, and the full gaps_out at its ends, so they line up
// with the windows.
// Frozen: plugins see it as bar.barMargins, and one writing to it would
// move every flush bar.
var NO_MARGINS = Object.freeze({ top: 0, right: 0, bottom: 0, left: 0 })

function hasMargin(margins) {
  return !!margins && (margins.top > 0 || margins.right > 0 || margins.bottom > 0 || margins.left > 0)
}

// Whether a theme margin moves the bar at all: only the edge it is anchored
// to and the two it spans take a gap, so a margin on the far side alone
// leaves it flush.
function hasEdgeMargin(margins, position) {
  if (!margins) return false
  var edge = normalizePosition(position)
  var vertical = edge === "left" || edge === "right"
  return margins[edge] > 0 || (vertical ? margins.top > 0 || margins.bottom > 0 : margins.left > 0 || margins.right > 0)
}

function barFloating(setting, themeMargins, position) {
  if (setting === true || setting === false) return setting
  return hasEdgeMargin(themeMargins, position)
}

function barMargins(floating, themeMargins, gaps, position) {
  if (!floating) return NO_MARGINS
  if (hasEdgeMargin(themeMargins, position)) return themeMargins
  if (!hasMargin(gaps)) return NO_MARGINS
  var edge = normalizePosition(position)
  var margins = { top: gaps.top, right: gaps.right, bottom: gaps.bottom, left: gaps.left }
  margins[edge] = Math.round(gaps[edge] / 2)
  return margins
}

// Corner radius of the bar background: only while it floats, a flush bar
// stays square. A theme's [bar] radius wins over Hyprland's rounding, and
// neither rounds past half the bar's thickness.
function barRadius(floating, themeRadius, hyprRadius, barSize) {
  if (!floating) return 0
  var radius = themeRadius === undefined || themeRadius === null ? hyprRadius : themeRadius
  radius = Number(radius)
  if (!isFinite(radius) || radius < 0) radius = 0
  return Math.min(radius, Math.floor(Number(barSize) / 2) || 0)
}

// The default floating bar keeps the windows where a flush bar leaves them:
// it reserves only what a flush bar reserves, so switching floating on or off
// never moves a window. A theme margin is reserved on top of the bar instead.
function floatsInGap(floating, themeMargins, position) {
  return floating === true && !hasEdgeMargin(themeMargins, position)
}

// Where the strip sits on its screen. The bar window spans the screen and
// sits on its edge; the strip hangs from the anchored edge inside the margins
// of the edges it touches: that one and the two it spans. The remaining side
// is the bar's own far face, which no margin applies to.
function stripRect(position, margins, thickness, screenWidth, screenHeight) {
  var edge = normalizePosition(position)
  var m = margins || NO_MARGINS
  var size = Number(thickness) || 0
  if (edge === "left" || edge === "right") {
    return {
      x: edge === "right" ? screenWidth - m.right - size : m.left,
      y: m.top,
      width: size,
      height: screenHeight - m.top - m.bottom
    }
  }
  return {
    x: m.left,
    y: edge === "bottom" ? screenHeight - m.bottom - size : m.top,
    width: screenWidth - m.left - m.right,
    height: size
  }
}

// What the bar reserves past its own thickness. The window sits on the screen
// edge, so its zone counts from there: a theme margin is reserved on top of
// the bar. Floating inside the gap, the bar reserves nothing more, the margin
// it floats in comes out of the gap the windows already keep, so floating
// never moves a window.
function reservedMargin(inGap, margins, position) {
  if (inGap) return 0
  return (margins || NO_MARGINS)[normalizePosition(position)] || 0
}

// Pills give bar widgets their own background, so the bar background can be
// switched off and the widgets still sit on something. `bar.pills` picks how
// widgets share one: "off" draws none, "section" joins neighbours into one
// pill per run, "widget" gives every widget its own.
var PILL_MODES = ["off", "section", "widget"]

function pillMode(value) {
  var mode = String(value || "").trim()
  return PILL_MODES.indexOf(mode) === -1 ? "off" : mode
}

// How one entry takes part in a run: null when it draws nothing (hidden or
// zero-size), which skips it without breaking the run; false when it breaks the
// run and draws no pill (a spacer, even at size 0, or an entry with
// "pill": false); true when it joins.
function pillState(entry, drawn) {
  if (entryId(entry) === "omarchy.spacer") return false
  if (!drawn) return null
  return entrySettings(entry).pill !== false
}

function pillGroup(entry) {
  var group = entrySettings(entry).group
  return group === undefined || group === null ? "" : String(group)
}

// Segment role per entry, after DMS SegmentRoles.resolve: "none" draws
// nothing, "solo" a whole pill, and a run of two or more "first", "middle"...,
// "last". In section mode neighbours join while their "group" values match, so
// a group key splits a run where no spacer sits.
function pillRoles(entries, states, mode) {
  var list = Array.isArray(entries) ? entries : []
  var roles = list.map(function() { return "none" })
  if (mode !== "section" && mode !== "widget") return roles

  var run = []
  var runGroup = ""
  function close() {
    for (var k = 0; k < run.length; k++) {
      if (run.length === 1) roles[run[k]] = "solo"
      else roles[run[k]] = k === 0 ? "first" : (k === run.length - 1 ? "last" : "middle")
    }
    run = []
  }

  for (var i = 0; i < list.length; i++) {
    var state = states ? states[i] : undefined
    if (state === null || state === undefined) continue
    if (state === false) {
      close()
      continue
    }
    var group = pillGroup(list[i])
    if (mode === "widget" || (run.length > 0 && group !== runGroup)) close()
    runGroup = group
    run.push(i)
  }
  close()
  return roles
}

// Space between a bar end and the outermost drawn widget of a section.
// `states` are the section's pill states in order (null: not drawn, false:
// bare, true: pill). A pill already carries half the pill gap as padding, so
// its end margin is what is left of the inset; a bare widget keeps the
// margin the bar has without pills.
function sectionEndMargin(states, fromEnd, pillsOn, pillInset, pillGap, stockMargin) {
  if (!pillsOn) return stockMargin
  var list = states || []
  var gapHalf = fromEnd ? pillGap - pillGapLead(pillGap) : pillGapLead(pillGap)
  for (var n = 0; n < list.length; n++) {
    var state = list[fromEnd ? list.length - 1 - n : n]
    if (state === null || state === undefined) continue
    return state === false ? stockMargin : pillInset - gapHalf
  }
  return stockMargin
}

// The part of the pill gap before a pill; the rest goes after it, so two
// neighbouring pills are pill-gap apart even when it is odd.
function pillGapLead(pillGap) {
  return Math.floor(pillGap / 2)
}

// What a slot adds around its widget for its pill: the padding plus its half
// of the gap, at each end the pill has there. A dragged widget in a pill of
// its own takes only `room` of the two ends together, its place's share of
// them, so the pill folds away at one place as it opens at the next.
function pillEnds(role, padding, gap, room) {
  var gapLead = pillGapLead(gap)
  var gapTrail = gap - gapLead
  var lead = pillStartsRound(role) ? padding + gapLead : 0
  var trail = pillEndsRound(role) ? padding + gapTrail : 0
  if (role === "solo" && room !== undefined && lead + trail > 0) {
    lead = Math.round(room * lead / (lead + trail))
    trail = room - lead
    gapLead = Math.min(gapLead, lead)
    gapTrail = Math.min(gapTrail, trail)
  }
  return { lead: lead, trail: trail, gapLead: gapLead, gapTrail: gapTrail }
}

function pillStartsRound(role) {
  return role === "solo" || role === "first"
}

function pillEndsRound(role) {
  return role === "solo" || role === "last"
}

// Text on a pill uses the same two-way WCAG pick as omarchy-bar-text-color:
// the theme's bar text, or the background colour when that reads better.
function hexChannels(hex) {
  var match = /^#([0-9a-f]{2})([0-9a-f]{2})([0-9a-f]{2})$/i.exec(String(hex || ""))
  if (!match) return null
  return [parseInt(match[1], 16), parseInt(match[2], 16), parseInt(match[3], 16)]
}

function toHex(channels) {
  return "#" + channels.map(function(c) {
    var v = Math.max(0, Math.min(255, Math.round(c)))
    return (v < 16 ? "0" : "") + v.toString(16)
  }).join("")
}

// `top` at `alpha` over an opaque `bottom`.
function blendHex(top, alpha, bottom) {
  var t = hexChannels(top)
  var b = hexChannels(bottom)
  if (!t || !b) return ""
  var a = Math.max(0, Math.min(1, Number(alpha)))
  if (!isFinite(a)) a = 1
  return toHex([0, 1, 2].map(function(i) { return t[i] * a + b[i] * (1 - a) }))
}

function luminance(hex) {
  var c = hexChannels(hex)
  if (!c) return NaN
  var linear = c.map(function(v) {
    v = v / 255
    return v <= 0.03928 ? v / 12.92 : Math.pow((v + 0.055) / 1.055, 2.4)
  })
  return 0.2126 * linear[0] + 0.7152 * linear[1] + 0.0722 * linear[2]
}

function contrastRatio(a, b) {
  var l1 = luminance(a)
  var l2 = luminance(b)
  if (!isFinite(l1) || !isFinite(l2)) return NaN
  return (Math.max(l1, l2) + 0.05) / (Math.min(l1, l2) + 0.05)
}

function pickTextColor(text, alternative, backdrop) {
  return contrastRatio(alternative, backdrop) > contrastRatio(text, backdrop) ? alternative : text
}


if (typeof module !== "undefined") {
  module.exports = {
    pillMode: pillMode,
    pillState: pillState,
    pillGroup: pillGroup,
    pillRoles: pillRoles,
    pillStartsRound: pillStartsRound,
    pillEndsRound: pillEndsRound,
    sectionEndMargin: sectionEndMargin,
    pillGapLead: pillGapLead,
    pillEnds: pillEnds,
    blendHex: blendHex,
    contrastRatio: contrastRatio,
    pickTextColor: pickTextColor,
    barSizeFor: barSizeFor,
    fullscreenOn: fullscreenOn,
    centerBesideRight: centerBesideRight,
    notchSpan: notchSpan,
    notchFit: notchFit,
    cutoutPending: cutoutPending,
    cutoutTop: cutoutTop,
    barFloating: barFloating,
    barMargins: barMargins,
    floatsInGap: floatsInGap,
    hasEdgeMargin: hasEdgeMargin,
    NO_MARGINS: NO_MARGINS,
    stripRect: stripRect,
    reservedMargin: reservedMargin,
    barRadius: barRadius,
    isDrawnSlot: isDrawnSlot,
    notchFloor: notchFloor,
    notchReach: notchReach,
    parseCutouts: parseCutouts,
    pickDrawnSlot: pickDrawnSlot,
    pickPanelSlot: pickPanelSlot,
    nearestDropTarget: nearestDropTarget,
    centerDropTarget: centerDropTarget,
    centerDropZone: centerDropZone,
    traySectionDropTarget: traySectionDropTarget,
    sectionDropZone: sectionDropZone,
    dropRoom: dropRoom,
    sectionRows: sectionRows,
    layoutWidgets: layoutWidgets,
    fadeShares: fadeShares,
    roomLengths: roomLengths,
    moveEntry: moveEntry,
    removeEntry: removeEntry,
    dragDistanceOutside: dragDistanceOutside,
    navigationRegions: navigationRegions,
    popoutAlign: popoutAlign,
    slotEdge: slotEdge,
    sections: sections,
    normalizePosition: normalizePosition,
    entrySettings: entrySettings,
    entryId: entryId,
    moduleString: moduleString,
    expandPath: expandPath,
    customModuleSafeName: customModuleSafeName,
    customModuleType: customModuleType,
    customModulePath: customModulePath
  }
}
