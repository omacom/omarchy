// Reach: one keyboard and mouse across your machines. This turns Reach's
// state file into the panel's state, and works out the new row when a machine
// is added, moved or taken out. The row runs left to right and holds this
// machine once anything else is in it.

var MAX_ITEMS = 64
var MAX_TEXT = 255
var MAX_COLUMNS = 4

function text(value) {
  var s = typeof value === "string" ? value : ""
  return s.length > MAX_TEXT ? s.substring(0, MAX_TEXT) : s
}

// A Circle name can have dots in it: box.work and box.home are two machines.
function sameHost(a, b) {
  return !!a && !!b && String(a).toLowerCase() === String(b).toLowerCase()
}

function parseJson(raw) {
  try {
    var data = JSON.parse(String(raw || ""))
    return data && typeof data === "object" && !Array.isArray(data) ? data : null
  } catch (e) {
    return null
  }
}

// `$XDG_RUNTIME_DIR/reach.json`: this machine, the row, the machines Reach is
// connected to, and what Circle says about the rest, including which are close by.
function parseStatus(raw) {
  var data = parseJson(raw)
  var me = data ? text(data.me) : ""
  var status = { ok: false, me: "", screens: [], connected: [], peers: [] }
  if (me === "") return status
  var circle = data.circle && typeof data.circle === "object" ? data.circle : {}
  status.ok = true
  status.me = me
  status.screens = names(data.screens)
  status.connected = names(data.connected)
  status.peers = (Array.isArray(circle.peers) ? circle.peers.slice(0, MAX_ITEMS) : [])
    .filter(function(p) { return p && typeof p === "object" && text(p.name) !== "" })
    .map(function(p) { return { name: text(p.name), online: p.online === true, nearby: p.nearby === true } })
  return status
}

function names(list) {
  return (Array.isArray(list) ? list.slice(0, MAX_ITEMS) : [])
    .map(text)
    .filter(function(s) { return s !== "" })
}

// What `systemctl --user show --property=LoadState --property=ActiveState`
// says about reach.service: installed (a unit file loaded) and running.
function parseUnitState(text) {
  var props = {}
  String(text || "").split("\n").forEach(function(line) {
    var i = line.indexOf("=")
    if (i > 0) props[line.slice(0, i).trim()] = line.slice(i + 1).trim()
  })
  return { installed: props.LoadState === "loaded", running: props.ActiveState === "active" }
}

function indexOf(screens, name) {
  for (var i = 0; i < screens.length; i++) if (sameHost(screens[i], name)) return i
  return -1
}

function findPeer(peers, name) {
  for (var i = 0; i < peers.length; i++) if (sameHost(peers[i].name, name)) return peers[i]
  return null
}

// The row this machine sees: the arrangement if it's in it, otherwise just itself.
function ownRow(screens, me) {
  return indexOf(screens, me) === -1 ? [me] : screens.slice()
}

// The row left to right, then the machines close by that aren't in it.
// `online` is unknown (null) for a machine Circle doesn't list; `connected` is
// whether Reach has it.
function tiles(screens, me, peers, connected) {
  var row = ownRow(screens, me)
  return row.map(function(name) {
    var self = sameHost(name, me)
    var peer = self ? null : findPeer(peers, name)
    return {
      name: name,
      self: self,
      loose: false,
      online: self ? true : (peer ? peer.online : null),
      connected: self || indexOf(connected || [], name) !== -1
    }
  }).concat(peers
    .filter(function(p) { return p.nearby && indexOf(row, p.name) === -1 && !sameHost(p.name, me) })
    .sort(function(a, b) { return a.name.localeCompare(b.name) })
    .map(function(p) { return { name: p.name, self: false, loose: true, online: true, connected: false } }))
}

// Where tile `i` goes: one line while they all fit, otherwise the loose ones
// wrap below the row.
function slot(i, rowCount, total) {
  if (total <= MAX_COLUMNS) return { column: i, line: 0, columns: total }
  if (i < rowCount) return { column: i, line: 0, columns: Math.max(rowCount, MAX_COLUMNS) }
  var k = i - rowCount
  return { column: k % MAX_COLUMNS, line: 1 + Math.floor(k / MAX_COLUMNS), columns: MAX_COLUMNS }
}

// A row of just this machine is no row at all.
function finish(row) {
  return row.length < 2 ? [] : row
}

// Put `name` at `index` in the row (clamped), moving it if it's already in.
function moveTo(screens, me, name, index) {
  var row = ownRow(screens, me).filter(function(s) { return !sameHost(s, name) })
  var i = Math.max(0, Math.min(row.length, Math.round(index)))
  row.splice(i, 0, indexOf(screens, name) === -1 ? name : screens[indexOf(screens, name)])
  return finish(row)
}

// Move `name` one step toward `delta` (-1 left, 1 right).
function nudge(screens, me, name, delta) {
  var row = ownRow(screens, me)
  var i = indexOf(row, name)
  if (i === -1) return finish(row)
  return moveTo(screens, me, name, i + (delta < 0 ? -1 : 1))
}

// Take `name` out of the row. This machine can't be taken out of its own row.
function remove(screens, me, name) {
  if (sameHost(name, me)) return finish(ownRow(screens, me))
  return finish(ownRow(screens, me).filter(function(s) { return !sameHost(s, name) }))
}

// Where the tile dragged from `from` to `centerX` lands in a row of `count`
// tiles, `pitch` apart starting at `left`.
function dropIndex(from, centerX, count, left, pitch) {
  var index = 0
  for (var i = 0; i < count; i++) {
    if (i !== from && centerX > left + (i + 0.5) * pitch) index++
  }
  return index
}

if (typeof module !== "undefined") {
  module.exports = {
    parseStatus: parseStatus,
    parseUnitState: parseUnitState,
    tiles: tiles,
    slot: slot,
    moveTo: moveTo,
    nudge: nudge,
    remove: remove,
    dropIndex: dropIndex
  }
}
