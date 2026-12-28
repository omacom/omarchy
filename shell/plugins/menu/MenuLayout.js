// Pure layout, parsing, and display-row helpers for the Omarchy menu plugin.
// Kept free of QML/Qt dependencies so the logic stays testable and easy to
// reason about independently of the visual tree.

function parseCatalog(raw) {
  try {
    var parsed = JSON.parse(raw || "{}")
    return (parsed && typeof parsed === "object" && !Array.isArray(parsed)) ? parsed : ({})
  } catch (e) {
    return ({})
  }
}

function parseGuardOutput(collected) {
  var nextWhen = ({})
  var nextChecked = ({})
  var nextDisabled = ({})
  var lines = String(collected || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i].trim()
    if (!line) continue
    var colon = line.lastIndexOf(":")
    if (colon < 0) continue
    var value = line.substring(colon + 1) === "1"
    var rest = line.substring(0, colon)
    var tagAt = rest.lastIndexOf(":")
    if (tagAt < 0) continue
    var id = rest.substring(0, tagAt)
    var tag = rest.substring(tagAt + 1)
    if (tag === "w") nextWhen[id] = value
    else if (tag === "c") nextChecked[id] = value
    else if (tag === "d") nextDisabled[id] = value
  }
  return {
    whenResults: nextWhen,
    checkedResults: nextChecked,
    disabledResults: nextDisabled
  }
}

// When every row fits, the list gets its full height. When they don't,
// the card must end mid-row: a clipped row is what tells the eye there is
// more below the fold, so never come out even on a row boundary.
function foldedListHeight(totals, available, baseRowHeight, rowSpacing, rowPeek) {
  var count = totals.length
  if (count === 0) return baseRowHeight
  if (totals[count - 1] <= available) return totals[count - 1]

  var full = 0
  while (full < count && totals[full] <= available) full++
  while (full > 1 && totals[full - 1] + rowSpacing + rowPeek > available) full--
  if (full < 1) return Math.max(available, baseRowHeight)

  return totals[full - 1] + rowSpacing + rowPeek
}

function rowListHeight(rows, available, opts) {
  if (!rows || rows.length === 0) return opts.baseRowHeight

  var totals = []
  var total = 0
  var previousSection = ""

  for (var i = 0; i < rows.length; i++) {
    var row = rows[i]
    if (i > 0) total += opts.rowSpacing
    if (row.section === "drilldown" && previousSection !== "drilldown") total += opts.dividerHeight
    total += opts.rowHeightForDetail(row.itemId, row.detail)
    previousSection = row.section
    totals.push(total)
  }

  return foldedListHeight(totals, available, opts.baseRowHeight, opts.rowSpacing, opts.rowPeek)
}

function dmenuRowListHeight(rows, available, opts) {
  if (opts.mode === "input") return 0
  if (!rows || rows.length === 0) return opts.baseRowHeight

  var limit = available
  if (opts.dmenuMaxHeightPx > 0) limit = Math.min(limit, opts.dmenuMaxHeightPx)

  var totals = []
  var total = 0
  for (var i = 0; i < rows.length; i++) {
    if (i > 0) total += opts.rowSpacing
    total += opts.rowHeightForDetail(rows[i].itemId, rows[i].detail)
    totals.push(total)
  }

  return foldedListHeight(totals, limit, opts.baseRowHeight, opts.rowSpacing, opts.rowPeek)
}

function buildDmenuRows(options, filterText, multiple, selected, hasOnChange, applyLabel, selectedDetail, dmenuValueFn) {
  var rows = []
  if (multiple && !hasOnChange) {
    rows.push({
      itemId: "dmenu.apply", disabled: false, kind: "dmenu", icon: "", iconFont: "",
      appIcon: "", appId: "", label: applyLabel, target: "",
      detail: selectedDetail, path: "", childCount: 0,
      action: "", provider: "", score: -1, section: ""
    })
  }
  var query = String(filterText || "").trim().toLowerCase()
  for (var i = 0; i < options.length; i++) {
    // An option is "<label>", "<glyph>\t<label>", or
    // "<glyph>\t<label>\t<subtext>". The glyph never comes back with the
    // selection; the subtext renders under the label, filters alongside it,
    // and returns with the selection as a stable key for same-named rows.
    var parts = String(options[i] || "").split("\t")
    var icon = parts.length > 1 ? parts.shift() : ""
    var label = parts.shift() || ""
    var detail = parts.join("\t")
    if (query && label.toLowerCase().indexOf(query) < 0
        && detail.toLowerCase().indexOf(query) < 0) continue
    rows.push({
      itemId: "dmenu." + i,
      disabled: false,
      kind: "dmenu",
      icon: multiple ? (selected.indexOf(dmenuValueFn(options[i])) !== -1 ? "✓" : "○") : icon,
      iconFont: "",
      appIcon: "",
      appId: "",
      label: label,
      target: "",
      detail: detail,
      path: "",
      childCount: 0,
      action: "",
      provider: "",
      score: i,
      section: ""
    })
  }
  return rows
}

function buildMenuRows(items, itemOrder, active, filterText, whenResults, checkedResults, disabledResults, menuModel) {
  var rows = []
  var query = String(filterText || "").trim()
  var searchDivider = false

  if (query) {
    var currentRows = []
    var drilldownRows = []

    for (var i = 0; i < itemOrder.length; i++) {
      var entry = items[itemOrder[i]] || null
      if (!entry || entry.id === "root") continue
      if (!menuModel.isDescendantOf(items, entry.id, active)) continue
      var searchable = menuModel.isVisible(items, itemOrder, whenResults, entry)
        && !menuModel.isDisabled(disabledResults, entry)
      if (!menuModel.matchesQuery(items, entry, query, searchable, active)) continue

      var detail = (entry.snapshotTitle && entry.description)
        ? entry.description
        : menuModel.parentPathFor(items, entry.id)
      var row = menuModel.displayRow(
        items, itemOrder, checkedResults, disabledResults,
        entry, detail, menuModel.searchScore(items, entry, query)
      )
      if (entry.parent === active) currentRows.push(row)
      else drilldownRows.push(row)
    }

    var searchSort = function(a, b) {
      if (a.score !== b.score) return a.score - b.score
      return a.path.localeCompare(b.path)
    }

    currentRows.sort(searchSort)
    drilldownRows.sort(searchSort)
    searchDivider = currentRows.length > 0 && drilldownRows.length > 0
    if (searchDivider) {
      for (var d = 0; d < drilldownRows.length; d++) drilldownRows[d].section = "drilldown"
    }
    rows = currentRows.concat(drilldownRows)
  } else {
    // An Alt stand-in shows in place of its row, never beside it.
    var altVariants = menuModel.altVariantIds(items, itemOrder)
    for (var j = 0; j < itemOrder.length; j++) {
      var child = items[itemOrder[j]] || null
      if (!child || child.parent !== active) continue
      if (altVariants[child.id]) continue
      if (!menuModel.isVisible(items, itemOrder, whenResults, child)) continue
      rows.push(menuModel.displayRow(
        items, itemOrder, checkedResults, disabledResults,
        child, child.description, child.order
      ))
    }

    // DesktopEntries can reorder its values when an application starts.
    // Keep the Apps menu alphabetical independently of provider refreshes.
    if (active === "apps") {
      rows.sort(function(a, b) {
        var aLabel = String(a.label || "").toLowerCase()
        var bLabel = String(b.label || "").toLowerCase()
        if (aLabel < bLabel) return -1
        if (aLabel > bLabel) return 1
        var aId = String(a.itemId || "")
        var bId = String(b.itemId || "")
        if (aId < bId) return -1
        if (aId > bId) return 1
        return 0
      })
    }
  }

  return {
    rows: rows,
    searchDivider: searchDivider
  }
}

function buildProviderRows(rawOutput, menuId, providerKey, spec, menuModel) {
  var lines = String(rawOutput || "").split("\n")
  var providerRows = []
  var takenIds = ({})
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i].trim()
    if (!line) continue
    var parts = line.split("\t")
    var rawLabel = parts[0] || ""
    var titleParts = providerKey === "snapshots" ? menuModel.snapshotTitleParts(rawLabel) : [rawLabel, ""]
    var label = spec.labelFor ? spec.labelFor(titleParts[0]) : titleParts[0]
    var value = parts[1] || parts[0] || ""
    var current = parts[2] || ""
    if (!label) continue
    // Distinct values can slugify alike — Fira Code and Fira-Code both give
    // fira-code — and a repeated id is dropped, which would silently lose a
    // row from the list. Nudge it until it is the row's own.
    var rowId = menuId + "." + menuModel.slugify(value)
    while (takenIds[rowId]) rowId += "-"
    takenIds[rowId] = true

    providerRows.push({
      id: rowId,
      parent: menuId,
      kind: "action",
      icon: (value === current) ? "✓" : (spec.icon || ""),
      label: label,
      title: "",
      target: "",
      description: titleParts[1],
      snapshotTitle: providerKey === "snapshots" ? rawLabel : "",
      action: spec.actionFor(value),
      provider: "",
      aliases: [],
      searchTerms: (parts[3] ? [parts[3]] : []).concat(label !== rawLabel ? [rawLabel] : []),
      when: "",
      checked: "",
      disabled: "",
      order: 0
    })
  }
  return providerRows
}

if (typeof module !== "undefined") {
  module.exports = {
    parseCatalog: parseCatalog,
    parseGuardOutput: parseGuardOutput,
    foldedListHeight: foldedListHeight,
    rowListHeight: rowListHeight,
    dmenuRowListHeight: dmenuRowListHeight,
    buildDmenuRows: buildDmenuRows,
    buildMenuRows: buildMenuRows,
    buildProviderRows: buildProviderRows
  }
}
