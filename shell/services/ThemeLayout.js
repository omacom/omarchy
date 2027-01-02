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

// A dock the theme puts in the bar takes its middle. The user's widgets there are
// shown on the right, the very center, such as the clock, last, and go back to
// the middle before a change is saved.
var ASIDE = ["centerBegin", "centerEnd", "right", "center"]

function dockInBar(theme, edits) {
  return Object.assign({}, theme.dock, plain(edits).dock).position === "bar" && !plain(theme.bar).layout
}

function screensForMonitors(screens, monitors) {
  var list = screens || []
  if (!Array.isArray(monitors) || monitors.length === 0) return list
  var matched = list.filter(function(screen) { return screen && monitors.indexOf(String(screen.name)) !== -1 })
  return matched.length > 0 ? matched : list
}

function dockInBarMonitors(shown, theme, edits, screens) {
  if (!dockInBar(theme, edits)) return []
  var dockNames = screensForMonitors(screens, plain(shown.dock).monitors).map(function(screen) { return String(screen.name) })
  return screensForMonitors(screens, plain(shown.bar).monitors)
    .map(function(screen) { return String(screen.name) })
    .filter(function(name) { return dockNames.indexOf(name) !== -1 })
}

function setAside(layout) {
  var right = ASIDE.reduce(function(all, section) { return all.concat(layout[section] || []) }, [])
  return Object.assign({}, layout, { centerBegin: [], center: [], centerEnd: [], right: right })
}

// Cuts the right back into sections in the order shown, so that as few widgets as
// can be leave the one they were in: a widget moved between others joins theirs.
function putBack(layout, own) {
  var back = Object.assign({}, layout, { right: [] })
  var right = layout.right || []
  var id = function(widget) { return widget && (widget.id || widget) }
  var cuts = ASIDE.map(function() { return { moved: 0, sections: [] } })
  right.forEach(function(widget) {
    var best = null
    var homes = ASIDE.filter(function(section) { return (own[section] || []).some(function(mine) { return id(mine) === id(widget) }) })
    if (!homes.length) homes = ["right"]
    cuts = ASIDE.map(function(section, i) {
      if (!best || cuts[i].moved < best.moved) best = cuts[i]
      return { moved: best.moved + (homes.indexOf(section) < 0 ? 1 : 0), sections: best.sections.concat(section) }
    })
  })
  var cut = cuts.reduce(function(best, cut) { return cut.moved < best.moved ? cut : best })
  right.forEach(function(widget, i) { back[cut.sections[i]] = (back[cut.sections[i]] || []).concat([widget]) })
  ASIDE.forEach(function(section) { if (!own[section] && back[section] && !back[section].length) delete back[section] })
  return back
}

// The config to show. A widget the theme lists keeps the settings the user gave
// it, such as Elsewhen's cities, unless it runs a command or file of theirs.
function lay(own, theme, edits, aside) {
  theme = clone(theme)
  widgets(theme).forEach(function(widget) {
    var mine = widgets(own).filter(function(item) { return item && item.id === widget.id })[0]
    if (mine && !mine.type && !mine.exec && !mine.source) Object.assign(widget, Object.assign({}, mine, widget))
  })
  var shown = over(over(own, theme, theme), theme, plain(edits))
  if (aside !== false && dockInBar(theme, edits) && plain(shown.bar).layout) shown.bar.layout = setAside(shown.bar.layout)
  return shown
}

// The two parts of a changed config. The keys the theme sets are changed for
// that theme alone, and the rest is the user's own. `edits` are those so far.
function split(next, own, theme, edits, aside) {
  var inBar = aside !== false && dockInBar(theme, edits)
  var shown = lay(own, theme, edits, inBar)
  var mine = clone(next)
  if (inBar && plain(mine.bar).layout) {
    var layout = plain(plain(own.bar).layout)
    mine.bar.layout = JSON.stringify(mine.bar.layout) === JSON.stringify(shown.bar.layout) ? layout : putBack(mine.bar.layout, layout)
  }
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

// The bar as it is drawn, with the theme's bar.widgets on the user's widgets.
function styled(bar) {
  if (!Array.isArray(bar.widgets)) return bar
  bar = clone(bar)
  for (var section in plain(bar.layout)) {
    if (!Array.isArray(bar.layout[section])) continue
    bar.layout[section] = bar.layout[section].map(function(widget) {
      var style = bar.widgets.filter(function(style) { return widget && style.id === (widget.id || widget) })[0]
      return style ? Object.assign({}, plain(widget), style) : widget
    })
  }
  return bar
}

if (typeof module !== "undefined") module.exports = { lay: lay, split: split, styled: styled, dockInBarMonitors: dockInBarMonitors }
