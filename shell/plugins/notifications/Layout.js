// Where every card sits: rows in, placements out. Cards are placed absolutely,
// so a card keeps its identity (and its animation) when the one above leaves.
.pragma library

// Collapsed geometry.
var PEEK = 10          // px each card behind the front one drops
var SHRINK = 0.035     // and the scale it loses
var VISIBLE = 3        // cards drawn before the rest just fade out
var FADE = 0.55        // opacity of the last drawn card in a collapsed deck

function groupKeyFor(row) {
  return String(row.groupKey || row.source || row.app || "?")
}

// Which cards of the open deck show their picture: { rowKey: picture }. The
// deck does not scroll, so the newest cards get theirs while everything still
// fits in opts.room. It counts the cards without their buttons and keeps room
// for one bar of them, so pointing at a card never takes a picture away.
//   pictureOf(key) -> { width, height, rest, bar }: the card's width with the
//   picture, the picture's height (0 for none), the height of the card without
//   it or its buttons, and of the buttons' bar.
function pictures(decks, opts, heightOf, gap, deckGap) {
  var out = {}
  if (!opts.expanded || !opts.pictureOf) return out
  var used = Math.max(0, decks.length - 1) * deckGap
  var bar = 0, open = []
  for (var k = 0; k < decks.length; k++) {
    var items = decks[k].rows
    if (opts.openDeck !== undefined && opts.openDeck !== decks[k].key) {
      used += heightOf(items[0].key) + Math.min(items.length - 1, VISIBLE - 1) * PEEK
      continue
    }
    used += (items.length - 1) * gap
    for (var r = 0; r < items.length; r++) {
      var picture = opts.pictureOf(items[r].key)
      used += picture ? picture.rest : heightOf(items[r].key)
      if (!picture) continue
      bar = Math.max(bar, picture.bar)
      if (picture.height > 0) open.push({ key: items[r].key, picture: picture })
    }
  }
  var spare = opts.room - used - bar
  for (var i = 0; i < open.length && open[i].picture.height <= spare; i++) {
    out[open[i].key] = open[i].picture
    spare -= open[i].picture.height
  }
  return out
}

// Rows are newest-first. Returns:
//   decks:      [{ key, rows: [row...] }] in display order, newest deck first
//   placements: { rowKey: { y, height, picture, width, scale, opacity, z, front, hidden } }
//               height includes the picture an open card shows under its text
//   height:     total height the deck area occupies
//   width:      widest visible card in the deck area
function compute(rows, opts) {
  var expanded = !!opts.expanded
  var gap = opts.gap || 6
  var deckGap = opts.deckGap || 12
  var heightOf = opts.heightOf || function() { return 76 }
  var widthOf = opts.widthOf || function() { return 380 }
  var order = [], byKey = {}
  for (var i = 0; i < rows.length; i++) {
    var key = groupKeyFor(rows[i])
    if (!byKey[key]) { byKey[key] = { key: key, rows: [] }; order.push(key) }
    byKey[key].rows.push(rows[i])
  }

  var decks = order.map(function(key) { return byKey[key] })

  var pictured = pictures(decks, opts, heightOf, gap, deckGap)

  var placements = {}
  var y = 0
  var maxWidth = 0

  for (var k = 0; k < decks.length; k++) {
    var items = decks[k].rows
    var open = expanded && (opts.openDeck === undefined || opts.openDeck === decks[k].key)
    var deckTop = y
    // Shut, every card takes the front card's size, so a taller or wider one
    // behind does not hang out past the stack.
    var frontHeight = heightOf(items[0].key)
    var frontWidth = widthOf(items[0].key)

    for (var r = 0; r < items.length; r++) {
      var item = items[r]
      if (open) {
        var picture = pictured[item.key]
        var height = heightOf(item.key) + (picture ? picture.height : 0)
        var width = Math.max(widthOf(item.key), picture ? picture.width : 0)
        placements[item.key] = {
          y: y, scale: 1, opacity: 1, z: 1000 - r, front: r === 0,
          hidden: false, height: height, picture: picture ? picture.height : 0, width: width
        }
        if (width > maxWidth) maxWidth = width
        y += height + gap
      } else {
        var drawn = r < VISIBLE
        placements[item.key] = {
          height: frontHeight,
          picture: 0,
          width: frontWidth,
          y: deckTop + r * PEEK,
          scale: Math.max(0.7, 1 - r * SHRINK),
          opacity: r === 0 ? 1 : (drawn ? (r === VISIBLE - 1 ? FADE : 0.85) : 0),
          z: 1000 - r,
          front: r === 0,
          hidden: !drawn
        }
        if (drawn && frontWidth > maxWidth) maxWidth = frontWidth
      }
    }

    if (!open) y = deckTop + frontHeight + Math.min(items.length - 1, VISIBLE - 1) * PEEK
    else y -= gap

    if (k < decks.length - 1) y += deckGap
  }

  return { decks: decks, placements: placements, height: Math.max(0, y), width: maxWidth }
}
