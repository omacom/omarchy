// A bar widget can offer an arrangement of the user's own controls. Only
// enabling the plugin binds it to a theme. The theme supplies no plugin ids.
var sections = ["left", "centerBegin", "center", "centerEnd", "right"]
var allSections = sections.concat(["tray"])

function object(value) {
  return value !== null && typeof value === "object" && !Array.isArray(value)
}

function identifier(value) {
  return typeof value === "string" && /^[A-Za-z0-9_][A-Za-z0-9._+-]*$/.test(value)
}

function valid(manifest) {
  var spec = manifest.barLayout
  if (!object(spec) || !object(spec.layout) || !identifier(spec.theme) || spec.theme !== spec.theme.toLowerCase()
      || !manifest.kinds.includes("bar-widget") || manifest.kinds.includes("bar")
      || typeof manifest.entryPoints.barWidget !== "string" || !manifest.entryPoints.barWidget) return false
  if (spec.background !== undefined && !["none", "glassy", "opaque"].includes(spec.background)) return false
  if (spec.requires !== undefined && !(Array.isArray(spec.requires) && spec.requires.every(identifier))) return false
  if (spec.groups !== undefined && !(object(spec.groups) && Object.keys(spec.groups).every(function(id) {
    return identifier(id) && identifier(spec.groups[id])
  }))) return false

  var seen = new Set()
  for (var section of Object.keys(spec.layout)) {
    if (!sections.includes(section) || !Array.isArray(spec.layout[section])) return false
    for (var key of spec.layout[section]) {
      if (seen.has(key) || !(key === "*" || key === "@self" || identifier(key))) return false
      seen.add(key)
    }
  }
  return seen.has("*") && seen.has("@self")
}

function widgetId(entry) {
  return typeof entry === "string" ? entry : entry?.id
}

// Only move existing entries. A selector cannot install a widget, supply a
// command, or pull a widget out of the tray. A clone follows its source.
function arrange(layout, manifest, installed) {
  var spec = manifest.barLayout
  var frame = { id: manifest.id }
  var sources = Object.create(null)
  var rows = []
  if (allSections.some(function(key) { return layout[key] !== undefined && !Array.isArray(layout[key]) })) return null
  if ((layout.tray || []).some(function(entry) { return widgetId(entry) === manifest.id })) return null
  for (var section of sections) {
    for (var entry of layout[section] || []) {
      var id = widgetId(entry)
      if (typeof id !== "string" || !id) return null
      var plugin = installed[id]
      // A widget may have had an ordinary slot before it offered a preset.
      if (plugin?.barLayout) {
        if (entry.type || entry.exec || entry.source) return null
        if (id === manifest.id && object(entry)) frame = entry
        continue
      }
      var source = plugin?.omarchy?.clonedFrom
      if (typeof source === "string" && source) sources[id] = source
      rows.push({ entry: entry, id: id, source: sources[id] || id })
    }
  }

  // A drawer and its members travel together even when a member is named.
  for (var owner of rows) {
    var field = spec.groups?.[owner.id]
    if (!field || !owner.entry[field]) continue
    var members = owner.entry[field]
    if (typeof members === "string") members = members.split(",").map(function(id) { return id.trim() })
    if (!Array.isArray(members)) return null
    for (var row of rows) {
      if (!members.includes(row.id)) continue
      if (row === owner || row.group || owner.group) return null
      row.group = owner
    }
  }
  var named = new Set()
  for (var key of sections) for (var selector of spec.layout[key] || []) named.add(selector)
  for (var row of rows) {
    var target = row.group || row
    if (target.group) return null
    row.key = named.has(target.id) ? target.id : named.has(target.source) ? target.source : "*"
    if (row.key === "@self") row.key = "*"
  }
  for (var required of spec.requires || []) {
    if (!rows.some(function(row) { return !row.group && (row.id === required || row.source === required) })) return null
  }

  if (Object.keys(sources).length) frame = Object.assign({}, frame, { layoutSources: sources })
  var next = { tray: layout.tray || [] }
  for (var section of sections) {
    next[section] = []
    for (var key of spec.layout[section] || []) {
      if (key === "@self") next[section].push(frame)
      else for (var row of rows) if (row.key === key) next[section].push(row.entry)
    }
  }
  return next
}

function select(config, installed, theme) {
  var bar = config.bar
  if (!theme || !object(bar?.layout) || (bar.id && bar.id !== "omarchy.bar") || !Array.isArray(config.plugins)) return null
  var matches = config.plugins.filter(function(entry) {
    return entry?.barLayout === theme && installed[entry.id]?.barLayout?.theme === theme
  })
  if (matches.length !== 1) return null
  var id = matches[0].id
  var plugin = installed[id]
  if (Array.isArray(config.disabledPlugins) && config.disabledPlugins.includes(id)) return null
  var layout = arrange(bar.layout, plugin, installed)
  if (!layout) return null
  var over = { layout: layout }
  if (plugin.barLayout.background) {
    over.background = plugin.barLayout.background
    over.transparent = null
  }
  return { id: id, bar: over, base: config }
}

// Remember moves by id and occurrence, and only the settings a user changed.
// A snapshot would bring back removed widgets and stale commands, and hide
// widgets added later. Moving into or out of the tray invalidates a placement.
function identity(section, id) {
  return (section === "tray" ? "tray:" : "bar:") + id
}

function indexed(layout) {
  var counts = new Map()
  var rows = []
  for (var section of allSections) {
    for (var entry of layout[section] || []) {
      var id = widgetId(entry)
      var key = identity(section, id)
      var n = counts.get(key) || 0
      counts.set(key, n + 1)
      rows.push({ id: id, key: key + "#" + n, section: section, entry: entry })
    }
  }
  return rows
}

function remember(layout, next) {
  var available = indexed(layout)
  var changed = indexed(next)
  // Match unchanged copies first so moving one of two spacers keeps its size.
  for (var exact of [true, false]) {
    for (var row of changed) {
      if (row.source) continue
      var at = available.findIndex(function(old) {
        return old.id === row.id && (!exact || JSON.stringify(old.entry) === JSON.stringify(row.entry))
      })
      if (at !== -1) row.source = available.splice(at, 1)[0]
    }
  }
  var order = {}
  for (var section of allSections) order[section] = []
  for (var row of changed) {
    if (!row.source) {
      order[row.section].push({ added: row.entry })
      continue
    }
    var diff = { ref: row.source.key }
    var was = object(row.source.entry) ? row.source.entry : { id: row.id }
    var now = object(row.entry) ? row.entry : { id: row.id }
    for (var key of Object.keys(now)) {
      if (JSON.stringify(was[key]) === JSON.stringify(now[key])) continue
      if (!diff.set) diff.set = {}
      diff.set[key] = now[key]
    }
    var removed = Object.keys(was).filter(function(key) { return !(key in now) })
    if (removed.length) diff.unset = removed
    order[row.section].push(diff)
  }
  return { order: order, hidden: available.map(function(row) { return row.key }) }
}

function restore(layout, edit) {
  if (!object(edit.order) || !Array.isArray(edit.hidden)) return layout
  var remaining = new Map()
  var additions = new Map()
  for (var row of indexed(layout)) remaining.set(row.key, row)
  for (var key of edit.hidden) remaining.delete(key)
  var next = {}
  for (var section of allSections) {
    if (!Array.isArray(edit.order[section])) return layout
    next[section] = []
    for (var change of edit.order[section]) {
      if (!object(change) || (change.unset && !Array.isArray(change.unset))) return layout
      if (widgetId(change.added)) {
        additions.set(identity(section, widgetId(change.added)) + "#0", { section: section, index: next[section].length })
        next[section].push(change.added)
        continue
      }
      var item = remaining.get(change.ref)
      if (!item) continue
      remaining.delete(change.ref)
      var value = item.entry
      if (change.set || change.unset) {
        value = Object.assign({}, object(value) ? value : { id: item.id }, change.set)
        for (var key of change.unset || []) delete value[key]
      }
      next[section].push(value)
    }
  }
  remaining.forEach(function(row) {
    // A widget added here first and later to the ordinary bar gets one
    // slot, in the place picked for this theme. Keep commands on their owner.
    var slot = additions.get(row.key)
    if (!slot) {
      next[row.section].push(row.entry)
      return
    }
    var extra = next[slot.section][slot.index]
    next[slot.section][slot.index] = [extra, row.entry].every(function(entry) {
      return object(entry) && !entry.exec && !entry.source && !entry.type
    })
      ? Object.assign({}, row.entry, extra) : row.entry
  })
  return next
}

// The theme's edit store already handles resets. Scope a preset's changes to
// its widget so another preset for this theme never inherits them.
function show(preset, edits) {
  var bar = Object.assign({}, preset.base.bar)
  var saved = edits?.bar?.presets?.[preset.id] || {}
  for (var key of Object.keys(preset.bar)) {
    var value = saved[key] === undefined ? preset.bar[key] : saved[key]
    if (key === "layout") value = saved.layout ? restore(preset.bar.layout, saved.layout) : preset.bar.layout
    if (value === null) delete bar[key]
    else bar[key] = value
  }
  return Object.assign({}, preset.base, { bar: bar })
}

// Remove the pin and any slots left by an older version of this widget.
// A custom command or QML file with the same name belongs to the user.
function disable(config, id) {
  config.plugins = (config.plugins || []).filter(function(entry) { return entry?.id !== id })
  if (!object(config.bar?.layout)) return
  var layout = Object.assign({}, config.bar.layout)
  for (var section of allSections) {
    if (!Array.isArray(layout[section])) continue
    layout[section] = layout[section].filter(function(entry) {
      return widgetId(entry) !== id || entry.type || entry.exec || entry.source
    })
  }
  config.bar.layout = layout
}

function split(next, preset, edits) {
  var shown = show(preset, edits)
  var own = Object.assign({}, next, { bar: Object.assign({}, next.bar) })
  var presets = Object.assign({}, edits?.bar?.presets)
  var saved = Object.assign({}, presets[preset.id])
  var removed = false
  for (var key of Object.keys(preset.bar)) {
    var value = own.bar[key]
    if (JSON.stringify(value) !== JSON.stringify(shown.bar[key])) {
      if (key !== "layout") saved[key] = value === undefined ? null : value
      else if (value && indexed(value).some(function(row) { return row.id === preset.id && row.section !== "tray" }))
        saved.layout = remember(preset.bar.layout, value)
      else removed = true
    }
    if (preset.base.bar[key] === undefined) delete own.bar[key]
    else own.bar[key] = preset.base.bar[key]
  }
  // Dragging the frame off the bar disables it on the restored layout.
  if (removed) disable(own, preset.id)
  if (Object.keys(saved).length) {
    presets[preset.id] = saved
    edits = Object.assign({}, edits, { bar: Object.assign({}, edits?.bar, { presets: presets }) })
  }
  return { own: own, edits: edits }
}

if (typeof module !== "undefined") module.exports = { valid: valid, select: select, show: show, split: split }
