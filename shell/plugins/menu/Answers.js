// Instant answers for the menu's search line: arithmetic, unit conversion,
// date math and colors. answer(text, now) returns null unless the WHOLE
// query parses as one of those. A single unknown word means "not an answer",
// so ordinary searches ("firefox", "dune", "8") never light the box up.
// Pure and synchronous: no processes, no network, safe to run per keystroke.
//
// An answer is { kind, copy, detail, ... }:
//   kind "number": value, unit (optional symbol)   e.g. 11, or 8.04672 "km"
//   kind "days":   value (signed day count), date   "days until dec 25"
//   kind "date":   date, offset (days from today)  "today + 45 days", "when is easter"
//   kind "color":  text, swatch ("#rrggbb")         "#ff8800"
//   kind "time":   wall {y,mo,d,h,mi}, zone, abbr,   "3pm est in tokyo", "time in london"
//                  dayShift, ahead (minutes)
// copy is the plain, unlocalized string Tab puts on the clipboard.

function round(value, digits) {
  if (!isFinite(value)) return value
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
    return { v: Math.pow(base.v, exponent), pct: false }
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
      if (value < 0 || value > 170 || value !== Math.floor(value)) this.fail()
      var f = 1
      for (var k = 2; k <= value; k++) f *= k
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

function math(text) {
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
  if (parser.i !== tokens.length || !parser.operated || !isFinite(value)) return null
  value = round(value, 12)
  var shown = ""
  for (var k = 0; k < tokens.length; k++) {
    var t = tokens[k], prev = tokens[k - 1]
    var sym = t.s === "*" ? "×" : t.s === "/" ? "÷" : t.s
    var tight = !prev || prev.t === "(" || t.t === ")" || (t.t === "op" && (t.v === "%" || t.v === "!")) ||
                (t.t === "(" && prev.t === "fn") ||
                (prev.t === "op" && (prev.v === "-" || prev.v === "+") && !t.gap && (k === 1 || (tokens[k - 2].t === "op" && tokens[k - 2].v !== "%" && tokens[k - 2].v !== "!") || tokens[k - 2].t === "("))
    shown += (tight ? "" : " ") + sym
  }
  return { kind: "number", value: value, copy: String(value), detail: shown + " =" }
}

// ------------------------------------------------------------------
// Units
// ------------------------------------------------------------------

var UNITS = {}

function defineUnits(dim, list) {
  for (var i = 0; i < list.length; i++) {
    var entry = list[i] // [factor to base, symbol, aliases...]
    for (var j = 1; j < entry.length; j++) UNITS[entry[j]] = { dim: dim, factor: entry[0], sym: entry[1] }
  }
}

defineUnits("length", [
  [0.001, "mm", "millimeter", "millimeters", "millimetre", "millimetres"],
  [0.01, "cm", "centimeter", "centimeters", "centimetre", "centimetres"],
  [1, "m", "meter", "meters", "metre", "metres"],
  [1000, "km", "kilometer", "kilometers", "kilometre", "kilometres", "kms"],
  [0.0254, "in", "inch", "inches", "\""],
  [0.3048, "ft", "foot", "feet", "'"],
  [0.9144, "yd", "yard", "yards", "yds"],
  [1609.344, "mi", "mile", "miles"],
  [1852, "nmi", "nautical mile", "nautical miles"]
])
defineUnits("area", [
  [1, "m²", "sq m", "square meter", "square meters", "square metre", "square metres", "sqm"],
  [1e6, "km²", "sq km", "square kilometer", "square kilometers", "square kilometre", "square kilometres"],
  [0.0001, "cm²", "sq cm", "square centimeter", "square centimeters"],
  [0.000001, "mm²", "sq mm", "square millimeter", "square millimeters"],
  [0.09290304, "ft²", "sq ft", "square foot", "square feet", "sqft"],
  [0.00064516, "in²", "sq in", "square inch", "square inches"],
  [0.83612736, "yd²", "sq yd", "square yard", "square yards"],
  [2589988.110336, "mi²", "sq mi", "square mile", "square miles"],
  [4046.8564224, "acres", "acre", "ac"],
  [10000, "ha", "hectare", "hectares"]
])
defineUnits("mass", [
  [0.000001, "mg", "milligram", "milligrams"],
  [0.001, "g", "gram", "grams"],
  [1, "kg", "kilogram", "kilograms", "kilo", "kilos", "kgs"],
  [1000, "t", "tonne", "tonnes", "metric ton", "metric tons"],
  [0.028349523125, "oz", "ounce", "ounces"],
  [0.45359237, "lb", "lbs", "pound", "pounds"],
  [6.35029318, "st", "stone", "stones"]
])
// The two symbols that are English words read "1 cup", "1 acre".
var SINGULAR_SYMBOLS = { cups: "cup", acres: "acre" }

defineUnits("volume", [
  [0.001, "ml", "milliliter", "milliliters", "millilitre", "millilitres"],
  [1, "L", "l", "liter", "liters", "litre", "litres"],
  [0.00492892159375, "tsp", "teaspoon", "teaspoons"],
  [0.01478676478125, "tbsp", "tablespoon", "tablespoons"],
  [0.0295735295625, "fl oz", "floz", "fluid ounce", "fluid ounces"],
  [0.2365882365, "cups", "cup"],
  [0.473176473, "pt", "pint", "pints"],
  [0.946352946, "qt", "quart", "quarts"],
  [3.785411784, "gal", "gallon", "gallons"]
])
defineUnits("data", [
  [1, "B", "b", "byte", "bytes"],
  [1e3, "KB", "kb", "kilobyte", "kilobytes"],
  [1e6, "MB", "mb", "megabyte", "megabytes"],
  [1e9, "GB", "gb", "gigabyte", "gigabytes"],
  [1e12, "TB", "tb", "terabyte", "terabytes"],
  [1e15, "PB", "pb", "petabyte", "petabytes"],
  [1024, "KiB", "kib", "kibibyte", "kibibytes"],
  [1048576, "MiB", "mib", "mebibyte", "mebibytes"],
  [1073741824, "GiB", "gib", "gibibyte", "gibibytes"],
  [1099511627776, "TiB", "tib", "tebibyte", "tebibytes"]
])
defineUnits("time", [
  [0.001, "ms", "millisecond", "milliseconds"],
  [1, "s", "sec", "secs", "second", "seconds"],
  [60, "min", "mins", "minute", "minutes"],
  [3600, "h", "hr", "hrs", "hour", "hours"],
  [86400, "d", "day", "days"],
  [604800, "wk", "wks", "week", "weeks"],
  [2629746, "mo", "month", "months"],
  [31556952, "yr", "yrs", "year", "years"]
])
defineUnits("speed", [
  [1, "m/s", "mps", "meters per second"],
  [1 / 3.6, "km/h", "kmh", "kph", "kilometers per hour"],
  [0.44704, "mph", "miles per hour"],
  [0.3048, "ft/s", "fps", "feet per second"],
  [1852 / 3600, "kn", "knot", "knots"]
])

// Includes the common misspellings: a typo should still get an answer.
var TEMPERATURES = {
  c: "C", celsius: "C", celcius: "C", celsuis: "C", centigrade: "C",
  f: "F", fahrenheit: "F", farenheit: "F", fahrenheight: "F", farenhiet: "F", fahrenhiet: "F",
  k: "K", kelvin: "K", kelvins: "K"
}

function cleanUnit(raw) {
  return String(raw).replace(/°/g, " ").replace(/\bdeg(?:rees?)?\b/g, " ").replace(/\s+/g, " ").trim()
}

function lookupUnit(raw) {
  var name = cleanUnit(raw)
  if (TEMPERATURES.hasOwnProperty(name)) return { dim: "temperature", sym: TEMPERATURES[name] }
  if (UNITS.hasOwnProperty(name)) return UNITS[name]
  // Data and volume symbols are case-sensitive in UNITS ("L", "KB"); match them loosely.
  var lower = name.toLowerCase()
  if (UNITS.hasOwnProperty(lower)) return UNITS[lower]
  return null
}

function toKelvin(v, sym) { return sym === "C" ? v + 273.15 : sym === "F" ? (v - 32) * 5 / 9 + 273.15 : v }
function fromKelvin(v, sym) { return sym === "C" ? v - 273.15 : sym === "F" ? (v - 273.15) * 9 / 5 + 32 : v }
function temperatureSymbol(sym) { return sym === "K" ? "K" : "°" + sym }

// "m2", "ft^2", "square ft" all become the "sq <unit>" spelling the table uses.
function normalizeArea(s) {
  // (^|[\s\d]) rather than \b, so "100mm2" works as well as "100 mm2"
  return s.replace(/(^|[\s\d])(mm|cm|m|km|in|ft|yd|mi)(?:\^?2|²)(?![\d])/g, "$1 sq $2").replace(/\s+/g, " ").trim()
          .replace(/\bsquare (mm|cm|m|km|in|ft|yd|mi)\b/g, "sq $1")
}

var AMOUNT = "(-?(?:\\d[\\d,]*\\.?\\d*|\\.\\d+)(?:e[+-]?\\d+)?|an?|one)"
var PART = new RegExp("^\\s*" + AMOUNT + "\\s*([^\\d\\s.-][^\\d]*?)\\s*(?=-?\\d|\\.\\d|$)")

// A bare number after one of these units is in the next unit down: "5 ft 10" is 5 ft 10 in.
var NEXT_SMALLER = { ft: "in", lb: "oz", st: "lb", h: "min", min: "s", "'": "\"" }

// "5 mi", "5'10\"", "5 ft 10 in", "5 ft 10", "an inch" -> { base, dim, sym, text } in the
// first unit's dimension, or null. Mixed dimensions or unknown words fail.
function parseQuantity(text) {
  var rest = text.trim(), total = 0, first = null, parts = 0, last = null
  while (rest.length > 0) {
    var m = PART.exec(rest)
    var tail = /^\s*(\d+(?:\.\d+)?)\s*$/.exec(rest)
    if (!m && tail && last && NEXT_SMALLER[last.raw]) {
      total += parseFloat(tail[1]) * lookupUnit(NEXT_SMALLER[last.raw]).factor
      break
    }
    if (!m) return null
    var amount = /^(an?|one)$/.test(m[1]) ? 1 : parseFloat(m[1].replace(/,/g, ""))
    var unit = lookupUnit(m[2])
    if (!unit || !isFinite(amount)) return null
    if (first && unit.dim !== first.dim) return null
    if (unit.dim === "temperature" && (first || m[0].length < rest.length)) return null // no "5 c 3 f"
    if (!first) first = unit
    last = { raw: unit.sym === "in" ? "in" : (NEXT_SMALLER[unit.sym] ? unit.sym : cleanUnit(m[2])) }
    total += unit.dim === "temperature" ? amount : amount * unit.factor
    parts++
    rest = rest.slice(m[0].length)
  }
  if (!first) return null
  return { base: total, dim: first.dim, sym: first.sym, parts: parts, lastRaw: last && last.raw }
}

function convert(quantity, to, shown) {
  var value
  if (quantity.dim === "temperature") value = fromKelvin(toKelvin(quantity.base, quantity.sym), to.sym)
  else value = quantity.base / to.factor
  // Six significant digits reads well (22.0462 lb), but never round away whole
  // units: 1 GiB is 1073741824 B exactly, not 1073740000.
  var wholeDigits = Math.abs(value) >= 1 ? Math.floor(Math.log10(Math.abs(value))) + 1 : 0
  value = round(value, Math.min(15, Math.max(6, wholeDigits)))
  var toSym = quantity.dim === "temperature" ? temperatureSymbol(to.sym) : to.sym
  return {
    kind: "number", value: value, unit: value === 1 && SINGULAR_SYMBOLS[toSym] || toSym, unitSpace: toSym.charAt(0) === "°" ? "" : " ",
    copy: String(value), detail: shown + " ="
  }
}

// Ounces next to a volume mean fluid ounces ("8 oz to cups"), as in a US recipe.
var OUNCES = /(?:^|[\s\d])(?:oz|ounces?)\b/ // not \b: "8oz" has no word boundary before "oz"

function fluid(text) { return text.replace(/(^|[\s\d])(?:oz|ounces?)\b/, "$1 fl oz").replace(/\s+/g, " ") }

function tryConvert(left, right) {
  var to = lookupUnit(right), quantity = to ? parseQuantity(left) : null
  if (!to || !quantity) return null
  if (quantity.dim === to.dim) return convert(quantity, to, left)
  if (to.dim === "volume" && OUNCES.test(left)) quantity = parseQuantity(fluid(left))
  else if (quantity.dim === "volume" && OUNCES.test(right)) to = lookupUnit(fluid(right))
  return quantity && to && quantity.dim === to.dim ? convert(quantity, to, left) : null
}

function units(text) {
  var s = normalizeArea(text.replace(/\s*(->|→)\s*/g, " to "))
  var m

  // how many cm in an inch / how many ounces are in 2 cups
  if ((m = /^how many (.+?) (?:are |is )?in (.+)$/.exec(s))) return tryConvert(m[2], m[1])

  // 5 mi in km, 12 in in cm, 5 ft 10 in to cm. Try every connector position,
  // since "in" is both a unit and a connector.
  var connector = / (?:in|to|into|as|=) /g
  while ((m = connector.exec(s))) {
    var result = tryConvert(s.slice(0, m.index), s.slice(m.index + m[0].length))
    if (result) return result
    connector.lastIndex = m.index + 1
  }
  return null
}

// ------------------------------------------------------------------
// Dates
// ------------------------------------------------------------------

var MONTH_NAMES = ["january", "february", "march", "april", "may", "june", "july", "august", "september", "october", "november", "december"]
var DAY_NAMES = ["sunday", "monday", "tuesday", "wednesday", "thursday", "friday", "saturday"]

// "dec", "decem", "december", "sept" -> 11/8. At least three letters.
function nameIndex(names, word) {
  if (word.length < 3) return -1
  if (word === "sept") return 8
  if (names === DAY_NAMES && (word === "tues" || word === "thur" || word === "thurs" || word === "weds")) return { tues: 2, thur: 4, thurs: 4, weds: 3 }[word]
  for (var i = 0; i < names.length; i++) if (names[i].indexOf(word) === 0) return i
  return -1
}

function startOfDay(d) { return new Date(d.getFullYear(), d.getMonth(), d.getDate()) }
function addDays(d, n) { return new Date(d.getFullYear(), d.getMonth(), d.getDate() + n) }

function validDate(y, mo, d) {
  var date = new Date(y, mo, d)
  return date.getFullYear() === y && date.getMonth() === mo && date.getDate() === d ? date : null
}

// n-th weekday of a month (n = -1 for the last one): thanksgiving is the 4th Thursday of November.
function nthWeekday(year, month, weekday, n) {
  if (n > 0) {
    var offset = (weekday - new Date(year, month, 1).getDay() + 7) % 7
    return new Date(year, month, 1 + offset + 7 * (n - 1))
  }
  var last = new Date(year, month + 1, 0)
  return new Date(year, month, last.getDate() - (last.getDay() - weekday + 7) % 7)
}

// Western (Gregorian) Easter Sunday, anonymous Gregorian algorithm.
function easter(y) {
  var a = y % 19, b = Math.floor(y / 100), c = y % 100, d = Math.floor(b / 4), e = b % 4
  var f = Math.floor((b + 8) / 25), g = Math.floor((b - f + 1) / 3)
  var h = (19 * a + b - d - g + 15) % 30, i = Math.floor(c / 4), k = c % 4
  var l = (32 + 2 * e + 2 * i - h - k) % 7, m = Math.floor((a + 11 * h + 22 * l) / 451)
  var month = Math.floor((h + l - 7 * m + 114) / 31), day = ((h + l - 7 * m + 114) % 31) + 1
  return new Date(y, month - 1, day)
}

function fixed(month, day) { return function(y) { return new Date(y, month - 1, day) } }
function nth(month, weekday, n) { return function(y) { return nthWeekday(y, month - 1, weekday, n) } }
function fromEaster(days) { return function(y) { return addDays(easter(y), days) } }

// US holidays plus widely observed ones. Names are matched after
// holidayKey() drops apostrophes, periods and a trailing "day".
var HOLIDAY_LIST = [
  [fixed(1, 1), "new year", "new years", "new years day"],
  [nth(1, 1, 3), "mlk", "martin luther king", "martin luther king jr", "mlk jr"],
  [fixed(2, 2), "groundhog", "groundhogs"],
  [fixed(2, 14), "valentine", "valentines", "st valentines"],
  [nth(2, 1, 3), "presidents", "president", "washingtons birthday"],
  [fixed(3, 17), "st patricks", "st paddys", "st pattys", "st patrick", "paddys", "pattys"],
  [fixed(4, 1), "april fools", "april fool"],
  [fixed(4, 22), "earth"],
  [fixed(5, 5), "cinco de mayo"],
  [nth(5, 0, 2), "mothers", "mother"],
  [nth(5, 1, -1), "memorial"],
  [fixed(6, 19), "juneteenth"],
  [nth(6, 0, 3), "fathers", "father"],
  [fixed(7, 4), "independence", "fourth of july", "4 of july", "july 4", "4th of july", "july 4th"],
  [nth(9, 1, 1), "labor", "labour"],
  [nth(10, 1, 2), "columbus", "indigenous peoples"],
  [fixed(10, 31), "halloween"],
  [fixed(11, 11), "veterans", "veteran", "remembrance", "armistice"],
  [nth(11, 4, 4), "thanksgiving", "turkey"],
  [function(y) { return addDays(nthWeekday(y, 10, 4, 4), 1) }, "black friday"],
  [function(y) { return addDays(nthWeekday(y, 10, 4, 4), 4) }, "cyber monday"],
  [fixed(12, 24), "christmas eve", "xmas eve"],
  [fixed(12, 25), "christmas", "xmas", "christmas day"],
  [fixed(12, 26), "boxing"],
  [fixed(12, 31), "new years eve", "nye"],
  [fromEaster(0), "easter", "easter sunday"],
  [fromEaster(-2), "good friday"],
  [fromEaster(-7), "palm sunday"],
  [fromEaster(-46), "ash wednesday"],
  [fromEaster(-47), "mardi gras", "fat tuesday", "shrove tuesday"],
  [fromEaster(1), "easter monday"]
]

function holidayKey(name) {
  return name.replace(/['.]/g, "").replace(/\bsaint\b/g, "st").replace(/\s+/g, " ").trim().replace(/ day$/, "")
}

var HOLIDAYS = {}
for (var hi = 0; hi < HOLIDAY_LIST.length; hi++)
  for (var hj = 1; hj < HOLIDAY_LIST[hi].length; hj++) HOLIDAYS[holidayKey(HOLIDAY_LIST[hi][hj])] = HOLIDAY_LIST[hi][0]

// Returns { date, forYear } or null. forYear is set when no year was given,
// so callers can pick the next or the last occurrence (which, for a floating
// holiday like thanksgiving, is a different day of the month every year).
// Understands holidays, today/tomorrow/yesterday, weekdays (friday, next
// friday, last friday), 2027-03-14, 12/25, 12/25/2027, dec 25, 25 dec 2027.
function parseDate(text, now) {
  var s = text.replace(/,/g, " ").replace(/\s+/g, " ").trim().replace(/^the /, "")
  var today = startOfDay(now)
  var m

  // holidays, optionally with a year: "christmas", "thanksgiving 2027"
  m = /^(.+?)(?: (\d{4}))?$/.exec(s)
  // own properties only: "days until constructor" is not a holiday
  var holiday = m && Object.prototype.hasOwnProperty.call(HOLIDAYS, holidayKey(m[1])) ? HOLIDAYS[holidayKey(m[1])] : null
  if (holiday) {
    if (m[2]) return { date: holiday(+m[2]) }
    return { date: holiday(today.getFullYear()), forYear: holiday }
  }

  if (s === "today" || s === "now") return { date: today }
  if (s === "tomorrow") return { date: addDays(today, 1) }
  if (s === "yesterday") return { date: addDays(today, -1) }

  // next week / next month / next year
  if ((m = /^(next|last) (week|month|year)$/.exec(s)))
    return { date: shift(today, m[1] === "next" ? 1 : -1, m[2]) }

  // friday (the coming one), next friday, this friday, last friday
  if ((m = /^(?:(next|this|coming|last|past) )?([a-z]+)$/.exec(s))) {
    var wd = nameIndex(DAY_NAMES, m[2])
    if (wd >= 0) {
      var ahead = (wd - today.getDay() + 7) % 7
      if (m[1] === "last" || m[1] === "past") return { date: addDays(today, ahead === 0 ? -7 : ahead - 7) }
      if (m[1] === "this") return { date: addDays(today, ahead) }
      if (m[1]) return { date: addDays(today, ahead === 0 ? 7 : ahead) } // next / coming friday
      // A bare weekday moves with the question: the coming one, the last one when
      // counting back ("days since monday"), the one after the start in a range.
      return { date: addDays(today, ahead === 0 ? 7 : ahead), weekday: wd }
    }
  }

  // "the 25th": that day of this month, or of the next month once it has passed
  if ((m = /^(\d{1,2})(?:st|nd|rd|th)$/.exec(s)) && +m[1] >= 1 && +m[1] <= 31) {
    var dom = +m[1]
    // that day in the month `index` (= year * 12 + month); null when the month is too short
    var inMonth = function(index) { return validDate(Math.floor(index / 12), index % 12, dom) }
    var firstDom = null
    for (var k = 0; !firstDom && k < 12; k++) firstDom = inMonth(today.getFullYear() * 12 + today.getMonth() + k)
    return { date: firstDom, monthDay: inMonth }
  }

  s = s.replace(/(\d)(st|nd|rd|th)\b/g, "$1")

  if ((m = /^(\d{4})-(\d{1,2})-(\d{1,2})$/.exec(s))) {
    var iso = validDate(+m[1], +m[2] - 1, +m[3])
    return iso ? { date: iso } : null
  }

  var month = -1, day = 0, year = 0
  if ((m = /^(\d{1,2})\/(\d{1,2})(?:\/(\d{2}|\d{4}))?$/.exec(s))) { // US order: 12/25
    month = +m[1] - 1; day = +m[2]; year = m[3] ? (m[3].length === 2 ? 2000 + +m[3] : +m[3]) : 0
  } else if ((m = /^([a-z]+)\.? (\d{1,2})(?: (\d{4}))?$/.exec(s))) {
    month = nameIndex(MONTH_NAMES, m[1]); day = +m[2]; year = m[3] ? +m[3] : 0
  } else if ((m = /^(\d{1,2}) (?:of )?([a-z]+)\.?(?: (\d{4}))?$/.exec(s))) {
    month = nameIndex(MONTH_NAMES, m[2]); day = +m[1]; year = m[3] ? +m[3] : 0
  }
  if (month < 0 || month > 11) return null
  if (year) { var exact = validDate(year, month, day); return exact ? { date: exact } : null }
  // forYear may return null: feb 29 only exists in leap years, so resolve() keeps looking.
  var forYear = function(y) { return validDate(y, month, day) }
  if (!validDate(2024, month, day)) return null // no such day in any year ("feb 30")
  var first = null
  for (var y = today.getFullYear(); !first && y < today.getFullYear() + 8; y++) first = forYear(y)
  return { date: first, forYear: forYear }
}

// The next occurrence (counting down) or the last one (counting up) of a date
// given without a year, relative to `now` (or to another date, for ranges).
function resolve(parsed, now, forward) {
  if (parsed.monthDay) {
    // from `now`'s month, a month at a time (the 31st skips short months)
    var index = now.getFullYear() * 12 + now.getMonth()
    for (var j = 0; j <= 13; j++) {
      var cand = parsed.monthDay(index + (forward ? j : -j))
      if (cand && (forward ? dayDiff(now, cand) >= 0 : dayDiff(now, cand) <= 0)) return cand
    }
    return parsed.date
  }
  if (parsed.weekday !== undefined) {
    var base = startOfDay(now), ahead = (parsed.weekday - base.getDay() + 7) % 7
    return addDays(base, forward ? (ahead === 0 ? 7 : ahead) : (ahead === 0 ? -7 : ahead - 7))
  }
  if (!parsed.forYear) return parsed.date
  var y = startOfDay(now).getFullYear()
  // Up to 8 years either way: feb 29 can be that far off.
  for (var k = 0; k <= 8; k++) {
    var date = parsed.forYear(forward ? y + k : y - k)
    if (date && (forward ? dayDiff(now, date) >= 0 : dayDiff(now, date) <= 0)) return date
  }
  return parsed.date
}

var SPANS = {
  d: "day", day: "day", days: "day",
  w: "week", wk: "week", wks: "week", week: "week", weeks: "week",
  mo: "month", month: "month", months: "month",
  y: "year", yr: "year", yrs: "year", year: "year", years: "year"
}

function shift(date, count, span) {
  var y = date.getFullYear(), mo = date.getMonth(), d = date.getDate()
  if (span === "day") return new Date(y, mo, d + count)
  if (span === "week") return new Date(y, mo, d + 7 * count)
  var months = span === "month" ? count : 12 * count
  var target = new Date(y, mo + months, 1)
  var last = new Date(target.getFullYear(), target.getMonth() + 1, 0).getDate()
  target.setDate(Math.min(d, last)) // jan 31 + 1 month is feb 28, not mar 3
  return target
}

function dayDiff(a, b) { return Math.round((startOfDay(b) - startOfDay(a)) / 86400000) }

function isoDate(d) {
  function pad(n) { return (n < 10 ? "0" : "") + n }
  return d.getFullYear() + "-" + pad(d.getMonth() + 1) + "-" + pad(d.getDate())
}

// fromToday: the count runs from today, so 0 reads "Today" (a dec 25 to dec 25 range is just 0 days).
function daysAnswer(n, date, fromToday) { return { kind: "days", value: n, date: date, copy: String(n), fromToday: !!fromToday } }
// null past what a Date can hold ("in 99999999 years")
function dateAnswer(date, now) { return isFinite(date.getTime()) ? { kind: "date", date: date, offset: dayDiff(now, date), copy: isoDate(date) } : null }

var COUNT_UNIT = "(?:(?:days?|weeks?|sleeps|nights) )"
var FILLER = "(?:(?:are|is|it|there|left|remaining|to go|more|still|until|till|til) )*"

function dates(text, now) {
  var s = text.replace(/'til\b/g, "til").replace(/\s+/g, " ").trim()
  var m, a, b

  // days between jan 1 and mar 1 / days from jan 1 to mar 1
  if ((m = /^(?:how many )?(?:days?|weeks?|nights) (?:are )?(?:between|from) (.+?) (?:and|to|until|till|til) (.+)$/.exec(s))) {
    a = parseDate(m[1], now); b = parseDate(m[2], now)
    if (!a || !b) return null
    // The end is the next one after the start: dec 20 to jan 5 crosses new year.
    var end = resolve(b, a.date, true)
    return daysAnswer(dayDiff(a.date, end), end)
  }

  // how long ago was halloween / how long since halloween
  if ((m = /^how long (?:ago (?:was|is) |since )(.+)$/.exec(s))) {
    a = parseDate(m[1], now)
    if (!a) return null
    var past = resolve(a, now, false)
    return daysAnswer(dayDiff(past, now), past, true)
  }

  // days till christmas, how many days left until dec 25, weeks until friday,
  // how long until thanksgiving, sleeps till christmas, until christmas
  m = new RegExp("^(?:(?:how many|how long|number of) )?" + COUNT_UNIT + "?" + FILLER +
                 "(until|till|til|to|before|since|from|after) (.+)$").exec(s)
  if (m && (s !== m[1] + " " + m[2] || /^(until|till|til)$/.test(m[1]))) {
    a = parseDate(m[2], now)
    if (!a) return null
    var counting = m[1] !== "since" && m[1] !== "from" && m[1] !== "after"
    var target = resolve(a, now, counting)
    return daysAnswer(counting ? dayDiff(now, target) : dayDiff(target, now), target, true)
  }

  // what day is it, what's the date, today's date
  if (/^(?:what day is it|what date is it|what day is today|what is today|whats today|what's today|the date|today's date|todays date|date today|the date today|what's the date|whats the date|the day today)$/.test(s))
    return dateAnswer(startOfDay(now), now)

  // when is thanksgiving, what day is christmas, what day of the week is jul 4, what date is easter
  if ((m = /^(?:when is|when's|whens|what day is|what date is|what day of the week is|what day does) (.+?)(?: fall| land)?(?: on)?$/.exec(s))) {
    a = parseDate(m[1], now)
    return a ? dateAnswer(resolve(a, now, true), now) : null
  }

  var count, span, base
  // today + 45 days, dec 25 - 2 weeks, friday + 1 week
  if ((m = /^(.+?) ?([+-]|plus|minus) ?(\d+) ?([a-z]+)$/.exec(s)) && SPANS[m[4]]) {
    a = parseDate(m[1], now)
    if (!a) return null
    count = (m[2] === "-" || m[2] === "minus" ? -1 : 1) * +m[3]
    base = resolve(a, now, true)
    span = SPANS[m[4]]
  // 45 days from now, 2 weeks ago, 3 months from today, 2 weeks from friday, 10 days after christmas
  } else if ((m = /^(\d+|a|an|one) ?([a-z]+) (from|after|before|ago)(?: (.+))?$/.exec(s)) && SPANS[m[2]] && (/^\d/.test(m[1]) || m[2].length > 2)) {
    var n = /^(a|an|one)$/.test(m[1]) ? 1 : +m[1]
    var anchor = m[4] || (m[3] === "ago" ? "" : null)
    if (m[3] === "ago" ? !!m[4] : !m[4]) return null
    if (m[3] === "ago") { base = startOfDay(now); count = -n }
    else {
      a = parseDate(anchor, now)
      if (!a) return null
      base = resolve(a, now, true)
      count = m[3] === "before" ? -n : n
    }
    span = SPANS[m[2]]
  // in 3 weeks, in a month
  // "in a d" is "in a dark theme", not "in a day": after a/an/one the span is spelled out.
  } else if ((m = /^in (\d+|a|an|one) ?([a-z]+)$/.exec(s)) && SPANS[m[2]] && (/^\d/.test(m[1]) || m[2].length > 2)) {
    count = /^(a|an|one)$/.test(m[1]) ? 1 : +m[1]
    base = startOfDay(now)
    span = SPANS[m[2]]
  } else {
    return null
  }
  return dateAnswer(shift(base, count, span), now)
}

// ------------------------------------------------------------------
// Time zones
// ------------------------------------------------------------------
//
// The rules (daylight saving, half-hour zones) come from the system's tzdata:
// the menu asks for each zone's current UTC offset once when it opens and
// passes them in as `zones` ({ "Asia/Tokyo": { offset: 540, abbr: "JST" },
// local: {...} }). Until they arrive, time questions simply have no answer.
// Abbreviations mean the place, not the season: "est" in July is New York's
// clock (EDT), which is what people mean when they type it.

var ZONE_LIST = [
  // [IANA id, display name, aliases...]
  ["America/New_York", "Eastern", "est", "edt", "et", "eastern", "eastern time", "new york", "nyc", "ny", "boston", "miami", "atlanta", "washington dc", "dc", "philadelphia", "detroit", "florida"],
  ["America/Chicago", "Central", "cst", "cdt", "ct", "central", "central time", "chicago", "dallas", "houston", "austin", "texas", "minneapolis", "nashville", "new orleans", "kansas city", "st louis"],
  ["America/Denver", "Mountain", "mst", "mdt", "mt", "mountain", "mountain time", "denver", "salt lake city", "boise", "albuquerque"],
  ["America/Phoenix", "Phoenix", "phoenix", "arizona"],
  ["America/Los_Angeles", "Pacific", "pst", "pdt", "pt", "pacific", "pacific time", "los angeles", "la", "san francisco", "sf", "seattle", "portland", "las vegas", "vegas", "san diego", "california", "silicon valley"],
  ["America/Anchorage", "Alaska", "akst", "akdt", "alaska", "anchorage"],
  ["Pacific/Honolulu", "Hawaii", "hst", "hawaii", "honolulu"],
  ["America/Halifax", "Atlantic", "ast", "adt", "atlantic", "halifax"],
  ["America/St_Johns", "Newfoundland", "nst", "ndt", "newfoundland", "st johns"],
  ["America/Toronto", "Toronto", "toronto", "ottawa", "montreal", "quebec"],
  ["America/Vancouver", "Vancouver", "vancouver"],
  ["America/Mexico_City", "Mexico City", "mexico city", "mexico", "cdmx"],
  ["America/Bogota", "Bogotá", "bogota", "colombia"],
  ["America/Lima", "Lima", "lima", "peru"],
  ["America/Sao_Paulo", "São Paulo", "sao paulo", "rio", "rio de janeiro", "brazil", "brt"],
  ["America/Argentina/Buenos_Aires", "Buenos Aires", "buenos aires", "argentina"],
  ["America/Santiago", "Santiago", "santiago", "chile"],
  ["Etc/UTC", "UTC", "utc", "gmt", "zulu", "universal time"],
  ["Europe/London", "London", "london", "uk", "england", "britain", "united kingdom", "bst", "manchester", "edinburgh", "scotland"],
  ["Europe/Dublin", "Dublin", "dublin", "ireland"],
  ["Europe/Lisbon", "Lisbon", "lisbon", "portugal"],
  ["Europe/Paris", "Paris", "paris", "france"],
  ["Europe/Berlin", "Berlin", "berlin", "germany", "cet", "cest", "munich", "frankfurt", "central european"],
  ["Europe/Madrid", "Madrid", "madrid", "spain", "barcelona"],
  ["Europe/Rome", "Rome", "rome", "italy", "milan"],
  ["Europe/Amsterdam", "Amsterdam", "amsterdam", "netherlands", "holland"],
  ["Europe/Brussels", "Brussels", "brussels", "belgium"],
  ["Europe/Zurich", "Zurich", "zurich", "switzerland", "geneva"],
  ["Europe/Vienna", "Vienna", "vienna", "austria"],
  ["Europe/Stockholm", "Stockholm", "stockholm", "sweden"],
  ["Europe/Oslo", "Oslo", "oslo", "norway"],
  ["Europe/Copenhagen", "Copenhagen", "copenhagen", "denmark"],
  ["Europe/Helsinki", "Helsinki", "helsinki", "finland"],
  ["Europe/Warsaw", "Warsaw", "warsaw", "poland"],
  ["Europe/Prague", "Prague", "prague", "czechia", "czech republic"],
  ["Europe/Athens", "Athens", "athens", "greece", "eet", "eest"],
  ["Europe/Kyiv", "Kyiv", "kyiv", "kiev", "ukraine"],
  ["Europe/Istanbul", "Istanbul", "istanbul", "turkey", "turkiye"],
  ["Europe/Moscow", "Moscow", "moscow", "russia", "msk"],
  ["Atlantic/Reykjavik", "Reykjavík", "reykjavik", "iceland"],
  ["Africa/Cairo", "Cairo", "cairo", "egypt"],
  ["Africa/Lagos", "Lagos", "lagos", "nigeria"],
  ["Africa/Nairobi", "Nairobi", "nairobi", "kenya", "eat"],
  ["Africa/Johannesburg", "Johannesburg", "johannesburg", "cape town", "south africa", "sast"],
  ["Asia/Jerusalem", "Jerusalem", "jerusalem", "tel aviv", "israel"],
  ["Asia/Riyadh", "Riyadh", "riyadh", "saudi arabia"],
  ["Asia/Dubai", "Dubai", "dubai", "abu dhabi", "uae", "gst"],
  ["Asia/Tehran", "Tehran", "tehran", "iran"],
  ["Asia/Karachi", "Karachi", "karachi", "pakistan", "pkt"],
  ["Asia/Kolkata", "India", "ist", "india", "mumbai", "delhi", "new delhi", "bangalore", "bengaluru", "kolkata", "chennai", "hyderabad"],
  ["Asia/Kathmandu", "Kathmandu", "kathmandu", "nepal"],
  ["Asia/Dhaka", "Dhaka", "dhaka", "bangladesh"],
  ["Asia/Bangkok", "Bangkok", "bangkok", "thailand", "ict"],
  ["Asia/Ho_Chi_Minh", "Ho Chi Minh City", "ho chi minh city", "saigon", "hanoi", "vietnam"],
  ["Asia/Jakarta", "Jakarta", "jakarta", "indonesia", "wib"],
  ["Asia/Singapore", "Singapore", "singapore", "sgt"],
  ["Asia/Kuala_Lumpur", "Kuala Lumpur", "kuala lumpur", "malaysia"],
  ["Asia/Manila", "Manila", "manila", "philippines", "pht"],
  ["Asia/Hong_Kong", "Hong Kong", "hong kong", "hk", "hkt"],
  ["Asia/Shanghai", "China", "china", "beijing", "shanghai", "shenzhen", "chinese"],
  ["Asia/Taipei", "Taipei", "taipei", "taiwan"],
  ["Asia/Seoul", "Seoul", "seoul", "korea", "south korea", "kst"],
  ["Asia/Tokyo", "Tokyo", "tokyo", "japan", "jst", "osaka", "kyoto"],
  ["Australia/Perth", "Perth", "perth", "awst"],
  ["Australia/Adelaide", "Adelaide", "adelaide", "acst", "acdt"],
  ["Australia/Brisbane", "Brisbane", "brisbane", "queensland"],
  ["Australia/Sydney", "Sydney", "sydney", "australia", "aest", "aedt", "canberra"],
  ["Australia/Melbourne", "Melbourne", "melbourne"],
  ["Pacific/Auckland", "Auckland", "auckland", "new zealand", "nz", "wellington", "nzst", "nzdt"]
]

var ZONES = {}
for (var zi = 0; zi < ZONE_LIST.length; zi++)
  for (var zj = 2; zj < ZONE_LIST[zi].length; zj++) ZONES[ZONE_LIST[zi][zj]] = { id: ZONE_LIST[zi][0], name: ZONE_LIST[zi][1] }

// Every IANA id the menu needs offsets for.
function zoneIds() { return ZONE_LIST.map(function(z) { return z[0] }) }

// "tokyo", "tokyo time", "the uk", "my time", "here" -> { id, name, offset, abbr } or null.
function lookupZone(text, zones) {
  var s = text.replace(/[.']/g, "").replace(/^the /, "").trim()
  if (!/^(?:my|local) /.test(s)) s = s.replace(/ (?:time|timezone|time zone)$/, "")
  if (/^(?:local|here|my time|my timezone|my time zone|local time|my clock)$/.test(s)) {
    return zones.local ? { id: "local", name: "", offset: zones.local.offset, abbr: zones.local.abbr, local: true } : null
  }
  var zone = ZONES[s]
  var info = zone && zones[zone.id]
  return info ? { id: zone.id, name: zone.name, offset: info.offset, abbr: info.abbr } : null
}

// "3pm", "3:30 pm", "15:00", "noon", "midnight" -> minutes after midnight, or -1.
// A bare "3" is not a time: it reads as a number.
function parseClock(text) {
  var s = text.replace(/\./g, "").replace(/\s+/g, " ").trim()
  if (s === "noon" || s === "midday") return 720
  if (s === "midnight") return 0
  var m = /^(\d{1,2})(?::(\d{2}))? ?(am|pm)$/.exec(s)
  if (m) {
    var h = +m[1], mi = m[2] ? +m[2] : 0
    if (h < 1 || h > 12 || mi > 59) return -1
    var pm = m[3].charAt(0) === "p"
    return ((h % 12) + (pm ? 12 : 0)) * 60 + mi
  }
  if ((m = /^(\d{1,2}):(\d{2})$/.exec(s))) {
    if (+m[1] > 23 || +m[2] > 59) return -1
    return +m[1] * 60 + +m[2]
  }
  return -1
}

// Wall-clock fields of a UTC instant shifted by an offset in minutes.
function wall(utcMs, offset) {
  var d = new Date(utcMs + offset * 60000)
  return { y: d.getUTCFullYear(), mo: d.getUTCMonth(), d: d.getUTCDate(), h: d.getUTCHours(), mi: d.getUTCMinutes() }
}

function pad2(n) { return (n < 10 ? "0" : "") + n }

function timeAnswer(utcMs, from, to, now) {
  var there = wall(utcMs, to.offset)
  // Which day it lands on, relative to the day the question was asked about (from's today).
  var fromDay = wall(utcMs, from.offset)
  var dayShift = Math.round((Date.UTC(there.y, there.mo, there.d) - Date.UTC(fromDay.y, fromDay.mo, fromDay.d)) / 86400000)
  return {
    kind: "time", wall: there, dayShift: dayShift,
    zone: to.name, abbr: to.abbr, offset: to.offset, local: !!to.local,
    ahead: to.offset - from.offset, // minutes `to` runs ahead of `from`
    fromZone: from.name, fromLocal: !!from.local,
    copy: pad2(there.h) + ":" + pad2(there.mi)
  }
}

var CONNECT = / (?:in|to|into|as|for) /g

function times(text, now, zones) {
  if (!zones || !zones.local) return null
  var nowMs = now.getTime()
  var local = lookupZone("local", zones)
  // "what time is 3pm est in tokyo" is a conversion; "what time is it in tokyo" asks for now.
  var s = text.replace(/\s*(->|→)\s*/g, " to ")
  s = s.replace(/^what time (?:is|will it be|would it be) (?=\d|noon|midday|midnight)/, "")
  // Plain "what time is it": the local clock, with the full date underneath.
  if (/^(?:what time is it|what's the time|whats the time|the time|current time|time now|the time now|what time is it now|current local time|local time)$/.test(s)) {
    var clock = timeAnswer(nowMs, local, local, now)
    clock.clock = true // the detail line shows the full date instead of a zone comparison
    return clock
  }
  // "time in tokyo", "what time is it in tokyo". A bare "time x" needs the "in": "time zone" is a setting, not a question.
  s = s.replace(/^(?:what time is it|what's the time|whats the time|what time|the time|current time|time now|time) (?:is it |now )?(?:in|at) /, "time in ")
  var m, zone

  // time in tokyo / what time is it in tokyo / tokyo time / time tokyo
  if ((m = /^time in (.+)$/.exec(s)) || (m = /^(.+?) time$/.exec(s))) {
    zone = lookupZone(m[1], zones)
    if (zone) return timeAnswer(nowMs, local, zone, now)
    if (/^time in /.test(s)) return null
  }

  // 3pm est in pst / 3pm in tokyo / 15:00 london to new york / noon pst / 9am tokyo time
  // Try each connector position; the source zone is optional (default: here).
  var tries = []
  CONNECT.lastIndex = 0
  while ((m = CONNECT.exec(s))) {
    tries.push([s.slice(0, m.index), s.slice(m.index + m[0].length)])
    CONNECT.lastIndex = m.index + 1
  }
  tries.push([s, "local"]) // "noon pst" -> my time
  for (var i = 0; i < tries.length; i++) {
    var left = tries[i][0], to = lookupZone(tries[i][1], zones)
    if (!to) continue
    // Split the left side into a clock time and an optional zone at every
    // space: "9:30 am tokyo" is "9:30 am" + "tokyo", not "9:30" + "am tokyo".
    var words = left.split(" ")
    for (var k = words.length; k >= 1; k--) {
      var minutes = parseClock(words.slice(0, k).join(" "))
      if (minutes < 0) continue
      var named = k < words.length
      var from = named ? lookupZone(words.slice(k).join(" "), zones) : local
      if (!from) break
      if (!named && to.local) break // "3pm" alone is not a question
      // That clock time on today's date in the source zone.
      var day = wall(nowMs, from.offset)
      var utc = Date.UTC(day.y, day.mo, day.d, 0, minutes) - from.offset * 60000
      return timeAnswer(utc, from, to, now)
    }
  }
  return null
}

// ------------------------------------------------------------------
// Colors
// ------------------------------------------------------------------

function hex2(n) { return (n < 16 ? "0" : "") + n.toString(16) }

function rgbToHsl(r, g, b) {
  r /= 255; g /= 255; b /= 255
  var max = Math.max(r, g, b), min = Math.min(r, g, b)
  var h = 0, s = 0, l = (max + min) / 2
  if (max !== min) {
    var d = max - min
    s = l > 0.5 ? d / (2 - max - min) : d / (max + min)
    if (max === r) h = (g - b) / d + (g < b ? 6 : 0)
    else if (max === g) h = (b - r) / d + 2
    else h = (r - g) / d + 4
    h *= 60
  }
  return [Math.round(h), Math.round(s * 100), Math.round(l * 100)]
}

function hslToRgb(h, s, l) {
  s /= 100; l /= 100
  function f(n) {
    var k = (n + h / 30) % 12
    var a = s * Math.min(l, 1 - l)
    return Math.round(255 * (l - a * Math.max(-1, Math.min(k - 3, 9 - k, 1))))
  }
  return [f(0), f(8), f(4)]
}

function colors(text) {
  // CSS's newer space-separated form too: rgb(255 136 0), hsl(32 100% 50% / 0.5)
  var s = text.toLowerCase().trim().replace(/\s*([(),/])\s*/g, "$1").replace(/\s+/g, ",").replace(/\//g, ",")
  var m, rgb, from
  if ((m = /^#([0-9a-f]{3}|[0-9a-f]{6})$/.exec(s))) {
    var h = m[1].length === 3 ? m[1].replace(/./g, "$&$&") : m[1]
    rgb = [parseInt(h.slice(0, 2), 16), parseInt(h.slice(2, 4), 16), parseInt(h.slice(4, 6), 16)]
    from = "hex"
  } else if ((m = /^rgba?\((\d{1,3}),(\d{1,3}),(\d{1,3})(?:,[\d.]+)?\)$/.exec(s))) {
    rgb = [+m[1], +m[2], +m[3]]
    from = "rgb"
  } else if ((m = /^hsla?\((\d{1,3}),(\d{1,3})%,(\d{1,3})%(?:,[\d.]+)?\)$/.exec(s))) {
    if (+m[1] > 360 || +m[2] > 100 || +m[3] > 100) return null
    rgb = hslToRgb(+m[1], +m[2], +m[3])
    from = "hsl"
  } else {
    return null
  }
  if (rgb[0] > 255 || rgb[1] > 255 || rgb[2] > 255) return null

  var hex = "#" + hex2(rgb[0]) + hex2(rgb[1]) + hex2(rgb[2])
  var hsl = rgbToHsl(rgb[0], rgb[1], rgb[2])
  var rgbText = "rgb(" + rgb.join(", ") + ")"
  var hslText = "hsl(" + hsl[0] + ", " + hsl[1] + "%, " + hsl[2] + "%)"
  var others = from === "hex" ? [rgbText, hslText] : from === "rgb" ? [hex, hslText] : [hex, rgbText]
  // The big line is what Tab copies; the other format rides along in the detail.
  return { kind: "color", text: others[0], swatch: hex, copy: others[0], detail: text.trim() + "  ·  " + others[1] }
}

// ------------------------------------------------------------------

var SOLVERS = [colors, times, dates, units, math]

// ------------------------------------------------------------------
// Questions in progress
// ------------------------------------------------------------------
//
// pending(text) says whether the search line is the START of something
// answer() would answer, so the card can appear a few keystrokes in rather
// than popping up when the question completes. It checks the word still
// being typed, not just the opening: "days until chr" can still become
// "christmas" and is pending; "days gone" cannot become a question and is not.
// Returns { kind: "pending", hint } or null. hint: number, unit, place, date, color, any.

function prefixOfAny(text, phrases) {
  if (!text) return true
  for (var i = 0; i < phrases.length; i++) {
    var p = phrases[i]
    if (p.indexOf(text) === 0) return true // still typing toward p (or exactly p); anything after p is not
  }
  return false
}

var DATE_PHRASES = null
function datePhrases() {
  if (DATE_PHRASES) return DATE_PHRASES
  DATE_PHRASES = Object.keys(HOLIDAYS).concat(MONTH_NAMES, DAY_NAMES, ["today", "tomorrow", "yesterday", "now", "next", "last", "this", "coming", "past", "the", "christmas", "new year's", "new years"])
  return DATE_PHRASES
}
function zonePhrases() { return Object.keys(ZONES).concat(["my time", "local", "here", "utc", "the"]) }
var DATE_SHAPED = /^\d{1,4}(?:[-/]\d{0,2}(?:[-/]\d{0,4})?|(?:s|st|n|nd|r|rd|t|th)?(?: (?:of )?[a-z]*)?)?$/ // 12/25, 2027-03, 25th, 25 dec

function dateRestOk(rest, now) {
  rest = rest.replace(/^the /, "")
  // next friday, last week, this sat
  var mod = /^(?:next|last|this|coming|past) (.*)$/.exec(rest)
  if (mod) return prefixOfAny(mod[1], DAY_NAMES.concat(["week", "month", "year", "tues", "thurs", "weds"]))
  if (DATE_SHAPED.test(rest) || prefixOfAny(rest.replace(/['.]/g, ""), datePhrases()) || parseDate(rest, now)) return true
  // a complete date, then the next word on its way: "jan 1 an" (and), "christmas 20" (2027)
  var m = /^(.+) (\S*)$/.exec(rest)
  return !!(m && parseDate(m[1], now) && (/^\d{0,4}$/.test(m[2]) || prefixOfAny(m[2], ["and", "to", "until", "till", "plus", "minus", "+", "-"])))
}
function isZoneName(text) {
  var s = text.replace(/[.']/g, "").replace(/^the /, "").replace(/ (?:time|timezone|time zone)$/, "").trim()
  return ZONES.hasOwnProperty(s) || /^(?:local|here|my time|local time)$/.test(s)
}
function zoneRestOk(rest) { return prefixOfAny(rest.replace(/^the /, "").replace(/[.']/g, ""), zonePhrases()) }

var GENERIC_LEADS = ["what's", "whats", "what is", "what are", "calculate", "calc", "compute", "solve", "convert", "how much is", "how many", "how long", "tell me"]
var CONNECTORS = ["until", "till", "til", "to", "before", "since", "from", "after", "between", "left", "remaining", "are", "is", "there", "still", "more"]

function pendingDate(s, now) {
  var m
  // "how long u" (until), "how long s" (since), "how long ago w" (was)
  if ((m = /^how long (\S*)$/.exec(s))) return prefixOfAny(m[1], ["until", "till", "til", "since", "ago", "before"])
  if ((m = /^how long ago (\S*)$/.exec(s))) return prefixOfAny(m[1], ["was", "is"])
  // "days u", "how many days unt", "weeks"
  if ((m = /^(?:(?:how many|how long|number of) )?(?:days?|weeks?|sleeps|nights) (\S*)$/.exec(s)))
    return prefixOfAny(m[1], CONNECTORS)
  // "days until chr", "how long until thanks", "until christ", "days between jan 1 and m"
  m = /^(?:(?:how many|how long|number of) )?((?:days?|weeks?|sleeps|nights) )?(?:(?:are|is|it|there|left|remaining|to go|more|still) )*(until|till|til|to|before|since|from|after|between) ?(.*)$/.exec(s)
  if (m && (m[1] || /^(how|number)/.test(s) || /^(until|till|til)$/.test(m[2]))) {
    var rest = m[3].replace(/^.* (?:and|to|until|till) /, "")
    return dateRestOk(rest, now)
  }
  // "when is thanks", "what day is chr", "how long ago was hallo"
  if ((m = /^(?:when is|when's|whens|what day is|what date is|what day of the week is|what day does|how long ago was|how long since) ?(.*)$/.exec(s)))
    return dateRestOk(m[1], now)
  // "2 weeks f", "10 days after chr", "3 days a": a count, a span, then from/after/before/ago and a date
  if ((m = /^(\d+|a|an|one) ?([a-z]+) (\S*)(?: (.*))?$/.exec(s)) && SPANS[m[2]] && prefixOfAny(m[3], ["from", "after", "before", "ago"]))
    return m[4] === undefined || ((m[3] === "from" || m[3] === "after" || m[3] === "before") && dateRestOk(m[4], now))
  // "today +", "christmas - 2", "dec 25 - 1 we": any date, a sign, then a count and its span on the way
  if ((m = /^(.+?) ?(?:[+-]|plus|minus)(?: ?(\d+)(?: ?([a-z]*))?)?$/.exec(s)) && parseDate(m[1], now))
    return !m[3] || prefixOfAny(m[3], Object.keys(SPANS))
  if ((m = /^in (\d+|a|an|one)(?: (\S*))?$/.exec(s))) return !m[2] || prefixOfAny(m[2], ["day", "days", "week", "weeks", "month", "months", "year", "years"])
  return false
}

function pendingTime(s) {
  var m
  s = s.replace(/\s*(->|→)\s*/g, " to ")
  // "what time is 3", "what time is 3:3", "what time will it be 3 p": a clock time on its way
  if ((m = /^what time (?:is|will it be|would it be) (?!it\b)(.*)$/.exec(s))) {
    var rest = m[1]
    if (/^(?:\d{1,2}(?::\d{0,2})?(?: ?[ap]m?)?|n|no|noo|noon|mi|mid|midn|midni|midnig|midnigh|midnight)$/.test(rest)) return true
    s = rest
  }
  // ("what's the time in" arrives here as "the time in": clean() drops the "what's")
  if (/^what time(?: is it| is)?$/.test(s) || /^(?:what time is it|what time|the time|current time|time) (?:in|at) ?$/.test(s)) return true
  if ((m = /^(?:what time is it|what time|the time|current time|time) (?:is it )?(?:in|at) (.+)$/.exec(s))) return zoneRestOk(m[1])
  // A clock time typed out in full ("3pm", "3:30 pm", "15:00", "noon"), then an optional zone / connector / target.
  var words = s.split(" ")
  for (var k = Math.min(words.length, 2); k >= 1; k--) {
    var clock = words.slice(0, k).join(" ")
    if (parseClock(clock) < 0 || !/(?:[ap]m|:\d\d|noon|midday|midnight)$/.test(clock)) continue
    var rest = words.slice(k).join(" ")
    if (!rest) return true
    // A word clock needs a zone or a connector on its way ("noon new york", "midnight in"):
    // "midnight commander" is an app.
    var startsZone = zonePhrases().some(function(p) { return p.indexOf(rest) === 0 || rest.indexOf(p + " ") === 0 })
    if (/^(?:noon|midday|midnight)$/.test(clock) && !startsZone && !prefixOfAny(rest.split(" ")[0], ["in", "to", "into", "as", "for"]))
      return false
    // "3pm est in pa": a complete source zone, a connector, then the target being typed.
    m = /^(?:(.+?) )?(?:in|to|into|as|for)(?: (.*))?$/.exec(rest)
    if (m && (!m[1] || isZoneName(m[1]))) return zoneRestOk(m[2] || "")
    return zoneRestOk(rest)
  }
  return false
}

function howManyOk(rest) {
  var aliases = Object.keys(UNITS).concat(Object.keys(TEMPERATURES), ["fl oz", "ounces"])
  if (rest.indexOf(" ") < 0) return prefixOfAny(rest, aliases)
  for (var i = 0; i < aliases.length; i++) {
    var u = aliases[i]
    if (rest.indexOf(u + " ") !== 0) continue
    var tail = rest.slice(u.length + 1)
    if (prefixOfAny(tail, ["are in", "is in", "in", "are there in", "per"])) return true
    var m = /^(?:(?:are|is) (?:there )?)?(?:in|per) (.*)$/.exec(tail)
    if (!m) continue
    var amount = /^(\d[\d.,]*|an?|one)?(?: ?([a-z"' ]*))?$/.exec(m[1])
    if (amount && (!amount[2] || prefixOfAny(amount[2].trim(), aliases))) return true
  }
  return false
}

// A quantity being typed toward a conversion. A number and a unit alone are
// not enough ("4k video", "5g settings", "60hz"); the connector has to start.
// Too weak a start to show a card for: a one-letter unit glued to its number
// ("4k", "5g", "3d" are names, not 4 kelvin), or a/an/one before a short unit ("one in").
function weakQuantity(left) {
  var m = /^(-?[\d.,]+|an?|one)( ?)([^\d\s]+)/.exec(left)
  if (!m) return false
  if (/^[a-z]/.test(m[1])) return m[3].length < 3
  return m[2] === "" && m[3].length === 1
}

// asked: the query came with a lead ("convert 350f"), so a short start like "350f" is meant.
function pendingUnit(s, asked) {
  s = normalizeArea(s.replace(/\s*(->|→)\s*/g, " to "))
  // "how many cm in an inch", typed: a unit, then are/is/in, then an amount and its unit
  var hm = /^how many (.*)$/.exec(s)
  if (hm) return howManyOk(hm[1])
  if (asked && parseQuantity(s)) return true // "convert 350f": the amount is in, the target is next
  var words = s.split(" ")
  var connectors = ["in", "to", "into", "as", "->"]
  for (var j = 1; j < words.length; j++) {
    var left = words.slice(0, j).join(" ")
    var word = words[j], rest = words.slice(j + 1).join(" ")
    var quantity = parseQuantity(left)
    if (!quantity) continue
    var weak = !asked && weakQuantity(left)
    // "5 mi t", "5 mi -": the connector itself is being typed
    if (!weak && j === words.length - 1 && prefixOfAny(word, connectors)) return true
    // "5 mi to k": the target unit is being typed
    if (connectors.indexOf(word) >= 0 && j < words.length - 1) {
      var aliases = Object.keys(UNITS).filter(function(k) { return UNITS[k].dim === quantity.dim })
      if (quantity.dim === "temperature") aliases = Object.keys(TEMPERATURES)
      if (quantity.dim === "volume") aliases = aliases.concat(["oz", "ounces"])
      // ounces can head for cups or liters (fluid ounces), as answer() reads them
      if (quantity.dim === "mass" && OUNCES.test(left)) aliases = aliases.concat(Object.keys(UNITS).filter(function(k) { return UNITS[k].dim === "volume" }))
      // "350f to ce" (celsius) may continue; "4k in c" (a 4K screen) needs more than one letter first
      if (prefixOfAny(rest, aliases) && (!weak || rest.length >= 2)) return true
    }
  }
  // "5 ft 1", "5 ft 10 i": a mixed amount whose next part is on its way
  // Only after units that have a next-smaller one (ft then in, lb then oz, h then min).
  var m = /^(.*[a-z'"]) (\d+(?:\.\d*)?)(?: ?([a-z"']*))?$/.exec(s)
  if (m) {
    var q = parseQuantity(m[1])
    if (q && !weakQuantity(m[1]) && NEXT_SMALLER[q.lastRaw] &&
        (!m[3] || prefixOfAny(m[3], Object.keys(UNITS).filter(function(k) { return UNITS[k].dim === q.dim }))))
      return true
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

// Words that can follow a question-in-progress. Used by the "next word" rule below.
// Structural words that can follow each kind of question in progress. Kept
// per kind and free of place/holiday/unit names, which the pending* checks
// validate themselves: otherwise "100% sc" stays alive as "scotland" and
// "in a box" as "boxing day".
var NEXT_WORDS = {
  number: ["plus", "minus", "times", "divided", "by", "over", "mod", "percent", "squared", "cubed", "of", "x"],
  unit: ["in", "to", "into", "as"],
  place: ["in", "to", "into", "as", "for", "time", "is", "it", "now", "->"],
  date: ["until", "till", "til", "to", "before", "since", "from", "after", "between", "and", "ago", "left", "remaining",
         "are", "is", "it", "there", "still", "more", "plus", "minus", "day", "days", "week", "weeks", "month", "months", "year", "years",
         "fall", "falls", "land", "lands", "on"],
  any: ["the", "time", "date", "day", "is", "it", "today"]
}
function nextWords(hint) { return NEXT_WORDS[hint] || NEXT_WORDS.any }

function pending(text, now) {
  try { return pendingAt(text, now || new Date(), 0) } catch (e) { return null }
}

function pendingAt(text, now, depth) {
  var spaced = /\s$/.test(String(text || ""))
  var raw = String(text || "").toLowerCase().replace(/[\u2018\u2019`]/g, "'").replace(/\s+/g, " ").trim()
  if (raw.length < 1 || raw.length > 200) return null
  // One plain word is a search ("calc", "whats", "log", "til") until a space after it says otherwise.
  if (!spaced && /^[a-z']+$/.test(raw)) return null
  if (GENERIC_LEADS.indexOf(raw) >= 0) return { kind: "pending", hint: "any" }
  var s = clean(raw)
  // "what is 15": a number after a question lead is a calculation starting.
  if (s !== raw && /^-?[\d.,]+$/.test(s)) return { kind: "pending", hint: "number" }
  var found = pendingKind(s, now, s !== raw)
  if (found) return { kind: "pending", hint: found }
  // The next-word rule: "what time i" (is), "5 mi t" (to), "2 weeks from fr" (friday).
  // If everything before the word being typed is already a question, and that
  // word can still become one that fits, the question is still in progress.
  var m = /^(.*\S) (\S+)$/.exec(raw)
  if (m && depth < 4) {
    var done = answer(m[1], now, { local: { offset: 0, abbr: "" } })
    if (GENERIC_LEADS.indexOf(m[1]) >= 0) done = { kind: "lead" } // "whats t": the lead already counts
    var hint = done ? ({ days: "date", date: "date", time: "place", color: "color", number: done.unit ? "unit" : "number" }[done.kind] || "any") : null
    if (!hint) { var before = pendingAt(m[1], now, depth + 1); hint = before && before.hint }
    if (hint && prefixOfAny(m[2], nextWords(hint))) return { kind: "pending", hint: hint }
  }
  return null
}

function pendingKind(s, now, asked) {
  if (/^#[0-9a-f]{0,5}$/.test(s) || /^(?:rgba?|hsla?)\(/.test(s)) return "color"
  if (pendingTime(s)) return "place"
  if (pendingDate(s, now)) return "date"
  if (pendingUnit(s, asked)) return "unit"
  if (pendingMath(s)) return "number"
  return null
}

// Lower case, curly quotes made straight, and the words people wrap a
// question in dropped: "What's 8 + 3?" and "8 + 3 =" both become "8 + 3".
function clean(text) {
  var s = String(text || "").toLowerCase().replace(/[\u2018\u2019`]/g, "'").replace(/\s+/g, " ").trim()
  s = s.replace(/^(?:what's|whats|what is|what are|calculate|calc|compute|solve|convert|how much is|tell me) /, "")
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

// The first provider with an answer wins: { kind: "plugin", source, text, detail, copy }.
function fromProviders(providers, query, onError) {
  query = String(query || "").trim()
  if (!query) return null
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
      return { kind: "plugin", source: String(p.id || ""), text: text, detail: providerString(result.detail), copy: copy || text }
    } catch (e) { if (onError) onError(p, e) }
  }
  return null
}

// A provider's pending(query) may return true (show the generic placeholder) or a
// short string to show instead: { hint: "plugin", text }.
function pendingFromProviders(providers, query, onError) {
  query = String(query || "").trim()
  if (!query) return null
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

function answer(text, now, zones) {
  var query = clean(text)
  if (query.length < 2 || query.length > 200) return null
  var when = now || new Date()
  // A question the engine can't handle is no answer, never an error in the menu.
  try {
    for (var i = 0; i < SOLVERS.length; i++) {
      var result = SOLVERS[i](query, when, zones)
      if (result) return result
    }
  } catch (e) {}
  return null
}

if (typeof module !== "undefined") {
  module.exports = { answer: answer, pending: pending, zoneIds: zoneIds, fromProviders: fromProviders, pendingFromProviders: pendingFromProviders }
}