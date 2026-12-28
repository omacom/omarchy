.pragma library

// What the theme in use sets of shell.json (unpacked/shell.json, written by
// omarchy-theme-unpack from its [bar], [dock] and [desktop]) goes over the
// user's own, key by key, and never into their file. null takes a key away.

function plain(value) {
  return value !== null && typeof value === "object" && !Array.isArray(value) ? value : {}
}

function clone(value) {
  return JSON.parse(JSON.stringify(value))
}

function entry(value) {
  return typeof value === "string" ? { id: value } : plain(value)
}

function entries(config) {
  var layout = plain(plain(config.bar).layout)
  var found = []
  for (var section in layout)
    for (var i = 0; Array.isArray(layout[section]) && i < layout[section].length; i++)
      found.push(layout[section][i] = entry(layout[section][i]))
  return found
}

function byId(list, id) {
  return list.filter(function(item) { return item && item.id === id })[0]
}

// The widget by that id, unless it is there twice or is a command or file of the
// user's own, which have no settings to share.
function only(list, id) {
  var found = list.filter(function(item) { return item.id === id })
  return found.length === 1 && !custom(found[0]) ? found[0] : undefined
}

function custom(item) {
  return !!(item.type || item.exec || item.source)
}

function without(list, id) {
  return list.filter(function(item) { return entry(item).id !== id })
}

// The user's plugins that are on because they are on their bar.
function onBar(own) {
  return entries(clone(own)).filter(function(item) {
    return !/^omarchy\./.test(item.id) && !custom(item) && !byId(own.plugins || [], item.id)
  })
}

// The config to show. A widget keeps the settings the user gave it, such as
// Elsewhen's cities, under the ones the theme gives it.
function lay(own, theme) {
  var shown = clone(own)
  theme = clone(theme)
  var mine = entries(clone(own))
  var widgets = entries(theme)
  widgets.forEach(function(item) {
    var settings = Object.assign({}, only(widgets, item.id) && only(mine, item.id), item)
    for (var key in settings) {
      if (settings[key] === null) delete item[key]
      else item[key] = settings[key]
    }
  })
  for (var section in theme) {
    shown[section] = Object.assign({}, plain(shown[section]), theme[section])
    for (var key in shown[section]) if (shown[section][key] === null) delete shown[section][key]
  }
  // Those the theme's bar covers keep running.
  onBar(own).forEach(function(item) {
    if (!byId(entries(clone(shown)), item.id)) shown.plugins = (shown.plugins || []).concat([item])
  })
  return shown
}

// The two halves of a changed config. What the theme sets goes with the theme,
// and the rest is the user's.
function split(next, own, theme) {
  var mine = clone(next)
  var themed = clone(theme)
  for (var section in theme) {
    mine[section] = plain(mine[section])
    for (var key in theme[section]) {
      var value = plain(next[section])[key]
      themed[section][key] = value === undefined ? null : clone(value)
      if (plain(own[section])[key] === undefined) delete mine[section][key]
      else mine[section][key] = clone(own[section][key])
    }
    if (!own[section] && !Object.keys(mine[section]).length) delete mine[section]
  }
  if (!plain(theme.bar).layout) return { own: mine, theme: themed }

  var before = entries(clone(theme))
  var kept = entries(mine)
  var after = entries(themed)
  after.forEach(function(item) {
    var added = !byId(before, item.id)
    var set = added ? { id: item.id } : only(before, item.id)
    var settings = only(kept, item.id)
    var key
    if (set && settings && only(after, item.id)) {
      // One just put back on the bar comes without settings, and takes the user's.
      if (!added) for (key in settings) if (!(key in set) && !(key in item)) delete settings[key]
      for (key in item) if (!(key in set)) {
        settings[key] = item[key]
        delete item[key]
      }
      for (key in set) if (!(key in item) && key in settings) item[key] = null
    } else if (added && !byId(kept, item.id) && plain(mine.bar).layout) {
      // A widget just put on the bar stays when the theme goes.
      for (var place in themed.bar.layout)
        if (themed.bar.layout[place].indexOf(item) !== -1)
          mine.bar.layout[place] = (mine.bar.layout[place] || []).concat([clone(item)])
    }
  })
  onBar(own).forEach(function(item) {
    var running = byId(next.plugins || [], item.id)
    if (running) mine.plugins = without(mine.plugins, item.id)
    if (!running && byId(entries(clone(next)), item.id)) return
    for (var place in mine.bar.layout)
      mine.bar.layout[place] = running
        ? mine.bar.layout[place].map(function(other) { return other.id === item.id ? clone(running) : other })
        : without(mine.bar.layout[place], item.id)
  })
  return { own: mine, theme: themed }
}
