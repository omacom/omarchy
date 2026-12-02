// Cells fill down each column. Reserve the user's saved cells before
// placing the remaining files, including after an output changes size.
function slots(items, saved, output, columns, rows) {
  const capacity = columns * rows
  const pages = Math.ceil(items.length / capacity)
  const indices = new Map(items.map((entry, index) => [entry.name, index]))
  const used = new Set()
  const result = Array(items.length).fill(-1)
  for (const pos of saved) {
    if (!pos || pos.output !== output || !indices.has(pos.name)) continue
    const { column, row, page } = pos
    if (![column, row, page].every(Number.isInteger) || column < 0 || column >= columns ||
        row < 0 || row >= rows || page < 0 || page >= pages) continue
    const slot = page * capacity + column * rows + row
    if (used.has(slot) || result[indices.get(pos.name)] !== -1) continue
    used.add(slot)
    result[indices.get(pos.name)] = slot
  }
  let next = 0
  for (let i = 0; i < items.length; i++) {
    if (result[i] >= 0) continue
    while (used.has(next)) next++
    result[i] = next++
  }
  return result
}

function position(name, output, slot, columns, rows) {
  return { name, output, page: Math.floor(slot / (columns * rows)),
           column: Math.floor(slot / rows) % columns, row: slot % rows }
}

function placeDrop(items, saved, output, grid, names) {
  // The directory watcher can see new items before the transfer command exits.
  const incoming = new Set(names)
  const existing = items.filter(item => !incoming.has(item.name))
  const count = existing.length + names.length
  const { columns, fullRows, pagedRows } = grid
  const rows = count > columns * fullRows ? pagedRows : fullRows
  const capacity = columns * rows
  const pages = Math.ceil(count / capacity)
  const occupied = slots(existing, grid.before.concat(saved), output, columns, rows)
  const positions = existing.map((item, i) => position(item.name, output, occupied[i], columns, rows))
  const used = new Set(occupied)
  const free = []
  for (let slot = 0; slot < pages * capacity; slot++) {
    if (used.has(slot)) continue
    const cell = slot % capacity
    const x = Math.floor(cell / rows) * grid.stepX - grid.x
    const y = cell % rows * grid.stepY - grid.y
    free.push({ slot, distance: x * x + y * y, page: Math.floor(slot / capacity) })
  }
  // Fill the current page first. A full page spills onto the nearest page
  // with space, preferring the next page when both are equally close.
  free.sort((a, b) => Math.abs(a.page - grid.page) - Math.abs(b.page - grid.page)
    || b.page - a.page || a.distance - b.distance || a.slot - b.slot)
  for (let i = 0; i < names.length; i++)
    positions.push(position(names[i], output, free[i].slot, columns, rows))
  return positions
}
