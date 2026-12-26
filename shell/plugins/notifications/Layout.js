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

// The decks to leave open when `next` opens. A deck above it that shut would
// pull `next`, and everything after it, up from under the pointer. One below
// moves nothing the pointer has reached, so it shuts.
function keptOpen(decks, openDeck, openAbove, next) {
  var kept = []
  for (var i = 0; i < decks.length && decks[i].key !== next; i++)
    if (decks[i].key === openDeck || openAbove.indexOf(decks[i].key) >= 0) kept.push(decks[i].key)
  return i < decks.length ? kept : []
}

// Rows are newest-first. Returns:
//   decks:      [{ key, rows: [row...] }] in display order, newest deck first
//   placements: { rowKey: { y, height, width, scale, opacity, z, front, hidden } }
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

  var placements = {}
  var y = 0
  var maxWidth = 0

  for (var k = 0; k < decks.length; k++) {
    var items = decks[k].rows
    var open = expanded && (opts.openDeck === undefined || opts.openDeck === decks[k].key
                            || (opts.openAbove || []).indexOf(decks[k].key) >= 0)
    var deckTop = y
    // Shut, every card takes the front card's size, so a taller or wider one
    // behind does not hang out past the stack.
    var frontHeight = heightOf(items[0].key)
    var frontWidth = widthOf(items[0].key)

    for (var r = 0; r < items.length; r++) {
      var item = items[r]
      if (open) {
        var height = heightOf(item.key)
        var width = widthOf(item.key)
        placements[item.key] = {
          y: y, scale: 1, opacity: 1, z: 1000 - r, front: r === 0,
          hidden: false, height: height, width: width
        }
        if (width > maxWidth) maxWidth = width
        y += height + gap
      } else {
        var drawn = r < VISIBLE
        placements[item.key] = {
          height: frontHeight,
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
