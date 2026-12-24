// The pointer on the deck: which card a point lands on, where a card's close
// button answers, and whether a sideways drag or swipe throws a card away.
// Pure, so Node can test it; Service.qml feeds it placements and samples.
.pragma library

// How far a released card must have gone to leave: a share of its width.
var THROW_DISTANCE = 0.4
// Or how fast it must still be moving outward (px/s) once it has gone a little.
var FLICK_VELOCITY = 500
var FLICK_MINIMUM = 12
// Never less than this, however close to the edge the card was grabbed.
var REACH_MINIMUM = 24
// Only the last stretch of a drag counts toward its speed, so a card held
// still before letting go is not flicked.
var VELOCITY_SPAN = 100
// The least time (ms) the samples must cover to give a speed at all.
var VELOCITY_SHORTEST = 20
// How far a card gives when pulled the way it cannot leave.
var RESIST_LIMIT = 24
// A thrown card leaves at the speed it was let go, slowing as it goes, but
// never quicker or slower than this (ms, before Style.duration).
var TOSS_SHORTEST = 160
var TOSS_LONGEST = 280
// Let go slowly past the line, it still leaves as if tossed at this speed.
var TOSS_FLOOR = 1200

// The card under a point in deck coordinates, judged by where each card is
// going rather than where it is on the way: a click lands on the card that
// will be there, never on one sliding past a still pointer. A card on its way
// out, or hidden behind the front of a stack, takes nothing. Where cards
// overlap in a stack, the one in front wins.
function keyAt(placements, x, y, deckWidth, fallbackHeight, fallbackWidth) {
  var found = "", foundZ = -Infinity
  for (var key in placements) {
    var place = placements[key]
    if (!place || place.hidden || place.leaving) continue
    var h = place.height || fallbackHeight
    var w = place.width || fallbackWidth
    if (x < deckWidth - w || x > deckWidth || y < place.y || y > place.y + h) continue
    var z = Number(place.z || 0)
    if (z > foundZ) { found = key; foundZ = z }
  }
  return found
}

// The part of a card that closes it, in the card's own coordinates: the
// whole top corner the button sits in, from a little before its face to the
// card's edge and from the card's top to a little under the face. A pointer
// thrown at the corner lands on it. Mirrored, the corner is the left one.
function closeZone(face, cardWidth, slop, mirrored) {
  if (!face || !(face.width > 0)) return null
  return mirrored
    ? { left: 0, top: 0, right: face.x + face.width + slop, bottom: face.y + face.height + slop }
    : { left: face.x - slop, top: 0, right: cardWidth, bottom: face.y + face.height + slop }
}

function inZone(zone, x, y) {
  return !!zone && x >= zone.left && x <= zone.right && y >= zone.top && y <= zone.bottom
}

// A card leaves toward the screen edge it hangs from. Pulled the other way
// it gives a little and stops.
function resist(dx, limit) {
  var l = limit === undefined ? RESIST_LIMIT : limit
  if (dx >= 0) return dx
  return -l * (1 - Math.exp(dx / l))
}

// Where a thrown card goes and how long it takes: sideways out to `out`,
// starting at the speed it was let go (vx in px/s), slowing as it goes.
// Under an ease that starts at twice its average speed (OutQuad), the time
// that keeps that speed is 2 * distance / speed. `scale` is Style.duration's.
function tossPlan(x, vx, out, scale) {
  var k = scale === undefined ? function(ms) { return ms } : scale
  var speed = Math.max(TOSS_FLOOR, vx)
  var ms = Math.max(k(TOSS_SHORTEST), Math.min(k(TOSS_LONGEST), 2000 * Math.max(0, out - x) / speed))
  return { x: Math.max(x, out), duration: ms }
}

// How far down the cards thrown off the edge still reach, of the departing
// placements ({ y, height } by key) and the thrown keys (flung). The deck
// closes up under a thrown card at once; its clip keeps this much room.
function thrownBottom(departures, flung) {
  var bottom = 0
  for (var key in departures) {
    if (!flung || !flung[key]) continue
    var gone = departures[key]
    bottom = Math.max(bottom, Number(gone.y || 0) + Number(gone.height || 0))
  }
  return bottom
}

// A card on its way out fades with the distance: gone by the time it has
// travelled `out`, which is where a toss carries it. Back home, it is whole.
function fadeFor(dx, out) {
  if (!(out > 0) || dx <= 0) return 1
  return Math.max(0, 1 - dx / out)
}

// Speed in px/s from timed samples [{ t, x }], oldest first, over the last
// stretch only. Nothing has moved for longer than that stretch: no speed.
// Nor from samples closer together than VELOCITY_SHORTEST: one wheel event
// lands a millisecond after the press it starts, and a 12px nudge would read
// as 12000px/s.
function velocity(samples, now, span) {
  var s = span === undefined ? VELOCITY_SPAN : span
  if (!samples || samples.length < 2) return 0
  var last = samples[samples.length - 1]
  if (now - last.t > s) return 0
  var first = last
  for (var i = samples.length - 2; i >= 0; i--) {
    if (last.t - samples[i].t > s) break
    first = samples[i]
  }
  var dt = last.t - first.t
  return dt >= VELOCITY_SHORTEST ? (last.x - first.x) / (dt / 1000) : 0
}

// Samples kept for velocity(): the recent stretch, plus one before it.
function keepSamples(samples, sample, span) {
  var s = span === undefined ? VELOCITY_SPAN : span
  var out = (samples || []).concat([sample])
  while (out.length > 2 && sample.t - out[1].t > s) out.shift()
  return out
}

// Let go of, does the card leave? Far enough out, or flicked outward. A
// pointer can only go as far as the screen edge (`reach`), so a card grabbed
// near it is thrown by taking it most of the way there.
function thrown(dx, speed, width, reach) {
  if (!(width > 0)) return false
  var far = width * THROW_DISTANCE
  if (reach > 0 && isFinite(reach)) far = Math.min(far, Math.max(reach * 0.75, REACH_MINIMUM))
  if (dx >= far) return true
  return speed >= FLICK_VELOCITY && dx >= FLICK_MINIMUM
}

// Whether a trackpad or tilt-wheel event starts a sideways swipe rather than
// a scroll: clearly more across than down.
function sideways(dx, dy) {
  return Math.abs(dx) > 0 && Math.abs(dx) > Math.abs(dy) * 1.2
}

// Within a moment of the pointer closing a card, a click at the same spot
// meant that card too: it is not taken as a click on the one that slid in.
function guarded(last, x, y, now, window, radius) {
  if (!last) return false
  if (now - last.at > window) return false
  var dx = x - last.x, dy = y - last.y
  return dx * dx + dy * dy <= radius * radius
}
