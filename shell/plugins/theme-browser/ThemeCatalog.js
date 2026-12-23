// Pure logic for the theme browser: what a catalog entry looks like once
// parsed, and which entries a set of filters leaves on screen. Kept out of the
// QML so tests/catalog.test.js can load it in Node.

var NEW_WINDOW_DAYS = 7

// A theme name is about to be handed to omarchy-theme-install on a command
// line, so the catalog is held to the same characters that command accepts.
var THEME_NAME = /^[a-z0-9_][a-z0-9._+-]*$/

var HUES = ["red", "orange", "yellow", "green", "teal", "blue", "purple", "pink", "gray"]

// Independent toggles, mirroring the flags omarchy-theme-browse takes. Dark and
// light contradict, so turning one on turns the other off.
var TOGGLES = [
  { key: "dark" },
  { key: "light" },
  { key: "featured" },
  { key: "installed" },
  { key: "video" },
  { key: "bookmarks" },
  { key: "following" }
]

// tr is an optional translate(key, english) from the QML side (I18n.t) and
// fmt a number formatter (I18n.formatNumber); without them the English text
// and plain digits stand, which is what the Node tests assert.
function translator(tr) {
  return typeof tr === "function" ? tr : function(key, english) { return english }
}

function toggleLabel(key, tr) {
  var t = translator(tr)
  if (key === "dark") return t("themeBrowser.filterDark", "Dark")
  if (key === "light") return t("themeBrowser.filterLight", "Light")
  if (key === "featured") return t("themeBrowser.filterFeatured", "Featured")
  if (key === "onlyNew") return t("themeBrowser.filterNew", "New")
  if (key === "installed") return t("themeBrowser.installed", "Installed")
  if (key === "video") return t("themeBrowser.filterVideo", "Video")
  if (key === "bookmarks") return t("themeBrowser.filterBookmarks", "Bookmarks")
  if (key === "following") return t("themeBrowser.filterFollowing", "Following")
  return key
}

// A hue as the reader's language names it; one the list does not know stands as
// the catalog wrote it.
function hueLabel(hue, tr) {
  var t = translator(tr)
  if (hue === "red") return t("themeBrowser.hueRed", "Red")
  if (hue === "orange") return t("themeBrowser.hueOrange", "Orange")
  if (hue === "yellow") return t("themeBrowser.hueYellow", "Yellow")
  if (hue === "green") return t("themeBrowser.hueGreen", "Green")
  if (hue === "teal") return t("themeBrowser.hueTeal", "Teal")
  if (hue === "blue") return t("themeBrowser.hueBlue", "Blue")
  if (hue === "purple") return t("themeBrowser.huePurple", "Purple")
  if (hue === "pink") return t("themeBrowser.huePink", "Pink")
  if (hue === "gray") return t("themeBrowser.hueGray", "Gray")
  return String(hue || "")
}

function emptyFilters() {
  return { search: "", hue: "", collection: "", dark: false, light: false, featured: false, onlyNew: false, installed: false, video: false, bookmarks: false, following: false }
}

function filtersFromPayload(payload) {
  var f = emptyFilters()
  if (!payload || typeof payload !== "object") return f

  f.search = String(payload.search || "")
  f.hue = String(payload.hue || "")
  f.collection = String(payload.collection || "")
  f.dark = payload.dark === true
  f.light = payload.light === true
  f.featured = payload.featured === true
  f.onlyNew = payload.onlyNew === true
  f.installed = payload.installed === true
  f.video = payload.video === true
  f.bookmarks = payload.bookmarks === true
  f.following = payload.following === true
  return f
}

function toggleFilter(filters, key) {
  var next = {}
  for (var k in filters) next[k] = filters[k]

  next[key] = !next[key]
  if (key === "dark" && next.dark) next.light = false
  if (key === "light" && next.light) next.dark = false
  return next
}

function activeCount(filters) {
  var n = 0
  for (var i = 0; i < TOGGLES.length; i++) {
    if (filters[TOGGLES[i].key]) n++
  }
  // No button turns these on, but a payload can.
  if (filters.onlyNew) n++
  if (filters.hue) n++
  if (filters.collection) n++
  return n
}

// The catalog is 1.6 MB of JSON, so it is parsed once: readCatalog hands back
// the document, and the functions that read it take that or the raw text.
function readCatalog(raw) {
  if (raw && typeof raw === "object") return raw
  try {
    return JSON.parse(String(raw || "")) || null
  } catch (e) {
    return null
  }
}

// The catalog says `slug` and `author`; the shell says name and artist.
function parseCatalog(raw) {
  var parsed = readCatalog(raw)

  var themes = (parsed && parsed.themes) || []
  var out = []

  for (var i = 0; i < themes.length; i++) {
    var t = themes[i]
    if (!t || !THEME_NAME.test(String(t.slug || ""))) continue

    var colors = t.colors || {}
    var backgrounds = t.backgrounds || {}

    var entry = {
      name: String(t.slug),
      title: String(t.name || t.slug),
      repo: String(t.repo || ""),
      artist: String(typeof t.author === "object" && t.author ? (t.author.login || "") : (t.author || "")),
      description: String(t.description || ""),
      license: String(t.license || ""),
      mode: String(t.mode || ""),
      hue: String(t.hue || ""),
      tags: tagsOf(t.tags),
      generation: String(t.generation || ""),
      stars: Number(t.stars || 0),
      installs: 0,
      weekInstalls: 0,
      monthInstalls: 0,
      archived: t.archived === true,
      addedAt: String(t.added_at || ""),
      commit: String(t.commit || ""),
      featured: t.featured === true,
      accent: String(t.accent || colors.accent || ""),
      background: String(t.background || colors.background || ""),
      palette: paletteOf(colors),
      backgroundCount: Number(backgrounds.count || 0),
      backgroundBytes: Number(backgrounds.total_bytes || 0),
      hasVideo: backgrounds.has_video === true,
      introCount: countIn(t.installed_files, "backgrounds/intros/"),
      loopCount: countIn(t.installed_files, "backgrounds/loops/"),
      ignoredOnInstall: Array.isArray(t.ignored_on_install) ? t.ignored_on_install : []
    }
    entry.haystack = haystackOf(entry)
    entry.prose = proseOf(entry.description)
    var accentHex = parseHex(entry.accent)
    entry.accentLab = accentHex ? toLab(accentHex) : null
    out.push(entry)
  }

  return out
}

function tagsOf(tags) {
  var out = []
  if (!Array.isArray(tags)) return out
  for (var i = 0; i < tags.length; i++) {
    if (typeof tags[i] === "string" && tags[i]) out.push(tags[i])
  }
  return out
}

// What a typed word is looked for in.
function haystackOf(theme) {
  return (theme.title + " " + theme.name + " " + theme.artist + " " + theme.hue + " "
    + (theme.tags || []).join(" ")).toLowerCase()
}

// Curated lists of themes, in the curators' order. A seasonal one carries the
// days of the year it runs between ("12-01" to "01-05", which may wrap the new
// year) and is only offered inside them. The Featured collection is left out:
// its themes carry the featured flag, which already has a filter of its own.
function parseCollections(raw, today) {
  var parsed = readCatalog(raw)
  var list = (parsed && parsed.collections) || []
  var out = []
  if (!Array.isArray(list)) return out

  for (var i = 0; i < list.length; i++) {
    var c = list[i]
    if (!c || typeof c.slug !== "string" || !c.slug || c.slug === "featured") continue
    if (!Array.isArray(c.themes) || c.themes.length === 0) continue
    if (!inSeason(c.from, c.until, today)) continue

    var themes = []
    for (var j = 0; j < c.themes.length; j++) {
      if (typeof c.themes[j] === "string") themes.push(c.themes[j])
    }

    out.push({
      slug: c.slug,
      title: String(c.title || c.slug),
      description: String(c.description || ""),
      themes: themes
    })
  }

  return out
}

function inSeason(from, until, today) {
  var day = /^\d\d-\d\d$/
  if (!day.test(String(from || "")) || !day.test(String(until || ""))) return true
  var now = (today || new Date()).toISOString().slice(5, 10)
  return from <= until ? (now >= from && now <= until) : (now >= from || now <= until)
}

function collectionBySlug(collections, slug) {
  var list = collections || []
  for (var i = 0; i < list.length; i++) {
    if (list[i].slug === slug) return list[i]
  }
  return null
}

// Tab walks All, then each collection, and round again.
function nextCollection(collections, slug, delta) {
  var slugs = [""]
  var list = collections || []
  for (var i = 0; i < list.length; i++) slugs.push(list[i].slug)
  var at = Math.max(0, slugs.indexOf(slug))
  return slugs[(at + delta + slugs.length) % slugs.length]
}

// ---------------------------------------------------------------- colors
//
// A search can carry a color: "#ff8800" or "#f80" finds the themes with a
// color near it, closest first, and a color's name finds the themes of that
// hue. Nearness is measured in OKLab, where equal distances look about equally
// different, against the theme's accent: the one color that is the theme's
// own, where the rest of a palette holds a red, a green and a blue whatever
// the theme looks like. Every theme this finds, themes.omarchy.org's color
// search finds too, in the same order; the site finds some more besides.

// How far an accent may sit from the color asked for and still count.
var COLOR_REACH = 0.08

// Names people type for the hues the catalog sorts themes into.
var HUE_NAMES = {
  red: "red", crimson: "red", scarlet: "red",
  orange: "orange", amber: "orange",
  yellow: "yellow", gold: "yellow",
  green: "green", lime: "green", emerald: "green",
  teal: "teal", cyan: "teal", aqua: "teal", turquoise: "teal",
  blue: "blue", navy: "blue", azure: "blue",
  purple: "purple", violet: "purple", lavender: "purple", indigo: "purple",
  pink: "pink", magenta: "pink", rose: "pink",
  gray: "gray", grey: "gray", mono: "gray", monochrome: "gray"
}

function parseHex(text) {
  var m = /^#?([0-9a-f]{3}|[0-9a-f]{6})$/i.exec(String(text || "").trim())
  if (!m) return null
  var hex = m[1].toLowerCase()
  if (hex.length === 3) hex = hex[0] + hex[0] + hex[1] + hex[1] + hex[2] + hex[2]
  return "#" + hex
}

function toLab(hex) {
  function linear(v) {
    v /= 255
    return v <= 0.04045 ? v / 12.92 : Math.pow((v + 0.055) / 1.055, 2.4)
  }
  var r = linear(parseInt(hex.slice(1, 3), 16))
  var g = linear(parseInt(hex.slice(3, 5), 16))
  var b = linear(parseInt(hex.slice(5, 7), 16))
  var l = Math.cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b)
  var m = Math.cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b)
  var s = Math.cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b)
  return [
    0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
    1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
    0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s
  ]
}

function colorDistance(theme, lab) {
  var own = theme.accentLab
  if (!own) return Infinity
  var dl = own[0] - lab[0]
  var da = own[1] - lab[1]
  var db = own[2] - lab[2]
  return Math.sqrt(dl * dl + da * da + db * db)
}

// What was typed, taken apart: the words to look for and the color, if any.
// A word that starts with # is a color or the start of one, never text, so a
// half-typed "#ff8" narrows nothing rather than emptying the grid.
function parseSearch(search) {
  var parts = String(search || "").trim().toLowerCase().split(/\s+/)
  var words = []
  var color = ""

  for (var i = 0; i < parts.length; i++) {
    if (!parts[i]) continue
    if (parts[i].charAt(0) === "#") {
      var hex = parts[i].length === 4 || parts[i].length === 7 ? parseHex(parts[i]) : null
      if (hex) color = hex
    } else {
      words.push(parts[i])
    }
  }

  return { words: words, color: color }
}

// The color a search asks for, as "#rrggbb", or "" when it asks for none.
function searchColor(search) {
  return parseSearch(search).color
}

// Intros and loops are the videos directly in their folder that an install
// checks out; the catalog lists them among the installed files.
function countIn(files, folder) {
  if (!Array.isArray(files)) return 0
  var n = 0
  for (var i = 0; i < files.length; i++) {
    var path = String(files[i])
    if (path.indexOf(folder) === 0 && path.indexOf("/", folder.length) === -1) n++
  }
  return n
}

// Accent and the two grounds first, then the terminal hues in their usual order.
var PALETTE_KEYS = ["accent", "background", "foreground", "red", "yellow", "green", "cyan", "blue", "magenta"]

function paletteOf(colors) {
  var out = []
  for (var i = 0; i < PALETTE_KEYS.length; i++) {
    var value = colors[PALETTE_KEYS[i]]
    if (typeof value === "string" && value) out.push(value)
  }
  return out
}

function newCutoff(today) {
  var cutoff = new Date((today || new Date()).getTime() - NEW_WINDOW_DAYS * 86400000)
  return cutoff.toISOString().slice(0, 10)
}

function isNew(theme, today) {
  if (!theme.addedAt) return false
  return theme.addedAt >= newCutoff(today)
}

// A refresh is judged by whether the registry's build stamp moved, not by
// whether the list did.
function generatedAt(raw) {
  var parsed = readCatalog(raw)
  return String((parsed && parsed.generated_at) || "")
}

// The description as plain words with a space before each, so a search can
// ask for a word's start: "red" finds "red" and "reddish", not "inspired".
function proseOf(description) {
  var words = String(description || "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim()
  return words ? " " + words : ""
}

// Every word has to be found: anywhere in the title, name, artist, hue or
// tags, as a name for the theme's hue ("cyan" finds the teal ones), or at the
// start of a word in the description.
function matchesWords(theme, words) {
  if (words.length === 0) return true
  var haystack = theme.haystack || haystackOf(theme)
  var prose = theme.prose !== undefined ? theme.prose : proseOf(theme.description)
  for (var i = 0; i < words.length; i++) {
    if (haystack.indexOf(words[i]) !== -1) continue
    if (HUE_NAMES[words[i]] && HUE_NAMES[words[i]] === theme.hue) continue
    if (words[i].length >= 3 && prose.indexOf(" " + words[i]) !== -1) continue
    return false
  }
  return true
}

function matches(theme, needle) {
  return matchesWords(theme, parseSearch(needle).words)
}

function passes(theme, filters, installed, today, members) {
  if (members && !members[theme.name]) return false
  if (filters.dark && theme.mode !== "dark") return false
  if (filters.light && theme.mode !== "light") return false
  if (filters.featured && !theme.featured) return false
  if (filters.installed && !installed[theme.name]) return false
  if (filters.onlyNew && !isNew(theme, today)) return false
  if (filters.video && !theme.hasVideo) return false
  if (filters.bookmarks && !theme.bookmarked) return false
  if (filters.following && !theme.followed) return false
  if (filters.hue && theme.hue !== filters.hue) return false
  return true
}

// Parse the optional install metrics JSON served by themes.omarchy.org/api/metrics.json.
function parseMetrics(raw) {
  var parsed = readCatalog(raw)
  var rawThemes = parsed && typeof parsed.themes === "object" && parsed.themes ? parsed.themes : {}
  var out = {}
  var hasData = false
  for (var slug in rawThemes) {
    if (!Object.prototype.hasOwnProperty.call(rawThemes, slug)) continue
    var m = rawThemes[slug]
    if (!m || typeof m !== "object") continue
    var total = Number(m.total || 0)
    var week = Number(m.week || 0)
    var month = Number(m.month || 0)
    if (total > 0 || week > 0 || month > 0) hasData = true
    out[slug] = { total: total, week: week, month: month }
  }
  return { themes: out, hasData: hasData }
}

// Overlay parsed install metrics onto a theme array without mutating inputs.
function applyMetrics(themes, metricsMap) {
  var map = metricsMap && typeof metricsMap === "object" ? metricsMap : {}
  var out = []
  for (var i = 0; i < themes.length; i++) {
    var t = themes[i]
    var m = map[t.name]
    var copy = {}
    for (var k in t) copy[k] = t[k]
    copy.installs = m ? Number(m.total || 0) : 0
    copy.weekInstalls = m ? Number(m.week || 0) : 0
    copy.monthInstalls = m ? Number(m.month || 0) : 0
    out.push(copy)
  }
  return out
}

// The orders the browser offers, in the order its sort control cycles them.
var SORTS = ["stars", "newest", "name"]
var METRIC_SORTS = ["trending", "installs"]

function availableSorts(hasMetrics) {
  return hasMetrics ? METRIC_SORTS.concat(SORTS) : SORTS.slice()
}

function nextSort(sort, list) {
  var choices = Array.isArray(list) && list.length > 0 ? list : SORTS
  var i = choices.indexOf(sort)
  return choices[(i + 1) % choices.length]
}

function sortLabel(sort, tr) {
  var t = translator(tr)
  if (sort === "trending") return t("themeBrowser.sortTrending", "Trending")
  if (sort === "installs") return t("themeBrowser.sortInstalls", "Most installed")
  if (sort === "newest") return t("themeBrowser.sortNewest", "Newest")
  if (sort === "name") return t("themeBrowser.sortName", "A\u2013Z")
  if (sort === "closest") return t("themeBrowser.sortClosest", "Closest color")
  if (sort === "curated") return t("themeBrowser.sortCurated", "Curators' order")
  return t("themeBrowser.sortStars", "Most starred")
}

function byTitle(a, b) {
  var x = a.title.toLowerCase()
  var y = b.title.toLowerCase()
  return x < y ? -1 : x > y ? 1 : 0
}

// Most starred unless another order is asked for; ties fall back to the title.
function compareFor(sort) {
  if (sort === "trending") {
    return function(a, b) {
      return ((b.weekInstalls || 0) - (a.weekInstalls || 0))
        || ((b.monthInstalls || 0) - (a.monthInstalls || 0))
        || (b.stars - a.stars)
        || byTitle(a, b)
    }
  }
  if (sort === "installs") {
    return function(a, b) {
      return ((b.installs || 0) - (a.installs || 0))
        || (b.stars - a.stars)
        || byTitle(a, b)
    }
  }
  if (sort === "newest") return function(a, b) { return a.addedAt < b.addedAt ? 1 : a.addedAt > b.addedAt ? -1 : byTitle(a, b) }
  if (sort === "name") return byTitle
  return function(a, b) { return (b.stars - a.stars) || byTitle(a, b) }
}

// How many themes would show with `patch` laid over the current filters: the
// number beside each filter, so a reader can see what turning it on leaves.
function countWith(themes, filters, installedNames, patch, today, collections) {
  var next = {}
  var k
  for (k in filters) next[k] = filters[k]
  for (k in patch) next[k] = patch[k]
  return select(themes, next, installedNames, today, collections).themes.length
}

// Every number the filter bar shows, from one walk over the catalog: what each
// mode, toggle and collection would leave if it were the one turned on, the
// rest of the filters staying as they are. The same answers countWith gives one
// at a time; this is what a keystroke pays for instead of a walk per chip.
function counts(themes, filters, installedNames, today, collections) {
  var query = parseSearch(filters.search)
  var lab = query.color ? toLab(query.color) : null
  var offered = collections || []
  var current = filters.collection ? collectionBySlug(offered, filters.collection) : null
  var cutoff = new Date((today || new Date()).getTime() - NEW_WINDOW_DAYS * 86400000).toISOString().slice(0, 10)
  var installed = {}
  var memberOf = {}
  var list = installedNames || []
  var out = { all: 0, dark: 0, light: 0, featured: 0, onlyNew: 0, installed: 0, video: 0, bookmarks: 0, following: 0, collections: { "": 0 } }
  var i, j

  for (i = 0; i < list.length; i++) installed[list[i]] = true
  for (i = 0; i < offered.length; i++) {
    out.collections[offered[i].slug] = 0
    for (j = 0; j < offered[i].themes.length; j++) {
      var name = offered[i].themes[j]
      if (!memberOf[name]) memberOf[name] = {}
      memberOf[name][offered[i].slug] = true
    }
  }

  for (i = 0; i < themes.length; i++) {
    var t = themes[i]
    if (filters.hue && t.hue !== filters.hue) continue
    if (!matchesWords(t, query.words)) continue
    if (lab && colorDistance(t, lab) > COLOR_REACH) continue

    var isFeatured = t.featured === true
    var isFresh = !!t.addedAt && t.addedAt >= cutoff
    var isInstalled = installed[t.name] === true
    var slugs = memberOf[t.name] || {}

    var mode = (!filters.dark || t.mode === "dark") && (!filters.light || t.mode === "light")
    var feat = !filters.featured || isFeatured
    var fresh = !filters.onlyNew || isFresh
    var inst = !filters.installed || isInstalled
    var coll = !current || slugs[current.slug] === true
    var video = !filters.video || t.hasVideo === true
    var bookmark = !filters.bookmarks || t.bookmarked
    var following = !filters.following || t.followed

    if (mode && feat && fresh && inst && coll) {
      if (bookmark && following && t.hasVideo) out.video++
      if (video && following && t.bookmarked) out.bookmarks++
      if (video && bookmark && t.followed) out.following++
    }
    if (!video || !bookmark || !following) continue

    if (feat && fresh && inst && coll) {
      out.all++
      if (t.mode === "dark") out.dark++
      if (t.mode === "light") out.light++
    }
    if (mode && fresh && inst && coll && isFeatured) out.featured++
    if (mode && feat && inst && coll && isFresh) out.onlyNew++
    if (mode && feat && fresh && coll && isInstalled) out.installed++
    if (mode && feat && fresh && inst) {
      out.collections[""]++
      for (var slug in slugs) out.collections[slug]++
    }
  }

  return out
}

// The themes the filters leave, unordered, with what ordering them needs.
function select(themes, filters, installedNames, today, collections) {
  var query = parseSearch(filters.search)
  var lab = query.color ? toLab(query.color) : null
  var collection = filters.collection ? collectionBySlug(collections, filters.collection) : null
  var installed = {}
  var members = null
  var distances = {}
  var list = installedNames || []
  var i

  for (i = 0; i < list.length; i++) installed[list[i]] = true

  // A collection that is not offered (out of season, or gone) narrows nothing.
  if (collection) {
    members = {}
    for (i = 0; i < collection.themes.length; i++) members[collection.themes[i]] = i + 1
  }

  var out = []
  for (i = 0; i < themes.length; i++) {
    if (!passes(themes[i], filters, installed, today, members)) continue
    if (!matchesWords(themes[i], query.words)) continue
    if (lab) {
      var d = colorDistance(themes[i], lab)
      if (d > COLOR_REACH) continue
      distances[themes[i].name] = d
    }
    out.push(themes[i])
  }

  return { themes: out, searching: query.words.length > 0, distances: lab ? distances : null, members: members }
}

function filterThemes(themes, filters, installedNames, today, sort, collections) {
  var picked = select(themes, filters, installedNames, today, collections)
  var out = picked.themes

  if (picked.distances && (!sort || sort === "closest")) {
    // A color search reads closest first until another order is asked for.
    var distances = picked.distances
    out.sort(function(a, b) { return (distances[a.name] - distances[b.name]) || byTitle(a, b) })
  } else {
    out.sort(compareFor(sort))
  }

  return out
}

// Left and Right wrap around the list; Up and Down clamp, so Down on the last
// row stays put rather than jumping back to the top.
function movedIndex(index, count, delta, wrap) {
  if (count <= 0) return 0
  if (wrap) return (index + delta + count) % count
  var next = index + delta
  if (next < 0) return 0
  if (next >= count) return count - 1
  return next
}

// A name put into a sentence keeps its own direction and leaves the sentence's
// alone, so one written left to right does not turn a right-to-left line around.
function isolate(text) {
  var plain = String(text === undefined || text === null ? "" : text).replace(/[\u202a-\u202e\u2066-\u2069]/g, "")
  return "\u2068" + plain + "\u2069"
}

// Some digits write zero as a dot, and beside them " · " reads as one more. The
// two there are both belong to the Arabic script, which has its own comma.
function factSeparator(zeroDigit) {
  return zeroDigit === "\u0660" || zeroDigit === "\u06f0" ? "\u060c " : " · "
}

function humanBytes(bytes, fmt) {
  var number = typeof fmt === "function" ? fmt : function(v, decimals) { return decimals ? v.toFixed(decimals) : String(v) }
  if (!bytes) return ""
  var mb = bytes / 1048576
  if (mb < 1) return number(Math.round(bytes / 1024), 0) + " KB"
  return (mb < 10 ? number(mb, 1) : number(Math.round(mb), 0)) + " MB"
}

// Why an action failed, in one line. The scripts say it on stdout, as "Error:"
// or as an indented line under "Updating: <theme>"; git's progress is on stderr
// and is no reason. A command that says neither is taken at its last word.
function failureReason(stdout, stderr) {
  var out = String(stdout || "").split("\n")
  var err = String(stderr || "").split("\n")
  var lines = out.concat(err)
  var updating = ""
  var updates = 0
  var reason = ""
  var i, m

  for (i = 0; i < lines.length; i++) {
    m = /^Error:\s*(.+)$/.exec(lines[i])
    if (m) return m[1].trim()
  }

  for (i = 0; i < out.length; i++) {
    m = /^Updating: (.+)$/.exec(out[i])
    if (m) {
      updates++
      if (!reason) updating = m[1].trim()
    } else if (!reason && /^\s+(could not|the marketplace lists) /.test(out[i])) {
      reason = out[i].trim()
    }
  }
  if (reason) return updates > 1 ? updating + ": " + reason : reason

  for (i = err.length - 1; i >= 0; i--) {
    var line = err[i].trim()
    if (line && line.indexOf("Cloning into ") !== 0) return line
  }
  return ""
}

// Single-pass query used by the QML browser: computes filtered & sorted themes,
// toggle/collection counts, and outdated/update count in one walk.
function query(themes, filters, installedNames, today, sort, collections, outdatedNames) {
  var q = parseSearch(filters.search)
  var lab = q.color ? toLab(q.color) : null
  var offered = collections || []
  var current = filters.collection ? collectionBySlug(offered, filters.collection) : null
  var cutoff = newCutoff(today)
  var installed = {}
  var outdated = {}
  var memberOf = {}
  var members = null
  var distances = {}
  var countsOut = { all: 0, dark: 0, light: 0, featured: 0, onlyNew: 0, installed: 0, video: 0, bookmarks: 0, following: 0, collections: { "": 0 } }
  var updatesCount = 0
  var out = []
  var list = installedNames || []
  var outList = outdatedNames || []
  var i, j

  for (i = 0; i < list.length; i++) installed[list[i]] = true
  for (i = 0; i < outList.length; i++) outdated[outList[i]] = true
  for (i = 0; i < offered.length; i++) {
    countsOut.collections[offered[i].slug] = 0
    for (j = 0; j < offered[i].themes.length; j++) {
      var mName = offered[i].themes[j]
      if (!memberOf[mName]) memberOf[mName] = {}
      memberOf[mName][offered[i].slug] = true
    }
  }
  if (current) {
    members = {}
    for (i = 0; i < current.themes.length; i++) members[current.themes[i]] = i + 1
  }

  for (i = 0; i < themes.length; i++) {
    var t = themes[i]
    if (!matchesWords(t, q.words)) continue
    var d = Infinity
    if (lab) {
      d = colorDistance(t, lab)
      if (d > COLOR_REACH) continue
      distances[t.name] = d
    }

    var isFeatured = t.featured === true
    var isFresh = !!t.addedAt && t.addedAt >= cutoff
    var isInstalled = installed[t.name] === true
    var isOutdated = outdated[t.name] === true
    var slugs = memberOf[t.name] || {}

    var modeOk = (!filters.dark || t.mode === "dark") && (!filters.light || t.mode === "light")
    var featOk = !filters.featured || isFeatured
    var freshOk = !filters.onlyNew || isFresh
    var instOk = !filters.installed || isInstalled
    var collOk = !current || slugs[current.slug] === true
    var videoOk = !filters.video || t.hasVideo === true
    var hueOk = !filters.hue || t.hue === filters.hue
    var updOk = !filters.outdated || isOutdated
    var bookOk = !filters.bookmarks || t.bookmarked === true
    var followOk = !filters.following || t.followed === true
    var savedOk = bookOk && followOk

    if (modeOk && featOk && freshOk && instOk && collOk && videoOk && savedOk && isOutdated && hueOk) {
      updatesCount++
    }

    if (hueOk && updOk) {
      if (modeOk && featOk && freshOk && instOk && collOk) {
        if (savedOk && t.hasVideo === true) countsOut.video++
        if (videoOk && followOk && t.bookmarked === true) countsOut.bookmarks++
        if (videoOk && bookOk && t.followed === true) countsOut.following++
      }
      if (videoOk && savedOk) {
        if (featOk && freshOk && instOk && collOk) {
          countsOut.all++
          if (t.mode === "dark") countsOut.dark++
          if (t.mode === "light") countsOut.light++
        }
        if (modeOk && freshOk && instOk && collOk && isFeatured) countsOut.featured++
        if (modeOk && featOk && instOk && collOk && isFresh) countsOut.onlyNew++
        if (modeOk && featOk && freshOk && collOk && isInstalled) countsOut.installed++
        if (modeOk && featOk && freshOk && instOk) {
          countsOut.collections[""]++
          for (var slug in slugs) countsOut.collections[slug]++
        }
      }
    }

    if (modeOk && featOk && freshOk && instOk && collOk && videoOk && savedOk && hueOk && updOk) {
      out.push(t)
    }
  }

  if (lab && (!sort || sort === "closest")) {
    out.sort(function(a, b) { return (distances[a.name] - distances[b.name]) || byTitle(a, b) })
  } else if (members && (!sort || sort === "curated")) {
    out.sort(function(a, b) { return (members[a.name] - members[b.name]) || byTitle(a, b) })
  } else {
    out.sort(compareFor(sort))
  }

  return { themes: out, counts: countsOut, updatesCount: updatesCount }
}

if (typeof module !== "undefined") {
  module.exports = {
    NEW_WINDOW_DAYS: NEW_WINDOW_DAYS,
    HUES: HUES,
    TOGGLES: TOGGLES,
    SORTS: SORTS,
    METRIC_SORTS: METRIC_SORTS,
    availableSorts: availableSorts,
    toggleLabel: toggleLabel,
    hueLabel: hueLabel,
    failureReason: failureReason,
    nextSort: nextSort,
    sortLabel: sortLabel,
    parseMetrics: parseMetrics,
    applyMetrics: applyMetrics,
    countWith: countWith,
    counts: counts,
    query: query,
    emptyFilters: emptyFilters,
    filtersFromPayload: filtersFromPayload,
    toggleFilter: toggleFilter,
    activeCount: activeCount,
    readCatalog: readCatalog,
    parseCatalog: parseCatalog,
    parseCollections: parseCollections,
    collectionBySlug: collectionBySlug,
    nextCollection: nextCollection,
    COLOR_REACH: COLOR_REACH,
    parseHex: parseHex,
    parseSearch: parseSearch,
    searchColor: searchColor,
    colorDistance: colorDistance,
    toLab: toLab,
    generatedAt: generatedAt,
    paletteOf: paletteOf,
    newCutoff: newCutoff,
    isNew: isNew,
    matches: matches,
    passes: passes,
    filterThemes: filterThemes,
    movedIndex: movedIndex,
    humanBytes: humanBytes,
    isolate: isolate,
    factSeparator: factSeparator
  }
}
