.pragma library

.import "GlobeModel.js" as Solar

// Sunrise and sunset for a place on its own day, from the globe's own
// subsolarPoint so the strip and the terminator cannot disagree.

function wrap180(deg) {
  return ((deg + 540) % 360) - 180
}

// Local solar noon. The subsolar meridian moves 15 degrees an hour, so three
// corrections take the residual below a second.
function solarNoonMs(lon, nearMs) {
  var t = nearMs
  for (var i = 0; i < 3; i++) {
    var sub = Solar.subsolarPoint(t)
    t += wrap180(sub.lon - lon) / 15 * 3600000
  }
  return t
}

// The zone's own local midnight, as a UTC instant.
function localMidnightMs(ms, offsetMinutes) {
  var local = ms + offsetMinutes * 60000
  return Math.floor(local / 86400000) * 86400000 - offsetMinutes * 60000
}

// Search each side of solar noon and midnight separately. A sunset just
// after midnight can belong to a longer solar day than the one ahead.
function sunTimes(lat, lon, ms, offsetMinutes) {
  var midnight = localMidnightMs(ms, offsetMinutes)
  var noon = solarNoonMs(lon, midnight + 43200000)
  var noonSecond = Math.round((noon - midnight) / 1000)
  var events = []
  var spans = []

  // Search whole seconds so a crossing at 18:43:00 counts at 18:43.
  function lit(second) {
    return Solar.isDaylight(lat, lon, Solar.subsolarPoint(midnight + second * 1000))
  }

  function addSpan(start, stop) {
    if (stop > start) spans.push({ x0: start / 86400, x1: stop / 86400 })
  }

  // Include a crossing at this midnight and leave the next one to tomorrow.
  var left = -1
  var light = lit(left)
  var start = 0
  var bounds = [0, noonSecond - 43200, noonSecond, noonSecond + 43200, 86399]
  for (var i = 0; i < bounds.length; i++) {
    var right = bounds[i]
    if (right <= left || right >= 86400) continue
    if (lit(right) !== light) {
      var high = right
      while (high - left > 1) {
        var mid = Math.floor((left + high) / 2)
        if (lit(mid) === light) left = mid
        else high = mid
      }
      events.push({ minutes: high / 60, rising: !light })
      if (light) addSpan(start, high)
      else start = high
      light = !light
    }
    left = right
  }
  if (light) addSpan(start, 86400)
  var kind = events.length ? "normal" : (light ? "midnightSun" : "polarNight")
  return { kind: kind, noonMs: noon, events: events, spans: spans }
}

// The marker reads the same spans as the strip.
function litAt(times, minutes) {
  var x = minutes / 1440
  return times.spans.some(function(span) { return x >= span.x0 && x < span.x1 })
}

if (typeof module !== "undefined") {
  module.exports = {
    solarNoonMs: solarNoonMs,
    localMidnightMs: localMidnightMs,
    sunTimes: sunTimes,
    litAt: litAt
  }
}
