#!/bin/bash

set -euo pipefail

# The theme browser's filtering lives in plain JavaScript so it can be checked
# here rather than only by looking at the overlay. What the QML adds on top is
# layout and key handling; what decides which themes are on screen is this.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const Catalog = requireFromRoot('shell/plugins/theme-browser/ThemeCatalog.js')
const nodeAssert = require('assert')

const today = new Date('2026-09-13T00:00:00Z')
const recently = '2026-09-10'
const longAgo = '2024-01-01'

const raw = JSON.stringify({
  schema_version: 1,
  themes: [
    {
      slug: 'beta', name: 'Beta Light', repo: 'https://example.com/b',
      author: 'Bo', description: 'A light one', license: null,
      mode: 'light', hue: 'orange', generation: 'hybrid', stars: 1,
      added_at: longAgo, commit: 'b1', featured: false,
      colors: { accent: '#cc6622', background: '#f7f3ec', red: '#aa0000' },
      backgrounds: { count: 2, has_video: true, total_bytes: 2097152 },
      ignored_on_install: ['kitty.conf'],
      installed_files: ['backgrounds/one.jpg', 'backgrounds/intros/one.mp4',
        'backgrounds/loops/one.mp4', 'backgrounds/loops/two.mp4']
    },
    {
      slug: 'alpha', name: 'Alpha', repo: 'https://example.com/a',
      author: { login: 'Ada' }, description: '', license: 'MIT',
      mode: 'dark', hue: 'blue', generation: 'native', stars: 7,
      added_at: recently, commit: 'a1', featured: true,
      colors: { accent: '#3355ff', background: '#0b0b13' },
      backgrounds: { count: 0, has_video: false, total_bytes: 0 },
      ignored_on_install: []
    },
    { name: 'No slug, no entry' },
    { slug: 'a;id', name: 'Not a theme name' }
  ]
})

const themes = Catalog.parseCatalog(raw)
const names = list => list.map(t => t.name).join(' ')

assertEqual(names(themes), 'beta alpha', 'every entry with a name is parsed')
assertEqual(themes.length, 2, 'an entry without a usable slug is dropped')

// The catalog says author and slug; the shell says artist and name. Both
// spellings of author have to arrive as the same field.
assertEqual(themes[0].artist, 'Bo', 'a plain author string becomes the artist')
assertEqual(themes[1].artist, 'Ada', 'an author object becomes the artist')
assertEqual(themes[1].title, 'Alpha', 'the display name is kept apart from the id')

assertDeepEqual(themes[0].palette, ['#cc6622', '#f7f3ec', '#aa0000'],
  'the palette is ordered and holds only the keys the theme declared')

// Intros and loops are read off the files an install checks out.
assertEqual(themes[0].introCount + ' ' + themes[0].loopCount, '1 2', 'intros and loops are counted per folder')
assertEqual(themes[1].introCount + ' ' + themes[1].loopCount, '0 0', 'a theme without the list has none')

const empty = Catalog.emptyFilters()

// Most starred first unless another order is asked for.
assertEqual(names(Catalog.filterThemes(themes, empty, [], today)), 'alpha beta',
  'the default order is by stars')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: 'light' }, [], today)), 'beta',
  'searching matches the display name')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: 'ADA' }, [], today)), 'alpha',
  'searching matches the artist, ignoring case')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: 'orange' }, [], today)), 'beta',
  'searching matches the hue')

assertEqual(names(Catalog.filterThemes(themes, { ...empty, dark: true }, [], today)), 'alpha', 'dark')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, light: true }, [], today)), 'beta', 'light')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, featured: true }, [], today)), 'alpha', 'featured')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, hue: 'orange' }, [], today)), 'beta', 'hue')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, onlyNew: true }, [], today)), 'alpha',
  'new is decided against the date the theme was listed')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, installed: true }, ['beta'], today)), 'beta',
  'installed reads the names the markers carry')

// Being featured no longer moves a theme up the list.
const betaFeatured = themes.map(t => ({ ...t, featured: t.name === 'beta' }))
assertEqual(names(Catalog.filterThemes(betaFeatured, empty, [], today)), 'alpha beta',
  'the default order ignores which theme is featured')
assertEqual(names(Catalog.filterThemes(betaFeatured, empty, [], today, 'featured')), 'alpha beta',
  'an order that is no longer offered falls back to stars')
assertEqual(Catalog.nextSort('name'), 'stars', 'the sort control cycles back to the start')
assertEqual(Catalog.nextSort('stars'), 'newest', 'and on from the default')

// The number beside a filter is what turning it on would leave, given the rest.
assertEqual(Catalog.countWith(themes, { ...empty, featured: true }, [], { light: true }, today), 0,
  'a filter count respects the filters already on')
assertEqual(Catalog.countWith(themes, { ...empty, light: true }, [], { light: false, dark: false }, today), 2,
  'the All count lifts the mode filter')

// The toggles are independent, which is what lets the command line pass a
// combination the overlay can also express.
const darkFeatured = { ...empty, dark: true, featured: true }
assertEqual(names(Catalog.filterThemes(themes, darkFeatured, [], today)), 'alpha',
  'filters combine rather than replace each other')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, light: true, featured: true }, [], today)), '',
  'a combination nothing satisfies returns nothing')

// Except dark and light, which contradict: turning one on turns the other off
// rather than leaving a filter that can never match.
const afterLight = Catalog.toggleFilter(Catalog.toggleFilter(empty, 'dark'), 'light')
assert(afterLight.light && !afterLight.dark, 'choosing light turns dark off')
const afterDark = Catalog.toggleFilter(afterLight, 'dark')
assert(afterDark.dark && !afterDark.light, 'and choosing dark turns light off')
assert(!Catalog.toggleFilter(afterDark, 'dark').dark, 'a toggle toggles back off')

assertEqual(Catalog.activeCount({ ...empty, dark: true, hue: 'blue' }), 2,
  'the active count includes filters that have no chip')

// The command line hands its flags over as a payload; anything missing is off.
const fromCli = Catalog.filtersFromPayload({ search: 'dune', light: true, hue: 'orange' })
assert(fromCli.light && !fromCli.dark && !fromCli.featured, 'a payload sets only what it names')
assertEqual(fromCli.search, 'dune', 'a payload carries the search')
assertEqual(Catalog.filtersFromPayload(null).search, '', 'a missing payload is an empty filter')

// A grid is a list that wraps sideways and stops vertically, so Down on the
// last row stays put instead of jumping back to the top.
assertEqual(Catalog.movedIndex(0, 5, -1, true), 4, 'moving left off the start wraps to the end')
assertEqual(Catalog.movedIndex(4, 5, 1, true), 0, 'moving right off the end wraps to the start')
assertEqual(Catalog.movedIndex(4, 5, 3, false), 4, 'moving down past the end stops at the end')
assertEqual(Catalog.movedIndex(1, 5, -3, false), 0, 'moving up past the start stops at the start')
assertEqual(Catalog.movedIndex(0, 0, 1, true), 0, 'an empty grid has nowhere to move')

assertEqual(Catalog.humanBytes(0), '', 'no backgrounds means nothing to report')
assertEqual(Catalog.humanBytes(2097152), '2.0 MB', 'megabytes keep a decimal while they are small')
assertEqual(Catalog.humanBytes(524288), '512 KB', 'under a megabyte reads as kilobytes')

assertEqual(Catalog.isolate('Frost'), '\u2068Frost\u2069', 'a name in a sentence keeps its own direction')
assertEqual(Catalog.isolate('a\u2069\u202eb'), '\u2068ab\u2069', 'and cannot end the isolation or turn the text around')
assertEqual(Catalog.factSeparator('0'), ' · ', 'facts are parted by a dot')
assertEqual(Catalog.factSeparator('\u0660'), '\u060c ', 'but not beside digits whose zero is one')
assertEqual(Catalog.factSeparator('\u0966'), ' · ', 'a zero that is a ring is no trouble')
assertEqual(Catalog.factSeparator('\u06f0'), '\u060c ', 'but not beside digits whose zero is one')

// The catalog is fetched over the network; a truncated or hostile answer must
// leave an empty list rather than throw inside the overlay.
assertEqual(Catalog.parseCatalog('{"themes": [').length, 0, 'malformed JSON parses to nothing')
assertEqual(Catalog.parseCatalog('').length, 0, 'an empty body parses to nothing')
assertEqual(Catalog.parseCatalog('{"generated_at":"x"}').length, 0, 'a catalog with no themes parses to nothing')

// ---------------------------------------------------------------- colors
//
// A color typed into the search finds the themes whose accent sits near it,
// closest first. A color's name finds the themes of that hue.
assertEqual(Catalog.parseHex('#F80'), '#ff8800', 'three digits widen to six')
assertEqual(Catalog.parseHex('#ff8800'), '#ff8800', 'six digits are taken as they are')
assertEqual(Catalog.parseHex('#ff88'), null, 'four digits are not a color')
assertEqual(Catalog.parseHex('orange'), null, 'a word is not a hex color')

assertEqual(Catalog.searchColor('#3355ff'), '#3355ff', 'a hex code in the search is its color')
assertEqual(Catalog.searchColor('dune #c62'), '#cc6622', 'a color can sit beside words')
assertEqual(Catalog.searchColor('#33'), '', 'a half-typed color is not one yet')
assertEqual(Catalog.searchColor('facade'), '', 'a word made of hex digits is still a word')

assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: '#3355ff' }, [], today)), 'alpha',
  'a hex code finds the theme with that accent')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: '#3050f8' }, [], today)), 'alpha',
  'a color near an accent finds it')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: '#00ff00' }, [], today)), '',
  'a color near no accent finds nothing')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: '#33' }, [], today)), 'alpha beta',
  'a half-typed color narrows nothing')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: 'beta #3355ff' }, [], today)), '',
  'words and a color both have to hold')

const shades = Catalog.parseCatalog(JSON.stringify({ themes: [
  { slug: 'far', name: 'A Far', colors: { accent: '#4466ee' } },
  { slug: 'exact', name: 'Z Exact', colors: { accent: '#3355ff' } },
  { slug: 'bare', name: 'Bare' }
] }))
assertEqual(names(Catalog.filterThemes(shades, { ...empty, search: '#3355ff' }, [], today)), 'exact far',
  'a color search reads closest first and skips a theme with no accent')
assertEqual(names(Catalog.filterThemes(shades, { ...empty, search: '#3355ff' }, [], today, 'closest')), 'exact far',
  'closest is an order that can be asked for by name')
assertEqual(names(Catalog.filterThemes(shades, { ...empty, search: '#3355ff' }, [], today, 'name')), 'far exact',
  'and another order can be picked over it')
assertEqual(Catalog.sortLabel('closest'), 'Closest color', 'the closest order has a label')

// The description is searched by the start of its words, so a short word does
// not turn up inside longer ones.
const prose = Catalog.parseCatalog(JSON.stringify({ themes: [
  { slug: 'one', name: 'One', description: 'Inspired by old film.' },
  { slug: 'two', name: 'Two', description: 'A reddish, warm theme' }
] }))
assertEqual(names(Catalog.filterThemes(prose, { ...empty, search: 'film' }, [], today)), 'one',
  'searching reads the description')
assertEqual(names(Catalog.filterThemes(prose, { ...empty, search: 'red' }, [], today)), 'two',
  'by the start of a word, not the middle of one')
assertEqual(names(Catalog.filterThemes(prose, { ...empty, search: 'warm the' }, [], today)), 'two',
  'every word still has to be found')

assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: 'navy' }, [], today)), 'alpha',
  'another name for a hue finds its themes')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: 'light amber' }, [], today)), 'beta',
  'every word has to be found, in any order')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, search: 'alpha amber' }, [], today)), '',
  'a word that is not found rules the theme out')

const tagged = Catalog.parseCatalog(JSON.stringify({ themes: [
  { slug: 'eva', name: 'Unit', tags: ['anime', 7] }, { slug: 'plain', name: 'Plain' }
] }))
assertEqual(names(Catalog.filterThemes(tagged, { ...empty, search: 'anime' }, [], today)), 'eva',
  'searching matches a tag')

// ------------------------------------------------------------ collections
const withCollections = JSON.stringify({
  generated_at: 'stamp',
  collections: [
    { slug: 'featured', title: 'Featured', home: true, themes: ['alpha'] },
    { slug: 'winter', title: 'Winter Collection', description: 'Snow.', from: '12-01', until: '01-05', themes: ['beta'] },
    { slug: 'pair', title: 'A pair', themes: ['beta', 'alpha', 'gone'] },
    { slug: 'hollow', title: 'Hollow', themes: [] },
    { title: 'No slug' }
  ],
  themes: JSON.parse(raw).themes
})

const doc = Catalog.readCatalog(withCollections)
assertEqual(names(Catalog.parseCatalog(doc)), 'beta alpha', 'a catalog read once parses the same')
assertEqual(Catalog.generatedAt(doc), 'stamp', 'and still says when it was built')
assertEqual(Catalog.readCatalog('{"themes": ['), null, 'a malformed catalog reads as nothing')

const slugs = list => list.map(c => c.slug).join(' ')
assertEqual(slugs(Catalog.parseCollections(doc, today)), 'pair',
  'Featured has its own filter, and a seasonal collection waits for its season')
assertEqual(slugs(Catalog.parseCollections(doc, new Date('2026-12-20T00:00:00Z'))), 'winter pair',
  'a seasonal collection is offered inside its dates')
assertEqual(slugs(Catalog.parseCollections(doc, new Date('2027-01-03T00:00:00Z'))), 'winter pair',
  'a season may run over the new year')
assertEqual(slugs(Catalog.parseCollections(doc, new Date('2027-01-06T00:00:00Z'))), 'pair',
  'and ends the day after its last')
assertEqual(Catalog.parseCollections('{"collections": 4}').length, 0, 'collections of the wrong shape are none')

const collections = Catalog.parseCollections(doc, new Date('2026-12-20T00:00:00Z'))
assertEqual(names(Catalog.filterThemes(themes, { ...empty, collection: 'winter' }, [], today, 'stars', collections)), 'beta',
  'a collection leaves only its themes')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, collection: 'pair' }, [], today, 'stars', collections)), 'alpha beta',
  'in the order the sort asks for')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, collection: 'pair', dark: true }, [], today, 'stars', collections)), 'alpha',
  'a collection combines with the other filters')
assertEqual(names(Catalog.filterThemes(themes, { ...empty, collection: 'unknown' }, [], today, 'stars', collections)), 'alpha beta',
  'a collection that is not offered narrows nothing')
assertEqual(Catalog.countWith(themes, empty, [], { collection: 'winter' }, today, collections), 1,
  'a collection is counted like any filter')
assertEqual(Catalog.activeCount({ ...empty, collection: 'pair' }), 1, 'a collection counts as an active filter')
assertEqual(Catalog.filtersFromPayload({ collection: 'winter' }).collection, 'winter', 'the payload can name a collection')

assertEqual(Catalog.nextCollection(collections, '', 1), 'winter', 'Tab leaves All for the first collection')
assertEqual(Catalog.nextCollection(collections, 'pair', 1), '', 'and comes back round to All')
assertEqual(Catalog.nextCollection(collections, '', -1), 'pair', 'Shift+Tab walks the other way')

// The filter bar's numbers come from one walk; each has to be what turning
// that one filter on would leave, whatever else is already on.
const mixed = Catalog.parseCatalog(JSON.stringify({ themes: [
  { slug: 'a', name: 'A', mode: 'dark', hue: 'blue', featured: true, added_at: recently, colors: { accent: '#3355ff' }, backgrounds: { has_video: true } },
  { slug: 'b', name: 'B', mode: 'light', hue: 'orange', featured: false, added_at: longAgo, colors: { accent: '#cc6622' } },
  { slug: 'c', name: 'C', mode: 'dark', hue: 'orange', featured: false, added_at: recently, tags: ['warm'], backgrounds: { has_video: true } },
  { slug: 'd', name: 'D', mode: 'light', hue: 'blue', featured: true, added_at: longAgo, colors: { accent: '#3050f8' } },
  { slug: 'e', name: 'E', mode: '', hue: 'gray' }
] }))
mixed[0].bookmarked = mixed[1].bookmarked = true
mixed[0].followed = mixed[2].followed = true
const offered = [{ slug: 'one', themes: ['a', 'b', 'e'] }, { slug: 'two', themes: ['c', 'd', 'a'] }]
const have = ['a', 'c', 'elsewhere']
let combos = 0
for (const search of ['', 'orange', '#3355ff', 'warm', 'zzz']) {
  for (const collection of ['', 'one', 'two', 'gone']) {
    for (let bits = 0; bits < 256; bits++) {
      const f = { ...empty, search, collection, hue: bits & 16 ? 'blue' : '',
        dark: (bits & 3) === 1, light: (bits & 3) === 2, featured: !!(bits & 4), onlyNew: !!(bits & 8), installed: (bits & 3) === 3, video: !!(bits & 32),
        bookmarks: !!(bits & 64), following: !!(bits & 128) }
      const one = patch => Catalog.countWith(mixed, f, have, patch, today, offered)
      const expected = {
        all: one({ dark: false, light: false }), dark: one({ dark: true, light: false }), light: one({ dark: false, light: true }),
        featured: one({ featured: true }), onlyNew: one({ onlyNew: true }), installed: one({ installed: true }), video: one({ video: true }),
        bookmarks: one({ bookmarks: true }), following: one({ following: true }),
        collections: { '': one({ collection: '' }), one: one({ collection: 'one' }), two: one({ collection: 'two' }) }
      }
      nodeAssert.deepStrictEqual(Catalog.counts(mixed, f, have, today, offered), expected, 'counts for ' + JSON.stringify(f))
      // The overlay reads query(), so it has to agree on the counts and the themes.
      const asked = Catalog.query(mixed, f, have, today, 'name', offered, [])
      nodeAssert.deepStrictEqual(asked.counts, expected, 'query() counts for ' + JSON.stringify(f))
      nodeAssert.deepStrictEqual(names(asked.themes), names(Catalog.filterThemes(mixed, f, have, today, 'name', offered)), 'query() themes for ' + JSON.stringify(f))
      combos++
    }
  }
}
assert(combos === 5120, 'one walk counts what each filter would leave, across every combination')

// Single-pass query() matches filterThemes() + counts(), adds updatesCount,
// filters outdated themes, and honors curated collection order when sort is empty/'curated'.
const qPair = Catalog.query(themes, { ...empty, collection: 'pair' }, ['beta'], today, '', collections, ['beta'])
assertEqual(names(qPair.themes), 'beta alpha', 'query() keeps curated collection order when no explicit sort is given')
assertEqual(qPair.updatesCount, 1, 'query() reports outdated count inside active filters')
nodeAssert.deepStrictEqual(qPair.counts, Catalog.counts(themes, { ...empty, collection: 'pair' }, ['beta'], today, collections), 'query() counts match counts()')

const qOutdated = Catalog.query(themes, { ...empty, outdated: true }, ['beta'], today, 'stars', collections, ['beta'])
assertEqual(names(qOutdated.themes), 'beta', 'query() filters to outdated themes when filters.outdated is true')
assertEqual(Catalog.newCutoff(today), '2026-09-06', 'newCutoff returns ISO date 7 days prior')

// Install metrics, Trending/Most installed sorts, and archived repo flag.
const archivedCatalog = Catalog.parseCatalog(JSON.stringify({
  themes: [
    { slug: 'one', name: 'One', stars: 10, archived: true },
    { slug: 'two', name: 'Two', stars: 50 },
    { slug: 'three', name: 'Three', stars: 20 }
  ]
}))
assertEqual(archivedCatalog[0].archived, true, 'parseCatalog preserves archived: true')
assertEqual(archivedCatalog[1].archived, false, 'parseCatalog defaults archived to false')
assertEqual(archivedCatalog[0].installs, 0, 'parseCatalog initializes installs to 0')

assertDeepEqual(Catalog.availableSorts(false), ['stars', 'newest', 'name'], 'availableSorts hides metric sorts without data')
assertDeepEqual(Catalog.availableSorts(true), ['trending', 'installs', 'stars', 'newest', 'name'], 'availableSorts exposes metric sorts with data')
assertEqual(Catalog.sortLabel('trending'), 'Trending', 'sortLabel names trending')
assertEqual(Catalog.sortLabel('installs'), 'Most installed', 'sortLabel names installs')
assertEqual(Catalog.nextSort('trending', Catalog.availableSorts(true)), 'installs', 'nextSort cycles metric sorts when provided')

const emptyMetrics = Catalog.parseMetrics('{}')
assertEqual(emptyMetrics.hasData, false, 'parseMetrics reports no data for empty object')
const badMetrics = Catalog.parseMetrics('not json')
assertEqual(badMetrics.hasData, false, 'parseMetrics fails open on invalid JSON')

const parsedMetrics = Catalog.parseMetrics(JSON.stringify({
  generated_at: '2026-12-22T18:00:00Z',
  themes: {
    one: { total: 5, week: 5, month: 5 },
    two: { total: 100, week: 1, month: 10 },
    three: { total: 20, week: 2, month: 15 }
  }
}))
assertEqual(parsedMetrics.hasData, true, 'parseMetrics detects positive install counts')
const withMetrics = Catalog.applyMetrics(archivedCatalog, parsedMetrics.themes)
assertEqual(archivedCatalog[0].installs, 0, 'applyMetrics does not mutate original theme entries')
assertEqual(withMetrics[0].installs, 5, 'applyMetrics sets installs')
assertEqual(names(Catalog.query(withMetrics, empty, [], today, 'trending', [], []).themes), 'one three two', 'query() sorts by trending (week -> month -> stars)')
assertEqual(names(Catalog.query(withMetrics, empty, [], today, 'installs', [], []).themes), 'two three one', 'query() sorts by installs (total -> stars)')

// What a failed action is reported as.
assertEqual(Catalog.failureReason("Error: 'x' no longer has the commit.\n", "Cloning into '/a/b'...\n"), "'x' no longer has the commit.", 'the script\'s own error is the reason, not git\'s progress')
assertEqual(Catalog.failureReason('', "Cloning into '/a/b'...\nfatal: no space left\n"), 'fatal: no space left', 'without one, the last thing said on stderr is')
assertEqual(Catalog.failureReason('', "Cloning into '/a/b'...\n"), '', 'progress alone is no reason')
assertEqual(Catalog.failureReason('Updating: a\n  could not fetch abc; left at def\n', ''), 'could not fetch abc; left at def', 'an update says why it stayed')
assertEqual(Catalog.failureReason('Updating: a\n  already at the validated commit abc\nUpdating: b\n  could not fetch abc; left at def\nUpdating: c\n  1 -> 2\n', ''), 'b: could not fetch abc; left at def', 'and which theme, when there were several')

assertEqual(names(Catalog.query(themes, { ...empty, collection: 'pair' }, [], today, 'curated', collections, []).themes), 'beta alpha', 'a collection sorts in its curators\' order when asked by name')
JS

# Bookmarks, follows and release alerts are one file the overlay reads back, so
# what it accepts from it and what counts as a new release are checked here too.
run_node_test <<'JS'
const strict = require('assert').strict
const Library = requireFromRoot('shell/plugins/theme-browser/Library.js')
const Catalog = requireFromRoot('shell/plugins/theme-browser/ThemeCatalog.js')

const empty = Library.read('')
strict.deepEqual(Library.read('{'), empty)
const library = Library.read(JSON.stringify({
  bookmarks: ['blue', 'blue', '../bad', '<img src="bad">', null],
  following: ['ADA', 'ada', '', '<b>bad</b>', 'constructor'],
  alerts: 'true'
}))
strict.deepEqual(library.bookmarks, ['blue'])
strict.deepEqual(library.following, ['ada', 'constructor'])
strict.equal(library.alerts, false)
strict.deepEqual(Library.toggle(library.bookmarks, 'blue'), [])
strict.deepEqual(Library.toggle([], 'blue'), ['blue'])
const themes = Catalog.parseCatalog({ themes: [
  { slug: 'blue', author: { login: 'Ada' }, stars: 2 },
  { slug: 'red', author: 'ADA' },
  { slug: 'bluebird', author: 'Adam' }
] })
Library.mark(themes, Library.read(JSON.stringify(library)))
function matches(flags) {
  return Catalog.filterThemes(themes, Catalog.filtersFromPayload(flags), []).map(t => t.name)
}
strict.deepEqual(matches({ bookmarks: true }), ['blue'])
strict.deepEqual(matches({ following: true }), ['blue', 'red'])
strict.deepEqual(matches({ following: true, bookmarks: true, search: 'red' }), [])
Library.mark(themes, empty)
strict.deepEqual(matches({ following: true }), [])
strict.deepEqual(matches({ bookmarks: true }), [])
strict.equal(Library.damaged('{"bookmarks":["blue"],"foll'), true)
strict.equal(Library.damaged('[]'), true)
strict.equal(Library.damaged(''), false)
strict.equal(Library.damaged('{"bookmarks":[]}'), false)
pass('the library keeps only names and logins, and its marks drive the filters')

// The screen can show yesterday's catalog while offline. Only a successful
// live fetch can establish which releases already existed at opt-in.
const waiting = { ...library, alerts: true }
Library.startBaseline(waiting)
const offline = Library.read(JSON.stringify(waiting))
strict.deepEqual(offline.pending, library.following)
strict.equal(Library.finishBaseline(offline, offline.pending, null), null)
const live = {
  generated_at: '2025-01-31T00:00:00Z',
  themes: [{ slug: 'blue', author: 'Ada' }, { slug: 'already-out', author: 'Ada' }]
}
strict.equal(Library.releases(offline, live), null)
const optedIn = Library.finishBaseline(offline, offline.pending, live)
strict.deepEqual(optedIn.pending, [])
strict.deepEqual(Library.releases(optedIn, live).items, [])
const doc = {
  generated_at: '2025-02-01T00:00:00Z',
  themes: [
    { slug: 'blue', author: 'Ada', commit: 'changed' },
    { slug: 'already-out', author: { login: 'Ada' } },
    { slug: 'green', author: { login: 'ADA' }, name: '<img src="https://example.invalid">' },
    { slug: 'green', author: 'ada' },
    { slug: 'somebody-else', author: 'adam' },
    { slug: '<img>', author: 'ada' },
    { slug: 'bad', author: '<b>ada</b>' },
    null
  ]
}
strict.equal(Library.releases(library, doc), null)
strict.equal(Library.releases(optedIn, { ...doc, generated_at: 'bad' }), null)
strict.equal(Library.releases(optedIn, { ...doc, themes: [] }), null)
const result = Library.releases(optedIn, doc)
strict.deepEqual(result.items, [{ name: 'green', artist: 'ada' }])
strict.equal(Library.releases(optedIn, { ...doc, generated_at: '2999-01-01T00:00:00Z' }), null)
strict.equal(Library.read('{"alerts":true,"following":["<img>"]}').alerts, false)
// A failed command leaves both the build and the release available for retry.
strict.equal(Library.afterDelivery(optedIn, result, false), null)
const retry = Library.releases(Library.read(JSON.stringify(optedIn)), doc)
strict.deepEqual(retry, result)
strict.equal(Library.afterDelivery({ ...optedIn, alerts: false }, retry, true), null)
const delivered = Library.afterDelivery({ ...optedIn, bookmarks: ['red'] }, retry, true)
let restored = Library.read(JSON.stringify(delivered))
strict.deepEqual(restored.bookmarks, ['red'])
strict.equal(Library.releases(restored, doc), null)
const newer = { ...doc, generated_at: '2025-02-02T00:00:00Z' }
strict.deepEqual(Library.releases(restored, newer).items, [])
restored.following.push('adam')
Library.startBaseline(restored, 'adam')
const overlap = { ...newer, themes: [...doc.themes, { slug: 'pink', author: 'ada' }] }
strict.deepEqual(Library.releases(restored, overlap).items, [{ name: 'pink', artist: 'ada' }])
strict.equal(Library.finishBaseline(restored, ['adam'], live), null)
restored = Library.finishBaseline(restored, ['adam'], doc)
strict.deepEqual(Library.releases(restored, newer).items, [])
const batch = Library.releases(restored, { ...newer, themes: [
  { slug: 'two', author: 'adam' }, { slug: 'three', author: 'ada' }
] })
strict.equal(batch.items.length, 2)
strict.equal(Library.releases(Library.afterDelivery(restored, batch, true), doc), null)
restored.following = []
restored.alerts = false
Library.startBaseline(restored)
strict.equal(Library.releases(restored, newer), null)
strict.deepEqual(restored.seen, [])
pass('release alerts announce each new listing once')
JS
