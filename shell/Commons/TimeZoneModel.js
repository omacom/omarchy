// Pure IANA timezone offset probing and DST-transition parsing for TimeZone.qml.
// Kept Qt-free so it can be unit tested under node (test/shell.d/clock-test.sh).

var MONTHS = {
  Jan: 0, Feb: 1, Mar: 2, Apr: 3, May: 4, Jun: 5,
  Jul: 6, Aug: 7, Sep: 8, Oct: 9, Nov: 10, Dec: 11
}

// Safe IANA zone id: must contain at least one slash (e.g. America/New_York,
// US/Eastern, Asia/Tokyo, Etc/GMT+5) and no path traversal or shell metachars.
function isIanaZoneName(spec) {
  var text = String(spec === undefined || spec === null ? "" : spec)
  if (text.indexOf("..") !== -1) return false
  return /^[A-Za-z][A-Za-z0-9_+-]*(?:\/[A-Za-z0-9_+-]+)+$/.test(text)
}

// Parse "+0530" / "-0500" from `date +%z` into minutes east of UTC, or null.
function parseOffsetHHMM(text) {
  var match = /^([+-])(\d{2})(\d{2})$/.exec(String(text === undefined || text === null ? "" : text).trim())
  if (!match) return null
  var hours = parseInt(match[2], 10)
  var minutes = parseInt(match[3], 10)
  if (minutes >= 60) return null
  var total = hours * 60 + minutes
  var maxMinutes = match[1] === "-" ? 12 * 60 : 14 * 60
  if (total > maxMinutes) return null
  if (total === 0) return 0
  return match[1] === "-" ? -total : total
}

// One-shot command that prints the current offset and abbreviation
// (`NOW|<zone>|±HHMM|<abbr>`) plus zdump transitions for [year, year + 2) for
// each valid zone under /usr/share/zoneinfo. Zone names are passed as argv,
// never interpolated into script text.
function probeCommand(zones, year) {
  var valid = []
  var list = zones || []
  for (var i = 0; i < list.length; i++) {
    var z = String(list[i])
    if (isIanaZoneName(z) && valid.indexOf(z) === -1) valid.push(z)
  }
  var startYear = Number(year)
  if (!isFinite(startYear) || startYear < 1970) startYear = new Date().getUTCFullYear()
  startYear = Math.trunc(startYear)
  var endYear = startYear + 2
  var script =
    'start="$1"; end="$2"; shift 2; ' +
    'tzdir="${TZDIR:-/usr/share/zoneinfo}"; ' +
    'for z in "$@"; do ' +
    '  [[ -f $tzdir/$z ]] || continue; ' +
    '  printf \'NOW|%s|%s\\n\' "$z" "$(LC_ALL=C TZ="$z" date \'+%z|%Z\')"; ' +
    '  LC_ALL=C zdump -v -c "$start,$end" "$z" 2>/dev/null || true; ' +
    'done'
  return ["bash", "-c", script, "bash", String(startYear), String(endYear)].concat(valid)
}

// Parse the combined `date` + `zdump -v` probe output into:
//   { offsets: { zone: minutesEast }, abbreviations: { zone: abbr },
//     transitions: { zone: nextUtcMs }, nextTransitionMs: number }
// `sampleMs` should be captured before launching the probe so a transition
// that occurs while the probe is running is still detected as expired.
function parseProbeOutput(text, sampleMs) {
  var offsets = {}
  var abbreviations = {}
  var transitions = {}
  var lines = String(text === undefined || text === null ? "" : text).split(/\r?\n/)
  var sample = Number(sampleMs)
  if (!isFinite(sample)) sample = Date.now()

  for (var i = 0; i < lines.length; i++) {
    var line = lines[i].trim()
    if (line.indexOf("NOW|") !== 0) continue
    var parts = line.split("|")
    if (parts.length < 3 || parts.length > 4) continue
    var offset = parseOffsetHHMM(parts[2])
    if (offset !== null && isIanaZoneName(parts[1])) {
      offsets[parts[1]] = offset
      transitions[parts[1]] = Infinity
      if (parts.length === 4 && parts[3] !== "") abbreviations[parts[1]] = parts[3]
    }
  }

  var zdumpPattern = /^(\S+)\s+\w+\s+([A-Z][a-z]{2})\s+(\d{1,2})\s+(\d{2}):(\d{2}):(\d{2})\s+(\d{4})\s+UT\s+=.*\s(\S+)\s+isdst=\d+\s+gmtoff=(-?\d+)\b/
  for (var j = 0; j < lines.length; j++) {
    var m = zdumpPattern.exec(lines[j].trim())
    if (!m) continue
    var zone = m[1]
    if (!Object.prototype.hasOwnProperty.call(offsets, zone)) continue
    var month = MONTHS[m[2]]
    if (month === undefined) continue
    var utcMs = Date.UTC(
      parseInt(m[7], 10),
      month,
      parseInt(m[3], 10),
      parseInt(m[4], 10),
      parseInt(m[5], 10),
      parseInt(m[6], 10)
    )
    if (utcMs <= sample) continue
    var newAbbr = m[8]
    var newOffset = Math.round(parseInt(m[9], 10) / 60)
    var abbrChanged = Object.prototype.hasOwnProperty.call(abbreviations, zone) && newAbbr !== abbreviations[zone]
    if (newOffset === offsets[zone] && !abbrChanged) continue
    if (utcMs < transitions[zone]) transitions[zone] = utcMs
  }

  var tracked = Object.keys(offsets)
  return {
    offsets: offsets,
    abbreviations: abbreviations,
    transitions: transitions,
    nextTransitionMs: earliestTransition(tracked, transitions)
  }
}

// Earliest scheduled transition across the currently tracked zones, or Infinity.
function earliestTransition(trackedZones, transitions) {
  var list = trackedZones || []
  var map = transitions || {}
  var earliest = Infinity
  for (var i = 0; i < list.length; i++) {
    var z = list[i]
    var t = Object.prototype.hasOwnProperty.call(map, z) ? map[z] : Infinity
    if (t < earliest) earliest = t
  }
  return earliest
}

// Reconcile per-owner zone registrations into the deduplicated tracked union
// and decide whether a probe is needed. Any zone that was not previously
// tracked (including one dropped earlier and later re-added) triggers a probe
// so stale cached offsets and cleared transition schedules are refreshed.
function reconcileTrackedZones(prevTracked, owners, offsets, inFlight) {
  var prev = prevTracked || []
  var flight = inFlight || []
  var union = []
  for (var o in owners) {
    var list = owners[o] || []
    for (var i = 0; i < list.length; i++) {
      var z = String(list[i])
      if (isIanaZoneName(z) && union.indexOf(z) === -1) union.push(z)
    }
  }

  var needsProbe = false
  for (var u = 0; u < union.length; u++) {
    var zone = union[u]
    if (flight.indexOf(zone) !== -1) continue
    var wasTracked = prev.indexOf(zone) !== -1
    var resolved = offsets && Object.prototype.hasOwnProperty.call(offsets, zone)
    if (!wasTracked || !resolved) {
      needsProbe = true
      break
    }
  }

  return { tracked: union, needsProbe: needsProbe }
}

if (typeof module !== "undefined") {
  module.exports = {
    isIanaZoneName: isIanaZoneName,
    parseOffsetHHMM: parseOffsetHHMM,
    probeCommand: probeCommand,
    parseProbeOutput: parseProbeOutput,
    earliestTransition: earliestTransition,
    reconcileTrackedZones: reconcileTrackedZones
  }
}
