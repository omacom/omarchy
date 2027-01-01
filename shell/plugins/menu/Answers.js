// Instant answers for the menu's search line. The menu ships arithmetic
// ("8 + 3", "8 plus 3 * 2", "15% of 80", "sqrt(2)"); everything else comes
// from plugins with an "answers" entry point (docs/menu.md). answer(text)
// returns null unless the WHOLE query is a calculation, so ordinary searches
// ("firefox", "dune", "8") never light the card up. Pure and synchronous: no
// processes, no network, safe to run per keystroke.
//
// A built-in answer is { kind: "number", value, copy, detail }; a plugin's is
// { kind: "plugin", source, text, detail, copy, swatch, live }. copy is the
// plain, unlocalized string Tab puts on the clipboard.

function round(value, digits) {
  if (!isFinite(value)) return value
  if (Number.isSafeInteger(value)) return value === 0 ? 0 : value // exact as it is
  var rounded = Number(value.toPrecision(digits))
  return rounded === 0 ? 0 : rounded // no -0
}

// ------------------------------------------------------------------
// Arithmetic
// ------------------------------------------------------------------

var WORDS = [
  [/\bdivided\s+by\b/g, " / "],
  [/\bmultiplied\s+by\b/g, " * "],
  [/\btimes\b/g, " * "],
  [/\bplus\b/g, " + "],
  [/\bminus\b/g, " - "],
  [/\bto\s+the\s+power\s+of\b/g, " ^ "],
  [/\bsquared\b/g, " ^ 2 "],
  [/\bcubed\b/g, " ^ 3 "],
  [/\bsquare\s+root\s+of\b/g, " sqrt "],
  [/\s*\bper\s?cent\b/g, "% "], // glued to its number like "%", so it reads as a percent, never modulo
  [/\bover\b/g, " / "],
  [/\bhalf\s+of\b/g, " 0.5 * "],
  [/\b(?:a\s+)?quarter\s+of\b/g, " 0.25 * "],
  [/\b(?:a\s+)?third\s+of\b/g, " (1/3) * "],
  [/\b(?:double|twice)\b/g, " 2 * "],
  [/\btriple\b/g, " 3 * "],
  [/\*\*/g, " ^ "],
  [/[×✕]/g, " * "],
  [/÷/g, " / "],
  [/−/g, " - "],
  [/π/g, " pi "],
  [/√/g, " sqrt "]
]

var CONSTANTS = { pi: Math.PI, e: Math.E, tau: 2 * Math.PI }

var FUNCTIONS = {
  sqrt: Math.sqrt, cbrt: Math.cbrt, abs: Math.abs,
  round: Math.round, floor: Math.floor, ceil: Math.ceil,
  sin: Math.sin, cos: Math.cos, tan: Math.tan,
  asin: Math.asin, acos: Math.acos, atan: Math.atan,
  ln: Math.log, log: Math.log10, exp: Math.exp
}

function tokenize(text) {
  var s = " " + text.toLowerCase() + " "
  for (var i = 0; i < WORDS.length; i++) s = s.replace(WORDS[i][0], WORDS[i][1])
  // Thousands separators only in their unambiguous 1,234,567 shape.
  s = s.replace(/\d{1,3}(?:,\d{3})+(?![\d,])/g, function(m) { return m.replace(/,/g, "") })
  // "8 x 3", "8x3": x between two operands is multiplication, except in a hex literal (0x1f).
  s = s.replace(/([\d.)])\s*x\s*(?=[\d.(])/g, function(m, before, offset) {
    var hex = before === "0" && m === "0x" && !/[\d.]/.test(s.charAt(offset - 1))
    return hex ? m : before + " * "
  })

  var tokens = []
  var rest = s.trim()
  var spaced = false // whitespace before the next token: "10 % -3" (modulo) vs "50% + 50%"
  while (rest.length > 0) {
    var m
    var count = tokens.length
    if ((m = /^\s+/.exec(rest))) {
      spaced = true
      rest = rest.slice(m[0].length)
      continue
    } else if ((m = /^0x[0-9a-f]+\b/.exec(rest))) {
      tokens.push({ t: "num", v: parseInt(m[0].slice(2), 16), s: m[0], hex: true })
    } else if ((m = /^(?:\d+\.?\d*|\.\d+)(?:e[+-]?\d+)?/.exec(rest))) {
      tokens.push({ t: "num", v: parseFloat(m[0]), s: m[0] })
    } else if ((m = /^[a-z]+/.exec(rest))) {
      var word = m[0]
      if (word === "mod" || word === "of") tokens.push({ t: "op", v: word, s: word })
      else if (CONSTANTS.hasOwnProperty(word)) tokens.push({ t: "const", v: CONSTANTS[word], s: word })
      else if (FUNCTIONS.hasOwnProperty(word)) tokens.push({ t: "fn", v: word, s: word })
      else return null // an unknown word: this is a search, not math
    } else if ((m = /^[-+*/^%!()]/.exec(rest))) {
      tokens.push({ t: m[0] === "(" || m[0] === ")" ? m[0] : "op", v: m[0], s: m[0] })
    } else {
      return null
    }
    if (tokens.length > count) { tokens[tokens.length - 1].gap = spaced; spaced = false }
    rest = rest.slice(m[0].length)
  }
  return tokens
}

function Parser(tokens) {
  this.tokens = tokens
  this.i = 0
  this.operated = false // set once anything beyond a bare number appears
}

Parser.prototype.peek = function() { return this.tokens[this.i] }
Parser.prototype.isOp = function(v) { var t = this.peek(); return t && t.t === "op" && t.v === v }
Parser.prototype.fail = function() { throw new Error("parse") }

// expr := term (('+' | '-') term)*   with "80 + 15%" meaning 80 * 1.15
// ("50% + 50%" stays plain addition: a percent of a percent isn't what anyone means.)
Parser.prototype.expr = function() { return this.exprFull().v }

Parser.prototype.exprFull = function() {
  var left = this.term()
  while (this.isOp("+") || this.isOp("-")) {
    var op = this.tokens[this.i++].v
    var right = this.term()
    this.operated = true
    var amount = right.pct && !left.pct ? left.v * right.v : right.v
    left = { v: op === "+" ? left.v + amount : left.v - amount, pct: left.pct && right.pct }
  }
  return left
}

// term := unary (('*' | '/' | 'mod' | 'of' | implicit) unary)*
Parser.prototype.term = function() {
  var result = this.unary()
  for (;;) {
    var t = this.peek()
    if (!t) break
    if (t.t === "op" && (t.v === "*" || t.v === "/" || t.v === "mod" || t.v === "of")) {
      this.i++
      var right = this.unary().v
      this.operated = true
      if (t.v === "*" || t.v === "of") result = { v: result.v * right, pct: false }
      else if (t.v === "/") result = { v: result.v / right, pct: false }
      else result = { v: ((result.v % right) + right) % right, pct: false }
    } else if (t.t === "(" || t.t === "const" || t.t === "fn") {
      // 2pi, 2(3 + 4), 3 sqrt 4. Never between two plain numbers: "8 3" is not 24.
      var implicit = this.unary().v
      this.operated = true
      result = { v: result.v * implicit, pct: false }
    } else {
      break
    }
  }
  return result
}

Parser.prototype.unary = function() {
  if (this.isOp("-")) { this.i++; var n = this.unary(); return { v: -n.v, pct: n.pct } }
  if (this.isOp("+")) { this.i++; return this.unary() }
  return this.power()
}

// power := postfix ('^' unary)?   right-associative, binds tighter than unary minus on the left
Parser.prototype.power = function() {
  var base = this.postfix()
  if (this.isOp("^")) {
    this.i++
    var exponent = this.unary().v
    this.operated = true
    // Math.pow makes anything to the 0 a 1, even a base with no value.
    return { v: isFinite(base.v) ? Math.pow(base.v, exponent) : NaN, pct: false }
  }
  return base
}

Parser.prototype.postfix = function() {
  this.parenPct = false
  var value = this.primary()
  var pct = this.parenPct // "(50%)" is still a percent
  this.parenPct = false
  for (;;) {
    if (this.isOp("%")) {
      // Every "%" left here is a percent; modulo was rewritten to "mod" before parsing.
      this.i++
      value = value / 100
      pct = true
    } else if (this.isOp("!")) {
      this.i++
      // Past 170! is too big for a number, and a negative or a fraction has none.
      var f = value >= 0 && value <= 170 && value === Math.floor(value) ? 1 : NaN
      for (var k = 2; k <= value && !isNaN(f); k++) f *= k
      value = f
      pct = false
      this.operated = true
    } else {
      break
    }
  }
  return { v: value, pct: pct }
}

Parser.prototype.primary = function() {
  var t = this.tokens[this.i++]
  if (!t) this.fail()
  if (t.t === "num") {
    if (t.hex) this.operated = true // 0xff on its own is a question: what is that in decimal
    return t.v
  }
  if (t.t === "const") return t.v
  if (t.t === "fn") {
    this.operated = true
    var next = this.peek()
    if (next && next.t === "(") {
      // log(10)^3 is (log 10)^3: the parenthesised call is one value.
      this.i++
      var arg = this.expr()
      var closing = this.tokens[this.i++]
      if (!closing || closing.t !== ")") this.fail()
      return FUNCTIONS[t.v](arg)
    }
    // Without parentheses the argument must be a number: "sqrt 16", not "log e" or "round edges".
    var j = this.i
    while (this.tokens[j] && this.tokens[j].t === "op" && this.tokens[j].v === "-") j++
    if (!this.tokens[j] || this.tokens[j].t !== "num") this.fail()
    return FUNCTIONS[t.v](this.unary().v)
  }
  if (t.t === "(") {
    var inner = this.exprFull()
    var close = this.tokens[this.i++]
    if (!close || close.t !== ")") this.fail()
    this.parenPct = inner.pct
    return inner.v
  }
  this.fail()
}

// "%" between operands is modulo; handled here so the parser stays simple.
function rewriteModulo(tokens) {
  for (var i = 0; i < tokens.length - 1; i++) {
    var t = tokens[i], next = tokens[i + 1]
    // "%" is modulo when it stands apart ("10 % 3", "10 % -3", where the sign is glued
    // to its number) or is glued on both sides to numbers ("10%3"). Glued to the left
    // only, it's a percent: "50% -5", "50%(2)", "100% +20%".
    if (!(t.t === "op" && t.v === "%" && i > 0)) continue
    var after = tokens[i + 2]
    var operand = next.t === "num" || next.t === "const" || next.t === "fn" || next.t === "("
    var signedOperand = next.t === "op" && (next.v === "-" || next.v === "+") && after && !after.gap &&
        (after.t === "num" || after.t === "const" || after.t === "fn" || after.t === "(")
    var spaced = t.gap && (operand || (signedOperand && next.gap))
    var glued = !t.gap && next.t === "num" && !next.gap
    if (spaced || glued) {
      tokens[i] = { t: "op", v: "mod", s: "mod" }
    }
  }
  return tokens
}

// 2026-05-03 is a date, not 2026 minus 5 minus 3.
var ISO_DATE_SHAPE = /^(?:19|20)\d\d-(?:(?:0\d?|1[0-2]?)(?:-(?:[0-3]\d?)?)?)?$/

// A whole calculation as { tokens, value }, or null. The value may not be finite ("1/0").
function calculation(text) {
  if (ISO_DATE_SHAPE.test(text)) return null
  var tokens = tokenize(text)
  if (!tokens || tokens.length === 0 || (tokens.length === 1 && !tokens[0].hex)) return null
  tokens = rewriteModulo(tokens)
  var parser = new Parser(tokens)
  var value
  try {
    value = parser.expr()
  } catch (e) {
    return null
  }
  if (parser.i !== tokens.length || !parser.operated) return null
  return { tokens: tokens, value: value }
}

function math(text) {
  var whole = calculation(text)
  if (!whole || !isFinite(whole.value)) return null
  var tokens = whole.tokens
  var value = round(whole.value, 12)
  var shown = ""
  for (var k = 0; k < tokens.length; k++) {
    var t = tokens[k], prev = tokens[k - 1]
    var sym = t.s === "*" ? "×" : t.s === "/" ? "÷" : t.s
    var tight = !prev || prev.t === "(" || t.t === ")" || (t.t === "op" && (t.v === "%" || t.v === "!")) ||
                (t.t === "(" && prev.t === "fn") ||
                (prev.t === "op" && (prev.v === "-" || prev.v === "+") && !t.gap && (k === 1 || (tokens[k - 2].t === "op" && tokens[k - 2].v !== "%" && tokens[k - 2].v !== "!") || tokens[k - 2].t === "("))
    shown += (tight ? "" : " ") + sym
  }
  return { kind: "number", value: value, copy: String(value), detail: shown + (Math.abs(value) > Number.MAX_SAFE_INTEGER ? " ≈" : " =") }
}

// ------------------------------------------------------------------
// Questions in progress
// ------------------------------------------------------------------
//
// pending(text) says whether the search line is the START of a calculation,
// so the card can appear a few keystrokes in rather than popping up when the
// question completes: "8 + 3 *" is pending, "8" and "firefox" are not.
// Returns { kind: "pending", hint: "number" } or null.

var GENERIC_LEADS = ["what's", "whats", "what is", "calculate", "calc", "compute", "solve", "how much is"]

// Words that can follow a calculation in progress: "8 pl" (plus), "15% o" (of).
var NEXT_WORDS = ["plus", "minus", "times", "divided", "by", "over", "mod", "percent", "squared", "cubed", "of", "x"]

function pending(text) {
  try { return pendingAt(text, 0) } catch (e) { return null }
}

function pendingAt(text, depth) {
  var spaced = /\s$/.test(String(text || ""))
  var raw = String(text || "").toLowerCase().replace(/[\u2018\u2019`]/g, "'").replace(/\s+/g, " ").trim()
  if (raw.length < 1 || raw.length > 200) return null
  // One plain word is a search ("calc", "whats", "log") until a space after it says otherwise.
  if (!spaced && /^[a-z']+$/.test(raw)) return null
  if (GENERIC_LEADS.indexOf(raw) >= 0) return { kind: "pending", hint: "number" }
  var s = clean(raw)
  // "what is 15": a number after a question lead is a calculation starting.
  if (s !== raw && /^-?[\d.,]+$/.test(s)) return { kind: "pending", hint: "number" }
  // "1/0" and "sqrt(-1)" are finished, with no answer to wait for.
  var whole = calculation(s)
  if (whole && !isFinite(whole.value)) return null
  if (pendingMath(s)) return { kind: "pending", hint: "number" }
  // The next-word rule: "8 pl" (plus). If everything before the word being
  // typed is already a calculation, and that word can still become an
  // operator, the calculation is still in progress.
  var m = /^(.*\S) (\S+)$/.exec(raw)
  if (m && depth < 4) {
    var before = answer(m[1]) || GENERIC_LEADS.indexOf(m[1]) >= 0 || pendingAt(m[1], depth + 1)
    if (before && prefixOfAny(m[2], NEXT_WORDS)) return { kind: "pending", hint: "number" }
  }
  return null
}

function prefixOfAny(text, phrases) {
  if (!text) return true
  for (var i = 0; i < phrases.length; i++) {
    var p = phrases[i]
    if (p.indexOf(text) === 0) return true // still typing toward p (or exactly p); anything after p is not
  }
  return false
}

function pendingMath(s) {
  // A calculation has a number in it by the time it's worth a card: "e-mail", "pi-hole",
  // "double commander" and "sqrt" on their own stay searches.
  if (ISO_DATE_SHAPE.test(s) || !/\d/.test(s)) return false
  var tokens = tokenize(s.replace(/([\d)]) ?x$/, "$1 *"))
  if (!tokens || tokens.length === 0) return false
  var first = tokens[0]
  if (first.t === "fn" && tokens.length === 1) return false
  if (!(first.t === "num" || first.t === "const" || first.t === "fn" || first.t === "(" || (first.t === "op" && first.v === "-"))) return false
  for (var i = 0; i < tokens.length; i++) {
    var t = tokens[i]
    if (t.t === "fn" || t.t === "(" || (t.t === "op" && (i > 0 || t.v !== "-"))) return true
  }
  return false
}

// Lower case, curly quotes made straight, and the words people wrap a
// question in dropped: "What's 8 + 3?" and "8 + 3 =" both become "8 + 3".
function clean(text) {
  var s = String(text || "").toLowerCase().replace(/[\u2018\u2019`]/g, "'").replace(/\s+/g, " ").trim()
  s = s.replace(/^(?:what's|whats|what is|calculate|calc|compute|solve|how much is) /, "")
  return s.replace(/\s*[?=]+$/, "").trim()
}

// ---------------------------------------------------------------- providers
// Plugins add answers through an "answers" entry point (see the menu docs):
// an object with answer(query) and, optionally, pending(query). These two
// ask them in order, after the built-in answers, and accept only a result of
// the documented shape, so a provider that throws or returns junk is skipped
// and never breaks the menu. onError(provider, error) lets the caller log it.

var PROVIDER_TEXT_LIMIT = 200

function providerString(value) {
  if (typeof value !== "string") return ""
  value = value.replace(/[\x00-\x1f\x7f]+/g, " ").replace(/\s+/g, " ").trim()
  return value.length > PROVIDER_TEXT_LIMIT ? value.slice(0, PROVIDER_TEXT_LIMIT - 1) + "…" : value
}

// A provider's swatch is a color the card shows beside the answer; only #rgb and #rrggbb are accepted.
function providerSwatch(value) {
  return typeof value === "string" && /^#(?:[0-9a-f]{3}|[0-9a-f]{6})$/i.test(value) ? value : ""
}

// A provider's action is an argv array, run without a shell when the answer
// is used: ["xdg-open", "https://…"]. Anything else is dropped, and the
// answer is copied instead.
var ACTION_ARG_LIMIT = 4096
function providerAction(value) {
  if (!Array.isArray(value) || value.length === 0 || value.length > 64) return null
  var argv = []
  for (var i = 0; i < value.length; i++) {
    var arg = value[i]
    if (typeof arg !== "string" || arg.length > ACTION_ARG_LIMIT || arg.indexOf("\u0000") >= 0) return null
    argv.push(arg)
  }
  return argv[0] ? argv : null
}

// Every provider is asked in order; the first regular answer and the first
// fallback answer are kept: { regular, fallback }, each
// { kind: "plugin", source, text, detail, copy, swatch, live, action } or null
// (a fallback also carries fallback: true).
function collectFromProviders(providers, query, onError) {
  var found = { regular: null, fallback: null }
  query = String(query || "").trim()
  if (!query) return found
  for (var i = 0; i < (providers || []).length; i++) {
    var p = providers[i]
    if (!p || !p.object || typeof p.object.answer !== "function") continue
    try {
      // reading the fields too: a getter can throw as well
      var result = p.object.answer(query)
      if (!result || typeof result !== "object") continue
      var text = providerString(result.text)
      if (!text) continue
      var copy = providerString(result.copy)
      var answer = { kind: "plugin", source: String(p.id || ""), text: text, detail: providerString(result.detail), copy: copy || text,
                     swatch: providerSwatch(result.swatch), live: result.live === true, action: providerAction(result.action) }
      if (result.fallback !== true) { found.regular = answer; return found }
      answer.fallback = true
      if (!found.fallback) found.fallback = answer
    } catch (e) { if (onError) onError(p, e) }
  }
  return found
}

// The first provider with an answer wins. An answer marked fallback ("Search
// the web for …") counts only when allowFallback is set, and only after every
// provider's regular answer.
function fromProviders(providers, query, onError, allowFallback) {
  var found = collectFromProviders(providers, query, onError)
  return found.regular || (allowFallback ? found.fallback : null)
}

// What the menu shows from providers. A fallback stands in only when no row
// matched (noRows) and nothing is still being typed toward a real answer:
// "8 + 3 *" or a provider's "days until chr" keeps its placeholder rather than
// turning into a web search a keystroke before the answer arrives.
function providerAnswer(providers, query, onError, noRows) {
  var found = collectFromProviders(providers, query, onError)
  if (found.regular) return found.regular
  if (!noRows || !found.fallback) return null
  if (pending(query) || pendingFromProviders(providers, query, onError)) return null
  return found.fallback
}

// A provider's pending(query) may return true (show the generic placeholder) or a
// short string to show instead: { hint: "plugin", text }.
// The query reaches pending() as typed, trailing space included (leading
// space dropped), so a provider can tell a word being searched ("vol") from
// a command starting ("vol ").
function pendingFromProviders(providers, query, onError) {
  query = String(query || "").replace(/^\s+/, "")
  if (!query.trim()) return null
  for (var i = 0; i < (providers || []).length; i++) {
    var p = providers[i]
    if (!p || !p.object || typeof p.object.pending !== "function") continue
    try {
      var result = p.object.pending(query)
      if (result === true) return { kind: "pending", hint: "plugin", text: "" }
      var text = providerString(result)
      if (text) return { kind: "pending", hint: "plugin", text: text }
    } catch (e) { if (onError) onError(p, e) }
  }
  return null
}

function answer(text) {
  var query = clean(text)
  if (query.length < 2 || query.length > 200) return null
  // A question the engine can't handle is no answer, never an error in the menu.
  try { return math(query) } catch (e) { return null }
}

if (typeof module !== "undefined") {
  module.exports = { answer: answer, pending: pending, fromProviders: fromProviders, providerAnswer: providerAnswer, pendingFromProviders: pendingFromProviders }
}
