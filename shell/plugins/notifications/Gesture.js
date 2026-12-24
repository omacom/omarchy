// The pointer on the deck: which card a point lands on, where a card's close
// button answers, and whether a click meant for a card just closed is kept
// from the one that slid in under it. Pure, so Node can test it; Service.qml
// feeds it placements.
.pragma library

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

// Within a moment of the pointer closing a card, a click at the same spot
// meant that card too: it is not taken as a click on the one that slid in.
function guarded(last, x, y, now, window, radius) {
  if (!last) return false
  if (now - last.at > window) return false
  var dx = x - last.x, dy = y - last.y
  return dx * dx + dy * dy <= radius * radius
}
