function stripJsonc(raw) {
  return String(raw || "")
    .replace(/^\s*\/\/[^\n]*(\n|$)/gm, "")
    .replace(/,(\s*[}\]])/g, "$1")
}

function normalizeAliases(value) {
  if (Array.isArray(value)) return value.filter(function(v) { return v })
  if (typeof value === "string" && value) return [value]
  return []
}

function normalizeItem(id, raw) {
  var value = raw || {}
  var aliases = normalizeAliases(value.aliases)
  var parent = value.parent
  if (parent === undefined)
    parent = id.indexOf(".") >= 0 ? id.split(".").slice(0, -1).join(".") : "root"
  if (id === "root") parent = ""

  var kind = value.action ? "action" : (value.target ? "link" : "menu")

  return {
    id: id,
    parent: parent,
    kind: kind,
    icon: value.icon || "",
    iconFont: value.iconFont || "",
    label: value.label || id,
    title: value.title || "",
    target: value.target || "",
    description: value.description || "",
    action: value.action || "",
    provider: value.provider || "",
    aliases: aliases,
    // Search-only terms: matched by nameSearchText, never by resolveRoute.
    // Translations put the English label here so English search keeps
    // working without making English words routable commands.
    searchTerms: normalizeAliases(value.searchTerms),
    when: value.when || "",
    checked: value.checked || "",
    disabled: value.disabled || "",
    alt: value.alt || "",
    ctrl: value.ctrl || "",
    important: value.important === true,
    localSearch: value.localSearch === true,
    belowList: value.belowList === true
  }
}

function parseMenuJsonc(raw) {
  return readMenuJsonc(raw) || []
}

// Like parseMenuJsonc, but null when the text is not a menu at all: what a
// reader sees of a file caught mid-write by an update, a checkout or an
// editor's save. A file of nothing but comments is still an empty menu.
function readMenuJsonc(raw) {
  var stripped = stripJsonc(raw)
  if (!stripped.trim()) return []

  var parsed
  try {
    parsed = JSON.parse(stripped)
  } catch (e) {
    return null
  }
  if (typeof parsed !== "object" || parsed === null || Array.isArray(parsed)) return null

  var source = (parsed.items && typeof parsed.items === "object" && !Array.isArray(parsed.items))
    ? parsed.items
    : parsed
  var out = []
  for (var id in source) {
    var entry = source[id]
    if (!entry || typeof entry !== "object" || Array.isArray(entry)) continue
    out.push(normalizeItem(id, entry))
  }
  return out
}

// The rows a watched menu file leaves after a read. An update, a checkout or
// an editor's save can be read mid-write, and that read must not replace good
// rows with nothing, so it keeps the previous ones until a later read finds
// the file whole. The shipped menu is never legitimately empty, so for it
// (required) an empty read is mid-write too.
function keepMenuRows(previous, raw, required) {
  var items = readMenuJsonc(raw)
  if (!items || (required && items.length === 0)) return previous
  return items
}

// The root row has no JSONC entry, so the merge injects it when neither
// source supplies one; only then does rootLabel (the catalog's translation
// of "Go") apply. A root row from either source keeps its own label, so a
// user-supplied heading is never overwritten by the catalog.
function mergeMenuSources(defaultItems, userItems, rootLabel) {
  var nextItems = ({})
  var nextOrder = []
  var sources = [defaultItems || [], userItems || []]

  for (var s = 0; s < sources.length; s++) {
    var src = sources[s]
    for (var i = 0; i < src.length; i++) {
      var entry = src[i]
      if (!entry || !entry.id) continue
      if (!nextItems[entry.id]) nextOrder.push(entry.id)
      var prior = nextItems[entry.id] || {}
      var merged = {}
      for (var k in prior) merged[k] = prior[k]
      for (var k2 in entry) merged[k2] = entry[k2]
      merged.id = entry.id
      nextItems[entry.id] = merged
    }
  }

  if (!nextItems.root) {
    nextItems.root = { id: "root", parent: "", kind: "menu", icon: "", iconFont: "", label: (typeof rootLabel === "string" && rootLabel) ? rootLabel : "Go", title: "", target: "", description: "", aliases: [], searchTerms: [], when: "", checked: "", disabled: "", action: "", provider: "", alt: "", ctrl: "", important: false, localSearch: false, belowList: false }
    nextOrder.unshift("root")
  }
  for (var k3 = 0; k3 < nextOrder.length; k3++) nextItems[nextOrder[k3]].order = k3

  return {
    items: nextItems,
    itemOrder: nextOrder
  }
}

// Both merges below return fresh items/itemOrder objects for the caller to
// assign in one go. They must never write into the maps they are handed: those
// live in QML `var` properties, and an in-place write into such an object is
// occasionally dropped by the engine — the key lands with an undefined value.
// A lost write used to leave an id in itemOrder with no item behind it, and
// the next merge then kept that orphan and appended a second row for the same
// app, so the launcher listed it twice (and again on every later rescan).

// Swaps every app row for the current set. Rows keep the order they arrive in;
// ids already claimed (including duplicate desktop ids) are listed once.
function mergeAppRows(items, itemOrder, appRows) {
  var source = items || ({})
  var order = Array.isArray(itemOrder) ? itemOrder : []
  var rows = Array.isArray(appRows) ? appRows : []
  var nextItems = ({})
  var nextOrder = []

  for (var i = 0; i < order.length; i++) {
    var id = order[i]
    var existing = source[id]
    // Orphans (an id with no item) are dropped rather than carried forward,
    // so a single lost write cannot compound into a duplicate row.
    if (!existing || existing.kind === "app") continue
    nextItems[id] = existing
    nextOrder.push(id)
  }

  for (var j = 0; j < rows.length; j++) {
    var row = rows[j]
    if (!row || !row.id || nextItems[row.id]) continue
    row.order = nextOrder.length
    nextItems[row.id] = row
    nextOrder.push(row.id)
  }

  return { items: nextItems, itemOrder: nextOrder }
}

// Swaps the rows one provider contributed, leaving every other item untouched.
// Rows carry the id of the submenu that produced them, so a provider that runs
// again drops its previous batch — a plugin that was just enabled disappears
// from the Enable list — without disturbing static children declared in JSONC.
function swapProviderRows(items, itemOrder, menuId, rows) {
  var source = items || ({})
  var order = Array.isArray(itemOrder) ? itemOrder : []
  var incoming = Array.isArray(rows) ? rows : []
  var nextItems = ({})
  var nextOrder = []
  var trailing = []

  for (var i = 0; i < order.length; i++) {
    var id = order[i]
    var existing = source[id]
    if (!existing || existing.providerMenu === menuId) continue
    nextItems[id] = existing
    // Screensaver > Install follows the screensavers, so the submenu opens on them. A row
    // such as Snapshots > Restore This Snapshot stays above its list.
    if (existing.belowList && existing.parent === menuId) trailing.push(id)
    else nextOrder.push(id)
  }

  for (var j = 0; j < incoming.length; j++) {
    var row = incoming[j]
    if (!row || !row.id || nextItems[row.id]) continue
    row.providerMenu = menuId
    row.order = nextOrder.length
    nextItems[row.id] = row
    nextOrder.push(row.id)
  }

  return { items: nextItems, itemOrder: nextOrder.concat(trailing) }
}

function item(items, id) {
  return items && items[id] ? items[id] : null
}

// Routes may name a real id (`system`, `setup.power`) or an alias declared in
// JSONC (`power-menu`, `settings`). An exact id beats any alias, and app rows
// are never routable: their aliases carry .desktop Keywords and GenericName
// for search, so an installed application could otherwise shadow a menu route
// (htop ships `Keywords=system;...`). Unknown strings fall through as the
// literal input so misspellings still attempt to open that id.
function resolveRoute(items, itemOrder, input) {
  var raw = String(input || "").toLowerCase().replace(/_/g, "-")
  if (!raw || raw === "go" || raw === "menu") return "root"
  if (item(items, raw)) return raw
  var order = Array.isArray(itemOrder) ? itemOrder : []
  for (var i = 0; i < order.length; i++) {
    var entry = item(items, order[i])
    if (!entry || entry.kind === "app" || !entry.aliases) continue
    for (var j = 0; j < entry.aliases.length; j++) {
      var alias = String(entry.aliases[j] || "").toLowerCase().replace(/_/g, "-")
      if (alias === raw) return entry.id
    }
  }
  return raw
}

function slugify(value) {
  return String(value || "").toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "") || "item"
}

function depthFor(items, id) {
  var depth = 0
  var current = item(items, id)
  var guard = 0

  while (current && current.parent && current.parent !== "root" && guard < 32) {
    depth += 1
    current = item(items, current.parent)
    guard += 1
  }

  return depth
}

function pathFor(items, id) {
  var labels = []
  var current = item(items, id)
  var guard = 0

  while (current && current.id !== "root" && guard < 32) {
    labels.unshift(current.label)
    current = item(items, current.parent)
    guard += 1
  }

  return labels.join(" › ")
}

function parentPathFor(items, id) {
  var entry = item(items, id)
  if (!entry || !entry.parent || entry.parent === "root") return ""
  return pathFor(items, entry.parent)
}

function isDescendantOf(items, id, ancestorId) {
  if (ancestorId === "root") return id !== "root"

  var current = item(items, id)
  var guard = 0
  while (current && current.parent && guard < 32) {
    if (current.parent === ancestorId) return true
    current = item(items, current.parent)
    guard += 1
  }

  return false
}

function childCount(items, itemOrder, id) {
  var count = 0
  var order = Array.isArray(itemOrder) ? itemOrder : []
  for (var i = 0; i < order.length; i++) {
    var entry = item(items, order[i])
    if (entry && entry.parent === id) count += 1
  }
  return count
}

// `alt:` and `ctrl:` name another action entry that stands in for this row
// while Alt or Ctrl is held: Reboot becomes Reboot to BIOS with Alt, and
// Reboot into Tiny with Ctrl. The stand-in is an ordinary entry, so it
// translates, searches, and routes like any other; it is only kept out of its
// submenu's list, where it would duplicate the row it replaces. A stand-in
// whose `when:` fails, or whose `disabled:` succeeds, leaves the row as it is.
// `modifier` is "alt" (the default) or "ctrl".
function altVariant(items, whenResults, disabledResults, entry, modifier) {
  var ref = entry ? entry[modifier || "alt"] : ""
  if (!ref) return null
  var variant = item(items, ref)
  if (!variant || variant.kind !== "action") return null
  if (variant.when && whenResults && whenResults[variant.id] === false) return null
  if (isDisabled(disabledResults, variant)) return null
  return variant
}

// Only an action can stand in, so a reference to anything else (a submenu,
// a missing id) hides nothing.
function altVariantIds(items, itemOrder) {
  var ids = {}
  var order = Array.isArray(itemOrder) ? itemOrder : []
  for (var i = 0; i < order.length; i++) {
    var entry = item(items, order[i])
    if (!entry) continue
    var refs = [entry.alt, entry.ctrl]
    for (var r = 0; r < refs.length; r++) {
      var variant = refs[r] ? item(items, refs[r]) : null
      if (variant && variant.kind === "action") ids[variant.id] = true
    }
  }
  return ids
}

function isVisible(items, itemOrder, whenResults, entry, depth) {
  if (!entry) return false
  if (entry.when && whenResults && whenResults[entry.id] === false) return false
  if (entry.kind !== "menu" && entry.kind !== "link") return true
  if (entry.provider) return true

  var guard = depth || 0
  if (guard >= 32) return false

  var target = entry.kind === "link" ? entry.target : entry.id
  var order = Array.isArray(itemOrder) ? itemOrder : []
  for (var i = 0; i < order.length; i++) {
    var child = item(items, order[i])
    if (child && child.parent === target && isVisible(items, itemOrder, whenResults, child, guard + 1)) return true
  }

  return false
}

// A `disabled:` row stays listed but goes dim and unselectable. The
// Install submenus use it so software already on the machine reads as
// installed rather than disappearing from the list it was installed from.
function isDisabled(disabledResults, entry) {
  if (!entry || !entry.disabled) return false
  return !!(disabledResults && disabledResults[entry.id])
}

// A disabled row is software you already have, which is the same thing the ✓
// says everywhere else in the menu, so it earns the same marker.
function labelFor(entry, checkedResults, disabledResults) {
  if (!entry) return ""
  var marked = (entry.checked && checkedResults && checkedResults[entry.id]) || isDisabled(disabledResults, entry)
  return marked ? entry.label + " ✓" : entry.label
}

function searchableToken(value) {
  return String(value || "").replace(/[._-]+/g, " ")
}

function leafIdFor(id) {
  var parts = String(id || "").split(".")
  return parts.length > 0 ? parts[parts.length - 1] : id
}

function snapshotTitleParts(title) {
  var match = /^(Snapshot [0-9]+) \((.+)\)$/.exec(title)
  if (!match) return [title, ""]
  var separator = match[2].lastIndexOf(" · ")
  if (separator < 0) return [match[1], match[2]]
  return [match[1], match[2].slice(separator + 3) + " · " + match[2].slice(0, separator)]
}

function nameSearchText(entry) {
  if (!entry) return ""
  var aliases = []
  var values = (Array.isArray(entry.aliases) ? entry.aliases : []).concat(Array.isArray(entry.searchTerms) ? entry.searchTerms : [])
  for (var i = 0; i < values.length; i++) aliases.push(searchableToken(values[i]))
  return [entry.label, entry.snapshotTitle || "", searchableToken(leafIdFor(entry.id)), aliases.join(" ")].join(" ").toLowerCase()
}

// " like this ": lowercase words between single spaces, so that finding a word,
// or the start of one, is a single string search.
function padded(text) {
  return " " + String(text || "").toLowerCase().trim().split(/\s+/).join(" ") + " "
}

function termInSearchWords(term, words) {
  return term !== "" && term.indexOf(" ") < 0 && words.indexOf(" " + term + " ") >= 0
}

function termPrefixesWord(term, words) {
  return term !== "" && term.indexOf(" ") < 0 && words.indexOf(" " + term) >= 0
}

// "fonts" finds Font. The other way round needs nothing: "icon" starts Icons.
function singular(term) {
  return term.length > 3 && /[^s]s$/.test(term) ? term.slice(0, -1) : term
}

// Split once per query, not once per row: a long paste has thousands of terms.
var lastSearch = { query: "", terms: [] }

function searchTerms(query) {
  if (lastSearch.query !== query) {
    var seen = Object.create(null)
    var terms = String(query || "").toLowerCase().split(/\s+/).filter(function(term) {
      return term !== "" && !seen[term] && (seen[term] = true)
    })
    lastSearch = { query: query, terms: terms }
  }
  return lastSearch.terms
}

// What the submenus above an entry are called, so "install steam" can name
// Install > Gaming > Steam by its path.
function ancestorSearchText(items, entry) {
  var names = []
  var current = item(items, entry ? entry.parent : "")
  var guard = 0

  while (current && current.id !== "root" && guard < 32) {
    names.push(nameSearchText(current), current.title || "")
    current = item(items, current.parent)
    guard += 1
  }

  return names.join(" ")
}

// Everything search reads from an entry, prepared once for as long as the menu
// stays the same: items are replaced on every change, never written into.
var searchTexts = { items: null, byId: {} }

function searchText(items, entry) {
  if (searchTexts.items !== items) searchTexts = { items: items, byId: {} }
  var text = searchTexts.byId[entry.id]
  if (text && text.entry === entry) return text

  var aliases = (entry.aliases || []).concat(entry.searchTerms || []).map(searchableToken)
  var names = [entry.label, searchableToken(leafIdFor(entry.id))].concat(aliases)
  return searchTexts.byId[entry.id] = {
    entry: entry,
    label: entry.label.toLowerCase(),
    labelWords: padded(entry.label),
    aliases: aliases.map(function(alias) { return alias.toLowerCase() }),
    names: names,
    nameLines: names.join("\n").toLowerCase(),
    nameWords: padded(nameSearchText(entry)),
    titleWords: padded(entry.title),
    descriptionWords: padded(entry.description),
    ancestorWords: padded(ancestorSearchText(items, entry)),
    initials: padded(entry.label).replace(/ (\S)\S*/g, "$1").trim(),
    depth: depthFor(items, entry.id)
  }
}

// Every term has to be in the entry's own name or description, or start a word
// in the path above it. At least one has to be the entry's own, or naming a
// submenu would list everything under it. `looseMatch(term, withPath)`, when
// given, may place a term found in none of those as "own" or "path".
function matchesQuery(items, entry, query, visible, activeMenu, looseMatch) {
  if (!entry || entry.id === "root") return false
  if (!visible) return false

  var text = searchText(items, entry)
  var terms = searchTerms(query)
  var ownTerms = 0
  var pathTerms = 0
  var looseNames = {}

  for (var i = 0; i < terms.length; i++) {
    // A title like Dockplacering names the row, but typing just Dock names
    // its parent, even when the translation joins the two words.
    var term = singular(terms[i])
    var place = ""
    if (text.nameWords.indexOf(term) >= 0 || termInSearchWords(term, text.descriptionWords)
        || (term !== terms[i] && termInSearchWords(terms[i], text.descriptionWords))
        || (text.titleWords.indexOf(term) >= 0 && !termPrefixesWord(term, padded(pathFor(items, entry.parent))))) place = "own"
    else if (terms.length > 1 && termPrefixesWord(term, text.ancestorWords)) place = "path"
    else if (looseMatch) {
      var loose = looseMatch(terms[i], terms.length > 1)
      place = loose && loose.place
      if (place) looseNames[terms[i]] = loose
    }

    if (!place) return false
    if (place === "own") ownTerms += 1
    else pathTerms += 1
  }

  // A generic label like On says nothing by itself, so outside its own submenu
  // it takes a term from the path to tell which On is meant.
  if (entry.localSearch && entry.parent !== activeMenu && pathTerms === 0) return false

  // Typing an app's name is asking to open it, not to uninstall it, so a row
  // in one of Remove's submenus waits for a search that names Remove ("remove
  // steam", "uninstall steam") or one made inside the Remove menu. Rows right
  // under Remove are its categories and tools like Factory Reset, which have
  // no app to be mistaken for.
  // The submenus are titled Remove too, and a translation may word that title
  // differently from the menu's own label.
  var removeMenu = item(items, "remove")
  if (removeMenu && entry.id.indexOf("remove.") === 0 && String(activeMenu || "root").indexOf("remove") !== 0) {
    var removeText = " " + nameSearchText(removeMenu)
    var above = item(items, entry.parent)
    for (var guard = 0; above && above !== removeMenu && guard < 32; guard++) {
      removeText += " " + String(above.title || "").toLowerCase()
      above = item(items, above.parent)
    }
    // An abbreviation of Remove ("rmv steam") names it too, but a loose
    // spelling that only reaches Remove through a longer word does not:
    // "install" spells the tail of "uninstall", and an install search must
    // never surface a removal. The abbreviation starts where the name does.
    var removeOwnText = nameSearchText(removeMenu)
    var labelWords = text.labelWords.trim().split(" ").filter(function(word) { return word })
    var namesRemove = terms.some(function(term) {
      var loose = looseNames[term] || {}
      var spelled = String(loose.name || "").toLowerCase()
      // A loose spelling names Remove only through Remove's own name, and
      // only as a real abbreviation or slip: Swedish "bot" is one letter
      // short of "bort" (Remove), and an install search for a bot must not
      // surface a removal. A near-complete spelling typed literally still
      // counts through the prefix check.
      // A consonant skeleton (Polish "usn" for "usun") is an abbreviation
      // too; "bot" is not the skeleton of "bort".
      var skeleton = spelled.charAt(0) + spelled.slice(1).replace(/[aeiou]/g, "")
      var abbreviation = spelled.length - term.length >= 2 || term.length >= 4 || skeleton === term
      // A short prefix is too ambiguous to name Remove: "r steam", "bo"
      // (Vietnamese "bỏ"), and "on" (Swahili "ondoa", in Ruby on Rails)
      // are label fragments, not removal requests. A term that also
      // prefixes this row's own label is naming the row, not Remove,
      // unless it is the whole Remove word.
      var literal = (term.length >= 3 || removeText.indexOf(" " + term + " ") >= 0)
        && termPrefixesWord(singular(term), removeText)
        && !(labelWords.some(function(word) { return word.indexOf(term) === 0 })
          && removeText.indexOf(" " + term + " ") < 0)
      return literal
        || (term.length >= 3 && abbreviation && spelled.charAt(0) === term.charAt(0) && termPrefixesWord(spelled, padded(removeOwnText)))
    })
    if (entry.parent !== "remove" && !namesRemove) return false
    // Rows right under Remove are exempt above, but the same tail-spelling
    // reaches Remove > Preinstalls from "install", so a term that only
    // loose-spells the tail of a longer word keeps every Remove row out
    // unless the search names Remove outright.
    // Naming the whole label by word prefixes ("web ap" for Web App) is
    // naming the row, not a tail-spelling.
    // Naming the label does not name the bulk-removal row when another row
    // outside Remove carries the same label: Install and Remove share
    // Latvian "Iepriekš instalētie", and that search must not lead to
    // bulk removal. Ordinary shared labels (Web App) still name their row.
    var sharedLabel = entry.id === "remove.preinstalls" && Object.keys(items).some(function(id) {
      var other = items[id]
      return other && other !== entry && id.indexOf("remove.") !== 0
        && String(other.label || "").toLowerCase() === String(entry.label || "").toLowerCase()
    })
    if (sharedLabel && !namesRemove) return false
    // Factory Reset needs its whole name, in English or translated:
    // "reset" alone means Update > Config, not a factory reset.
    var factoryWords = ["factory", "reset"]
    var strongTerm = terms.some(function(term) {
      return factoryWords.indexOf(term) >= 0 || (term.length > 2 && labelWords.indexOf(term) >= 0) || term.length >= 6
    })
    var coversWord = function(word) {
      return terms.some(function(term) {
        return word.indexOf(term) === 0 && (term.length >= 3 || term === word || strongTerm)
      })
    }
    var namesFactory = factoryWords.every(coversWord)
      || (terms.length === 1 && terms[0] === "factory")
      || labelWords.filter(function(word) { return word.length > 2 }).every(coversWord)
      // A spaceless label (Japanese) is named by a two-character prefix.
      || (labelWords.length === 1 && terms.some(function(term) {
        return term.length >= 2 && labelWords[0].indexOf(term) === 0
          && (term.length >= 3 || /[^\x00-\x7f]/.test(term))
      }))
    if (entry.id === "remove.factory-reset" && !namesRemove && !namesFactory) return false
    var namesLabel = labelWords.length > 0
      && labelWords.every(function(word) {
        return terms.some(function(term) { return word.indexOf(term) === 0 })
      })
      && terms.every(function(term) {
        return labelWords.some(function(word) { return word.indexOf(term) === 0 })
      })
    if (!namesRemove && !namesLabel && terms.some(function(term) {
      // A term that is a whole name word matched on its own ("app" in
      // Remove > Web App, whose id leaf is webapp); a term found only
      // inside a longer word, or merely starting one while sitting in
      // the tail of another (Latvian "instal" in "instalētie" and in
      // preinstalls), is a tail-spelling.
      if (termInSearchWords(term, text.nameWords)) return false
      var spelled = String((looseNames[term] || {}).name || "").toLowerCase()
      if (spelled.length > term.length && spelled.indexOf(term) > 0) return true
      return text.nameWords.split(" ").some(function(word) {
        return word.length > term.length && word.indexOf(term) > 0
      })
    })) return false
  }

  return terms.length === 0 || ownTerms > 0
}

// How well a query of several terms names an entry by its path: 5 when it
// spells out the whole label ("install steam"), 20 when it has started to
// ("install ste"), 30 for a partial path with a full label ("vis hide"),
// 29 when a search name does it for the label ("install app" for Install >
// Package), 50 for a loose match and -1 for no path match.
function pathScore(text, query) {
  var terms = searchTerms(query).slice()
  if (terms.length < 2) return -1

  var pathTerms = 0
  var wholePath = true
  var inLabel = true
  var named = true

  for (var i = 0; i < terms.length; i++) {
    if (!termInSearchWords(terms[i], text.labelWords) && !termInSearchWords(terms[i], text.ancestorWords)) terms[i] = singular(terms[i])
    if (termInSearchWords(terms[i], text.labelWords)) continue
    if (termPrefixesWord(terms[i], text.ancestorWords)) {
      pathTerms += 1
      // "app" only starts Appearance, so "install app" is not Theme > Install.
      if (!termInSearchWords(terms[i], text.ancestorWords)) wholePath = false
    } else if (!termPrefixesWord(terms[i], text.labelWords)) {
      inLabel = false
      if (text.aliases.indexOf(terms[i]) < 0) named = false
    }
  }

  if (pathTerms === 0) return -1
  if (!inLabel) return wholePath && named ? 29 : 50
  if (text.labelWords.trim().split(" ").every(function(word) { return terms.indexOf(word) >= 0 })) return wholePath ? 5 : 30
  if (!wholePath) return 50
  return terms.some(function(term) { return termPrefixesWord(term, text.labelWords) || text.aliases.indexOf(term) >= 0 }) ? 20 : 50
}

function searchScore(items, entry, query) {
  var needle = String(query || "").toLowerCase().trim()
  var text = searchText(items, entry)
  var label = text.label
  var hasSearchName = text.aliases.indexOf(needle) >= 0
  var byPath = pathScore(text, query)
  var score = 80

  // The submenus a person thinks of as places: Appearance, and Appearance > Theme.
  var isPlace = entry.kind === "menu" && text.depth <= 1

  if (label === needle || needle === label + "s" || ((isPlace || entry.kind === "app") && label === needle + "s")) score = 0
  // "settings" is Setup, by a name as good as its label, not Print Settings.
  else if (isPlace && entry.parent === "root" && hasSearchName) score = 0
  // An installed app whose name contains the query as a whole word ("zen"
  // for Zen Browser) beats exact-labeled menu entries like Install > Zen, but
  // not an app called just that, nor a submenu near the top (below): "theme" is
  // Appearance > Theme before Theme Studio.
  else if (entry.kind === "app" && termInSearchWords(needle, text.labelWords)) score = 3
  else if (byPath === 5) score = byPath
  // Half-typed, an app with more words to its name gives way the same.
  else if (label.indexOf(needle) === 0) score = entry.kind === "app" && label.indexOf(" ") >= 0 ? 13 : 10
  // "chro" in "Google Chrome" is a word prefix, not a label prefix, so it
  // would otherwise score as a contains-match and lose to Setup > Chrome.
  // Just under a label prefix, so "vi" still puts Vim above Document Viewer.
  else if (entry.kind === "app" && termPrefixesWord(needle, text.labelWords)) score = 12
  else if (byPath >= 20 && byPath < 50) score = byPath
  else if (label.indexOf(needle) >= 0 && (needle.indexOf(" ") >= 0 || termPrefixesWord(needle, text.labelWords))) score = 30
  // An alias typed in full is a name for the entry, not a passing mention.
  else if (entry.kind !== "app" && hasSearchName) score = 30
  // An app's keywords are a weaker hint than the words the menu gives its rows.
  else if (termPrefixesWord(needle, text.nameWords) || termPrefixesWord(needle, text.titleWords)) score = entry.kind === "app" ? 46 : 40
  else if (byPath === 50) score = byPath
  // Inside a word: the "date" in Update.
  else if (text.nameWords.indexOf(needle) >= 0 || text.titleWords.indexOf(needle) >= 0) score = 55
  else if (searchTerms(needle).every(function(term) { return termInSearchWords(term, text.descriptionWords) })) score = 60

  // App rows sort after all menu items, so they lose the tiebreak below to an
  // equal match. Outrank those, but stay inside the tier so better ones win.
  if (entry.kind === "app") score -= 5
  // "ins" is Install before any app it starts.
  else if (isPlace && score <= 10) score -= score === 10 && entry.parent === "root" ? 6 : 3

  // An important entry wins ties with equal matches, never a better match.
  if (entry.important) score -= 1

  // Within a tier, a shallower entry wins ("abou" finds System > About before
  // Appearance > Branding > About); at equal depth a submenu beats an action.
  var opensMenu = entry.kind === "menu" || entry.kind === "link"
  return score * SEARCH_TIER + text.depth * 100000 + (opensMenu ? 0 : 50000) + entry.order
}

var SEARCH_TIER = 10000000
// Past every score above, so a loose spelling never passes a literal match.
var LOOSE_TIER = 100

// The items with accents folded, so "cafe" finds Café by name or by path.
// Rows without any, nearly all of them, are passed through.
function foldItems(items, itemOrder, fold) {
  var out = {}
  for (var i = 0; i < itemOrder.length; i++) {
    var entry = item(items, itemOrder[i])
    if (!entry) continue
    var text = [entry.label, entry.title, entry.description, entry.snapshotTitle].concat(entry.aliases || [], entry.searchTerms || []).join(" ")
    out[entry.id] = entry
    if (fold(text) === text) continue
    var next = {}
    for (var key in entry) next[key] = entry[key]
    next.label = fold(entry.label)
    next.title = fold(entry.title)
    next.description = fold(entry.description)
    next.snapshotTitle = fold(entry.snapshotTitle)
    next.aliases = (entry.aliases || []).map(fold)
    next.searchTerms = (entry.searchTerms || []).map(fold)
    out[entry.id] = next
  }
  return out
}

// The folded items and every word that names one, kept until the menu changes.
var searchIndex = { items: null }

function indexFor(items, itemOrder, fuzzyMatch) {
  var folds = Boolean(fuzzyMatch)
  if (searchIndex.items === items && searchIndex.itemOrder === itemOrder && searchIndex.folds === folds) return searchIndex
  var folded = foldItems(items, itemOrder, folds ? fuzzyMatch.foldDiacritics : function(value) { return String(value || "") })
  var words = Object.create(null)
  for (var id in folded) searchText(folded, folded[id]).nameWords.split(" ").forEach(function(word) { words[word] = true })
  return searchIndex = { items: items, itemOrder: itemOrder, folds: folds, folded: folded, words: Object.keys(words) }
}

// Finds what a term is a loose spelling of in a searchText: a name it
// abbreviates ("frfx" for Firefox), else a word it is one typing slip from.
// `gap` is how many points it falls short of the start of that name typed out.
// Every letter has to earn its match: word starts and runs pay for the letters
// skipped, so letters merely scattered through a long name do not match.
function looseSpeller(fuzzyMatch, words) {
  var letter = fuzzyMatch.SCORE_MATCH + fuzzyMatch.BONUS_BOUNDARY_WHITE
  var slips = Object.create(null)

  return function(text, term) {
    if (term.length > text.nameLines.length) return null
    // Full initials stand for the whole label, still behind literal matches.
    if (term === text.initials) return { name: text.entry.label, gap: 0, slip: false }
    // Reject most entries before scoring their names individually.
    var pos = -1
    for (var k = 0; k < term.length; k++) {
      pos = text.nameLines.indexOf(term.charAt(k), pos + 1)
      if (pos < 0) break
    }
    var best = null
    for (var i = 0; pos >= 0 && i < text.names.length; i++) {
      var score = fuzzyMatch.matchTerm(text.names[i], term)
      if (score < 0) continue
      var gap = letter * term.length + fuzzyMatch.BONUS_BOUNDARY_WHITE - score
      var word = text.names[i].split(/\s+/).find(function(word) { return fuzzyMatch.fuzzyMatch(word, term) >= score })
      // Crossing into another word can buy an undeserved boundary bonus.
      // Prefer "rbt" in Reboot over the same letters in "Reboot to BIOS".
      if (!word) gap += letter
      if (best && best.gap <= gap) continue
      best = { name: word || text.names[i], gap: gap, slip: false }
    }
    if (best) return best

    if (!slips[term]) slips[term] = term.length < 4 ? [] : words.filter(function(word) {
      return fuzzyMatch.oneEdit(term, word) || fuzzyMatch.oneEdit(singular(term), word)
    })
    var meant = null, extra = 0
    for (var s2 = 0; s2 < slips[term].length && !meant; s2++) {
      var word = slips[term][s2]
      var names = text.nameWords.split(" ")
      if (names.indexOf(word) >= 0) {
        meant = word
        if (!fuzzyMatch.oneEdit(term, word)) extra = 1
      } else if (names.indexOf(word + "s") >= 0 || names.indexOf(word + "es") >= 0) {
        meant = word; extra = 1
      }
    }
    return meant ? { name: meant, gap: letter * (1 + extra) + text.depth + (term.length > 1 && term[term.length - 1] === term[term.length - 2] ? 0 : Math.abs(meant.length - term.length)), slip: true } : null
  }
}

// The rows a non-empty query shows under activeMenu, best first. Options:
// fuzzy (false turns loose spellings off), fuzzyMatch (the FuzzyMatch module)
// and usageBoost(key, limit), which scores how much a row is used up to limit.
//
// A loose spelling ranks as the name it stands for, after every literal match
// and further down the looser it is. Typing slips count only when nothing
// matches literally.
//
// Usage settles what the words leave open, between neighbours of one submenu:
// it never lifts Remove > Steam over Install > Steam. Apps whose name has a
// word the query starts trade places, so a much used Obsidian passes OBS Studio
// on "obs", but never pass a menu row or an exact name. A strong match on a
// menu row ignores usage.
function searchRows(items, itemOrder, whenResults, checkedResults, disabledResults, activeMenu, query, options) {
  var fuzzyMatch = options && options.fuzzyMatch
  var usageBoost = options && options.usageBoost
  var index = indexFor(items, itemOrder, fuzzyMatch)
  var folded = index.folded
  var needle = padded(fuzzyMatch ? fuzzyMatch.foldDiacritics(query) : query).trim()
  var terms = searchTerms(needle)
  // Rank one spelling for the whole search. Repeated words matter only if
  // they start an actual name, as in "Duck Duck Go".
  var unrepeated = terms.join(" ")
  if (unrepeated !== needle && !itemOrder.some(function(id) {
    return folded[id] && searchText(folded, folded[id]).label.indexOf(needle) === 0
  })) needle = unrepeated
  var spell = fuzzyMatch && options.fuzzy !== false ? looseSpeller(fuzzyMatch, index.words) : null
  var found = []
  var literal = false
  var text, spelled

  var looseMatch = spell ? function(term, withPath) {
    var spelling = spell(text, term)
    var place = "own"
    var above = folded[text.entry.parent]
    for (var guard = 0; !spelling && withPath && above && above.id !== "root" && guard < 32; guard++) {
      spelling = spell(searchText(folded, above), term)
      place = "path"
      above = folded[above.parent]
    }
    if (!spelling) return null
    spelled = spelled || { names: Object.create(null), gap: 0, slip: false }
    spelled.names[term] = spelling.name
    spelled.gap += spelling.gap
    spelled.slip = spelled.slip || spelling.slip
    return { place: place, name: spelling.name, slip: spelling.slip }
  } : null

  for (var i = 0; i < itemOrder.length; i++) {
    var entry = item(folded, itemOrder[i])
    if (!entry || !isDescendantOf(items, entry.id, activeMenu)) continue
    text = searchText(folded, entry)
    spelled = null
    if (!matchesQuery(folded, entry, needle, true, activeMenu, looseMatch)) continue
    if (isDisabled(disabledResults, entry) || !isVisible(items, itemOrder, whenResults, entry)) continue

    var isApp = entry.kind === "app"
    var score
    if (spelled) {
      var meant = terms.map(function(term) { return spelled.names[term] || term }).join(" ")
      score = (LOOSE_TIER + spelled.gap) * SEARCH_TIER + searchScore(folded, entry, searchTerms(meant).join(" "))
    } else {
      score = searchScore(folded, entry, needle)
    }
    literal = literal || !spelled

    var byName = isApp && score > -3 * SEARCH_TIER && score < 10 * SEARCH_TIER
    var trades = byName ? "name" : spelled ? "loose" : score > 11 * SEARCH_TIER ? "weak" : ""
    var boost = usageBoost && trades ? usageBoost(isApp ? "app:" + entry.appId : "menu:" + entry.id, 12 * SEARCH_TIER) : 0
    found.push({ id: entry.id, app: isApp, slip: Boolean(spelled && spelled.slip), score: score, boost: boost, group: trades && trades + " " + entry.parent, run: 0 })
  }

  if (literal) found = found.filter(function(match) { return !match.slip })
  // A two-letter query that also names an app or an ordinary row sharing
  // those letters (OBS, Chinese restore) should not land on Factory Reset.
  if (terms.length === 1 && (terms[0].length === 2 || terms[0] === "factory")) {
    var factory = null, rival = false
    for (var f = 0; f < found.length; f++) {
      if (found[f].id === "remove.factory-reset") factory = found[f]
      else if (!/(security|docker)/.test(found[f].id)) rival = true
    }
    if (factory && rival) factory.score += SEARCH_TIER
  }
  found.sort(function(a, b) { return a.score - b.score })
  for (var j = 1; j < found.length; j++)
    found[j].run = found[j - 1].run + (found[j].group && found[j].group === found[j - 1].group ? 0 : 1)
  if (usageBoost) found.sort(function(a, b) { return a.run - b.run || (a.score - a.boost) - (b.score - b.boost) || a.score - b.score })

  return found.map(function(match) {
    var original = items[match.id]
    var detail = original.snapshotTitle && original.description ? original.description : parentPathFor(items, match.id)
    return displayRow(items, itemOrder, checkedResults, disabledResults, original, detail, match.score)
  })
}

function displayRow(items, itemOrder, checkedResults, disabledResults, entry, detail, score) {
  var target = entry.kind === "link" ? entry.target : entry.id
  return {
    itemId: entry.id,
    disabled: isDisabled(disabledResults, entry),
    kind: entry.kind,
    icon: entry.icon,
    iconFont: entry.iconFont || "",
    appIcon: entry.appIcon || "",
    appId: entry.appId || "",
    label: labelFor(entry, checkedResults, disabledResults),
    target: target,
    detail: detail || "",
    path: pathFor(items, entry.id),
    childCount: (entry.kind === "menu" || entry.kind === "link") ? childCount(items, itemOrder, target) : 0,
    action: entry.action || "",
    provider: entry.provider || "",
    score: score || 0
  }
}

// Commands a `checked:` expression reads a value out of. Every sibling row
// asks the same one -- Defaults > Browser has seven rows all comparing
// against `omarchy-default-browser` -- so the batch runs it once and the rows
// read the captured answer.
//
// The capture has to be eager. These are read inside `$(...)`, and a value
// cached while one expression runs lives in that subshell only, so a lazy
// memo never survives to the expression after it.
var GUARD_READERS = [
  "omarchy-bar background",
  "omarchy-bar get omarchy.power showPercentage",
  "omarchy-bar get omarchy.clock format",
  "omarchy-bar get omarchy.clock verticalFormat",
  "omarchy-bar position",
  "omarchy-boot-backend",
  "omarchy-channel-current",
  "omarchy-default-agent",
  "omarchy-default-browser",
  "omarchy-default-editor",
  "omarchy-default-terminal",
  "omarchy-default-dictation",
  "omarchy-default-qconsole",
  "omarchy-desktop-icons",
  "omarchy-dns",
  "omarchy-dock background",
  "omarchy-dock position",
  "omarchy-dock visibility",
  "omarchy-hyprland-corners",
  "omarchy-hyprland-window-transparency",
  "omarchy-hyprland-workspace-layout-default",
  "omarchy-region",
  "omarchy-shell notifications isDnd",
  "omarchy-shell shell listOpenablePanels",
  "omarchy-theme-bg-loops",
  "omarchy-toggle-nightlight --status",
  "omarchy-voice voice --current",
  "omarchy-voice effect --current"
]

// Package and command presence account for most of what the guards ask, and
// asked one at a time they are almost all fork: the shipped menu spends over
// a second on them. Answer them inside the guard process instead. These
// shadow the real commands for the batch only, so they have to agree with
// them everywhere, including for no arguments at all (present is true of
// nothing, missing is not).
//
// `pacman -Q` resolves a name through what installed packages provide, not
// just what they are called -- with gvim installed it reports `vim` as
// present -- so the set has to carry provides too, or `install.editor.vim`
// comes back and offers to install what is already there. A version
// constraint (`bash>=1`) is not a name any set can answer, so it goes to
// pacman itself; no shipped guard writes one.
//
// `pacman -Qi` wraps a long list across continuation lines whenever COLUMNS
// is set in the environment, which a login shell may well have done, so the
// parser follows the indented lines rather than reading the first one and
// dropping half of what is installed.
//
// Building the set is most of the batch's runtime (~75ms of `-Qi` over a
// thousand packages), yet it only changes when a transaction does. So it is
// kept in $XDG_RUNTIME_DIR, stamped with the local database directory's
// identity and change times: every install, removal and upgrade adds, removes
// or renames a `name-version` entry there, which moves them. A set is stored
// only from a build no transaction can have overlapped -- the same stamp
// before and after, and no db.lck at either end -- so a half-written database
// is never what gets remembered. The stamp and the set are read through one
// descriptor, so a writer replacing the file mid-read cannot pair one stamp
// with another set.
//
// A build that failed is used for this run, as before, but never stored:
// only when both queries succeed does it end with a `/` line, which no
// package name can contain.
//
// The database is wherever pacman.conf's DBPath puts it, so pacman-conf
// names the directory the stamp and lock are read from; one that cannot be
// named is never cached.
function guardPackageSnapshot() {
  var build = '{ set -o pipefail; pacman -Qq && LC_ALL=C pacman -Qi'
    + " | awk '/^[A-Za-z]/ { provides = ($0 ~ /^Provides/); sub(/^[^:]*: /, \"\") }"
    + ' provides && $0 != "None" { n = split($0, p, " ");'
    + ' for (i = 1; i <= n; i++) { sub(/[<>=].*/, "", p[i]); print p[i] } }\' && echo /; } 2>/dev/null'
  var stamp = 'stat -c "%d:%i:%.9Y:%.9Z" -- "$__omarchy_pkg_db/local" 2>/dev/null'

  return '__omarchy_pkg_db=${OMARCHY_PACMAN_DB_PATH:-$(pacman-conf DBPath 2>/dev/null)} || __omarchy_pkg_db=""\n'
    + '__omarchy_pkg_db=${__omarchy_pkg_db%/}\n'
    + '__omarchy_pkg_cache=${XDG_RUNTIME_DIR:+$XDG_RUNTIME_DIR/omarchy-menu-packages}\n'
    + '__omarchy_pkg_stamp=""\n'
    + '[[ -z $__omarchy_pkg_db ]] || __omarchy_pkg_stamp=$(' + stamp + ') || __omarchy_pkg_stamp=""\n'
    + '__omarchy_pkg_names=()\n'
    + 'if [[ -n $__omarchy_pkg_cache && -n $__omarchy_pkg_stamp ]]'
    + ' && { IFS= read -r __omarchy_pkg_line && [[ $__omarchy_pkg_line == "$__omarchy_pkg_stamp" ]]'
    + ' && mapfile -t __omarchy_pkg_names; } 2>/dev/null <"$__omarchy_pkg_cache"; then :\n'
    + 'else\n'
    + '  __omarchy_pkg_names=()\n'
    + '  [[ ! -e $__omarchy_pkg_db/db.lck ]] || __omarchy_pkg_stamp=""\n'
    + '  mapfile -t __omarchy_pkg_names < <(' + build + ')\n'
    + '  if ((${#__omarchy_pkg_names[@]})) && [[ ${__omarchy_pkg_names[-1]} == "/" ]]; then unset "__omarchy_pkg_names[-1]"; else __omarchy_pkg_stamp=""; fi\n'
    + '  if [[ -n $__omarchy_pkg_cache && -n $__omarchy_pkg_stamp && ! -e $__omarchy_pkg_db/db.lck ]]'
    + ' && [[ $(' + stamp + ') == "$__omarchy_pkg_stamp" ]]; then\n'
    + '    { printf "%s\\n" "$__omarchy_pkg_stamp" "${__omarchy_pkg_names[@]}" >"$__omarchy_pkg_cache.$$"'
    + ' && mv -f -- "$__omarchy_pkg_cache.$$" "$__omarchy_pkg_cache"; } 2>/dev/null'
    + ' || rm -f -- "$__omarchy_pkg_cache.$$" 2>/dev/null || :\n'
    + '  fi\n'
    + 'fi\n'
}

function guardHelpers() {
  return 'declare -A __omarchy_pkgs=()\n'
    + guardPackageSnapshot()
    + 'for __omarchy_pkg in "${__omarchy_pkg_names[@]}"; do __omarchy_pkgs[$__omarchy_pkg]=1; done\n'
    + '__omarchy_pkg_has() { [[ -n ${__omarchy_pkgs[$1]-} ]] && return 0; '
    + '[[ $1 == *[\\<\\>=]* ]] && { pacman -Q "$1" &>/dev/null; return; }; return 1; }\n'
    + 'omarchy-pkg-present() { local p; for p in "$@"; do __omarchy_pkg_has "$p" || return 1; done; return 0; }\n'
    + 'omarchy-pkg-missing() { local p; for p in "$@"; do __omarchy_pkg_has "$p" || return 0; done; return 1; }\n'
    + 'omarchy-cmd-present() { local c; for c in "$@"; do command -v "$c" &>/dev/null || return 1; done; return 0; }\n'
    + 'omarchy-cmd-missing() { local c; for c in "$@"; do command -v "$c" &>/dev/null || return 0; done; return 1; }\n'
}

// Substitute the captured answer into the expression rather than shadowing
// the reader with a function. `$(reader)` and the variable holding what it
// printed are interchangeable -- both strip trailing newlines, both split the
// same way unquoted -- while a function would also catch `command -v reader`,
// `VAR=x reader`, and every other form, and answer those wrong. Anything but
// the plain substitution is left alone to run the real command.
//
// The readers are separate programs with nothing to share, so they all start
// at once, before the package set is built, each on a process substitution
// of its own; the batch then reads each one's output in turn. Run one after
// another they were a quarter of the batch. Reading to EOF and dropping the
// trailing newlines is what `$(...)` does with the same output.
function guardPrelude(guards) {
  var start = ""
  var collect = ""

  for (var i = 0; i < GUARD_READERS.length; i++) {
    // The guards arrive already substituted, so what marks a reader as wanted
    // is the slot standing in for it, not the call it replaced.
    if (guards.indexOf(guardReaderSlot(i)) < 0) continue
    var value = "__omarchy_read_" + i
    var fd = "__omarchy_read_fd_" + i
    start += "exec {" + fd + "}< <(" + GUARD_READERS[i] + " 2>/dev/null)\n"
    // `|| :` because read reports the EOF it stops at, and a login shell may
    // have turned on errexit.
    collect += "IFS= read -r -d '' " + value + " <&$" + fd + " || :\n"
      + "exec {" + fd + "}<&-\n"
      + value + "=${" + value + "%\"${" + value + "##*[!$'\\n']}\"}\n"
  }

  return start + guardHelpers() + collect
}

function guardReaderSlot(index) {
  return "${__omarchy_read_" + index + "}"
}

function substituteGuardReaders(expression) {
  for (var i = 0; i < GUARD_READERS.length; i++)
    expression = expression.split("$(" + GUARD_READERS[i] + ")").join(guardReaderSlot(i))

  return expression
}

function guardLine(id, tag, expression) {
  return "if { " + substituteGuardReaders(expression) + "; } >/dev/null 2>&1; then echo "
    + id + ":" + tag + ":1; else echo " + id + ":" + tag + ":0; fi\n"
}

// How many subshells share the guards. Most of what is left of the batch is
// a few dozen separate programs (hardware probes, systemctl, the screen
// recorder's status), each waiting on its own process start rather than on
// a core, so running them side by side is where the time comes back. Eight
// took the shipped menu's batch from ~400ms to ~160ms on a 32-thread desktop
// (~195ms to ~55ms once the package set was cached); more stopped paying.
var GUARD_GROUPS = 8

// One bash script for every `when:`, `checked:` and `disabled:` in the menu,
// reporting `<id>:<w|c|d>:<0|1>` per line. Speed is the whole point: the menu
// opens on the last evaluation's answers, so however long this takes is how
// long a row can contradict the state it describes.
//
// Guards are dealt round-robin into GUARD_GROUPS background subshells, each
// inheriting the package set, the shadowed helpers and the readers' answers,
// and the batch exits once all of them have. Lines arrive in any order, which
// the menu never relied on: each names its row, and each is one short write
// to the pipe, which the kernel never interleaves.
//
// A group that dies part way (a guard tripping a login shell's `set -u`, say)
// has left its remaining rows unanswered, and the menu keeps the last full
// set only when the batch fails. So each group is waited for by pid, and the
// batch's status is nonzero if any of them was.
function guardScript(items) {
  var lines = []
  var ids = Object.keys(items || {})

  for (var i = 0; i < ids.length; i++) {
    var entry = items[ids[i]]
    if (!entry) continue
    if (entry.when) lines.push(guardLine(ids[i], "w", entry.when))
    if (entry.checked) lines.push(guardLine(ids[i], "c", entry.checked))
    if (entry.disabled) lines.push(guardLine(ids[i], "d", entry.disabled))
  }
  if (lines.length === 0) return ""

  var groups = []
  for (var j = 0; j < lines.length; j++) {
    var group = j % GUARD_GROUPS
    groups[group] = (groups[group] || "") + lines[j]
  }

  var script = guardPrelude(lines.join("")) + "__omarchy_groups=()\n"
  for (var k = 0; k < groups.length; k++) script += "{\n" + groups[k] + "} &\n__omarchy_groups+=($!)\n"
  return script + "__omarchy_failed=0\n"
    + 'for __omarchy_group in "${__omarchy_groups[@]}"; do wait "$__omarchy_group" || __omarchy_failed=1; done\n'
    + "((__omarchy_failed == 0))\n"
}

// An action that only asks this shell to summon one of its own plugins can be
// run in-process, skipping the bash and qs ipc spawns. Anything more than the
// bare call, such as a second command or a shell-expanded payload, is left to
// bash.
function summonAction(action) {
  var match = /^omarchy-shell shell summon ([A-Za-z0-9._-]+)(?: '([^']*)')?$/.exec(String(action || ""))
  if (!match) return null
  return { id: match[1], payload: match[2] || "{}" }
}


// Multi-select requests return stable values, without icons, in option order.
function dmenuValue(option) {
  var parts = String(option || "").split("\t")
  if (parts.length > 1) parts.shift()
  return parts.join("\t")
}

function dmenuSelections(options, selected, preserveOrder) {
  var available = options.map(dmenuValue)
  return (preserveOrder ? selected : available).filter(function(value, index, values) {
    return available.indexOf(value) !== -1 && selected.indexOf(value) !== -1 && values.indexOf(value) === index
  })
}

function toggleDmenuSelection(selected, value) {
  return selected.indexOf(value) === -1 ? selected.concat([value])
    : selected.filter(function(item) { return item !== value })
}

// Parses tab-separated records from `omarchy-menu-keybindings --records`:
// "<display>\t<dispatcher>\t<arg>". Keeps any literal tabs inside <arg>.
function parseKeybindingsRecords(raw) {
  var lines = String(raw || "").split("\n")
  var entries = []
  var options = []
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i]
    if (!line) continue
    var firstTab = line.indexOf("\t")
    if (firstTab < 0) {
      entries.push({ label: line, dispatcher: "", arg: "" })
      options.push(line)
      continue
    }
    var label = line.slice(0, firstTab)
    var rest = line.slice(firstTab + 1)
    var secondTab = rest.indexOf("\t")
    var dispatcher = secondTab < 0 ? rest : rest.slice(0, secondTab)
    var arg = secondTab < 0 ? "" : rest.slice(secondTab + 1)
    entries.push({ label: label, dispatcher: dispatcher, arg: arg })
    options.push(label)
  }
  return { entries: entries, options: options }
}

// Returns a copy of items with label/title/description replaced from a
// translation catalog ({id: {label, title, description}}), as shipped in
// default/i18n/<code>/menu.json. The English label stays searchable by
// moving it into searchTerms when the translation differs — searchTerms
// feed search but never resolveRoute, so English words do not become
// routable commands in other languages. Items without a
// catalog entry pass through untouched, so an incomplete (or missing)
// catalog degrades to English row by row. Applied to the default items
// before the user extension merges, so user rows and retitles always win.
function applyTranslations(items, catalog) {
  var source = Array.isArray(items) ? items : []
  var strings = (catalog && typeof catalog === "object") ? catalog : ({})
  var out = []
  for (var i = 0; i < source.length; i++) {
    var entry = source[i]
    var translated = entry && strings[entry.id]
    if (!translated || typeof translated !== "object") {
      out.push(entry)
      continue
    }
    var next = {}
    for (var k in entry) next[k] = entry[k]
    if (translated.label) {
      if (translated.label !== entry.label && entry.label) {
        var terms = Array.isArray(entry.searchTerms) ? entry.searchTerms.slice() : []
        if (terms.indexOf(entry.label) < 0) terms.push(entry.label)
        next.searchTerms = terms
      }
      next.label = translated.label
    }
    if (translated.title) next.title = translated.title
    if (translated.description) next.description = translated.description
    out.push(next)
  }
  return out
}

if (typeof module !== "undefined") {
  module.exports = {
    summonAction: summonAction,
    guardReaders: GUARD_READERS,
    guardScript: guardScript,
    stripJsonc: stripJsonc,
    normalizeAliases: normalizeAliases,
    normalizeItem: normalizeItem,
    parseMenuJsonc: parseMenuJsonc,
    keepMenuRows: keepMenuRows,
    mergeMenuSources: mergeMenuSources,
    mergeAppRows: mergeAppRows,
    swapProviderRows: swapProviderRows,
    item: item,
    resolveRoute: resolveRoute,
    slugify: slugify,
    depthFor: depthFor,
    pathFor: pathFor,
    parentPathFor: parentPathFor,
    isDescendantOf: isDescendantOf,
    childCount: childCount,
    isVisible: isVisible,
    altVariant: altVariant,
    altVariantIds: altVariantIds,
    isDisabled: isDisabled,
    labelFor: labelFor,
    searchableToken: searchableToken,
    leafIdFor: leafIdFor,
    snapshotTitleParts: snapshotTitleParts,
    nameSearchText: nameSearchText,
    matchesQuery: matchesQuery,
    searchScore: searchScore,
    searchRows: searchRows,
    dmenuValue: dmenuValue,
    dmenuSelections: dmenuSelections,
    toggleDmenuSelection: toggleDmenuSelection,
    parseKeybindingsRecords: parseKeybindingsRecords,
    displayRow: displayRow,
    applyTranslations: applyTranslations
  }
}
