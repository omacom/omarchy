// When the entry was copied, in ms since the epoch. Kept through normalization so
// that expiry can count from the copy rather than from the last load.
function withCopiedAt(entry, value) {
  if (entry && value && typeof value === "object") {
    var at = Number(value.copiedAt)
    if (isFinite(at) && at > 0) entry.copiedAt = at
  }
  return entry
}

function normalizeEntry(value) {
  if (typeof value === "string")
    return value.trim().length > 0 ? { type: "text", text: value } : null

  if (!value || typeof value !== "object") return null

  var type = String(value.type || value.kind || "")
  if (type === "text") {
    var text = String(value.text || "")
    return text.trim().length > 0 ? withCopiedAt({ type: "text", text: text }, value) : null
  }

  if (type === "image") {
    var path = String(value.path || "")
    if (!path) return null
    var entry = {
      type: "image",
      path: path,
      mime: String(value.mime || "image/png")
    }
    if (value.capturedAt !== undefined && value.capturedAt !== null)
      entry.capturedAt = String(value.capturedAt)
    if (value.inode !== undefined && value.inode !== null && /^\d+$/.test(String(value.inode)))
      entry.inode = String(value.inode)
    if (value.gen !== undefined && value.gen !== null && /^\d+$/.test(String(value.gen)))
      entry.gen = Number(value.gen)
    return withCopiedAt(entry, value)
  }

  return null
}

function entryKey(entry) {
  if (!entry) return ""
  if (entry.type === "image") return "image:" + String(entry.path || "")
  return "text:" + String(entry.text || "")
}

function parseHistory(raw) {
  try {
    var parsed = JSON.parse(String(raw || "[]"))
    var next = []
    if (!Array.isArray(parsed)) return next

    for (var i = 0; i < parsed.length; i++) {
      var entry = normalizeEntry(parsed[i])
      if (entry) next.push(entry)
    }
    return next
  } catch (e) {
    return []
  }
}

// With `now` (ms), the added entry is dated then: a copy made again starts over.
// keepAge: the entry is the same selection reported again (the restore's echo,
// or the snapshot a start takes), not a new copy, so an entry already in the
// history keeps the time it was copied.
function addEntry(history, entry, limit, now, keepAge) {
  var normalized = normalizeEntry(entry)
  if (normalized && now !== undefined) normalized.copiedAt = Number(now)
  var max = limit === undefined || limit === null ? 100 : Number(limit)
  if (isNaN(max)) max = 100
  max = Math.max(0, max)
  if (!normalized) return Array.isArray(history) ? history.slice(0, max) : []
  if (max === 0) return []

  var key = entryKey(normalized)
  var next = [normalized]
  var values = Array.isArray(history) ? history : []

  for (var i = 0; i < values.length && next.length < max; i++) {
    var existing = normalizeEntry(values[i])
    if (!existing) continue
    if (entryKey(existing) === key) {
      if (keepAge && existing.copiedAt) normalized.copiedAt = existing.copiedAt
      if (normalized.type === "image" && existing.gen && (!normalized.gen || existing.gen > normalized.gen)) {
        normalized.gen = existing.gen
        if (existing.inode) normalized.inode = existing.inode
      }
      continue
    }
    next.push(existing)
  }

  return next
}

// Where the history is kept: "memory" (the session's runtime directory) or "disk"
// (the default). Any other value is the default.
function historyInMemory(config) {
  return !!config && typeof config === "object" && config.history === "memory"
}

// Minutes an entry stays after it was copied; 0 keeps it until the history limit
// pushes it out. Unset, history in memory expires after 60 minutes and history on
// disk never does. A value that is not a whole number of minutes is unset.
function expireMinutes(config) {
  var value = config && typeof config === "object" ? config.expireMinutes : undefined
  if (typeof value === "number" && isFinite(value) && value >= 0 && Math.floor(value) === value) return value
  return historyInMemory(config) ? 60 : 0
}

// Entries still within `ttlMs` of their copy at `now`. Undated entries (from before
// expiry was on) are dated `now` instead, so turning expiry on never empties the
// history at once. An entry dated after `now` means the clock moved back: its age is
// unknown, so it goes.
function unexpiredEntries(history, now, ttlMs) {
  var values = Array.isArray(history) ? history : []
  var ttl = Number(ttlMs)
  if (!(ttl > 0)) return values.slice()
  var kept = []
  for (var i = 0; i < values.length; i++) {
    var entry = values[i]
    if (!entry) continue
    var at = Number(entry.copiedAt)
    if (!(at > 0)) {
      var dated = {}
      for (var key in entry) dated[key] = entry[key]
      dated.copiedAt = Number(now)
      kept.push(dated)
      continue
    }
    var age = Number(now) - at
    if (age < 0 || age >= ttl) continue
    kept.push(entry)
  }
  return kept
}

// Milliseconds from `now` until the next entry expires, or -1 when none will.
function nextExpiryDelay(history, now, ttlMs) {
  var values = Array.isArray(history) ? history : []
  var ttl = Number(ttlMs)
  if (!(ttl > 0)) return -1
  var soonest = -1
  for (var i = 0; i < values.length; i++) {
    var at = Number(values[i] && values[i].copiedAt)
    if (!(at > 0)) continue
    var delay = Math.max(0, at + ttl - Number(now))
    if (soonest < 0 || delay < soonest) soonest = delay
  }
  return soonest
}

// Texts in `previous` that are gone from `next`.
function removedTexts(previous, next) {
  var kept = {}
  var values = Array.isArray(next) ? next : []
  for (var i = 0; i < values.length; i++) kept[entryKey(values[i])] = true
  var removed = []
  var old = Array.isArray(previous) ? previous : []
  for (var j = 0; j < old.length; j++) {
    var entry = old[j]
    if (entry && entry.type === "text" && !kept[entryKey(entry)]) removed.push(String(entry.text))
  }
  return removed
}

function removeEntryAt(history, index) {
  var values = Array.isArray(history) ? history : []
  var target = Number(index)
  if (isNaN(target) || target < 0 || target >= values.length) return values.slice()

  var next = values.slice()
  next.splice(target, 1)
  return next
}

function clearHistory() {
  return []
}

function removedImageEntries(previousHistory, nextHistory, imageDir) {
  var dir = String(imageDir || "").replace(/\/+$/, "")
  if (!dir) return []

  var prefix = dir + "/"
  var kept = {}
  var next = Array.isArray(nextHistory) ? nextHistory : []
  for (var i = 0; i < next.length; i++) {
    var entry = next[i]
    if (entry && entry.type === "image" && entry.path) kept[String(entry.path)] = true
  }

  var removed = []
  var seen = {}
  var prev = Array.isArray(previousHistory) ? previousHistory : []
  for (var j = 0; j < prev.length; j++) {
    var oldEntry = prev[j]
    if (!oldEntry || oldEntry.type !== "image" || !oldEntry.path || !oldEntry.inode) continue
    var path = String(oldEntry.path)
    if (kept[path] || seen[path] || path.indexOf(prefix) !== 0) continue
    var name = path.substring(prefix.length)
    if (!name || name === "." || name === ".." || name.indexOf("/") >= 0) continue
    seen[path] = true
    removed.push({ path: path, inode: String(oldEntry.inode) })
  }

  return removed
}

function searchableText(entry) {
  if (!entry) return ""
  if (entry.type === "image") return "image screenshot " + String(entry.mime || "") + " " + String(entry.capturedAt || "")
  return String(entry.text || "") + " " + fileEntryText(entry)
}

function decodeFileUri(uri) {
  var value = String(uri || "").trim()
  if (value.indexOf("file://") !== 0) return ""

  var path = value.substring(7)
  if (path.indexOf("localhost/") === 0) path = path.substring(9)
  if (path.charAt(0) !== "/") return ""

  try { return decodeURIComponent(path) } catch (e) { return path }
}

function filePaths(entry) {
  if (!entry || entry.type !== "text") return []

  var lines = String(entry.text || "").split(/\r?\n/)
  var paths = []
  for (var i = 0; i < lines.length; i++) {
    var path = decodeFileUri(lines[i])
    if (path) paths.push(path)
  }
  return paths
}

function fileName(path) {
  var parts = String(path || "").split("/")
  return parts.length > 0 ? parts[parts.length - 1] : String(path || "")
}

function isImagePath(path) {
  return /\.(png|jpe?g|webp|gif|bmp|tiff?)$/i.test(String(path || ""))
}

// tr is an optional translate(key, english) from the QML side (I18n.t),
// trn its plural form (I18n.tn) and fmt a number formatter
// (I18n.formatNumber); without them the English text and plain digits
// stand, which is what the Node tests assert.
function translator(tr) {
  return typeof tr === "function" ? tr : function(key, english) { return english }
}

function fileEntryText(entry, tr, trn, fmt) {
  var tn = typeof trn === "function" ? trn : function(key, count, english) { return count === 1 ? english.one : english.other }
  var number = typeof fmt === "function" ? fmt : function(v) { return String(v) }
  var paths = filePaths(entry)
  if (paths.length === 0) return ""
  if (paths.length === 1) return fileName(paths[0])
  return tn("clipboard.files", paths.length, { one: "%1 file", other: "%1 files" }).replace("%1", number(paths.length))
}

function imagePreviewText(entry, tr) {
  var t = translator(tr)
  var timestamp = String(entry && entry.capturedAt || "")
  if (!timestamp) return t("clipboard.image", "Image")

  var screenshot = String(entry && entry.mime || "") === "image/png"
  var pattern = screenshot
    ? t("clipboard.screenshotFrom", "Screenshot from %1")
    : t("clipboard.imageFrom", "Image from %1")
  return pattern.replace("%1", timestamp)
}

function previewText(entry, tr, trn, fmt) {
  if (!entry) return ""
  if (entry.type === "image") return imagePreviewText(entry, tr)
  var fileText = fileEntryText(entry, tr, trn, fmt)
  if (fileText) return fileText
  return String(entry.text || "").replace(/\s+/g, " ")
}

function fullText(entry) {
  if (!entry) return ""
  var paths = filePaths(entry)
  if (paths.length > 0) return paths.join("\n")
  return String(entry.text || "")
}

// The picker only ever searches and renders a prefix of an entry, so scan and
// render just that much. A single huge paste otherwise costs hundreds of
// megabytes of string work on every keystroke and stalls the whole shell.
// Pasting reads the full entry back from history by index, so nothing is lost.
var displayTextLimit = 8192

function cappedEntry(entry) {
  if (!entry || entry.type !== "text" || entry.text.length <= displayTextLimit) return entry

  // Cut on a line break so a file:// URI never truncates into a bogus path.
  var cut = entry.text.lastIndexOf("\n", displayTextLimit)
  return { type: "text", text: entry.text.slice(0, cut > 0 ? cut : displayTextLimit) }
}

function displayRows(history, query, limit, tr, trn, fmt) {
  var values = Array.isArray(history) ? history : []
  var needle = String(query || "").trim().toLowerCase()
  var max = limit === undefined || limit === null ? 50 : Number(limit)
  if (isNaN(max)) max = 50
  max = Math.max(0, max)
  if (max === 0) return []

  var rows = []

  for (var i = 0; i < values.length; i++) {
    var entry = cappedEntry(normalizeEntry(values[i]))
    if (!entry) continue
    if (needle && searchableText(entry).toLowerCase().indexOf(needle) < 0) continue

    var paths = filePaths(entry)
    var isFile = paths.length > 0
    var isImage = entry.type === "image"
    var previewPath = isImage ? String(entry.path || "") : (isFile && paths.length === 1 && isImagePath(paths[0]) ? paths[0] : "")
    rows.push({
      entryType: isFile ? "file" : entry.type,
      fullText: isImage ? "" : fullText(entry),
      previewText: previewText(entry, tr, trn, fmt),
      previewImage: previewPath,
      path: isImage ? String(entry.path || "") : (isFile && paths.length === 1 ? paths[0] : ""),
      mime: isImage ? String(entry.mime || "image/png") : "text/plain",
      index: i
    })
    if (rows.length >= max) break
  }

  return rows
}

if (typeof module !== "undefined") {
  module.exports = {
    normalizeEntry: normalizeEntry,
    entryKey: entryKey,
    parseHistory: parseHistory,
    addEntry: addEntry,
    historyInMemory: historyInMemory,
    expireMinutes: expireMinutes,
    unexpiredEntries: unexpiredEntries,
    nextExpiryDelay: nextExpiryDelay,
    removedTexts: removedTexts,
    removeEntryAt: removeEntryAt,
    clearHistory: clearHistory,
    removedImageEntries: removedImageEntries,
    searchableText: searchableText,
    previewText: previewText,
    imagePreviewText: imagePreviewText,
    filePaths: filePaths,
    fileEntryText: fileEntryText,
    fullText: fullText,
    displayRows: displayRows
  }
}
