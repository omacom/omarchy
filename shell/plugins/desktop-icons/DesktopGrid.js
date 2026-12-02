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
