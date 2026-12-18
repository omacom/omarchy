function parseEmojis(raw) {
  try {
    var data = JSON.parse(String(raw || ""))
    return Array.isArray(data) ? data : []
  } catch (e) {
    return []
  }
}

function parseFavorites(raw) {
  var text = String(raw === undefined || raw === null ? "" : raw).trim()
  if (!text) return { ok: true, items: [] }

  try {
    var data = JSON.parse(text)
    if (!Array.isArray(data)) return { ok: false, items: [] }

    var out = []
    var seen = Object.create(null)
    for (var i = 0; i < data.length; i++) {
      if (typeof data[i] !== "string") continue
      var emoji = data[i].trim()
      if (!emoji || seen[emoji]) continue
      seen[emoji] = true
      out.push(emoji)
    }

    return { ok: true, items: out }
  } catch (e) {
    return { ok: false, items: [] }
  }
}

function recordFavorite(favorites, emoji, limit) {
  var max = limit === undefined || limit === null ? 16 : Number(limit)
  if (isNaN(max)) max = 16
  max = Math.max(0, max)
  if (max === 0) return []

  var values = Array.isArray(favorites) ? favorites : []
  var value = typeof emoji === "string" ? emoji.trim() : ""
  var out = []
  var seen = Object.create(null)

  if (value) {
    out.push(value)
    seen[value] = true
  }

  for (var i = 0; i < values.length && out.length < max; i++) {
    if (typeof values[i] !== "string") continue
    var item = values[i].trim()
    if (!item || seen[item]) continue
    seen[item] = true
    out.push(item)
  }

  return out
}

function removeFavorite(favorites, emoji) {
  var values = Array.isArray(favorites) ? favorites : []
  var target = typeof emoji === "string" ? emoji.trim() : ""
  if (!target) return values.slice()

  var out = []
  for (var i = 0; i < values.length; i++) {
    if (values[i] !== target) out.push(values[i])
  }

  return out
}

function resolveFavorites(emojis, favorites) {
  var catalog = Array.isArray(emojis) ? emojis : []
  var favs = Array.isArray(favorites) ? favorites : []
  if (catalog.length === 0 || favs.length === 0) return []

  var byEmoji = Object.create(null)
  for (var i = 0; i < catalog.length; i++) {
    var item = catalog[i]
    if (item && item.e && !byEmoji[item.e]) byEmoji[item.e] = item
  }

  var out = []
  var seen = Object.create(null)
  for (var j = 0; j < favs.length; j++) {
    var key = favs[j]
    if (!key || seen[key] || !byEmoji[key]) continue
    seen[key] = true
    out.push(byEmoji[key])
  }

  return out
}

function moveRow(index, deltaRows, favCount, catalogCount, columns) {
  var favs = Math.max(0, Number(favCount) || 0)
  var catalog = Math.max(0, Number(catalogCount) || 0)
  var total = favs + catalog
  if (total === 0) return 0

  var cols = Math.max(1, Number(columns) || 1)
  var current = Math.max(0, Math.min(total - 1, Number(index) || 0))
  var favRows = favs > 0 ? Math.ceil(favs / cols) : 0
  var catalogRows = catalog > 0 ? Math.ceil(catalog / cols) : 0
  var totalRows = favRows + catalogRows

  var row
  var col
  if (current < favs) {
    row = Math.floor(current / cols)
    col = current % cols
  } else {
    var catalogIndex = current - favs
    row = favRows + Math.floor(catalogIndex / cols)
    col = catalogIndex % cols
  }

  var targetRow = Math.max(0, Math.min(totalRows - 1, row + (Number(deltaRows) || 0)))
  if (targetRow < favRows) {
    var favRowStart = targetRow * cols
    var favRowEnd = Math.min(favs - 1, favRowStart + cols - 1)
    return Math.min(favRowStart + col, favRowEnd)
  }

  var catalogRow = targetRow - favRows
  var catRowStart = catalogRow * cols
  var catRowEnd = Math.min(catalog - 1, catRowStart + cols - 1)
  return favs + Math.min(catRowStart + col, catRowEnd)
}

function normalizedQuery(query) {
  return String(query || "").trim().toLowerCase()
}

function keywordText(item) {
  return String((item && item.k) || "").toLowerCase()
}

function filterEmojis(emojis, query, limit) {
  var values = Array.isArray(emojis) ? emojis : []
  var needle = normalizedQuery(query)
  var max = limit === undefined || limit === null ? 1000 : Number(limit)
  if (isNaN(max)) max = 1000
  max = Math.max(0, max)
  if (max === 0) return []

  var out = []

  for (var i = 0; i < values.length; i++) {
    var item = values[i]
    if (!item || !item.e) continue
    if (!needle || keywordText(item).indexOf(needle) >= 0) {
      out.push(item)
      if (out.length >= max) break
    }
  }

  return out
}

if (typeof module !== "undefined") {
  module.exports = {
    parseEmojis: parseEmojis,
    parseFavorites: parseFavorites,
    recordFavorite: recordFavorite,
    removeFavorite: removeFavorite,
    resolveFavorites: resolveFavorites,
    moveRow: moveRow,
    normalizedQuery: normalizedQuery,
    filterEmojis: filterEmojis
  }
}
