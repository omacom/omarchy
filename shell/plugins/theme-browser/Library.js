// The local library stores catalog slugs and case-insensitive GitHub logins.
// No titles, URLs or other display text from the registry go into the file.
function slug(value) {
  return typeof value === "string" && /^[a-z0-9_][a-z0-9._+-]{0,127}$/.test(value)
    && value.indexOf("..") < 0 ? value : ""
}

function login(value) {
  return typeof value === "string" && /^[a-zA-Z0-9][a-zA-Z0-9-]{0,38}$/.test(value)
    ? value.toLowerCase() : ""
}

function clean(values, validate) {
  if (!Array.isArray(values)) return []
  var set = Object.create(null)
  for (var i = 0; i < Math.min(values.length, 10000); i++) {
    var key = validate(values[i])
    if (key) set[key] = true
  }
  return Object.keys(set)
}

function parse(text) {
  try {
    var data = JSON.parse(text)
    return data && typeof data === "object" && !Array.isArray(data) ? data : null
  } catch (e) {
    return null
  }
}

// There is something in the file, but not a library: it is kept aside before
// anything is saved over it.
function damaged(text) {
  return String(text || "").trim() !== "" && !parse(text)
}

function read(text) {
  var data = parse(text) || {}
  var following = clean(data.following, login)
  var alerts = data.alerts === true && following.length > 0
  return {
    bookmarks: clean(data.bookmarks, slug),
    following: following,
    alerts: alerts,
    pending: alerts ? clean(data.pending, login).filter(function(key) { return following.indexOf(key) !== -1 }) : [],
    seen: clean(data.seen, slug),
    lastBuild: Number.isSafeInteger(data.lastBuild) && data.lastBuild > 0 && data.lastBuild <= Date.now() + 300000 ? data.lastBuild : 0
  }
}

function toggle(list, key) {
  if (!key) return list
  if (list.indexOf(key) !== -1) return list.filter(function(item) { return item !== key })
  return list.concat([key])
}

// Mark entries once when the catalog or the library changes, not per keystroke.
function mark(themes, library) {
  var bookmarks = Object.create(null)
  var following = Object.create(null)
  library.bookmarks.forEach(function(name) { bookmarks[name] = true })
  library.following.forEach(function(artist) { following[artist] = true })
  themes.forEach(function(theme) {
    theme.bookmarked = bookmarks[theme.name] === true
    theme.followed = following[login(theme.artist)] === true
  })
}

// Newly followed artists need a live snapshot. A cached catalog can be days
// old, so remember who is waiting across offline starts and shell reloads.
function startBaseline(library, artist) {
  if (!library.alerts) {
    library.pending = []
    library.seen = []
    library.lastBuild = 0
  } else if (!artist) {
    library.pending = library.following.slice()
  } else if (library.following.indexOf(artist) !== -1) {
    library.pending = clean(library.pending.concat([artist]), login)
  } else {
    library.pending = library.pending.filter(function(key) { return key !== artist })
  }
}

function finishBaseline(library, requested, doc) {
  if (!library.alerts || !validCatalog(doc) || buildTime(doc.generated_at) < library.lastBuild) return null
  var ready = library.pending.filter(function(key) { return requested.indexOf(key) !== -1 })
  if (!ready.length) return null
  var names = []
  doc.themes.forEach(function(theme) {
    if (theme && ready.indexOf(artistOf(theme)) !== -1) names.push(theme.slug)
  })
  return Object.assign({}, library, {
    seen: clean(names.concat(library.seen), slug),
    pending: library.pending.filter(function(key) { return ready.indexOf(key) === -1 })
  })
}

function artistOf(theme) {
  var author = theme.author
  return login(author && typeof author === "object" ? author.login : author)
}

function validCatalog(doc) {
  return doc && Array.isArray(doc.themes) && doc.themes.length > 0 && doc.themes.length <= 10000
    && buildTime(doc.generated_at) > 0
}

function buildTime(stamp) {
  var value = typeof stamp === "string" && stamp.length <= 40 ? Date.parse(stamp) : NaN
  return value > 0 && value <= Date.now() + 300000 ? value : 0
}

// Both the background check and a manual refresh come here.
// Only validated slugs and logins may reach the desktop notification.
function releases(library, doc) {
  if (!library.alerts || library.pending.length === library.following.length || !validCatalog(doc)) return null
  var stamp = buildTime(doc.generated_at)
  if (stamp <= library.lastBuild) return null

  var seen = Object.create(null)
  library.seen.forEach(function(name) { seen[name] = true })
  var items = []
  for (var i = 0; i < doc.themes.length; i++) {
    var theme = doc.themes[i]
    var name = slug(theme && theme.slug)
    if (!name || seen[name]) continue
    var artist = artistOf(theme)
    if (library.following.indexOf(artist) === -1 || library.pending.indexOf(artist) !== -1) continue
    seen[name] = true
    items.push({ name: name, artist: artist })
  }
  return { stamp: stamp, items: items }
}

// A failed send must leave the same build eligible for the next check.
// Merge into the current library to preserve edits made during delivery.
function afterDelivery(library, result, success) {
  if (!success || !library.alerts || !result) return null
  var names = result.items.map(function(item) { return item.name })
  return Object.assign({}, library, {
    seen: clean(library.seen.concat(names).slice(-10000), slug),
    lastBuild: Math.max(library.lastBuild, result.stamp)
  })
}

if (typeof module !== "undefined") module.exports = {
  slug, login, read, damaged, toggle, mark, startBaseline, finishBaseline, releases, afterDelivery
}
