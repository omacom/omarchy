function normalizeEntry(value) {
  if (typeof value === "string")
    return value.trim().length > 0 ? { type: "text", text: value } : null

  if (!value || typeof value !== "object") return null

  var type = String(value.type || value.kind || "")
  if (type === "text") {
    var text = String(value.text || "")
    return text.trim().length > 0 ? { type: "text", text: text } : null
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
    return entry
  }

  return null
}

// Two FNV-1a passes over UTF-16 code units with independent seeds and
// primes, combined into a 64-bit hex digest; Math.imul keeps the multiplies
// in 32 bits. A single 32-bit pass collides too easily: two short prefixes
// can share one hash and a common suffix then preserves the collision, which
// made addEntry drop a distinct clip as a duplicate.
function hashText(text) {
  var h1 = 0x811c9dc5
  var h2 = 0x9e3779b9
  for (var i = 0; i < text.length; i++) {
    var c = text.charCodeAt(i)
    h1 = Math.imul(h1 ^ c, 0x01000193) >>> 0
    h2 = Math.imul(h2 ^ c, 0x85ebca6b) >>> 0
  }
  return ("0000000" + h1.toString(16)).slice(-8) + ("0000000" + h2.toString(16)).slice(-8)
}

// Keys stay short: they are stored per display row and compared on every
// keystroke and mark scan, so a multi-megabyte clip must not put its full
// text (or even an 8 KiB prefix) into a key. Text up to displayTextLimit
// keys by content; longer text keys by length plus a 64-bit hash of the
// FULL text, so two clips that differ only past the display cap still get
// distinct keys and dedup, marks and group deletion cannot confuse them.
// The "text-long:" prefix cannot collide with a short "text:" key (the fifth
// character differs). The key is computed once per entry object and memoized,
// keeping those hot paths O(1) per entry instead of rehashing a huge text
// per call.
var entryKeyCache = typeof WeakMap === "function" ? new WeakMap() : null

function entryKey(entry) {
  if (!entry) return ""
  if (entry.type === "image") return "image:" + String(entry.path || "")
  if (entryKeyCache && typeof entry === "object") {
    var cached = entryKeyCache.get(entry)
    if (cached !== undefined) return cached
  }
  var text = String(entry.text || "")
  var key = text.length > displayTextLimit
    ? "text-long:" + text.length + ":" + hashText(text)
    : "text:" + text
  if (entryKeyCache && typeof entry === "object") entryKeyCache.set(entry, key)
  return key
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

// Whether two normalized entries hold the same content. A matching key
// already implies this for short text and images; long text keys by hash,
// so dedup compares the full content to keep even a hash collision from
// dropping a distinct clip.
function sameContent(a, b) {
  if (a.type !== b.type) return false
  if (a.type === "image") return String(a.path || "") === String(b.path || "")
  return String(a.text || "") === String(b.text || "")
}

function addEntry(history, entry, limit) {
  var normalized = normalizeEntry(entry)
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
    // Key the stored value when it is an object: history entries keep their
    // memoized key, so a copy never rehashes every long entry in history.
    // Keying the stored object gives the same key as keying its normalized
    // copy, since both read the same type/text/path fields.
    var stored = values[i]
    var storedKey = entryKey(stored && typeof stored === "object" ? stored : existing)
    if (storedKey === key && sameContent(existing, normalized)) {
      if (normalized.type === "image" && existing.gen && (!normalized.gen || existing.gen > normalized.gen)) {
        normalized.gen = existing.gen
        if (existing.inode) normalized.inode = existing.inode
      }
      continue
    }
    // The normalized copy is what stays in history, so hand its memoized key
    // over from the stored object; otherwise the next copy would rehash every
    // long entry again.
    if (entryKeyCache) entryKeyCache.set(existing, storedKey)
    next.push(existing)
  }

  return next
}

function removeEntryAt(history, index) {
  var values = Array.isArray(history) ? history : []
  var target = Number(index)
  if (isNaN(target) || target < 0 || target >= values.length) return values.slice()

  var next = values.slice()
  next.splice(target, 1)
  return next
}

function removeEntries(history, keys) {
  var values = Array.isArray(history) ? history : []
  var targets = Array.isArray(keys) ? keys : []
  if (targets.length === 0) return values.slice()
  var wanted = {}
  for (var i = 0; i < targets.length; i++) wanted[String(targets[i])] = true
  return values.filter(function(entry) { return !wanted[entryKey(entry)] })
}

// Every key currently in history, collected in a single pass so callers can
// test many keys (marks before a group deletion) without rescanning history
// per key on the UI thread. Keys are memoized per entry object, so this stays
// cheap once entries have been keyed.
function historyKeys(history) {
  var values = Array.isArray(history) ? history : []
  var keys = {}
  for (var i = 0; i < values.length; i++) {
    var key = entryKey(values[i])
    if (key) keys[key] = true
  }
  return keys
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
    sameContent: sameContent,
    addEntry: addEntry,
    removeEntryAt: removeEntryAt,
    removeEntries: removeEntries,
    historyKeys: historyKeys,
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
