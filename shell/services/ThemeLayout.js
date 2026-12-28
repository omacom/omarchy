// What the theme in use sets of shell.json (unpacked/shell.json, written by
// omarchy-theme-unpack from its [bar], [dock] and [desktop]) goes over the
// user's own, key by key, and never into their file. null takes a key away.

function plain(value) {
  return value !== null && typeof value === "object" && !Array.isArray(value) ? value : {}
}

function clone(value) {
  return JSON.parse(JSON.stringify(value))
}

// The bar's widgets by id. One listed twice, or that is a command or file of
// the user's own, has no settings to share and is null.
function widgets(config) {
  var layout = plain(plain(config.bar).layout)
  var found = {}
  for (var section in layout) {
    if (!Array.isArray(layout[section])) continue
    layout[section] = layout[section].map(function(item) { return typeof item === "string" ? { id: item } : plain(item) })
    layout[section].forEach(function(item) {
      found[item.id] = item.id in found || item.type || item.exec || item.source ? null : item
    })
  }
  return found
}

function dropNulls(item) {
  for (var key in item) if (item[key] === null) delete item[key]
}

// The config to show. A widget keeps the settings the user gave it, such as
// Elsewhen's cities, under the ones the theme gives it.
function lay(own, theme) {
  var shown = clone(own)
  theme = clone(theme)
  var mine = widgets(clone(own))
  var themed = widgets(theme)
  for (var id in themed) {
    if (!themed[id]) continue
    Object.assign(themed[id], Object.assign({}, mine[id], themed[id]))
    dropNulls(themed[id])
  }
  for (var section in theme) {
    shown[section] = Object.assign({}, plain(shown[section]), theme[section])
    dropNulls(shown[section])
  }
  return shown
}

// The two halves of a changed config. What the theme sets goes with the theme,
// and the rest is the user's. `theme` has the user's changes so far, which may
// have dropped a widget that `original` says the theme gave a setting.
function split(next, own, theme, original) {
  var mine = clone(next)
  var themed = clone(theme)
  for (var section in theme) {
    mine[section] = plain(mine[section])
    for (var key in theme[section]) {
      var value = plain(next[section])[key]
      themed[section][key] = value === undefined ? null : clone(value)
      mine[section][key] = plain(own[section])[key]
    }
    if (!own[section] && !Object.keys(plain(next[section])).some(function(key) { return !(key in theme[section]) })) delete mine[section]
  }
  mine = clone(mine)
  // With no bar of the user's own, they keep the fallback one.
  if (theme.bar && !own.bar) delete mine.bar
  if (!plain(theme.bar).layout) return { own: mine, theme: themed }

  var before = widgets(clone(theme))
  var given = widgets(clone(original))
  var kept = widgets(mine)
  var after = widgets(themed)
  for (var id in after) {
    var item = after[id]
    var added = !(id in before)
    if (item && kept[id] && before[id] !== null && given[id] !== null) share(item, kept[id], given[id] || { id: id }, added)
    else if (added && !(id in kept) && plain(mine.bar).layout) {
      // A widget just put on the bar stays when the theme goes.
      for (var place in themed.bar.layout)
        mine.bar.layout[place] = (mine.bar.layout[place] || []).concat(clone(themed.bar.layout[place].filter(function(other) { return other.id === id })))
    }
  }
  return { own: mine, theme: themed }
}

// A widget's settings, but for those the theme set, are the user's. One just
// put back on the bar comes without any, and takes the user's.
function share(item, settings, set, added) {
  for (var key in Object.assign({}, settings, item)) {
    if (key in set) {
      if (!(key in item) && !added) item[key] = null
    } else if (key in item) {
      settings[key] = item[key]
      delete item[key]
    } else if (!added) delete settings[key]
  }
}

if (typeof module !== "undefined") module.exports = { lay: lay, split: split }
