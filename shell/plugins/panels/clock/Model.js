// Pure date and format math for the clock widget and its calendar panel.
// Everything here is locale- and Qt-free so it can be unit tested under node
// (test/shell.d/clock-test.sh); the QML owns month/weekday naming through
// Qt.locale().

var MS_PER_DAY = 86400000

// Weekday indices match both JS Date.getDay() and QML's Locale.Sunday…
// Locale.Saturday, so a locale's firstDayOfWeek can be passed straight in.
var WEEKDAY_NAMES = ["sunday", "monday", "tuesday", "wednesday", "thursday", "friday", "saturday"]

// ---- Bar label formats. Right-clicking the clock walks these in order and
//      writes the result back to shell.json, so the label the bar shows and
//      the format the config stores are always the same thing.
//
// The locale-shaped time presets are each followed by their 12-hour twin, so
// the walk from a 24-hour label to the same label in AM/PM is a single right
// click rather than a lap of the ring. The ISO preset is deliberately left
// without one: ISO 8601 writes time on a 24-hour clock, so an AM/PM variant
// would contradict the only thing that format is for.
var CLOCK_FORMATS = [
  "dddd HH:mm",
  "dddd h:mm AP",
  "dddd HH:mm:ss",
  "dddd h:mm:ss AP",
  "HH:mm",
  "h:mm AP",
  "ddd d MMM HH:mm",
  "ddd d MMM h:mm AP",
  "d MMMM 'W'ww yyyy",
  "yyyy-MM-dd HH:mm"
]

// Vertical bars have room for a few stacked lines and nothing else, so the
// ring stays short. AM/PM costs a fourth line, which is why only the plain
// time carries it here.
var VERTICAL_CLOCK_FORMATS = [
  "HH\n—\nmm",
  "h\n—\nmm\nAP",
  "dd\nMMM\n'W'ww\n''yy",
  "HH\nmm"
]

// Whether a format prints seconds, so the widget can tick once a second only
// for the formats that show them. Quoted literals go first: the s in a 'Sat'
// is text rather than a token, and an opening quote with no closing one runs
// to the end of the format the way Qt reads it. Timezone blocks ({UTC:HH:mm})
// are unpacked first so only their inner format is inspected.
function clockNeedsSeconds(format) {
  var segments = splitClockFormatSegments(format)
  for (var i = 0; i < segments.length; i++) {
    if (/s/.test(segments[i].format.replace(/'[^']*'?/g, ""))) return true
  }
  return false
}

// Parse a fixed UTC offset specifier for an embedded timezone block:
// "UTC", "Z", "UTC+9", "UTC-5", "UTC+5:30", "UTC+0530", "+9", "-05:00", etc.
// Returns minutes east of UTC in [-720, +840], or null when invalid.
function parseFixedZoneOffset(spec) {
  var text = String(spec === undefined || spec === null ? "" : spec)
  if (text === "UTC" || text === "Z") return 0
  var match = /^(?:UTC)?([+-])(?:(\d{1,2}):(\d{2})|(\d{2})(\d{2})|(\d{1,2}))$/.exec(text)
  if (!match) return null
  var hours = parseInt(match[2] || match[4] || match[6], 10)
  var minutes = parseInt(match[3] || match[5] || "0", 10)
  if (minutes >= 60) return null
  var total = hours * 60 + minutes
  var maxMinutes = match[1] === "-" ? 12 * 60 : 14 * 60
  if (total > maxMinutes) return null
  if (total === 0) return 0
  return match[1] === "-" ? -total : total
}

// Safe IANA zone id: must contain at least one slash (e.g. America/New_York,
// US/Eastern, Asia/Tokyo, Etc/GMT+5) and no path traversal or shell metachars.
function isIanaZoneName(spec) {
  var text = String(spec === undefined || spec === null ? "" : spec)
  if (text.indexOf("..") !== -1) return false
  return /^[A-Za-z][A-Za-z0-9_+-]*(?:\/[A-Za-z0-9_+-]+)+$/.test(text)
}

// Split a format string into local, fixed-offset, and IANA timezone segments.
// Unquoted `{<zone>:<qt-format>}` blocks (e.g. `{UTC:HHmm}`, `{UTC+9:HH:mm}`,
// `{-5:h:mm AP}`, `{America/New_York:h:mm AP}`) become zone segments; quoted
// literals ('...') and unrecognized, unclosed, or nested braces stay in the
// local segment as-is.
function splitClockFormatSegments(format) {
  var text = String(format === undefined || format === null ? "" : format)
  var segments = []
  var local = ""
  var inQuote = false
  var i = 0

  while (i < text.length) {
    var ch = text.charAt(i)
    if (ch === "'") {
      if (i + 1 < text.length && text.charAt(i + 1) === "'") {
        local += "''"
        i += 2
        continue
      }
      inQuote = !inQuote
      local += ch
      i++
      continue
    }
    if (!inQuote && ch === "{") {
      var close = findClosingBrace(text, i + 1)
      if (close !== -1) {
        var inner = text.slice(i + 1, close)
        var raw = text.slice(i, close + 1)
        // A bare offset like `{UTC+05:30}` without `:format` must stay literal
        // rather than backtracking to `UTC+05` with format `30`.
        if (parseFixedZoneOffset(inner) === null) {
          var fixedBlock = /^(Z|UTC(?:[+-](?:\d{1,2}:\d{2}|\d{4}|\d{1,2}))?|[+-](?:\d{1,2}:\d{2}|\d{4}|\d{1,2})):([\s\S]+)$/.exec(inner)
          if (fixedBlock) {
            var offset = parseFixedZoneOffset(fixedBlock[1])
            if (offset !== null) {
              if (local !== "") {
                segments.push({ zone: null, offsetMinutes: null, format: local, raw: local })
                local = ""
              }
              segments.push({ zone: null, offsetMinutes: offset, format: fixedBlock[2], raw: raw })
              i = close + 1
              continue
            }
          }
          var ianaBlock = /^([A-Za-z][A-Za-z0-9_+-]*(?:\/[A-Za-z0-9_+-]+)+):([\s\S]+)$/.exec(inner)
          if (ianaBlock && isIanaZoneName(ianaBlock[1])) {
            if (local !== "") {
              segments.push({ zone: null, offsetMinutes: null, format: local, raw: local })
              local = ""
            }
            segments.push({ zone: ianaBlock[1], offsetMinutes: null, format: ianaBlock[2], raw: raw })
            i = close + 1
            continue
          }
        }
      }
    }
    local += ch
    i++
  }

  if (local !== "" || segments.length === 0) {
    segments.push({ zone: null, offsetMinutes: null, format: local, raw: local })
  }
  return segments
}

// Unique IANA zone names referenced by parsed format segments.
function clockIanaZones(segments) {
  var zones = []
  var list = segments || []
  for (var i = 0; i < list.length; i++) {
    var z = list[i] && list[i].zone
    if (z && zones.indexOf(z) === -1) zones.push(z)
  }
  return zones
}

function findClosingBrace(text, start) {
  var inQuote = false
  for (var i = start; i < text.length; i++) {
    var ch = text.charAt(i)
    if (ch === "'") {
      if (i + 1 < text.length && text.charAt(i + 1) === "'") {
        i++
        continue
      }
      inQuote = !inQuote
    } else if (!inQuote && ch === "{") {
      return -1
    } else if (!inQuote && ch === "}") {
      return i
    }
  }
  return -1
}

// Replace matches only outside single-quoted Qt literals ('...'), preserving
// Qt's `''` escaped apostrophe both inside and outside quotes.
function replaceUnquoted(format, pattern, replacer) {
  var text = String(format === undefined || format === null ? "" : format)
  var out = ""
  var unquoted = ""
  var inQuote = false
  var i = 0

  while (i < text.length) {
    var ch = text.charAt(i)
    if (ch === "'") {
      if (i + 1 < text.length && text.charAt(i + 1) === "'") {
        if (inQuote) {
          out += "''"
        } else {
          if (unquoted !== "") { out += unquoted.replace(pattern, replacer); unquoted = "" }
          out += "''"
        }
        i += 2
        continue
      }
      if (!inQuote && unquoted !== "") {
        out += unquoted.replace(pattern, replacer)
        unquoted = ""
      }
      inQuote = !inQuote
      out += "'"
      i++
      continue
    }
    if (inQuote) out += ch
    else unquoted += ch
    i++
  }

  if (unquoted !== "") out += unquoted.replace(pattern, replacer)
  return out
}

// Wall-clock date components for `date` in a fixed offset (minutes east of UTC),
// or in local time when `offsetMinutes` is null.
function wallClockParts(date, offsetMinutes) {
  if (offsetMinutes === null || offsetMinutes === undefined) {
    return {
      year: date.getFullYear(),
      month: date.getMonth(),
      day: date.getDate(),
      hours: date.getHours(),
      minutes: date.getMinutes(),
      seconds: date.getSeconds(),
      ms: date.getMilliseconds()
    }
  }
  var shifted = new Date(date.getTime() + offsetMinutes * 60000)
  return {
    year: shifted.getUTCFullYear(),
    month: shifted.getUTCMonth(),
    day: shifted.getUTCDate(),
    hours: shifted.getUTCHours(),
    minutes: shifted.getUTCMinutes(),
    seconds: shifted.getUTCSeconds(),
    ms: shifted.getUTCMilliseconds()
  }
}

function fixedZoneAbbreviation(offsetMinutes) {
  if (offsetMinutes === 0) return "UTC"
  var sign = offsetMinutes < 0 ? "-" : "+"
  var abs = Math.abs(offsetMinutes)
  var hours = Math.floor(abs / 60)
  var minutes = abs % 60
  return "UTC" + sign + hours + (minutes > 0 ? ":" + pad2(minutes) : "")
}

function formatOffsetToken(offsetMinutes, withColon) {
  var sign = offsetMinutes < 0 ? "-" : "+"
  var abs = Math.abs(offsetMinutes)
  var hours = pad2(Math.floor(abs / 60))
  var minutes = pad2(abs % 60)
  return sign + hours + (withColon ? ":" : "") + minutes
}

// Substitute unquoted Qt timezone tokens (t, tt, ttt, tttt) with Qt-quoted
// literals using Qt's quote state machine so escaped apostrophes (`''`) inside
// or adjacent to quoted runs are preserved intact.
function replaceZoneTokens(format, abbr, longName, offsetMinutes, localizeDigits) {
  var text = String(format === undefined || format === null ? "" : format)
  if (!/t/.test(text.replace(/'[^']*'?/g, ""))) return text
  var localize = typeof localizeDigits === "function" ? localizeDigits : function(s) { return s }

  var out = ""
  var inQuote = false
  var outQuoted = false
  var i = 0

  var emitQuoted = function(literal) {
    if (literal === "") return
    if (!outQuoted) { out += "'"; outQuoted = true }
    out += String(literal).replace(/'/g, "''")
  }
  var emitUnquoted = function(ch) {
    if (outQuoted) { out += "'"; outQuoted = false }
    out += ch
  }

  while (i < text.length) {
    var ch = text.charAt(i)
    if (ch === "'") {
      if (i + 1 < text.length && text.charAt(i + 1) === "'") {
        // Qt escaped apostrophe: stays valid both inside and outside quotes.
        out += "''"
        i += 2
        continue
      }
      inQuote = !inQuote
      i++
      continue
    }
    if (inQuote) {
      if (!outQuoted) { out += "'"; outQuoted = true }
      out += ch
      i++
      continue
    }
    if (ch === "t") {
      var run = 1
      while (run < 4 && i + run < text.length && text.charAt(i + run) === "t") run++
      if (run === 4) emitQuoted(longName)
      else if (run === 3) emitQuoted(localize(formatOffsetToken(offsetMinutes, true)))
      else if (run === 2) emitQuoted(localize(formatOffsetToken(offsetMinutes, false)))
      else emitQuoted(abbr)
      i += run
      continue
    }
    emitUnquoted(ch)
    i++
  }

  if (outQuoted) out += "'"
  return out
}

// Splice pre-formatted non-local segment outputs back into a single local Qt
// format string so split local segments (e.g. `h {UTC:HH} AP`) keep their
// shared 12-hour AM/PM context, while preserving Qt's `''` apostrophe escapes.
function composeLocalFormat(segments, resolvedTexts) {
  var out = ""
  var outQuoted = false

  var emitQuoted = function(literal) {
    if (literal === "") return
    if (!outQuoted) { out += "'"; outQuoted = true }
    out += String(literal).replace(/'/g, "''")
  }
  var emitLocalPart = function(text) {
    var inQuote = false
    var i = 0
    while (i < text.length) {
      var ch = text.charAt(i)
      if (ch === "'") {
        if (i + 1 < text.length && text.charAt(i + 1) === "'") {
          out += "''"
          i += 2
          continue
        }
        inQuote = !inQuote
        i++
        continue
      }
      if (inQuote) {
        if (!outQuoted) { out += "'"; outQuoted = true }
        out += ch
      } else {
        if (outQuoted) { out += "'"; outQuoted = false }
        out += ch
      }
      i++
    }
  }

  for (var s = 0; s < segments.length; s++) {
    var seg = segments[s]
    if (seg.zone === null && seg.offsetMinutes === null) {
      emitLocalPart(seg.format)
    } else {
      emitQuoted(resolvedTexts[s] === undefined || resolvedTexts[s] === null ? "" : String(resolvedTexts[s]))
    }
  }

  if (outQuoted) out += "'"
  return out
}

// Build a local Date and Qt format string for one segment. Handles the `ww`
// ISO week token outside quotes, resolves IANA zones from `zoneOffsets`,
// substitutes Qt's `t`/`tt`/`ttt`/`tttt` tokens for non-local zones, and
// guards against host local DST spring-forward gaps (including 30m, 1h, and 2h).
function prepareClockSegment(segment, date, localizeDigits, zoneOffsets, zoneAbbreviations) {
  var offsetMinutes = segment.offsetMinutes
  if (segment.zone) {
    var hasEntry = zoneOffsets && Object.prototype.hasOwnProperty.call(zoneOffsets, segment.zone)
    if (!hasEntry) {
      return { date: date, format: "", pending: true, invalid: false }
    }
    var resolved = zoneOffsets[segment.zone]
    if (typeof resolved !== "number" || !isFinite(resolved)) {
      return { date: date, format: "", pending: false, invalid: true, literal: segment.raw || "" }
    }
    offsetMinutes = resolved
  }

  var localize = typeof localizeDigits === "function" ? localizeDigits : function(s) { return s }
  var parts = wallClockParts(date, offsetMinutes)
  var week = localize(isoWeekLiteral(parts.year, parts.month, parts.day))
  var fmt = replaceUnquoted(segment.format, /ww/g, week)

  if (offsetMinutes === null || offsetMinutes === undefined) {
    return { date: date, format: fmt, pending: false, invalid: false }
  }

  var abbr = segment.zone && zoneAbbreviations && zoneAbbreviations[segment.zone]
    ? zoneAbbreviations[segment.zone]
    : fixedZoneAbbreviation(offsetMinutes)
  var longName = segment.zone || abbr
  fmt = replaceZoneTokens(fmt, abbr, longName, offsetMinutes, localize)

  var wallDate = new Date(parts.year, parts.month, parts.day, parts.hours, parts.minutes, parts.seconds, parts.ms)
  if (wallDate.getHours() !== parts.hours || wallDate.getMinutes() !== parts.minutes || wallDate.getDate() !== parts.day) {
    // Host local DST spring-forward skipped this wall time. Step to a mid-half-day
    // hour (6 AM or 6 PM) on the same date so 30m, 1h, and 2h gaps are all avoided
    // while date/weekday/AM-PM stay right, and fill hour specifiers directly.
    var safeHour = parts.hours < 12 ? 6 : 18
    wallDate = new Date(parts.year, parts.month, parts.day, safeHour, parts.minutes, parts.seconds, parts.ms)
    var hasAmPm = /[aA]/.test(fmt.replace(/'[^']*'?/g, ""))
    var hour12 = parts.hours % 12 || 12
    fmt = replaceUnquoted(fmt, /HH|H|hh|h/g, function(token) {
      var val = (token.charAt(0) === "h" && hasAmPm) ? hour12 : parts.hours
      return localize(token.length === 2 ? pad2(val) : String(val))
    })
  }
  return { date: wallDate, format: fmt, pending: false, invalid: false }
}

// Render a full clock label from parsed segments using `formatDate(date, fmt)`.
// Non-local segments are formatted in their own zone first and spliced into a
// single local format call so split local segments keep 12-hour AM/PM context.
function formatClockDisplay(segments, date, formatDate, localizeDigits, zoneOffsets, zoneAbbreviations) {
  if (segments.length === 1 && segments[0].zone === null && segments[0].offsetMinutes === null) {
    var single = prepareClockSegment(segments[0], date, localizeDigits, null, null)
    return formatDate(single.date, single.format)
  }

  var resolvedTexts = []
  for (var i = 0; i < segments.length; i++) {
    var seg = segments[i]
    if (seg.zone === null && seg.offsetMinutes === null) {
      resolvedTexts.push("")
      continue
    }
    var prepared = prepareClockSegment(seg, date, localizeDigits, zoneOffsets, zoneAbbreviations)
    if (prepared.invalid) resolvedTexts.push(prepared.literal)
    else if (prepared.pending) resolvedTexts.push("")
    else resolvedTexts.push(formatDate(prepared.date, prepared.format))
  }

  var localFormat = composeLocalFormat(segments, resolvedTexts)
  var localPrepared = prepareClockSegment({ zone: null, offsetMinutes: null, format: localFormat }, date, localizeDigits, null, null)
  return formatDate(localPrepared.date, localPrepared.format)
}

function clockFormats(vertical) {
  return vertical ? VERTICAL_CLOCK_FORMATS.slice() : CLOCK_FORMATS.slice()
}

// The presets in a fixed order, plus the configured alternate and current
// format when they are something else. The order must not depend on which
// entry is current: cycling writes the result back to shell.json, and a ring
// that reshuffled itself around the current value would bounce between two
// entries instead of walking.
function clockFormatRing(configured, configuredAlt, presets) {
  var ring = []
  var candidates = (presets || []).concat([configuredAlt, configured])
  for (var i = 0; i < candidates.length; i++) {
    var format = String(candidates[i] === undefined || candidates[i] === null ? "" : candidates[i])
    if (format === "" || ring.indexOf(format) !== -1) continue
    ring.push(format)
  }
  return ring.length > 0 ? ring : ["HH:mm"]
}

// Next entry after `current`. An unknown current format (a hand-written one
// that is not in the ring) starts the walk at the top.
function nextClockFormat(ring, current) {
  if (!ring || ring.length === 0) return ""
  var index = ring.indexOf(String(current === undefined || current === null ? "" : current))
  return ring[(index + 1) % ring.length]
}

// Two-digit ISO week, substituted into a format's 'ww' token before Qt
// formats it -- Qt has no ISO week specifier of its own.
function isoWeekLiteral(year, month, day) {
  return pad2(isoWeek(year, month, day))
}

function pad2(value) {
  var n = Number(value)
  return (n < 10 ? "0" : "") + n
}

// Stable "yyyy-MM-dd" identity for a day, so a grid cell can be compared
// against today without dragging Date objects through bindings.
function dateKey(year, month, day) {
  return year + "-" + pad2(Number(month) + 1) + "-" + pad2(day)
}

function keyForDate(date) {
  return dateKey(date.getFullYear(), date.getMonth(), date.getDate())
}

function coerceWeekStart(value) {
  if (value === undefined || value === null) return null
  if (typeof value === "number")
    return isFinite(value) ? ((Math.round(value) % 7) + 7) % 7 : null

  var text = String(value).replace(/^\s+|\s+$/g, "").toLowerCase()
  if (text === "") return null

  for (var i = 0; i < WEEKDAY_NAMES.length; i++)
    if (WEEKDAY_NAMES[i] === text || WEEKDAY_NAMES[i].substr(0, 3) === text) return i

  var parsed = parseInt(text, 10)
  return isFinite(parsed) ? ((parsed % 7) + 7) % 7 : null
}

// Configured week start, falling back to the locale's own first day when
// the setting is missing or nonsense.
function normalizedWeekStart(value, fallback) {
  var configured = coerceWeekStart(value)
  if (configured !== null) return configured
  var fallbackStart = coerceWeekStart(fallback)
  return fallbackStart === null ? 1 : fallbackStart
}

function weekStartSettingName(index) {
  return WEEKDAY_NAMES[normalizedWeekStart(index, 1)]
}

// The toggle flips between the two conventions people actually switch
// between. A calendar configured to any other start (Saturday, say) is
// shown as-is and lands on Monday the first time it is toggled.
function toggledWeekStart(index) {
  return normalizedWeekStart(index, 1) === 1 ? 0 : 1
}

function weekdayOrder(weekStart) {
  var start = normalizedWeekStart(weekStart, 1)
  var out = []
  for (var i = 0; i < 7; i++) out.push((start + i) % 7)
  return out
}

// ISO-8601 week number: the week owning the Thursday of that date's
// Monday-based week. Mirrors the clock widget's 'ww' format token.
function isoWeek(year, month, day) {
  var date = new Date(Date.UTC(year, month, day))
  var weekday = date.getUTCDay() || 7
  date.setUTCDate(date.getUTCDate() + 4 - weekday)
  var yearStart = new Date(Date.UTC(date.getUTCFullYear(), 0, 1))
  return Math.ceil(((date.getTime() - yearStart.getTime()) / MS_PER_DAY + 1) / 7)
}

function dayOfYear(year, month, day) {
  return Math.round((Date.UTC(year, month, day) - Date.UTC(year, 0, 1)) / MS_PER_DAY) + 1
}

function daysInYear(year) {
  return dayOfYear(year, 11, 31)
}

// Share of the year already behind you: whole days completed over days in
// the year, so January 1 reads 0% and December 31 reads 100%.
function yearProgress(year, month, day) {
  var total = daysInYear(year)
  if (total <= 0) return 0
  return Math.max(0, Math.min(1, (dayOfYear(year, month, day) - 1) / total))
}

function yearProgressPercent(year, month, day) {
  return Math.round(yearProgress(year, month, day) * 100)
}

// Memento mori. The default span is a round number rather than anything from
// an actuarial table: the point of the bar is the reminder, not the
// arithmetic, and whoever wants a different number can say so.
var DEFAULT_LIFE_EXPECTANCY = 90

// A birth year rather than an age, so the bar keeps counting on its own
// instead of going stale the moment it is entered. 0 means "not set", which
// is also what a blank, malformed, future, or implausibly distant year means.
function parseBirthYear(value, currentYear) {
  var now = Math.round(Number(currentYear))
  if (!isFinite(now)) return 0
  var text = String(value === undefined || value === null ? "" : value).replace(/^\s+|\s+$/g, "")
  if (!/^\d{4}$/.test(text)) return 0
  var year = parseInt(text, 10)
  if (!isFinite(year) || year > now || year < now - 120) return 0
  return year
}

// Whole years, the way people say their age: born in 1979 makes you 47 for
// all of 2026, whichever side of your birthday today falls.
function ageFromBirthYear(birthYear, currentYear) {
  var born = parseBirthYear(birthYear, currentYear)
  if (born <= 0) return 0
  return Math.round(Number(currentYear)) - born
}

// 0 means "not set", which is also what a blank, negative, fractional, or
// absurd entry means — the life bar simply stays hidden.
function parseAge(value) {
  var text = String(value === undefined || value === null ? "" : value).replace(/^\s+|\s+$/g, "")
  if (!/^\d+$/.test(text)) return 0
  var years = parseInt(text, 10)
  if (!isFinite(years) || years <= 0 || years > 120) return 0
  return years
}

// Unset or nonsense falls back to the default rather than to zero, so the
// bar always has something to measure against.
function parseLifeExpectancy(value) {
  var text = String(value === undefined || value === null ? "" : value).replace(/^\s+|\s+$/g, "")
  if (!/^\d+$/.test(text)) return DEFAULT_LIFE_EXPECTANCY
  var years = parseInt(text, 10)
  if (!isFinite(years) || years <= 0 || years > 150) return DEFAULT_LIFE_EXPECTANCY
  return years
}

function lifeProgress(age, expectancy) {
  var years = parseAge(age)
  var span = parseLifeExpectancy(expectancy)
  if (years <= 0 || span <= 0) return 0
  return Math.max(0, Math.min(1, years / span))
}

function lifeProgressPercent(age, expectancy) {
  return Math.round(lifeProgress(age, expectancy) * 100)
}

// Always six rows of seven days. A fixed grid keeps the popup exactly the
// same height in every month, so stepping through the year never makes the
// panel jump under the pointer.
//
// Walked in UTC, where every day is 24 hours long. A local-midnight cursor has
// to be resolved by the engine in zones that start DST at 00:00 -- Chile every
// September, Cuba every March -- and V4 resolves the missing midnight backward
// onto the previous day while V8 resolves it forward, so the local walk repeats
// a date in the shell and not under the tests. A grid of civil dates never
// needed a wall clock in the first place.
function monthGrid(year, month, weekStart, todayKey) {
  var start = normalizedWeekStart(weekStart, 1)
  var leading = (new Date(Date.UTC(year, month, 1)).getUTCDay() - start + 7) % 7
  var cursor = new Date(Date.UTC(year, month, 1 - leading))
  var today = String(todayKey || "")
  var weeks = []

  for (var w = 0; w < 6; w++) {
    var days = []
    var thursday = null
    for (var d = 0; d < 7; d++) {
      var cellYear = cursor.getUTCFullYear()
      var cellMonth = cursor.getUTCMonth()
      var cellDay = cursor.getUTCDate()
      var weekday = cursor.getUTCDay()
      var key = dateKey(cellYear, cellMonth, cellDay)
      if (weekday === 4) thursday = { year: cellYear, month: cellMonth, day: cellDay }
      days.push({
        key: key,
        year: cellYear,
        month: cellMonth,
        day: cellDay,
        weekday: weekday,
        inMonth: cellMonth === month && cellYear === year,
        weekend: weekday === 0 || weekday === 6,
        today: key === today
      })
      cursor.setUTCDate(cursor.getUTCDate() + 1)
    }
    // Number every row by the ISO week owning its Thursday. That is the
    // definition itself for Monday-start weeks, and the only answer that
    // stays stable for the other starts, where a row straddles two ISO
    // weeks but shares all of Monday through Thursday with one of them.
    var anchor = thursday || days[0]
    weeks.push({
      week: isoWeek(anchor.year, anchor.month, anchor.day),
      days: days
    })
  }
  return weeks
}

// Milliseconds from nowMs to the next whole step (1000 or 60000), always in
// (0, step]. Counted on the epoch clock: local wall time repeats an hour when
// daylight saving ends, and a whole local minute starts on a whole epoch one.
function msUntilNextTick(nowMs, step) {
  return step - nowMs % step
}

// UTC for the same reason as the grid: the month is read back off the date, so
// a first of the month that has no local midnight would step into the wrong one.
function stepMonth(year, month, delta) {
  var target = new Date(Date.UTC(year, Number(month) + Number(delta), 1))
  return { year: target.getUTCFullYear(), month: target.getUTCMonth() }
}

if (typeof module !== "undefined") {
  module.exports = {
    msUntilNextTick: msUntilNextTick,
    dateKey: dateKey,
    keyForDate: keyForDate,
    normalizedWeekStart: normalizedWeekStart,
    weekStartSettingName: weekStartSettingName,
    toggledWeekStart: toggledWeekStart,
    weekdayOrder: weekdayOrder,
    isoWeek: isoWeek,
    dayOfYear: dayOfYear,
    daysInYear: daysInYear,
    yearProgress: yearProgress,
    yearProgressPercent: yearProgressPercent,
    parseAge: parseAge,
    parseBirthYear: parseBirthYear,
    ageFromBirthYear: ageFromBirthYear,
    parseLifeExpectancy: parseLifeExpectancy,
    lifeProgress: lifeProgress,
    lifeProgressPercent: lifeProgressPercent,
    monthGrid: monthGrid,
    stepMonth: stepMonth,
    clockFormats: clockFormats,
    clockNeedsSeconds: clockNeedsSeconds,
    clockFormatRing: clockFormatRing,
    nextClockFormat: nextClockFormat,
    isoWeekLiteral: isoWeekLiteral,
    parseFixedZoneOffset: parseFixedZoneOffset,
    isIanaZoneName: isIanaZoneName,
    splitClockFormatSegments: splitClockFormatSegments,
    clockIanaZones: clockIanaZones,
    replaceUnquoted: replaceUnquoted,
    composeLocalFormat: composeLocalFormat,
    prepareClockSegment: prepareClockSegment,
    formatClockDisplay: formatClockDisplay
  }
}
