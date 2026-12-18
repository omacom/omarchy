function normalizeEntry(value) {
  var entry = normalizeContent(value)
  if (entry && value && typeof value === "object" && value.pinned === true) entry.pinned = true
  return entry
}

function normalizeContent(value) {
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
    return pinnedFirst(next)
  } catch (e) {
    return []
  }
}

function isPinned(entry) {
  return !!(entry && entry.pinned === true)
}

// Pinned entries sit above the rest, each group keeping its own order.
function pinnedFirst(values) {
  var pinned = []
  var rest = []
  for (var i = 0; i < values.length; i++) {
    if (isPinned(values[i])) pinned.push(values[i])
    else rest.push(values[i])
  }
  return pinned.concat(rest)
}

function historyLimit(limit) {
  var max = limit === undefined || limit === null ? 100 : Number(limit)
  if (isNaN(max)) max = 100
  return Math.max(0, max)
}

// The limit bounds unpinned entries only: a pinned entry is never pushed out
// of history by new copies, only by unpinning or deleting it.
function limitHistory(history, limit) {
  var max = historyLimit(limit)
  var values = Array.isArray(history) ? history : []
  var next = []
  var unpinned = 0
  for (var i = 0; i < values.length; i++) {
    if (isPinned(values[i])) {
      next.push(values[i])
    } else if (unpinned < max) {
      next.push(values[i])
      unpinned++
    }
  }
  return next
}

function addEntry(history, entry, limit) {
  var normalized = normalizeEntry(entry)
  var max = historyLimit(limit)
  var values = Array.isArray(history) ? history : []
  if (!normalized) return limitHistory(values, max)

  var key = entryKey(normalized)
  var next = []
  var pinnedIndex = -1

  for (var i = 0; i < values.length; i++) {
    var existing = normalizeEntry(values[i])
    if (!existing) continue
    if (entryKey(existing) === key) {
      if (normalized.type === "image" && existing.gen && (!normalized.gen || existing.gen > normalized.gen)) {
        normalized.gen = existing.gen
        if (existing.inode) normalized.inode = existing.inode
      }
      if (isPinned(existing)) pinnedIndex = next.length
      continue
    }
    next.push(existing)
  }

  // Copying (or pasting) a pinned entry again keeps it pinned and in place,
  // so pins hold a stable order instead of reshuffling on every use.
  if (pinnedIndex >= 0) {
    normalized.pinned = true
    next.splice(pinnedIndex, 0, normalized)
    return limitHistory(next, max)
  }

  delete normalized.pinned
  var pinned = next.filter(isPinned)
  var rest = next.filter(function(e) { return !isPinned(e) })
  return limitHistory(pinned.concat([normalized], rest), max)
}

function countPinned(history) {
  var values = Array.isArray(history) ? history : []
  var count = 0
  for (var i = 0; i < values.length; i++) if (isPinned(values[i])) count++
  return count
}

// Pinning moves the entry to the top of the pinned group; unpinning moves it
// to the top of the unpinned ones, right below the pins. When a limit is
// given, the result is bounded the same way as addEntry so in-memory history
// never outgrows what is saved to disk.
function togglePinAt(history, index, limit) {
  var values = Array.isArray(history) ? history : []
  var target = Number(index)
  if (isNaN(target) || target < 0 || target >= values.length) return values.slice()

  var entry = normalizeEntry(values[target])
  if (!entry) return values.slice()

  var rest = values.slice()
  rest.splice(target, 1)
  rest = pinnedFirst(rest)

  if (isPinned(entry)) {
    delete entry.pinned
    rest.splice(countPinned(rest), 0, entry)
  } else {
    entry.pinned = true
    rest.unshift(entry)
  }
  return limit === undefined || limit === null ? rest : limitHistory(rest, limit)
}

function removeEntryAt(history, index) {
  var values = Array.isArray(history) ? history : []
  var target = Number(index)
  if (isNaN(target) || target < 0 || target >= values.length) return values.slice()

  var next = values.slice()
  next.splice(target, 1)
  return next
}

// Clearing history keeps pinned entries: they are what the user chose to keep.
function clearHistory(history) {
  var values = Array.isArray(history) ? history : []
  return values.filter(isPinned)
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
  var capped = { type: "text", text: entry.text.slice(0, cut > 0 ? cut : displayTextLimit) }
  if (isPinned(entry)) capped.pinned = true
  return capped
}

function displayRows(history, query, limit, tr, trn, fmt) {
  var values = Array.isArray(history) ? history : []
  var needle = String(query || "").trim().toLowerCase()
  var max = limit === undefined || limit === null ? 50 : Number(limit)
  if (isNaN(max)) max = 50
  max = Math.max(0, max)
  if (max === 0) return []

  var rows = []
  var unpinned = 0

  for (var i = 0; i < values.length; i++) {
    var entry = cappedEntry(normalizeEntry(values[i]))
    if (!entry) continue
    if (needle && searchableText(entry).toLowerCase().indexOf(needle) < 0) continue

    var pinned = isPinned(entry)
    if (!pinned && unpinned >= max) continue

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
      pinned: pinned,
      index: i
    })
    if (!pinned) unpinned++
  }

  return rows
}

if (typeof module !== "undefined") {
  module.exports = {
    normalizeEntry: normalizeEntry,
    entryKey: entryKey,
    parseHistory: parseHistory,
    addEntry: addEntry,
    removeEntryAt: removeEntryAt,
    clearHistory: clearHistory,
    togglePinAt: togglePinAt,
    countPinned: countPinned,
    limitHistory: limitHistory,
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
