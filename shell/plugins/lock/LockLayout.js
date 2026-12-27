.pragma library

// Reads [lock-screen] from shell.toml. A theme from a stranger's repo may set
// it, so every value is one of the names below or a clamped number, and
// anything else is the default. Nothing here is a path, markup or code.

var ROWS = ["top", "center", "bottom"]
var COLUMNS = ["left", "center", "right"]
var CLOCK_SCALE = { small: 0.35, medium: 0.6, large: 1 }

// "top-left", "top", "left", "center" and so on, as a row and a column.
// Null for "none" and for anything unknown.
function position(value) {
  var name = String(value || "")
  for (var row = 0; row < ROWS.length; row++) {
    for (var column = 0; column < COLUMNS.length; column++) {
      var words = [ROWS[row], COLUMNS[column]].filter(function(word) { return word !== "center" })
      if (name === (words.join("-") || "center")) return { row: row, column: column }
    }
  }
  return null
}

function fraction(value, fallback) {
  var number = parseFloat(value)
  return isFinite(number) ? Math.max(0, Math.min(1, number)) : fallback
}

// An image can also go anywhere: "0.9 1" is nine tenths across and at the
// bottom. 0 and 1 are flush with the edges, so all of it is always on screen.
function spot(value) {
  var match = String(value || "").match(/^([\d.]+) +([\d.]+)$/)
  return match ? { x: fraction(match[1], 0.5), y: fraction(match[2], 0.5) } : null
}

function parse(values) {
  function read(key) { return values["lock-screen." + key] }

  return {
    field: position(read("field")) || { row: 1, column: 1 },
    image: position(read("image")),
    imageSpot: spot(read("image")),
    clock: position(read("clock")),
    date: position(read("date")),
    imageSize: fraction(read("image-size"), 0.2),
    clockScale: CLOCK_SCALE.hasOwnProperty(read("clock-size")) ? CLOCK_SCALE[read("clock-size")] : CLOCK_SCALE.medium,
    clockFormat: read("clock-format") === "12h" ? "h:mm AP" : "HH:mm",
    blur: fraction(read("blur"), 1),
    dim: fraction(read("dim"), 0)
  }
}

// The screen as three rows of three cells. A portrait one, or one too narrow to
// give the field a cell of its own, has a single column instead, and one too
// short to stack a clock above it has a single row.
function grid(width, height, fieldWidth, fieldHeight, minMargin) {
  // Never so wide that the field has no room, however large a theme's text is.
  var edge = Math.round(Math.min(width, height) * 0.06)
  var margin = Math.min(Math.max(0, (height - fieldHeight) / 2), Math.max(minMargin, edge))
  // Slim enough for three columns on a laptop 1280 across.
  var side = Math.min(Math.max(0, (width - fieldWidth) / 2), Math.max(40, edge))
  var columnGap = 16
  var gap = 24
  var third = (width - 2 * side - 2 * columnGap) / 3
  var single = third < fieldWidth || height > width
  var row = (height - 2 * margin - 2 * gap) / 3
  var short = row < 2 * fieldHeight + gap

  return {
    margin: margin,
    side: side,
    columnGap: columnGap,
    gap: gap,
    single: single,
    short: short,
    cellWidth: single ? width - 2 * side : third,
    cellHeight: short ? height - 2 * margin : row
  }
}

function cell(grid, position) {
  var column = grid.single ? 0 : position.column
  var row = grid.short ? 0 : position.row
  return {
    key: row * 3 + column,
    // Where things sit within the cell: 0 left, 0.5 middle, 1 right.
    alignX: grid.single ? 0.5 : position.column / 2,
    alignY: position.row / 2,
    x: grid.side + column * (grid.cellWidth + grid.columnGap),
    y: grid.margin + row * (grid.cellHeight + grid.gap)
  }
}

// The cells that hold something besides the field, each with what is in it.
function stacks(layout, grid) {
  var found = {}
  var names = ["image", "clock", "date"]
  for (var i = 0; i < names.length; i++) {
    if (!layout[names[i]]) continue
    var place = cell(grid, layout[names[i]])
    if (!found[place.key]) found[place.key] = place
    found[place.key][names[i]] = true
  }
  return Object.keys(found).map(function(key) { return found[key] })
}
