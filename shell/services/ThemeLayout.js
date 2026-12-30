// The theme in use can set keys of some sections of shell.json, which
// omarchy-theme-unpack writes to unpacked/shell.json. They go over the user's
// own and never into their file. null takes a key away.

function plain(value) {
  return value !== null && typeof value === "object" && !Array.isArray(value) ? value : {}
}

function clone(value) {
  return JSON.parse(JSON.stringify(value))
}

function widgets(config) {
  var layout = plain(plain(config.bar).layout)
  return Object.keys(layout).reduce(function(all, section) {
    return all.concat(Array.isArray(layout[section]) ? layout[section] : [])
  }, [])
}

function custom(widget) {
  return !!(widget.type || widget.exec || widget.source)
}

// Calls back with each widget on the bar that the theme styles where the user has
// it, with bar.widgets, and with that style.
function eachStyled(config, callback) {
  var styles = plain(config.bar).widgets
  if (!Array.isArray(styles)) return
  var layout = plain(config.bar.layout)
  for (var section in layout) {
    if (!Array.isArray(layout[section])) continue
    layout[section] = layout[section].map(function(item) {
      var widget = typeof item === "string" ? { id: item } : item
      var style = widget && !custom(widget) && styles.filter(function(entry) { return entry.id === widget.id })[0]
      return style ? callback(widget, style) : item
    })
  }
}

// Only the keys the theme sets now: the user may have changed more in its other mode.
function over(config, theme, layer) {
  var shown = clone(config)
  for (var section in theme) {
    shown[section] = plain(shown[section])
    for (var key in theme[section]) {
      if (!layer[section] || !(key in layer[section])) continue
      if (layer[section][key] === null) delete shown[section][key]
      else shown[section][key] = clone(layer[section][key])
    }
  }
  return shown
}

// The config to show. A widget the theme lists keeps the settings the user gave
// it, such as Elsewhen's cities, unless it runs a command or file of theirs.
function lay(own, theme, edits) {
  theme = clone(theme)
  widgets(theme).forEach(function(widget) {
    var mine = widgets(own).filter(function(item) { return item && item.id === widget.id })[0]
    if (mine && !custom(mine)) Object.assign(widget, Object.assign({}, mine, widget))
  })
  var shown = over(over(own, theme, theme), theme, plain(edits))
  eachStyled(shown, function(widget, style) { return Object.assign(widget, style) })
  return shown
}

// Takes the theme's styles off the bar again, for what the user had there. One
// they changed goes to bar.widgets, for this theme.
function unstyle(config, own) {
  var changed = clone(plain(config.bar).widgets || [])
  var had = widgets(own).filter(function(item) { return item && !custom(item) })
  eachStyled(config, function(widget, style) {
    var at = had.findIndex(function(item) { return (item.id || item) === widget.id })
    var mine = at < 0 ? {} : plain(had.splice(at, 1)[0])
    for (var key in style) {
      if (key === "id") continue
      if (key in widget && JSON.stringify(widget[key]) !== JSON.stringify(style[key]))
        changed.filter(function(entry) { return entry.id === widget.id })[0][key] = widget[key]
      if (key in mine) widget[key] = mine[key]
      else delete widget[key]
    }
    return widget
  })
  if (changed.length) config.bar.widgets = changed
}

// The two parts of a changed config. The keys the theme sets are changed for
// that theme alone, and the rest is the user's own. `edits` are those so far.
function split(next, own, theme, edits) {
  var shown = lay(own, theme, edits)
  next = clone(next)
  unstyle(next, own)
  var mine = clone(next)
  edits = clone(plain(edits))
  for (var section in theme) {
    edits[section] = plain(edits[section])
    mine[section] = plain(mine[section])
    for (var key in theme[section]) {
      var value = plain(next[section])[key]
      if (JSON.stringify(value) !== JSON.stringify(shown[section][key])) edits[section][key] = value === undefined ? null : value
      mine[section][key] = plain(own[section])[key]
    }
    if (!own[section] && Object.keys(mine[section]).every(function(key) { return mine[section][key] === undefined })) delete mine[section]
  }
  return { own: clone(mine), edits: clone(edits) }
}

if (typeof module !== "undefined") module.exports = { lay: lay, split: split }
