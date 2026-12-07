// Exponential-decay frecency scoring with a 7-day half-life.
// Pure JS for both QML (`import "Frecency.js" as Frecency`) and Node tests.

var HALF_LIFE_SECONDS = 7 * 24 * 60 * 60
var MAX_ENTRIES = 500
var MIN_SCORE = 0.01

function emptyState() {
  return { version: 1, entries: Object.create(null) }
}

function parseState(text) {
  var raw = String(text || "").trim()
  if (!raw) return emptyState()
  var parsed
  try {
    parsed = JSON.parse(raw)
  } catch (e) {
    return emptyState()
  }
  if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) return emptyState()
  var source = parsed.entries
  if (!source || typeof source !== "object" || Array.isArray(source)) return emptyState()

  var entries = Object.create(null)
  var keys = Object.keys(source)
  for (var i = 0; i < keys.length; i++) {
    var key = keys[i]
    if (!key) continue
    var item = source[key]
    if (!item || typeof item !== "object" || Array.isArray(item)) continue
    var score = item.score
    var lastUsed = item.lastUsed
    if (typeof score !== "number" || !isFinite(score) || score <= 0) continue
    if (typeof lastUsed !== "number" || !isFinite(lastUsed) || lastUsed < 0) continue
    entries[key] = { score: score, lastUsed: lastUsed }
  }
  return { version: 1, entries: entries }
}

function serializeState(state) {
  var safe = (state && typeof state === "object" && state.entries && typeof state.entries === "object")
    ? { version: 1, entries: state.entries }
    : emptyState()
  return JSON.stringify(safe) + "\n"
}

function decayedScore(state, key, nowSeconds) {
  if (!state || !state.entries || !key) return 0
  if (!Object.prototype.hasOwnProperty.call(state.entries, key)) return 0
  var entry = state.entries[key]
  if (!entry || typeof entry.score !== "number" || !isFinite(entry.score) || entry.score <= 0) return 0
  var now = typeof nowSeconds === "number" && isFinite(nowSeconds) ? nowSeconds : Math.floor(Date.now() / 1000)
  var lastUsed = typeof entry.lastUsed === "number" && isFinite(entry.lastUsed) ? entry.lastUsed : now
  var elapsed = Math.max(0, now - lastUsed)
  return entry.score * Math.pow(2, -elapsed / HALF_LIFE_SECONDS)
}

function recordUse(state, key, nowSeconds) {
  var now = typeof nowSeconds === "number" && isFinite(nowSeconds) ? nowSeconds : Math.floor(Date.now() / 1000)
  var source = (state && state.entries && typeof state.entries === "object") ? state.entries : {}
  var k = String(key || "")

  var rows = []
  var existingKeys = Object.keys(source)
  for (var i = 0; i < existingKeys.length; i++) {
    var existingKey = existingKeys[i]
    if (!existingKey || existingKey === k) continue
    var item = source[existingKey]
    if (!item || typeof item !== "object") continue
    var d = decayedScore(state, existingKey, now)
    if (d < MIN_SCORE) continue
    rows.push({ key: existingKey, decayed: d, entry: { score: item.score, lastUsed: item.lastUsed } })
  }

  if (k) {
    var nextScore = decayedScore(state, k, now) + 1
    rows.push({ key: k, decayed: nextScore, entry: { score: nextScore, lastUsed: now } })
  }

  if (rows.length > MAX_ENTRIES) {
    rows.sort(function(a, b) {
      if (b.decayed !== a.decayed) return b.decayed - a.decayed
      if (a.key < b.key) return -1
      if (a.key > b.key) return 1
      return 0
    })
    rows = rows.slice(0, MAX_ENTRIES)
  }

  var nextEntries = Object.create(null)
  for (var j = 0; j < rows.length; j++) {
    nextEntries[rows[j].key] = rows[j].entry
  }
  return { version: 1, entries: nextEntries }
}

function boost(state, key, nowSeconds, maxBoost) {
  if (typeof maxBoost !== "number" || !isFinite(maxBoost) || maxBoost <= 0) return 0
  var decayed = decayedScore(state, key, nowSeconds)
  if (decayed <= 0) return 0
  return Math.min(maxBoost, Math.round(Math.log1p(decayed) * (maxBoost / Math.log1p(30))))
}

function emptyStore() {
  return {
    ready: false,
    loaded: false,
    dirty: false,
    state: emptyState(),
    pending: []
  }
}

function storeMarkReady(store) {
  var s = store || emptyStore()
  return {
    ready: true,
    loaded: Boolean(s.loaded),
    dirty: Boolean(s.dirty),
    state: s.state || emptyState(),
    pending: Array.isArray(s.pending) ? s.pending.slice() : []
  }
}

function storeRecord(store, key, nowSeconds) {
  var s = store || emptyStore()
  var k = String(key || "").trim()
  if (!k) return s
  var now = typeof nowSeconds === "number" && isFinite(nowSeconds) ? nowSeconds : Math.floor(Date.now() / 1000)
  var nextState = recordUse(s.state, k, now)
  if (!s.loaded) {
    var nextPending = Array.isArray(s.pending) ? s.pending.concat([{ key: k, now: now }]) : [{ key: k, now: now }]
    return {
      ready: Boolean(s.ready),
      loaded: false,
      dirty: Boolean(s.dirty),
      state: nextState,
      pending: nextPending
    }
  }
  return {
    ready: Boolean(s.ready),
    loaded: true,
    dirty: true,
    state: nextState,
    pending: []
  }
}

function storeCompleteLoad(store, textOrNull) {
  var s = store || emptyStore()
  if (!s.ready || s.loaded) return s
  var merged = textOrNull == null ? emptyState() : parseState(textOrNull)
  var pending = Array.isArray(s.pending) ? s.pending : []
  for (var i = 0; i < pending.length; i++) {
    merged = recordUse(merged, pending[i].key, pending[i].now)
  }
  return {
    ready: true,
    loaded: true,
    dirty: pending.length > 0,
    state: merged,
    pending: []
  }
}

function storeCanFlush(store) {
  return Boolean(store && store.ready && store.loaded && store.dirty)
}

function storeMarkFlushed(store) {
  var s = store || emptyStore()
  return {
    ready: Boolean(s.ready),
    loaded: Boolean(s.loaded),
    dirty: false,
    state: s.state || emptyState(),
    pending: Array.isArray(s.pending) ? s.pending.slice() : []
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    HALF_LIFE_SECONDS: HALF_LIFE_SECONDS,
    MAX_ENTRIES: MAX_ENTRIES,
    MIN_SCORE: MIN_SCORE,
    emptyState: emptyState,
    parseState: parseState,
    serializeState: serializeState,
    decayedScore: decayedScore,
    recordUse: recordUse,
    boost: boost,
    emptyStore: emptyStore,
    storeMarkReady: storeMarkReady,
    storeRecord: storeRecord,
    storeCompleteLoad: storeCompleteLoad,
    storeCanFlush: storeCanFlush,
    storeMarkFlushed: storeMarkFlushed
  }
}
