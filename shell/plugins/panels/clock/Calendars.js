// Calendar arithmetic for the clock panel: Gregorian, Hijri (Umm al-Qura or
// civil), Persian (Solar Hijri) and Hebrew.
//
// Every date is carried as a day number, whole days since 1970-01-01, so
// converting between calendars is one step out and one step in. Months are
// numbered from 1 in every calendar. Hebrew months run in civil order from
// Tishri, so a leap year has 13: Adar I is month 6 and Adar II month 7.
//
// Each calendar matches ICU (what node's Intl, browsers and phones use) day
// for day; test/shell.d/clock-calendars-test.sh checks them against it.
.pragma library
.import "UmmAlQuraTable.js" as UmmAlQura

var IDS = ["gregorian", "hijri", "persian", "hebrew"]
// The order C and a click on the month range step the second calendar in.
var SECONDARY_IDS = ["none", "hijri", "persian", "hebrew", "gregorian"]
var HIJRI_METHODS = ["umalqura", "civil"]
var MAX_HIJRI_ADJUST = 3

var DAY_MS = 86400000

function floorDiv(a, b) { return Math.floor(a / b) }
function mod(a, b) { return ((a % b) + b) % b }

// ---- Settings ------------------------------------------------------------

function normalizedId(value, fallback, allowNone) {
  var text = String(value === undefined || value === null ? "" : value).replace(/^\s+|\s+$/g, "").toLowerCase()
  if (text === "islamic") text = "hijri"
  if (text === "jalali" || text === "solar-hijri" || text === "shamsi") text = "persian"
  if (text === "jewish") text = "hebrew"
  if (allowNone && (text === "none" || text === "off")) return "none"
  return IDS.indexOf(text) >= 0 ? text : fallback
}

function normalizedOptions(method, adjust) {
  var m = String(method === undefined || method === null ? "" : method).replace(/^\s+|\s+$/g, "").toLowerCase()
  if (m === "umm-al-qura" || m === "ummalqura") m = "umalqura"
  if (m === "tabular" || m === "arithmetic") m = "civil"
  var a = Math.round(Number(adjust))
  if (!isFinite(a)) a = 0
  return {
    hijriMethod: HIJRI_METHODS.indexOf(m) >= 0 ? m : "umalqura",
    hijriAdjust: Math.max(-MAX_HIJRI_ADJUST, Math.min(MAX_HIJRI_ADJUST, a))
  }
}

// The next secondary calendar in the cycle, never the primary itself.
function nextSecondary(current, primary) {
  var i = SECONDARY_IDS.indexOf(current)
  for (var step = 1; step <= SECONDARY_IDS.length; step++) {
    var candidate = SECONDARY_IDS[(i + step) % SECONDARY_IDS.length]
    if (candidate !== primary) return candidate
  }
  return "none"
}

// ---- Gregorian -----------------------------------------------------------

function gregorianToDays(y, m, d) {
  var date = new Date(0)
  date.setUTCFullYear(y, m - 1, d)
  return Math.round(date.getTime() / DAY_MS)
}

function gregorianFromDays(n) {
  var date = new Date(n * DAY_MS)
  return { year: date.getUTCFullYear(), month: date.getUTCMonth() + 1, day: date.getUTCDate() }
}

// ---- Hijri, civil (tabular): ICU's islamic-civil -------------------------

// 1 Muharram 1 AH: Friday 16 July 622 (Julian), JDN 1948440.
var CIVIL_EPOCH = 1948440 - 2440588

function civilYearStart(y) { return (y - 1) * 354 + floorDiv(3 + 11 * y, 30) }
function civilMonthStart(y, m) { return civilYearStart(y) + Math.ceil(29.5 * (m - 1)) }

function civilToDays(y, m, d) { return CIVIL_EPOCH + civilMonthStart(y, m) + d - 1 }

function civilFromDays(n) {
  var days = n - CIVIL_EPOCH
  var y = floorDiv(30 * days + 10646, 10631)
  var m = Math.ceil((days - 29 - civilYearStart(y)) / 29.5) + 1
  m = Math.max(1, Math.min(12, m))
  return { year: y, month: m, day: days - civilMonthStart(y, m) + 1 }
}

// ---- Hijri, Umm al-Qura: table lookup, civil outside it ------------------

function ummAlQuraToDays(y, m, d) {
  var i = (y - UmmAlQura.firstYear) * 12 + (m - 1)
  if (i < 0 || i >= UmmAlQura.monthStarts.length - 1) return civilToDays(y, m, d)
  return UmmAlQura.monthStarts[i] + d - 1
}

function ummAlQuraFromDays(n) {
  var starts = UmmAlQura.monthStarts
  if (n < starts[0] || n >= starts[starts.length - 1]) return civilFromDays(n)
  var lo = 0, hi = starts.length - 2
  while (lo < hi) {
    var mid = (lo + hi + 1) >> 1
    if (starts[mid] <= n) lo = mid
    else hi = mid - 1
  }
  return { year: UmmAlQura.firstYear + floorDiv(lo, 12), month: lo % 12 + 1, day: n - starts[lo] + 1 }
}

// The adjustment shifts the whole calendar by whole days, for places whose
// moon sighting runs a day or two off the computed calendar: +1 shows the
// Hijri date one day later than the table does.
function hijriToDays(y, m, d, options) {
  var base = options.hijriMethod === "civil" ? civilToDays(y, m, d) : ummAlQuraToDays(y, m, d)
  return base - options.hijriAdjust
}

function hijriFromDays(n, options) {
  var shifted = n + options.hijriAdjust
  return options.hijriMethod === "civil" ? civilFromDays(shifted) : ummAlQuraFromDays(shifted)
}

// ---- Persian (Solar Hijri): ICU's 33-year arithmetic cycle ---------------

var PERSIAN_EPOCH = 1948320 - 2440588
var PERSIAN_MONTH_OFFSET = [0, 31, 62, 93, 124, 155, 186, 216, 246, 276, 306, 336]

function persianYearStart(y) { return PERSIAN_EPOCH + 365 * (y - 1) + floorDiv(8 * y + 21, 33) }

function persianToDays(y, m, d) { return persianYearStart(y) + PERSIAN_MONTH_OFFSET[m - 1] + d - 1 }

function persianFromDays(n) {
  var y = 1 + floorDiv(33 * (n - PERSIAN_EPOCH) + 3, 12053)
  var dayOfYear = n - persianYearStart(y)
  var m0 = dayOfYear < 216 ? floorDiv(dayOfYear, 31) : floorDiv(dayOfYear - 6, 30)
  return { year: y, month: m0 + 1, day: dayOfYear - PERSIAN_MONTH_OFFSET[m0] + 1 }
}

// ---- Hebrew: molad and postponements (Dershowitz & Reingold) -------------

// 1 Tishri AM 1 as a Rata Die, and 1970-01-01 as one.
var HEBREW_EPOCH = -1373427 - 719163

var HEBREW_COMMON_MONTHS = ["tishri", "heshvan", "kislev", "tevet", "shevat", "adar",
                            "nisan", "iyar", "sivan", "tamuz", "av", "elul"]
var HEBREW_LEAP_MONTHS = ["tishri", "heshvan", "kislev", "tevet", "shevat", "adar1", "adar2",
                          "nisan", "iyar", "sivan", "tamuz", "av", "elul"]
var HEBREW_FIXED_LENGTH = { tishri: 30, tevet: 29, shevat: 30, adar: 29, adar1: 30, adar2: 29,
                            nisan: 30, iyar: 29, sivan: 30, tamuz: 29, av: 30, elul: 29 }

function hebrewIsLeap(y) { return mod(7 * y + 1, 19) < 7 }

function hebrewElapsedDays(y) {
  var months = floorDiv(235 * y - 234, 19)
  var parts = 12084 + 13753 * months
  var days = 29 * months + floorDiv(parts, 25920)
  return mod(3 * (days + 1), 7) < 3 ? days + 1 : days
}

function hebrewNewYear(y) {
  var ny0 = hebrewElapsedDays(y - 1), ny1 = hebrewElapsedDays(y), ny2 = hebrewElapsedDays(y + 1)
  var correction = ny2 - ny1 === 356 ? 2 : (ny1 - ny0 === 382 ? 1 : 0)
  return HEBREW_EPOCH + ny1 + correction
}

// Per-year layout, cached: the grid asks about the same year dozens of times.
var hebrewYearCache = ({})
var hebrewYearCacheSize = 0

function hebrewYear(y) {
  var cached = hebrewYearCache[y]
  if (cached) return cached
  var start = hebrewNewYear(y)
  var length = hebrewNewYear(y + 1) - start
  var keys = hebrewIsLeap(y) ? HEBREW_LEAP_MONTHS : HEBREW_COMMON_MONTHS
  var starts = []
  var cursor = start
  for (var i = 0; i < keys.length; i++) {
    starts.push(cursor)
    var key = keys[i]
    if (key === "heshvan") cursor += length % 10 === 5 ? 30 : 29
    else if (key === "kislev") cursor += length % 10 === 3 ? 29 : 30
    else cursor += HEBREW_FIXED_LENGTH[key]
  }
  if (hebrewYearCacheSize > 64) { hebrewYearCache = ({}); hebrewYearCacheSize = 0 }
  hebrewYearCacheSize++
  return (hebrewYearCache[y] = { start: start, end: start + length, keys: keys, starts: starts })
}

function hebrewToDays(y, m, d) { return hebrewYear(y).starts[m - 1] + d - 1 }

function hebrewFromDays(n) {
  var y = floorDiv(n - HEBREW_EPOCH, 365.2468) + 1
  while (hebrewYear(y).end <= n) y++
  while (hebrewYear(y).start > n) y--
  var starts = hebrewYear(y).starts
  var m = starts.length
  while (starts[m - 1] > n) m--
  return { year: y, month: m, day: n - starts[m - 1] + 1 }
}

// ---- One interface over all of them -------------------------------------

function toDays(id, y, m, d, options) {
  switch (id) {
  case "hijri": return hijriToDays(y, m, d, options)
  case "persian": return persianToDays(y, m, d)
  case "hebrew": return hebrewToDays(y, m, d)
  default: return gregorianToDays(y, m, d)
  }
}

function fromDays(id, n, options) {
  switch (id) {
  case "hijri": return hijriFromDays(n, options)
  case "persian": return persianFromDays(n)
  case "hebrew": return hebrewFromDays(n)
  default: return gregorianFromDays(n)
  }
}

function monthsInYear(id, y) {
  return id === "hebrew" && hebrewIsLeap(y) ? 13 : 12
}

function addMonths(id, y, m, delta) {
  var year = y, month = m + delta
  while (month < 1) { year--; month += monthsInYear(id, year) }
  while (month > monthsInYear(id, year)) { month -= monthsInYear(id, year); year++ }
  return { year: year, month: month }
}

function monthStart(id, y, m, options) { return toDays(id, y, m, 1, options) }

function monthLength(id, y, m, options) {
  var next = addMonths(id, y, m, 1)
  return monthStart(id, next.year, next.month, options) - monthStart(id, y, m, options)
}

function yearStart(id, y, options) { return toDays(id, y, 1, 1, options) }

// The same named month in another year: only Hebrew needs care, since a
// leap year slots Adar I in ahead of the rest.
function sameMonthInYear(id, y, m, targetYear) {
  if (id !== "hebrew") return Math.min(m, monthsInYear(id, targetYear))
  var key = hebrewYear(y).keys[m - 1]
  var keys = hebrewYear(targetYear).keys
  if (keys.indexOf(key) < 0) key = key === "adar" ? "adar2" : "adar"
  return keys.indexOf(key) + 1
}

// Which Hebrew month a month number is in that year: "adar1" in a leap
// year is the month "adar" is in a common one.
function hebrewMonthKey(y, m) { return hebrewYear(y).keys[m - 1] }

// ---- Weeks and the month grid -------------------------------------------

function weekdayOfDays(n) { return mod(n + 4, 7) }  // 1970-01-01 was a Thursday

function daysForLocalDate(date) {
  return gregorianToDays(date.getFullYear(), date.getMonth() + 1, date.getDate())
}

// ISO-8601 week of the week holding day n.
function isoWeekOfDays(n) {
  var thursday = n - mod(n + 3, 7) + 3
  var jan1 = gregorianToDays(gregorianFromDays(thursday).year, 1, 1)
  return floorDiv(thursday - jan1, 7) + 1
}

// Six rows of seven days covering one month of the primary calendar, each
// day also given in the secondary calendar (or null for none). Rows are
// numbered by ISO week, which every row has exactly one Thursday to name.
function monthGrid(primary, y, m, weekStart, todayDays, secondary, options) {
  var first = monthStart(primary, y, m, options)
  var cursor = first - mod(weekdayOfDays(first) - weekStart, 7)
  var weeks = []
  for (var w = 0; w < 6; w++) {
    var days = []
    var week = 0
    for (var d = 0; d < 7; d++, cursor++) {
      var weekday = weekdayOfDays(cursor)
      var date = fromDays(primary, cursor, options)
      if (weekday === 4) week = isoWeekOfDays(cursor)
      days.push({
        key: cursor,
        year: date.year,
        month: date.month,
        day: date.day,
        weekday: weekday,
        inMonth: date.year === y && date.month === m,
        weekend: weekday === 0 || weekday === 6,
        today: cursor === todayDays,
        secondary: secondary === "none" ? null : fromDays(secondary, cursor, options)
      })
    }
    weeks.push({ week: week, days: days })
  }
  return weeks
}

if (typeof module !== "undefined") {
  module.exports = {
    IDS: IDS, SECONDARY_IDS: SECONDARY_IDS,
    normalizedId: normalizedId, normalizedOptions: normalizedOptions, nextSecondary: nextSecondary,
    toDays: toDays, fromDays: fromDays, monthsInYear: monthsInYear, addMonths: addMonths,
    monthStart: monthStart, monthLength: monthLength, yearStart: yearStart,
    sameMonthInYear: sameMonthInYear, hebrewMonthKey: hebrewMonthKey,
    weekdayOfDays: weekdayOfDays, daysForLocalDate: daysForLocalDate,
    isoWeekOfDays: isoWeekOfDays, monthGrid: monthGrid
  }
}
