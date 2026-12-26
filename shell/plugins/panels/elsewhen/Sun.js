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

// Split the civil day at solar noon and the neighbouring solar midnights.
// Each half-cycle has at most one crossing. In particular, a sunset after
// midnight belongs to the previous solar day, whose length can differ sharply
// from today's near the end of midnight sun.
function sunTimes(lat, lon, ms, offsetMinutes) {
  var midnight = localMidnightMs(ms, offsetMinutes)
  var end = midnight + 86400000
  var noon = solarNoonMs(lon, midnight + 43200000)
  var times = { kind: "normal", noonMs: noon, riseMs: null, setMs: null,
                riseMinutes: null, setMinutes: null, dayMinutes: 0, spans: [] }

  function lit(t) { return Solar.isDaylight(lat, lon, Solar.subsolarPoint(t)) }

  function addSpan(start, stop) {
    times.spans.push({ x0: (start - midnight) / 86400000, x1: (stop - midnight) / 86400000 })
    times.dayMinutes += (stop - start) / 60000
  }

  var left = midnight
  var light = lit(left)
  var start = midnight
  var bounds = [noon - 43200000, noon, noon + 43200000, end]
  for (var i = 0; i < bounds.length; i++) {
    var right = bounds[i]
    if (right <= midnight || right > end) continue
    if (lit(right) !== light) {
      // The globe's subsolar point resolves UTC time to whole seconds.
      var high = right
      while (high - left > 1000) {
        var mid = (left + high) / 2
        if (lit(mid) === light) left = mid
        else high = mid
      }
      if (light) {
        addSpan(start, high)
        times.setMs = high
        times.setMinutes = (high - midnight) / 60000
      } else {
        start = high
        times.riseMs = high
        times.riseMinutes = (high - midnight) / 60000
      }
      light = !light
    }
    left = right
  }
  if (light) addSpan(start, end)
  if (times.dayMinutes === 1440) times.kind = "midnightSun"
  if (times.dayMinutes === 0) times.kind = "polarNight"
  return times
}

function litSpans(times) {
  return times ? times.spans : []
}

// Where an event's tick goes, or null when it falls off this bar.
function eventMark(minutes) {
  if (minutes === null || minutes === undefined) return null
  if (minutes < 0 || minutes > 1440) return null
  return minutes / 1440
}

// The marker reads the same spans as the strip.
function litAt(times, minutes) {
  var spans = litSpans(times)
  for (var i = 0; i < spans.length; i++)
    if (minutes / 1440 >= spans[i].x0 && minutes / 1440 < spans[i].x1) return true
  return false
}

if (typeof module !== "undefined") {
  module.exports = {
    solarNoonMs: solarNoonMs,
    localMidnightMs: localMidnightMs,
    sunTimes: sunTimes,
    litSpans: litSpans,
    eventMark: eventMark,
    litAt: litAt
  }
}
