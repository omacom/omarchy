// Junegunn Choi's fzf V2 Smith-Waterman fuzzy matching algorithm.
// Pure JS for both QML (`import "FuzzyMatch.js" as FuzzyMatch`) and Node tests.

var SCORE_MATCH = 16
var SCORE_GAP_START = -3
var SCORE_GAP_EXTENSION = -1

var BONUS_BOUNDARY = 8
var BONUS_NON_WORD = 8
var BONUS_CAMEL_123 = 7
var BONUS_CONSECUTIVE = 4
var BONUS_FIRST_CHAR_MULTIPLIER = 2
var BONUS_BOUNDARY_WHITE = 10
var BONUS_BOUNDARY_DELIMITER = 9

var CHAR_WHITE = 0
var CHAR_NON_WORD = 1
var CHAR_DELIMITER = 2
var CHAR_LOWER = 3
var CHAR_UPPER = 4
var CHAR_NUMBER = 5

var FOLD_MAP = {
  "\u00f8": "o", "\u00d8": "O",
  "\u0142": "l", "\u0141": "L",
  "\u0111": "d", "\u0110": "D",
  "\u00df": "s",
  "\u00e6": "a", "\u00c6": "A"
}

function foldDiacritics(str) {
  var s = str == null ? "" : String(str)
  if (!/[^\x00-\x7f]/.test(s)) return s
  if (typeof s.normalize === "function") {
    s = s.normalize("NFD").replace(/[\u0300-\u036f]/g, "")
  }
  return s.replace(/[\u00f8\u00d8\u0142\u0141\u0111\u0110\u00df\u00e6\u00c6]/g, function(ch) {
    return FOLD_MAP[ch] || ch
  })
}

var _lastTermsQuery = null
var _lastTermsResult = null

function uniqueTerms(query) {
  var raw = query == null ? "" : String(query)
  if (raw === _lastTermsQuery) return _lastTermsResult
  var trimmed = raw.trim().toLowerCase()
  if (!trimmed) {
    _lastTermsQuery = raw
    _lastTermsResult = []
    return _lastTermsResult
  }
  var parts = trimmed.split(/\s+/)
  var seen = Object.create(null)
  var out = []
  for (var i = 0; i < parts.length; i++) {
    var term = parts[i]
    if (!term || seen[term]) continue
    seen[term] = true
    out.push(term)
  }
  _lastTermsQuery = raw
  _lastTermsResult = out
  return out
}

function charClassOf(ch) {
  var code = ch.charCodeAt(0)
  if (code >= 97 && code <= 122) return CHAR_LOWER
  if (code >= 65 && code <= 90) return CHAR_UPPER
  if (code >= 48 && code <= 57) return CHAR_NUMBER
  if (code === 32 || (code >= 9 && code <= 13)) return CHAR_WHITE
  if (
    ch === "/" || ch === "," || ch === ":" || ch === ";" ||
    ch === "|" || ch === "-" || ch === "_" || ch === "."
  ) return CHAR_DELIMITER
  if (/\s/.test(ch)) return CHAR_WHITE
  var lower = ch.toLowerCase()
  var upper = ch.toUpperCase()
  if (lower !== upper) return ch === upper ? CHAR_UPPER : CHAR_LOWER
  return CHAR_NON_WORD
}

function bonusFor(prevClass, currClass) {
  if (currClass > CHAR_NON_WORD) {
    if (prevClass === CHAR_WHITE) return BONUS_BOUNDARY_WHITE
    if (prevClass === CHAR_DELIMITER) return BONUS_BOUNDARY_DELIMITER
    if (prevClass === CHAR_NON_WORD) return BONUS_BOUNDARY
  }
  if ((prevClass === CHAR_LOWER && currClass === CHAR_UPPER) ||
      (prevClass !== CHAR_NUMBER && currClass === CHAR_NUMBER)) {
    return BONUS_CAMEL_123
  }
  if (currClass === CHAR_NON_WORD || currClass === CHAR_DELIMITER) return BONUS_NON_WORD
  if (currClass === CHAR_WHITE) return BONUS_BOUNDARY_WHITE
  return 0
}

function fuzzyMatch(text, pattern) {
  var rawText = foldDiacritics(text)
  var rawPattern = foldDiacritics(pattern)
  var n = rawPattern.length
  if (n === 0) return 0
  var m = rawText.length
  if (m === 0 || n > m) return -1

  var tLower = rawText.toLowerCase()
  var pLower = rawPattern.toLowerCase()
  var classText = tLower.length === m ? rawText : tLower
  m = tLower.length
  n = pLower.length
  if (n === 0) return 0
  if (n > m) return -1

  // Fast O(M) forward subsequence pre-scan: zero DP allocation on non-matches.
  var firstIdx = -1
  var pi = 0
  var pChar = pLower.charCodeAt(0)
  for (var j = 0; j < m; j++) {
    if (tLower.charCodeAt(j) === pChar) {
      if (pi === 0) firstIdx = j
      pi += 1
      if (pi === n) break
      pChar = pLower.charCodeAt(pi)
    }
  }
  if (pi < n) return -1

  // A single character has no run or gap to track.
  if (n === 1) {
    var bestBonus = 0
    for (var pos = firstIdx; pos >= 0; pos = tLower.indexOf(pLower, pos + 1)) {
      var before = pos === 0 ? CHAR_WHITE : charClassOf(classText.charAt(pos - 1))
      bestBonus = Math.max(bestBonus, bonusFor(before, charClassOf(classText.charAt(pos))))
      if (bestBonus === BONUS_BOUNDARY_WHITE) break
    }
    return SCORE_MATCH + bestBonus * BONUS_FIRST_CHAR_MULTIPLIER
  }

  var lastIdx = tLower.lastIndexOf(pLower.charAt(n - 1))
  var width = lastIdx - firstIdx + 1

  var bonus = new Array(width)
  var prevClass = firstIdx === 0 ? CHAR_WHITE : charClassOf(classText.charAt(firstIdx - 1))
  for (var k = 0; k < width; k++) {
    var currClass = charClassOf(classText.charAt(firstIdx + k))
    bonus[k] = bonusFor(prevClass, currClass)
    prevClass = currClass
  }

  // Consecutive matches stay on the same diagonal (text index minus
  // pattern index). Only diagonals with room for the whole pattern matter.
  var diagonals = width - n + 1
  var best = new Array(diagonals).fill(-Infinity)
  var runs = []
  for (var b = BONUS_CONSECUTIVE; b <= BONUS_BOUNDARY_WHITE; b++)
    runs[b] = new Array(diagonals).fill(-Infinity)

  for (var row = 0; row < n; row++) {
    var pc = pLower.charCodeAt(row)
    var gap = -Infinity
    for (var d = 0; d < diagonals; d++) {
      var col = row + d
      var previous = best[d]
      if (tLower.charCodeAt(firstIdx + col) !== pc) {
        if (previous !== -Infinity) {
          for (var r = BONUS_CONSECUTIVE; r <= BONUS_BOUNDARY_WHITE; r++)
            runs[r][d] = -Infinity
          best[d] = -Infinity
        }
      } else {
        var start = row === 0 ? bonus[col] * BONUS_FIRST_CHAR_MULTIPLIER : gap + bonus[col]
        var carry = Math.max(BONUS_CONSECUTIVE, bonus[col])
        var merged = start + SCORE_MATCH
        var extended = -Infinity

        // Lower bonuses merge into the current one. A larger bonus can
        // overtake a better prefix, so keep its score until the next gap.
        if (previous !== -Infinity) {
          for (var low = BONUS_CONSECUTIVE; low <= carry; low++) {
            merged = Math.max(merged, runs[low][d] + SCORE_MATCH + carry)
            runs[low][d] = -Infinity
          }
          for (var high = carry + 1; high <= BONUS_BOUNDARY_WHITE; high++) {
            runs[high][d] += SCORE_MATCH + high
            extended = Math.max(extended, runs[high][d])
          }
        }
        runs[carry][d] = merged
        best[d] = Math.max(merged, extended)
      }

      // A gap resets the run bonus, so only the best previous score matters.
      gap = Math.max(previous + SCORE_GAP_START, gap + SCORE_GAP_EXTENSION)
    }
  }

  var bestScore = -Infinity
  for (var i = 0; i < diagonals; i++) {
    if (best[i] > bestScore) bestScore = best[i]
  }
  if (bestScore === -Infinity) return -1
  return bestScore > 1 ? bestScore : 1
}

function fuzzyMatchTerms(text, query) {
  var terms = uniqueTerms(query)
  if (terms.length === 0) return 0
  var total = 0
  for (var i = 0; i < terms.length; i++) {
    var score = fuzzyMatch(text, terms[i])
    if (score < 0) return -1
    total += score
  }
  return total
}

if (typeof module !== "undefined") {
  module.exports = {
    SCORE_MATCH: SCORE_MATCH,
    SCORE_GAP_START: SCORE_GAP_START,
    SCORE_GAP_EXTENSION: SCORE_GAP_EXTENSION,
    BONUS_BOUNDARY: BONUS_BOUNDARY,
    BONUS_NON_WORD: BONUS_NON_WORD,
    BONUS_CAMEL_123: BONUS_CAMEL_123,
    BONUS_CONSECUTIVE: BONUS_CONSECUTIVE,
    BONUS_FIRST_CHAR_MULTIPLIER: BONUS_FIRST_CHAR_MULTIPLIER,
    BONUS_BOUNDARY_WHITE: BONUS_BOUNDARY_WHITE,
    BONUS_BOUNDARY_DELIMITER: BONUS_BOUNDARY_DELIMITER,
    CHAR_WHITE: CHAR_WHITE,
    CHAR_NON_WORD: CHAR_NON_WORD,
    CHAR_DELIMITER: CHAR_DELIMITER,
    CHAR_LOWER: CHAR_LOWER,
    CHAR_UPPER: CHAR_UPPER,
    CHAR_NUMBER: CHAR_NUMBER,
    foldDiacritics: foldDiacritics,
    uniqueTerms: uniqueTerms,
    charClassOf: charClassOf,
    bonusFor: bonusFor,
    fuzzyMatch: fuzzyMatch,
    fuzzyMatchTerms: fuzzyMatchTerms
  }
}
