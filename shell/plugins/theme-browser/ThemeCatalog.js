// Pure logic for the theme browser: what a catalog entry looks like once
// parsed, and which entries a set of filters leaves on screen. Kept out of the
// QML so test/shell.d/theme-browser-test.sh can load it in Node.

var NEW_WINDOW_DAYS = 14

// A theme name is about to be handed to omarchy-theme-install on a command
// line, so the catalog is held to the same characters that command accepts.
var THEME_NAME = /^[a-z0-9_][a-z0-9._+-]*$/

// Independent toggles, mirroring the flags omarchy-theme-browse takes. Dark and
// light contradict, so turning one on turns the other off.
var TOGGLES = [
  { key: "dark" },
  { key: "light" },
  { key: "featured" },
  { key: "onlyNew" },
  { key: "installed" }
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
  return key
}

function emptyFilters() {
  return { search: "", hue: "", dark: false, light: false, featured: false, onlyNew: false, installed: false }
}

function filtersFromPayload(payload) {
  var f = emptyFilters()
  if (!payload || typeof payload !== "object") return f

  f.search = String(payload.search || "")
  f.hue = String(payload.hue || "")
  f.dark = payload.dark === true
  f.light = payload.light === true
  f.featured = payload.featured === true
  f.onlyNew = payload.onlyNew === true
  f.installed = payload.installed === true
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
  if (filters.hue) n++
  return n
}

// The catalog says `slug` and `author`; the shell says name and artist.
function parseCatalog(raw) {
  var parsed
  try {
    parsed = JSON.parse(String(raw || ""))
  } catch (e) {
    return []
  }

  var themes = (parsed && parsed.themes) || []
  var out = []

  for (var i = 0; i < themes.length; i++) {
    var t = themes[i]
    if (!t || !THEME_NAME.test(String(t.slug || ""))) continue

    var colors = t.colors || {}
    var backgrounds = t.backgrounds || {}

    out.push({
      name: String(t.slug),
      title: String(t.name || t.slug),
      repo: String(t.repo || ""),
      artist: String(typeof t.author === "object" && t.author ? (t.author.login || "") : (t.author || "")),
      description: String(t.description || ""),
      license: String(t.license || ""),
      mode: String(t.mode || ""),
      hue: String(t.hue || ""),
      generation: String(t.generation || ""),
      stars: Number(t.stars || 0),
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
    })
  }

  return out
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

function isNew(theme, today) {
  if (!theme.addedAt) return false
  var cutoff = new Date((today || new Date()).getTime() - NEW_WINDOW_DAYS * 86400000)
  return theme.addedAt >= cutoff.toISOString().slice(0, 10)
}

// A refresh is judged by whether the registry's build stamp moved, not by
// whether the list did.
function generatedAt(raw) {
  try {
    var parsed = JSON.parse(String(raw || ""))
    return String((parsed && parsed.generated_at) || "")
  } catch (e) {
    return ""
  }
}

function matches(theme, needle) {
  if (!needle) return true
  var haystack = (theme.title + " " + theme.name + " " + theme.artist + " " + theme.hue).toLowerCase()
  return haystack.indexOf(needle) !== -1
}

function passes(theme, filters, installed, today) {
  if (filters.dark && theme.mode !== "dark") return false
  if (filters.light && theme.mode !== "light") return false
  if (filters.featured && !theme.featured) return false
  if (filters.installed && !installed[theme.name]) return false
  if (filters.onlyNew && !isNew(theme, today)) return false
  if (filters.hue && theme.hue !== filters.hue) return false
  return true
}

// The orders the browser offers, in the order its sort control cycles them.
var SORTS = ["featured", "newest", "stars", "name"]

function nextSort(sort) {
  var i = SORTS.indexOf(sort)
  return SORTS[(i + 1) % SORTS.length]
}

function sortLabel(sort, tr) {
  var t = translator(tr)
  if (sort === "newest") return t("themeBrowser.sortNewest", "Newest")
  if (sort === "stars") return t("themeBrowser.sortStars", "Most starred")
  if (sort === "name") return t("themeBrowser.sortName", "A\u2013Z")
  return t("themeBrowser.sortFeatured", "Featured first")
}

function byTitle(a, b) {
  var x = a.title.toLowerCase()
  var y = b.title.toLowerCase()
  return x < y ? -1 : x > y ? 1 : 0
}

// Featured first on an unsearched list; once someone is typing, plain
// alphabetical is easier to scan. The other orders hold whatever the search.
function compareFor(sort, searching) {
  if (sort === "newest") return function(a, b) { return a.addedAt < b.addedAt ? 1 : a.addedAt > b.addedAt ? -1 : byTitle(a, b) }
  if (sort === "stars") return function(a, b) { return (b.stars - a.stars) || byTitle(a, b) }
  if (sort === "name") return byTitle
  return function(a, b) {
    if (!searching && a.featured !== b.featured) return a.featured ? -1 : 1
    return byTitle(a, b)
  }
}

// How many themes would show with `patch` laid over the current filters: the
// number beside each filter, so a reader can see what turning it on leaves.
function countWith(themes, filters, installedNames, patch, today) {
  var next = {}
  var k
  for (k in filters) next[k] = filters[k]
  for (k in patch) next[k] = patch[k]
  return filterThemes(themes, next, installedNames, today).length
}

function filterThemes(themes, filters, installedNames, today, sort) {
  var needle = String(filters.search || "").trim().toLowerCase()
  var installed = {}
  var list = installedNames || []
  var i

  for (i = 0; i < list.length; i++) installed[list[i]] = true

  var out = []
  for (i = 0; i < themes.length; i++) {
    if (!passes(themes[i], filters, installed, today)) continue
    if (!matches(themes[i], needle)) continue
    out.push(themes[i])
  }

  out.sort(compareFor(sort, needle !== ""))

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

function humanBytes(bytes, fmt) {
  var number = typeof fmt === "function" ? fmt : function(v, decimals) { return decimals ? v.toFixed(decimals) : String(v) }
  if (!bytes) return ""
  var mb = bytes / 1048576
  if (mb < 1) return number(Math.round(bytes / 1024), 0) + " KB"
  return (mb < 10 ? number(mb, 1) : number(Math.round(mb), 0)) + " MB"
}

if (typeof module !== "undefined") {
  module.exports = {
    NEW_WINDOW_DAYS: NEW_WINDOW_DAYS,
    TOGGLES: TOGGLES,
    SORTS: SORTS,
    toggleLabel: toggleLabel,
    nextSort: nextSort,
    sortLabel: sortLabel,
    countWith: countWith,
    emptyFilters: emptyFilters,
    filtersFromPayload: filtersFromPayload,
    toggleFilter: toggleFilter,
    activeCount: activeCount,
    parseCatalog: parseCatalog,
    generatedAt: generatedAt,
    paletteOf: paletteOf,
    isNew: isNew,
    matches: matches,
    passes: passes,
    filterThemes: filterThemes,
    movedIndex: movedIndex,
    humanBytes: humanBytes
  }
}
