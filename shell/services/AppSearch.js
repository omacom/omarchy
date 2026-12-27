var defaultFuzzyMatch = typeof require === "function" ? require("../Commons/FuzzyMatch.js") : null
var defaultFrecency = typeof require === "function" ? require("../Commons/Frecency.js") : null

function foldText(fmHelper, value) {
  var s = String(value || "")
  return fmHelper && typeof fmHelper.foldDiacritics === "function" ? fmHelper.foldDiacritics(s) : s
}

function queryTerms(fmHelper, query) {
  if (fmHelper && typeof fmHelper.uniqueTerms === "function") return fmHelper.uniqueTerms(query)
  var parts = String(query || "").trim().toLowerCase().split(/\s+/)
  var seen = Object.create(null)
  var out = []
  for (var i = 0; i < parts.length; i++) {
    if (parts[i] && !seen[parts[i]]) {
      seen[parts[i]] = true
      out.push(parts[i])
    }
  }
  return out
}

function entryName(entry) {
  return String((entry && entry.name) || (entry && entry.id) || "")
}

function entrySubtext(entry) {
  return String((entry && entry.genericName) || "")
}

function entrySortKey(entry) {
  return entryName(entry).toLowerCase()
}

function entryIdBase(entry) {
  return String((entry && entry.id) || "").replace(/\.desktop$/i, "")
}

function entryKeywords(entry) {
  var result = []
  try {
    if (entry && entry.keywords && typeof entry.keywords.length === "number") {
      for (var i = 0; i < entry.keywords.length; i++) {
        var kw = String(entry.keywords[i] || "").trim()
        if (kw) result.push(kw)
      }
    }
  } catch (e) {
  }
  return result
}

function keywordText(entry) {
  try {
    if (entry && entry.keywords && typeof entry.keywords.join === "function") return entry.keywords.join(" ")
  } catch (e) {
  }
  return ""
}

function entrySearchText(entry) {
  if (!entry) return ""
  return [entry.name, entry.genericName, entry.comment, keywordText(entry), entry.id].join(" ").toLowerCase()
}

function entryAcronym(entry) {
  var values = [entry && entry.name, entry && entry.genericName, keywordText(entry), entry && entry.id]
    .join(" ")
    .replace(/([a-z0-9])([A-Z])/g, "$1 $2")
    .replace(/[._:/\\-]+/g, " ")
    .toLowerCase()
    .split(/[^a-z0-9]+/)
  var result = ""
  for (var i = 0; i < values.length; i++) {
    if (values[i]) result += values[i].charAt(0)
  }
  return result
}

function legacyFuzzyScore(entry, q, fmHelper) {
  var qFolded = foldText(fmHelper, q)
  var name = foldText(fmHelper, entryName(entry)).toLowerCase()
  var directName = name.indexOf(qFolded)
  if (name === qFolded) return 20000
  if (directName === 0) return 10000 - name.length

  var id = foldText(fmHelper, (entry && entry.id) || "").toLowerCase()
  var directId = id.indexOf(qFolded)
  if (directId === 0) return 9500 - id.length
  if (directName > 0) return 8000 - directName * 10 - name.length
  if (directId > 0) return 7600 - directId * 10 - id.length

  var haystack = foldText(fmHelper, entrySearchText(entry))
  var hayIndex = haystack.indexOf(qFolded)
  if (hayIndex >= 0) return 6000 - hayIndex

  var terms = queryTerms(fmHelper, qFolded)
  var acronym = null
  for (var i = 0; i < terms.length; i++) {
    var term = terms[i]
    if (name.indexOf(term) >= 0 || id.indexOf(term) >= 0 || haystack.indexOf(term) >= 0) continue
    if (acronym === null) acronym = entryAcronym(entry)
    if (term.length <= 5 && acronym.indexOf(term) >= 0) continue
    return -1
  }

  if (acronym === null) acronym = entryAcronym(entry)
  var acronymIndex = acronym.indexOf(qFolded)
  if (acronymIndex === 0) return 5000 - acronym.length
  if (acronymIndex > 0) return 4600 - acronymIndex * 10 - acronym.length
  return 4000 - name.length
}

function bestTermScore(fm, name, idBase, genericName, keywords, commentLower, term) {
  var best = Math.max(fm.matchTerm(name, term), fm.matchTerm(idBase, term))
  if (genericName) best = Math.max(best, fm.matchTerm(genericName, term))
  for (var k = 0; k < keywords.length; k++) best = Math.max(best, fm.matchTerm(keywords[k], term))
  // Substring only on comment prose — never loose cross-sentence subsequence.
  if (best < 0 && commentLower && commentLower.indexOf(term) >= 0) best = 1
  return best
}

function modernFuzzyScore(entry, q, fm) {
  var name = entryName(entry)
  var nameLower = foldText(fm, name).toLowerCase()
  var qFolded = foldText(fm, q)
  if (nameLower === qFolded) return 30000

  var directName = nameLower.indexOf(qFolded)
  if (directName === 0) {
    // Match the menu's seven-point lead for a whole word over a prefix,
    // scaled to the grid's 1200-point usage range. "obs" starts at OBS Studio.
    var base = /\s/.test(nameLower.charAt(qFolded.length)) ? 27700 : 27000
    var prefixScore = fm.fuzzyMatchTerms(name, qFolded)
    return base + Math.min(500, prefixScore > 0 ? prefixScore : 0) - Math.min(100, nameLower.length)
  }

  var idBase = entryIdBase(entry)
  var idBaseLower = foldText(fm, idBase).toLowerCase()
  var directId = idBaseLower.indexOf(qFolded)
  if (directId === 0) return 24000 - Math.min(100, idBaseLower.length)

  var nameTerms = fm.fuzzyMatchTerms(name, qFolded)
  if (directName > 0) {
    return 21000 + Math.min(500, nameTerms > 0 ? nameTerms : 0) - Math.min(200, directName * 10) - Math.min(100, nameLower.length)
  }
  if (nameTerms > 0) return 18000 + Math.min(500, nameTerms) - Math.min(100, nameLower.length)

  if (directId > 0) return 15000 - Math.min(200, directId * 10) - Math.min(100, idBaseLower.length)

  var idTerms = fm.fuzzyMatchTerms(idBase, qFolded)
  if (idTerms > 0) return 12000 + Math.min(500, idTerms) - Math.min(100, idBaseLower.length)

  var genericName = String((entry && entry.genericName) || "")
  var keywords = entryKeywords(entry)
  var metaBest = genericName ? fm.fuzzyMatchTerms(genericName, qFolded) : -1
  for (var k = 0; k < keywords.length; k++) metaBest = Math.max(metaBest, fm.fuzzyMatchTerms(keywords[k], qFolded))
  if (metaBest > 0) return 9000 + Math.min(500, metaBest)

  var commentLower = foldText(fm, (entry && entry.comment) || "").toLowerCase()
  var commentIdx = commentLower.indexOf(qFolded)
  if (commentIdx >= 0) return 6000 - Math.min(200, commentIdx)

  var terms = queryTerms(fm, qFolded)
  if (terms.length === 1 && qFolded === terms[0]) {
    // Recover a misspelled name only after all literal and ordered matches.
    if (qFolded.length >= 4) {
      var words = nameLower.split(/\s+/)
      for (var w = 0; w < words.length; w++) {
        if (fm.oneEdit(qFolded, words[w])) return 1000
      }
    }
    return -1
  }
  if (!terms.length) return -1

  var termsTotal = 0
  for (var i = 0; i < terms.length; i++) {
    var ts = bestTermScore(fm, name, idBase, genericName, keywords, commentLower, terms[i])
    if (ts < 0) return -1
    termsTotal += ts
  }
  return 3000 + Math.min(500, termsTotal) - Math.min(100, nameLower.length)
}

function frecencyBonusFor(entry, options, maxBoost) {
  if (!options || !options.frecency) return 0
  var frecencyMod = options.frecencyMod || defaultFrecency
  if (!frecencyMod || typeof frecencyMod.boost !== "function") return 0
  var id = String((entry && entry.id) || "")
  if (!id) return 0
  var now = typeof options.now === "number" ? options.now : Math.floor(Date.now() / 1000)
  return frecencyMod.boost(options.frecency, "app:" + id, now, maxBoost)
}

function fuzzyScore(entry, query, options) {
  var q = String(query || "").trim().toLowerCase().replace(/\s+/g, " ")
  if (!q) return 0

  var useFuzzy = !options || options.fuzzy !== false
  var fmHelper = (options && options.fuzzyMatch) || defaultFuzzyMatch
  var modern = Boolean(useFuzzy && fmHelper)
  var score = modern ? modernFuzzyScore(entry, q, fmHelper) : legacyFuzzyScore(entry, q, fmHelper)
  if (score < 0) return -1
  // An exact name wins outright; history orders weaker matches.
  if (!modern && score >= 20000) return score

  return score + frecencyBonusFor(entry, options, modern ? 1200 : 300)
}

function sortedEntries(values, query, hiddenCallback, options) {
  var q = String(query || "").trim()
  var rows = []

  for (var i = 0; i < values.length; i++) {
    var entry = values[i]
    if (!entry || entry.noDisplay) continue
    if (hiddenCallback && hiddenCallback(entry)) continue
    var name = entryName(entry)
    if (!name) continue
    var score = q ? fuzzyScore(entry, q, options) : 0
    if (score < 0) continue
    var key = name.toLowerCase()
    rows.push({ entry: entry, score: score, key: key, name: key })
  }

  rows.sort(function(a, b) {
    if (q && a.score !== b.score) return b.score - a.score
    if (a.key !== b.key) return a.key < b.key ? -1 : 1
    var aid = String((a.entry && a.entry.id) || "").toLowerCase()
    var bid = String((b.entry && b.entry.id) || "").toLowerCase()
    return aid < bid ? -1 : aid > bid ? 1 : 0
  })

  return rows
}

if (typeof module !== "undefined") {
  module.exports = {
    entryName: entryName,
    entrySubtext: entrySubtext,
    entrySortKey: entrySortKey,
    entrySearchText: entrySearchText,
    entryAcronym: entryAcronym,
    fuzzyScore: fuzzyScore,
    sortedEntries: sortedEntries
  }
}
