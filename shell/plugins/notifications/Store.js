// Pure functions over notifications: what to keep from one, how to write it
// out, how to read it back.
.pragma library
.import "Security.js" as Security
.import "Markup.js" as Markup
.import "Detect.js" as Detect

var QSIMAGE = /^image:\/\/qsimage\/[0-9]+\/[0-9]+$/

// Everything a card draws and a history entry needs, read defensively from an
// arbitrary sender.
function snapshot(n, key, urgencyEnum) {
  var expire = Number(n.expireTimeout || 0)
  if (!isFinite(expire) || expire < 0) expire = 0
  // `-i some-icon` arrives as image "image://icon/some-icon": a theme name to
  // look up, not a picture (drawn raw it is a checkerboard). Pull the name out
  // before the qsimage check discards it. An absolute path (Chromium's site
  // icon) is kept as that path, once it passes Security.localImagePath.
  var img = Security.bounded(n.image, 256)
  var named = ""
  if (img.indexOf("image://icon/") === 0 && !/^image:\/\/icon\/(?:\/|file:)/i.test(img)) {
    named = img.substring("image://icon/".length)
    img = ""
  } else if (!QSIMAGE.test(img)) {
    // Read whole: a path cut short names another file.
    img = Security.localImagePath(n.image)
  }
  var hints = n.hints || {}
  var raw = { app: Security.bounded(n.appName, Security.MAX_APP_NAME), summary: Security.bounded(n.summary, Security.MAX_SUMMARY),
              body: Security.bounded(n.body, Security.MAX_BODY) }
  // The real source, and the body with the browser's origin anchor lifted off.
  // Detection scans the lifted body so Chrome does not offer to open the site
  // it announced itself with.
  var plainBody = hints["omarchy-plain-body"] === true || hints["omarchy-plain-body"] === 1
  var id = plainBody ? { source: raw.app, body: raw.body, summary: raw.summary } : Markup.identify(raw)
  var found = plainBody ? {} : Detect.scan(id.summary, id.body)
  // The hint may arrive as a list, which normalise() would read as no string.
  var argv = Security.parseExecArgv(hints["omarchy-exec-argv"])
  var actions = Security.parseExecActions(hints["omarchy-actions"])
  return normalise({
    key: key,
    originalId: n.id || 0,
    // A terminal relaying a notification owns a window; its pid says which.
    senderPid: Number(hints["sender-pid"] || 0) || 0,
    execArgv: argv ? JSON.stringify(argv) : "",
    execActions: actions ? JSON.stringify(actions) : "",
    glyph: hints["omarchy-glyph"],
    transient: hints["transient"] === true || hints["transient"] === 1,
    // omarchy-notification-send --sticky: news you'd come back for, like an
    // agent ready, waits like a critical one without its alarm.
    sticky: hints["omarchy-sticky"] === true || hints["omarchy-sticky"] === 1,
    // omarchy-notification-send --progress: 0 to 100, -1 for a card without a bar.
    progress: progressOf(hints),
    app: raw.app,
    // Else the desktop-entry hint, which names the app's .desktop file and so,
    // usually, its icon. normalise() drops it when it is a path (Chrome's).
    appIcon: Security.bounded(n.appIcon || named || n.desktopEntry, 256),
    summary: id.summary,
    body: id.body,
    plainBody: plainBody,
    // What the sender sent, so a replay keeps the source anchor.
    rawBody: raw.body,
    source: id.source,
    code: found.code,
    codes: found.codes,
    link: found.link,
    image: img,
    urgency: typeof n.urgency === "number" ? n.urgency : urgencyEnum.Normal,
    expireTimeout: expire,
    ts: Date.now() / 1000
  })
}

function progressOf(hints) {
  var value = hints ? hints["omarchy-progress"] : undefined
  return typeof value === "number" && value >= 0 && value <= 100 ? Math.round(value) : -1
}

// A progress step meant for a card already up. Arriving as a new notification,
// that card was closed, and the step must not bring it back.
function isOrphanedProgress(hints, knownKey) {
  return !knownKey && progressOf(hints) >= 0 && hints["omarchy-progress-update"] === true
}

// The fields an in-place update (replaces_id) must write through to the row.
var ROLES = ["originalId", "senderPid", "execArgv", "execActions", "glyph", "transient", "sticky", "progress", "app", "appIcon", "summary", "body", "rawBody", "plainBody", "bodyRich",
             "bodyLine", "source", "groupKey", "image", "urgency",
             "expireTimeout", "duration", "ts",
             "code", "codes", "link"]

function applyTo(model, index, row) {
  var current = model.get(index)
  for (var i = 0; i < ROLES.length; i++) {
    var role = ROLES[i]
    if (current[role] !== row[role]) model.setProperty(index, role, row[role])
  }
}

// The same message from the same sender under a new id. A web app open in
// several tabs (HEY, Gmail, Calendar) fires one notification per tab for a
// single reminder, all in the same moment: that is one card, not a stack of
// identical ones. The click target counts, as every screenshot toast shares
// its text but opens a different file. The image does not: Chromium hands each
// copy its own temporary file. Past the window, the same words are a second
// message ("ok", an hour later), not a copy.
var DUPLICATE_ROLES = ["app", "source", "summary", "body", "plainBody", "execArgv", "execActions"]
var DUPLICATE_WINDOW = 2

function isDuplicate(row, shown) {
  if (!row || !shown || Math.abs(row.ts - shown.ts) > DUPLICATE_WINDOW) return false
  for (var i = 0; i < DUPLICATE_ROLES.length; i++)
    if (row[DUPLICATE_ROLES[i]] !== shown[DUPLICATE_ROLES[i]]) return false
  return true
}

// A restored row has no live sender, and its original timeout has long run
// out. It gets a short grace instead; critical still waits for you.
var RESTORE_GRACE = 20000
// Startup restore bounds: after a crash or power loss, put back only recent,
// distinct cards and move the rest to history instead of flooding the desktop.
var RESTORE_LIMIT = 10
var RESTORE_MAX_AGE = 30 * 60

// Every field a row can have, with its default. A ListModel fixes its roles
// from the first row it sees and silently drops keys that row lacked, so every
// row goes through normalise() and carries every field.
var SHAPE = {
  key: "", originalId: 0, senderPid: 0, execArgv: "", execActions: "", glyph: "", transient: false, sticky: false, progress: -1, app: "", appIcon: "", summary: "", body: "", plainBody: false,
  bodyRich: "", bodyLine: "", rawBody: "", source: "", groupKey: "", image: "",
  code: "", codes: "", link: "",
  urgency: 1, expireTimeout: 0, duration: 0, ts: 0,
  restored: false
}

function normalise(row) {
  var out = {}
  for (var k in SHAPE) {
    var value = row ? row[k] : undefined
    if (typeof SHAPE[k] === "string") out[k] = Security.bounded(value, Security.MAX_BODY)
    else if (typeof SHAPE[k] === "number") out[k] = typeof value === "number" && isFinite(value) ? value : SHAPE[k]
    else out[k] = value === true
  }
  out.app = out.app.slice(0, Security.MAX_APP_NAME)
  out.summary = out.summary.slice(0, Security.MAX_SUMMARY)
  out.source = out.source.slice(0, Security.MAX_SOURCE)
  out.appIcon = /^[a-zA-Z0-9_.-]{1,256}$/.test(out.appIcon) ? out.appIcon : ""
  out.link = Security.safeHttpUrl(out.link)
  out.glyph = Security.safeGlyph(out.glyph)
  var argv = Security.parseExecArgv(out.execArgv)
  out.execArgv = argv ? JSON.stringify(argv) : ""
  var actions = Security.parseExecActions(out.execActions)
  out.execActions = actions ? JSON.stringify(actions) : ""
  out.codes = out.codes.split(" ").slice(0, Security.MAX_CODES).join(" ")
  // qsimage is in-process pixels; anything else must be a local path the
  // policy accepts, kept in its one canonical spelling.
  out.image = QSIMAGE.test(out.image) ? out.image : Security.localImagePath(out.image)
  // Derived fields are recomputed, never trusted: a stored row from an older
  // build picks up today's rendering and grouping rules.
  if (out.plainBody) {
    out.bodyRich = Markup.escapeAll(out.body).replace(/\r?\n/g, "<br/>")
    out.bodyLine = out.body.replace(/\s+/g, " ").trim()
  } else {
    out.bodyRich = Markup.render(out.body)
    out.bodyLine = Markup.oneLine(out.body)
  }
  out.groupKey = Markup.regroup(out)
  return out
}

function restored(entry) {
  if (!entry || !entry.key) return null
  var row = normalise(entry)
  // persistable() drops the link so a stored entry cannot
  // assert capabilities. Recompute them from the text and re-validate. Codes
  // are not recomputed: a redacted entry has nothing left to find.
  row.link = row.plainBody ? "" : Detect.scan(row.summary, row.body).link
  row = normalise(row)
  // A critical card, or a sticky one, still waits for whoever comes back.
  row.duration = row.urgency === 2 || row.sticky ? 0 : RESTORE_GRACE
  row.restored = true
  return row
}

function duplicateSignature(entry) {
  var parts = []
  for (var i = 0; i < DUPLICATE_ROLES.length; i++) {
    var role = DUPLICATE_ROLES[i]
    parts.push(entry[role] !== undefined ? entry[role] : SHAPE[role])
  }
  return JSON.stringify(parts)
}

function entryTs(entry) {
  return typeof entry.ts === "number" && isFinite(entry.ts) && entry.ts > 0 ? entry.ts : 0
}

// Bound startup restore: coalesce identical persisted rows (keeping the newest
// copy by timestamp, breaking ties by later array index), move stale or
// overflow rows to history, and return the recent subset to put back on
// screen, both in their original order. When capping, critical rows take
// priority over sticky rows, and both over normal/low rows (highest timestamp
// first within each tier, since putLive updates timestamps in place).
function planRestore(entries, now, limit, maxAge) {
  if (!Array.isArray(entries) || !entries.length) return { restore: [], archived: [] }
  var cap = typeof limit === "number" && isFinite(limit) && limit >= 0 ? Math.floor(limit) : RESTORE_LIMIT
  var ageCap = typeof maxAge === "number" && isFinite(maxAge) && maxAge >= 0 ? maxAge : RESTORE_MAX_AGE
  var clock = typeof now === "number" && isFinite(now) ? now : Date.now() / 1000

  var valid = [], bestBySig = Object.create(null)
  for (var i = 0; i < entries.length; i++) {
    var entry = entries[i]
    if (!entry || typeof entry !== "object") continue
    var sig = duplicateSignature(entry)
    var ts = entryTs(entry)
    var best = bestBySig[sig]
    if (!best || ts >= best.ts) bestBySig[sig] = { index: i, ts: ts }
    valid.push({ index: i, entry: entry, sig: sig })
  }

  var archived = [], fresh = []
  for (var j = 0; j < valid.length; j++) {
    var rec = valid[j]
    if (bestBySig[rec.sig].index !== rec.index) continue
    var item = rec.entry
    var itemTs = entryTs(item)
    if (itemTs > 0 && clock - itemTs > ageCap) archived.push(item)
    else fresh.push(item)
  }

  if (fresh.length <= cap) return { restore: fresh, archived: archived }

  var ranked = []
  for (var k = 0; k < fresh.length; k++) {
    var cand = fresh[k]
    var tier = cand.urgency === 2 ? 0 : cand.sticky ? 1 : 2
    ranked.push({ index: k, tier: tier, ts: entryTs(cand) })
  }
  ranked.sort(function(a, b) {
    if (a.tier !== b.tier) return a.tier - b.tier
    if (a.ts !== b.ts) return b.ts - a.ts
    return b.index - a.index
  })

  var keep = Object.create(null)
  for (var r = 0; r < cap && r < ranked.length; r++) keep[ranked[r].index] = true

  var restore = []
  for (var m = 0; m < fresh.length; m++) {
    if (keep[m]) restore.push(fresh[m])
    else archived.push(fresh[m])
  }
  return { restore: restore, archived: archived }
}

// ------------------------------------------------------------ persistence
//
// Service.qml keeps three files in ~/.local/state/omarchy/notifications/:
// live.json (the rows on screen, oldest first, restored after a restart),
// history.json (closed rows, newest first) and quiet.json. A row goes through
// persistable() on the way out and again on the way back in, so one an older
// build or another program wrote is held to today's rules.

var KEY = /^[A-Za-z0-9_-]{1,120}$/
var LIVE_LIMIT = 100
var HISTORY_LIMIT = 100
var RETENTION_HOURS = 24
// A live row is what a restored card draws; a history row only needs to
// come back as a short card, so its text is cut much shorter.
var LIVE_ROW_CHARS = 16384
var HISTORY_ROW_CHARS = 4096
// The closing reasons that mean "this never reached the screen".

// What a stored row keeps. Derived text is recomputed on restore; codes,
// links and images never persist, so a stored row cannot assert a
// capability.
var STORED = ["key", "originalId", "senderPid", "execArgv", "execActions", "glyph", "sticky", "app", "appIcon", "summary", "body",
              "rawBody", "plainBody", "source", "groupKey", "urgency", "expireTimeout", "duration", "ts"]

function storedSize(row) { return JSON.stringify(row).length }

// Long text is cut until the row fits: the body first, then the click
// command and buttons, then the summary.
function persistable(row, limit) {
  var clean = sanitiseForPersistence(row), out = {}
  for (var i = 0; i < STORED.length; i++) out[STORED[i]] = clean[STORED[i]]
  if (out.rawBody === out.body) out.rawBody = ""
  limit = limit || LIVE_ROW_CHARS
  while (storedSize(out) > limit && (out.body || out.rawBody)) {
    out.body = out.body.slice(0, Math.floor(out.body.length * 3 / 4))
    out.rawBody = out.rawBody.slice(0, Math.floor(out.rawBody.length * 3 / 4))
  }
  if (storedSize(out) > limit) { out.execArgv = ""; out.execActions = "" }
  while (storedSize(out) > limit && out.summary)
    out.summary = out.summary.slice(0, Math.floor(out.summary.length * 3 / 4))
  return out
}

// A closed row for history, stamped with when and why it closed.
function closedEntry(row, reason, now) {
  var out = persistable(row, HISTORY_ROW_CHARS)
  out.closed_ts = now
  out.closed_reason = /^[a-z]{1,32}$/.test(String(reason)) ? String(reason) : ""
  return out
}

// Every entry is somebody's message, so history keeps only the recent past:
// whichever of the count and the retention hours bites first.
function retain(entries, now) {
  var cutoff = now - RETENTION_HOURS * 3600, out = []
  for (var i = 0; i < entries.length && out.length < HISTORY_LIMIT; i++)
    if (entries[i].closed_ts > cutoff) out.push(entries[i])
  return out
}

// A newer row for the same key replaces any earlier history entry rather than
// stacking duplicates and evicting older messages, without letting a closing
// visible card overwrite a newer silenced update recorded under the same key.
function addHistory(entries, entry, now) {
  if (!entry || !entry.key) return retain([entry].concat(entries), now)
  var winner = entry
  var winnerTs = Number(entry.ts) || 0
  var rest = []
  for (var i = 0; i < entries.length; i++) {
    var item = entries[i]
    if (item.key === entry.key) {
      var itemTs = Number(item.ts) || 0
      if (itemTs > winnerTs) { winner = item; winnerTs = itemTs }
    } else {
      rest.push(item)
    }
  }
  return retain([winner].concat(rest), now)
}

// A newer row for the same key replaces the old one in place; the oldest go
// once there are more than the deck can hold.
function putLive(entries, row) {
  var out = [], replaced = false
  for (var i = 0; i < entries.length; i++) {
    if (entries[i].key === row.key) { out.push(row); replaced = true }
    else out.push(entries[i])
  }
  if (!replaced) out.push(row)
  return out.slice(-LIVE_LIMIT)
}

function liveEntry(entries, key) {
  for (var i = 0; i < entries.length; i++) if (entries[i].key === key) return entries[i]
  return null
}

function dropLive(entries, key) {
  return entries.filter(function(entry) { return entry.key !== key })
}

// Rows read back at startup sit under any that arrived while the file was
// being read: those are newer.
function mergeLive(stored, current) {
  var out = stored.slice()
  for (var i = 0; i < current.length; i++) out = putLive(out, current[i])
  return out
}

// A stored file, read defensively: anything but an array of keyed objects is
// nothing, an oversized file is not parsed at all, and every row is
// re-sanitised. History rows must also carry when they closed.
function parseStored(text, limit, rowChars, history) {
  var raw = String(text || "")
  if (!raw.trim() || raw.length > limit * rowChars * 2) return []
  var value
  try { value = JSON.parse(raw) } catch (e) { return [] }
  if (!Array.isArray(value)) return []
  var out = [], seen = Object.create(null)
  for (var i = 0; i < value.length && out.length < limit; i++) {
    var entry = value[i]
    if (!entry || typeof entry !== "object" || Array.isArray(entry)) continue
    if (typeof entry.key !== "string" || !KEY.test(entry.key)) continue
    if (history) {
      if (typeof entry.closed_ts !== "number" || !isFinite(entry.closed_ts)) continue
      out.push(closedEntry(entry, entry.closed_reason, entry.closed_ts))
    } else if (!seen[entry.key]) {
      seen[entry.key] = true
      out.push(persistable(entry, rowChars))
    }
  }
  return out
}

function parseLive(text) { return parseStored(text, LIVE_LIMIT, LIVE_ROW_CHARS, false) }
function parseHistory(text) { return parseStored(text, HISTORY_LIMIT, HISTORY_ROW_CHARS, true) }

function serialise(entries) { return JSON.stringify(entries) + "\n" }

// quiet.json: whether Do Not Disturb is on. null when there is nothing usable
// in it.
function parseQuiet(text) {
  var raw = String(text || "")
  if (!raw.trim() || raw.length > 262144) return null
  var read
  try { read = JSON.parse(raw) } catch (e) { return null }
  if (!read || typeof read !== "object" || Array.isArray(read)) return null
  return { dnd: read.dnd === true }
}

function serialiseQuiet(state) {
  return JSON.stringify({ dnd: !!state.dnd }) + "\n"
}

// What a redacted row says, stored in English like any stored value and
// translated where it is shown.
var REDACTED_SUMMARY = "Verification notification"
var REDACTED_BODY = "[redacted]"

function redacted(row) {
  return !!row && row.summary === REDACTED_SUMMARY && (row.body === REDACTED_BODY || row.bodyLine === REDACTED_BODY)
}

// A secret-bearing notification persists only as a placeholder, so encoded
// variants, URLs and sender metadata cannot leak it.
function sanitiseForPersistence(row) {
  var out = normalise(row)
  // Strip literal markup before detection so long attributes cannot push a
  // code outside the keyword window in a legacy/raw-only entry. A row already
  // redacted stays exactly as it was written.
  var secret = out.codes || out.code || redacted(out) || Detect.codes(
      Markup.decodeEntities(out.summary + " " + out.rawBody + " " + out.body)
        .replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").trim()).length
  if (secret) {
    for (var k in SHAPE) if (typeof SHAPE[k] === "string" && k !== "key") out[k] = ""
    out.summary = REDACTED_SUMMARY
    out.body = REDACTED_BODY
    out.rawBody = out.body
    out.bodyLine = out.body
    out.bodyRich = out.body
  }
  out.image = ""
  return out
}
