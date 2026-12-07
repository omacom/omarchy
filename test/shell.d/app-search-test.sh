#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const search = requireFromRoot('shell/services/AppSearch.js')

const entries = [
  {
    name: 'Google Contacts',
    genericName: 'Address Book',
    comment: 'Manage contacts',
    keywords: ['contacts', 'address book', 'people'],
    id: 'google-contacts.desktop'
  },
  {
    name: 'Calculator',
    genericName: 'Calculator',
    comment: 'Perform arithmetic, scientific or financial calculations',
    keywords: ['calculation', 'arithmetic', 'scientific', 'financial'],
    id: 'org.gnome.Calculator.desktop'
  },
  {
    name: 'OBS Studio',
    genericName: 'Streaming/Recording Software',
    comment: 'Free and Open Source Streaming/Recording Software',
    keywords: ['streaming', 'recording', 'capture'],
    id: 'com.obsproject.Studio.desktop'
  },
  {
    name: 'Aether',
    genericName: '',
    comment: 'Minimal internet radio player',
    keywords: ['audio', 'music', 'radio'],
    id: 'io.github.taqi.aether.desktop'
  },
  {
    name: 'Xournal++',
    genericName: 'Notetaking',
    comment: 'Take handwritten notes',
    keywords: ['notes', 'pdf', 'annotation'],
    id: 'com.github.xournalpp.xournalpp.desktop'
  },
  {
    name: 'RustDesk',
    genericName: 'Remote Desktop',
    comment: 'Remote desktop control',
    keywords: ['remote', 'desktop', 'control'],
    id: 'com.rustdesk.RustDesk.desktop'
  }
]

// Keep the packaged launcher when upstream rebuilds register their own entry.
const configuredHides = new Set(fs.readFileSync(path.join(root, 'default/omarchy/launcher.hides'), 'utf8').trim().split(/\n/))
const hermesEntries = [{ name: 'Hermes', id: 'hermes' }, { name: 'Hermes', id: 'hermes-desktop' }]
for (const query of ['', 'hermes']) {
  const visible = search.sortedEntries(hermesEntries, query, entry => configuredHides.has(entry.id))
  assertDeepEqual(visible.map(row => row.entry.id), ['hermes-desktop'], 'only the packaged Hermes launcher is visible')
}

const contactMatches = search.sortedEntries(entries, 'contact').map(row => search.entryName(row.entry))
assertDeepEqual(contactMatches, ['Google Contacts'], 'contact search only returns direct contact matches')

assert(
  search.fuzzyScore(entries[1], 'contact') < 0,
  'calculator does not match contact as a loose subsequence'
)

const acronymMatches = search.sortedEntries(entries, 'gc').map(row => search.entryName(row.entry))
assertEqual(acronymMatches[0], 'Google Contacts', 'short acronym matching still works')

const directMatches = search.sortedEntries(entries, 'obs').map(row => search.entryName(row.entry))
assertEqual(directMatches[0], 'OBS Studio', 'direct app-name matching still works')

// --- FuzzyMatch.js ---
const fm = requireFromRoot('shell/services/FuzzyMatch.js')

// Ranking hierarchy: prefix/white-boundary > delimiter-boundary > camelCase > consecutive > scattered subsequence.
{
  const prefix = fm.fuzzyMatch('Firefox', 'fi')
  const whiteBoundary = fm.fuzzyMatch('Open Files', 'fi')
  const delimBoundary = fm.fuzzyMatch('open-files', 'fi')
  const camelCase = fm.fuzzyMatch('myFile', 'fi')
  const consecutive = fm.fuzzyMatch('abfixyz', 'fi')
  const scattered = fm.fuzzyMatch('axfxxxi', 'fi')
  assert(prefix >= whiteBoundary, 'fuzzy: prefix beats or ties whitespace-boundary', `${prefix} vs ${whiteBoundary}`)
  assert(whiteBoundary > delimBoundary, 'fuzzy: whitespace-boundary beats delimiter-boundary', `${whiteBoundary} vs ${delimBoundary}`)
  assert(delimBoundary > camelCase, 'fuzzy: delimiter-boundary beats camelCase', `${delimBoundary} vs ${camelCase}`)
  assert(camelCase > consecutive, 'fuzzy: camelCase beats consecutive mid-word', `${camelCase} vs ${consecutive}`)
  assert(consecutive > scattered, 'fuzzy: consecutive beats scattered subsequence', `${consecutive} vs ${scattered}`)
  assert(scattered > 0, 'fuzzy: scattered subsequence still matches', `${scattered}`)
}

// Optimal Smith-Waterman DP beats greedy left-to-right matching.
{
  const greedyTrap = fm.fuzzyMatch('sxxxxxt s-t', 'st')
  const directWord = fm.fuzzyMatch('s-t', 'st')
  assertEqual(greedyTrap, directWord, 'fuzzy: Smith-Waterman finds optimal "s-t" alignment instead of greedy "sxxxxxt"')

  const rustDeskLater = fm.fuzzyMatch('dxxexxsxxk RustDesk', 'desk')
  const rustDeskDirect = fm.fuzzyMatch('RustDesk', 'desk')
  assertEqual(rustDeskLater, rustDeskDirect, 'fuzzy: Smith-Waterman skips scattered prefix to match camelCase "Desk"')
}

// Acronyms & camelCase.
assert(fm.fuzzyMatch('Google Contacts', 'gc') > 0, 'fuzzy: acronym gc matches Google Contacts')
assert(fm.fuzzyMatch('Grok Bot', 'gb') > 0, 'fuzzy: acronym gb matches Grok Bot')
assert(fm.fuzzyMatch('RustDesk', 'rstdsk') > 0, 'fuzzy: consonant subsequence rstdsk matches RustDesk')
assert(fm.fuzzyMatch('Visual Studio Code', 'vsc') > 0, 'fuzzy: acronym vsc matches Visual Studio Code')
assert(
  fm.fuzzyMatch('Visual Studio Code', 'vsc') > fm.fuzzyMatch('vxxxsxxxc', 'vsc'),
  'fuzzy: acronym vsc ranks word-boundary match above scattered match'
)

// Diacritic folding (1:1, case-preserving).
assertEqual(fm.foldDiacritics('ASCII123'), 'ASCII123', 'foldDiacritics keeps pure ASCII untouched')
assertEqual(fm.foldDiacritics('Café'), 'Cafe', 'foldDiacritics strips combining marks preserving case')
assertEqual(fm.foldDiacritics('Økonomi Plan'), 'Okonomi Plan', 'foldDiacritics folds Ø -> O preserving case')
assertEqual(fm.foldDiacritics('øłđßæ'), 'oldsa', 'foldDiacritics folds non-decomposing Latin letters 1:1')
assertEqual(fm.foldDiacritics('ØŁĐÆ'), 'OLDA', 'foldDiacritics folds uppercase non-decomposing Latin letters 1:1')
assert(fm.fuzzyMatch('Café', 'cafe') > 0, 'fuzzy: cafe matches Café')
assert(fm.fuzzyMatch('Økonomi Plan', 'okonomi') > 0, 'fuzzy: okonomi matches Økonomi Plan')
assertEqual(fm.fuzzyMatch('Café', 'cafe'), fm.fuzzyMatch('Cafe', 'cafe'), 'fuzzy: folded match scores identically to ASCII')

// Multi-term AND semantics + repeated-term deduplication.
assertDeepEqual(fm.uniqueTerms('  Foo   bar foo  BAR baz  '), ['foo', 'bar', 'baz'], 'uniqueTerms lowercases and deduplicates preserving order')
assertDeepEqual(fm.uniqueTerms('toString constructor toString'), ['tostring', 'constructor'], 'uniqueTerms handles Object.prototype key names safely')
assert(fm.fuzzyMatchTerms('Google Contacts', 'goog cont') > 0, 'fuzzyMatchTerms matches when all terms match')
assertEqual(fm.fuzzyMatchTerms('Google Contacts', 'goog missing'), -1, 'fuzzyMatchTerms rejects when any term misses')
assertEqual(
  fm.fuzzyMatchTerms('Google Contacts', 'goog goog goog cont cont'),
  fm.fuzzyMatchTerms('Google Contacts', 'goog cont'),
  'fuzzyMatchTerms deduplicates repeated terms'
)

// Edge cases.
assertEqual(fm.foldDiacritics(0), '0', 'foldDiacritics preserves falsy non-null value 0')
assertEqual(fm.foldDiacritics(null), '', 'foldDiacritics maps null to empty string')
assertEqual(fm.foldDiacritics(undefined), '', 'foldDiacritics maps undefined to empty string')
assertDeepEqual(fm.uniqueTerms(0), ['0'], 'uniqueTerms preserves falsy non-null value 0')
assertEqual(fm.fuzzyMatch('Firefox', ''), 0, 'fuzzy: empty pattern returns 0')
assertEqual(fm.fuzzyMatchTerms('Firefox', '   '), 0, 'fuzzyMatchTerms: blank query returns 0')
assertEqual(fm.fuzzyMatch('', 'a'), -1, 'fuzzy: empty text returns -1')
assertEqual(fm.fuzzyMatch('ab', 'abc'), -1, 'fuzzy: pattern longer than text returns -1')
assertEqual(fm.fuzzyMatch('Firefox', 'xyz'), -1, 'fuzzy: non-subsequence returns -1')

// --- Frecency.js ---
const frecency = requireFromRoot('shell/services/Frecency.js')
const T0 = 1700000000
const DAY = 24 * 60 * 60

// Exact 7-day half-life math.
{
  const s1 = frecency.recordUse(frecency.emptyState(), 'app:firefox.desktop', T0)
  const at0 = frecency.decayedScore(s1, 'app:firefox.desktop', T0)
  const at7 = frecency.decayedScore(s1, 'app:firefox.desktop', T0 + 7 * DAY)
  const at14 = frecency.decayedScore(s1, 'app:firefox.desktop', T0 + 14 * DAY)
  assert(Math.abs(at0 - 1.0) < 1e-9, 'frecency: score at t=0 is 1.0', String(at0))
  assert(Math.abs(at7 - 0.5) < 1e-9, 'frecency: score at t=7d is 0.5', String(at7))
  assert(Math.abs(at14 - 0.25) < 1e-9, 'frecency: score at t=14d is 0.25', String(at14))
}

// Recency vs frequency.
{
  let st = frecency.emptyState()
  st = frecency.recordUse(st, 'app:stale.desktop', T0)
  st = frecency.recordUse(st, 'app:recent.desktop', T0 + 10 * DAY)
  assert(
    frecency.decayedScore(st, 'app:recent.desktop', T0 + 10 * DAY) > frecency.decayedScore(st, 'app:stale.desktop', T0 + 10 * DAY),
    'frecency: recent launch beats stale launch'
  )

  let daily = frecency.emptyState()
  for (let d = 0; d < 10; d++) daily = frecency.recordUse(daily, 'app:daily.desktop', T0 + d * DAY)
  daily = frecency.recordUse(daily, 'app:oneoff.desktop', T0 + 10 * DAY)
  assert(
    frecency.decayedScore(daily, 'app:daily.desktop', T0 + 10 * DAY) > frecency.decayedScore(daily, 'app:oneoff.desktop', T0 + 10 * DAY),
    'frecency: frequent daily driver beats a single recent one-off'
  )
}

// Clock skew safety (now < lastUsed).
{
  const st = frecency.recordUse(frecency.emptyState(), 'app:skew.desktop', T0 + 3600)
  const skewed = frecency.decayedScore(st, 'app:skew.desktop', T0)
  assert(Number.isFinite(skewed) && skewed <= 1.0 && skewed > 0, 'frecency: backward clock skew never produces >1 or NaN', String(skewed))
}

// Round-trip serialization and hostile JSON handling.
{
  const st = frecency.recordUse(frecency.emptyState(), 'app:firefox.desktop', T0)
  const roundTripped = frecency.parseState(frecency.serializeState(st))
  assertDeepEqual(roundTripped, st, 'frecency: serializeState/parseState round-trips cleanly')

  for (const bad of ['', '   ', '{bad', 'null', '[]', '"str"', '42', '{"version":99}', '{"version":1,"entries":null}']) {
    assertDeepEqual(frecency.parseState(bad), frecency.emptyState(), `frecency: parseState safely handles hostile input ${JSON.stringify(bad)}`)
  }
  const hostileEntries = frecency.parseState(JSON.stringify({
    version: 1,
    entries: {
      good: { score: 2.5, lastUsed: T0 },
      negScore: { score: -5, lastUsed: T0 },
      zeroScore: { score: 0, lastUsed: T0 },
      badScore: { score: 'abc', lastUsed: T0 },
      negTime: { score: 1, lastUsed: -10 },
      nullItem: null,
      arrayItem: [],
      '': { score: 1, lastUsed: T0 }
    }
  }))
  assertDeepEqual(Object.keys(hostileEntries.entries), ['good'], 'frecency: parseState filters out invalid entry shapes and non-positive scores')
}

// Pruning (< MIN_SCORE dropped; > MAX_ENTRIES capped at 500 keeping highest decayed scores).
{
  let st = frecency.recordUse(frecency.emptyState(), 'app:ancient.desktop', T0)
  // 100 days > 14 half-lives -> 2^(-100/7) ~ 0.00005 < MIN_SCORE (0.01)
  st = frecency.recordUse(st, 'app:fresh.desktop', T0 + 100 * DAY)
  assert(!st.entries['app:ancient.desktop'], 'frecency: entries decayed below MIN_SCORE are pruned')
  assert(!!st.entries['app:fresh.desktop'], 'frecency: fresh entry survives pruning')

  let crowded = frecency.emptyState()
  for (let i = 0; i < 520; i++) {
    crowded = frecency.recordUse(crowded, `app:item-${String(i).padStart(3, '0')}`, T0 + i)
  }
  const keys = Object.keys(crowded.entries)
  assertEqual(keys.length, frecency.MAX_ENTRIES, 'frecency: table is capped at MAX_ENTRIES (500)')
  assert(!crowded.entries['app:item-000'], 'frecency: oldest lowest-score entry is evicted first')
  assert(!!crowded.entries['app:item-519'], 'frecency: newest highest-score entry is retained')
}

// Prototype pollution & maxBoost safety.
{
  const protoJson = '{"version":1,"entries":{"__proto__":{"score":5,"lastUsed":1700000000},"toString":{"score":2,"lastUsed":1700000000}}}'
  const parsed = frecency.parseState(protoJson)
  assertEqual(({}).score, undefined, 'frecency: parseState with __proto__ key does not pollute Object.prototype')
  assertEqual(Object.getPrototypeOf(parsed.entries), null, 'frecency: entries map uses null prototype')
  const recorded = frecency.recordUse(parsed, '__proto__', T0 + 10)
  assertEqual(({}).score, undefined, 'frecency: recordUse with __proto__ key does not pollute Object.prototype')
  const serialized = frecency.serializeState(recorded)
  assert(serialized.indexOf('"__proto__"') >= 0, 'frecency: serializeState serializes null-prototype map cleanly')
  assertEqual(frecency.decayedScore({ version: 1, entries: {} }, 'toString', T0), 0, 'frecency: decayedScore ignores inherited Object.prototype keys')

  const validState = frecency.recordUse(frecency.emptyState(), 'app:ok.desktop', T0)
  assertEqual(frecency.boost(validState, 'app:ok.desktop', T0, Infinity), 0, 'frecency: boost returns 0 for Infinity maxBoost')
  assertEqual(frecency.boost(validState, 'app:ok.desktop', T0, NaN), 0, 'frecency: boost returns 0 for NaN maxBoost')
  assertEqual(frecency.boost(validState, 'app:ok.desktop', T0, -100), 0, 'frecency: boost returns 0 for negative maxBoost')
  assertEqual(frecency.boost(validState, 'app:ok.desktop', T0, '100'), 0, 'frecency: boost returns 0 for non-number maxBoost')
}

// Immutability.
{
  const original = frecency.recordUse(frecency.emptyState(), 'app:a.desktop', T0)
  const snapshot = JSON.stringify(original)
  const next = frecency.recordUse(original, 'app:b.desktop', T0 + 10)
  assertEqual(JSON.stringify(original), snapshot, 'frecency: recordUse does not mutate original state')
  assert(!!next.entries['app:b.desktop'], 'frecency: recordUse returns updated state')
}

// --- AppSearch.js: metadata precedence, diacritics, frecency, opt-out ---
{
  const precedenceApps = [
    { name: 'Alpha', id: 'alpha.desktop', genericName: '', comment: 'Uses zebra tools', keywords: [] },
    { name: 'Beta', id: 'beta.desktop', genericName: 'Zebra Suite', comment: '', keywords: [] },
    { name: 'Gamma', id: 'gamma.desktop', genericName: '', comment: '', keywords: ['zebra'] },
    { name: 'Delta', id: 'org.example.zebra.desktop', genericName: '', comment: '', keywords: [] },
    { name: 'Zebra', id: 'other.desktop', genericName: '', comment: '', keywords: [] }
  ]
  const order = search.sortedEntries(precedenceApps, 'zebra').map(r => r.entry.name)
  assertEqual(order[0], 'Zebra', 'AppSearch: name match ranks first')
  assertEqual(order[1], 'Delta', 'AppSearch: id match ranks above genericName/keywords/comment')
  assertEqual(order[order.length - 1], 'Alpha', 'AppSearch: comment match ranks last')
}

// Diacritic folding in AppSearch (fuzzy and legacy).
{
  const intlApps = [
    { name: 'Café Notes', id: 'cafe-notes.desktop', genericName: '', comment: '', keywords: [] },
    { name: 'Økonomi Plan', id: 'okonomi.desktop', genericName: '', comment: '', keywords: [] }
  ]
  assertEqual(search.sortedEntries(intlApps, 'cafe')[0].entry.name, 'Café Notes', 'AppSearch: cafe matches Café Notes')
  assertEqual(search.sortedEntries(intlApps, 'okonomi')[0].entry.name, 'Økonomi Plan', 'AppSearch: okonomi matches Økonomi Plan')
  assertEqual(search.sortedEntries(intlApps, 'cafe', null, { fuzzy: false })[0].entry.name, 'Café Notes', 'AppSearch legacy: cafe matches Café Notes')
  assertEqual(search.sortedEntries(intlApps, 'okonomi', null, { fuzzy: false })[0].entry.name, 'Økonomi Plan', 'AppSearch legacy: okonomi matches Økonomi Plan')
}

// Frecency promotion + empty query alphabetical invariant + opt-out toggles.
{
  const launcherApps = [
    { name: 'Files', id: 'org.gnome.Nautilus.desktop', genericName: 'File Manager', comment: '', keywords: [] },
    { name: 'Firefox', id: 'firefox.desktop', genericName: 'Web Browser', comment: '', keywords: ['browser'] },
    { name: 'OBS Studio', id: 'com.obsproject.Studio.desktop', genericName: 'Streaming', comment: '', keywords: [] },
    { name: 'Obsidian', id: 'obsidian.desktop', genericName: 'Knowledge Base', comment: '', keywords: ['notes'] }
  ]

  // Without frecency: Files beats Firefox for "fi" (shorter prefix).
  assertEqual(search.sortedEntries(launcherApps, 'fi')[0].entry.name, 'Files', 'AppSearch: without frecency, shorter prefix Files beats Firefox for "fi"')

  let fState = frecency.emptyState()
  for (let i = 0; i < 5; i++) fState = frecency.recordUse(fState, 'app:firefox.desktop', T0 + i)
  for (let i = 0; i < 10; i++) fState = frecency.recordUse(fState, 'app:obsidian.desktop', T0 + i)

  assertEqual(
    search.sortedEntries(launcherApps, 'fi', null, { frecency: fState, now: T0 + 10 })[0].entry.name,
    'Firefox',
    'AppSearch: frecency promotes frequently used Firefox over Files for "fi"'
  )
  assertEqual(
    search.sortedEntries(launcherApps, 'obs', null, { frecency: fState, now: T0 + 10 })[0].entry.name,
    'Obsidian',
    'AppSearch: frecency promotes frequently used Obsidian over OBS Studio for "obs"'
  )
  assertDeepEqual(
    search.sortedEntries(launcherApps, '', null, { frecency: fState, now: T0 + 10 }).map(r => r.entry.name),
    ['Files', 'Firefox', 'OBS Studio', 'Obsidian'],
    'AppSearch: empty query remains strictly alphabetical even with frecency state'
  )

  // Opt-out toggles: fuzzy: false rejects "frfx" while keeping substring/acronym; frecency: null disables boost.
  assertEqual(search.sortedEntries(launcherApps, 'frfx')[0].entry.name, 'Firefox', 'AppSearch: fuzzy enabled matches frfx -> Firefox')
  assertDeepEqual(search.sortedEntries(launcherApps, 'frfx', null, { fuzzy: false }), [], 'AppSearch: fuzzy: false rejects frfx')
  assertEqual(search.sortedEntries(launcherApps, 'fire', null, { fuzzy: false })[0].entry.name, 'Firefox', 'AppSearch: fuzzy: false preserves substring search')
  assertEqual(search.sortedEntries(entries, 'gc', null, { fuzzy: false })[0].entry.name, 'Google Contacts', 'AppSearch: fuzzy: false preserves legacy acronym search')
  assertEqual(search.sortedEntries(launcherApps, 'fi', null, { frecency: null, now: T0 + 10 })[0].entry.name, 'Files', 'AppSearch: frecency: null disables frecency boost')
}

// Strict tier boundaries under maximum frecency, long app names (50+ chars), and late substring indices (>= 25).
{
  const boundaryApps = [
    {
      name: 'Obsidian Long Prefix Application Name Exceeding Fifty Five Characters',
      id: 'long-prefix.desktop',
      genericName: '',
      comment: '',
      keywords: []
    },
    {
      name: 'Enterprise Desktop Utility Workspace Manager obs Edition Long Name',
      id: 'late-substring.desktop',
      genericName: '',
      comment: '',
      keywords: []
    },
    {
      name: 'O B S',
      id: 'short-fuzzy.desktop',
      genericName: '',
      comment: '',
      keywords: []
    }
  ]
  // Verify the substring index is indeed >= 25 and names are >= 50 chars.
  assert(boundaryApps[0].name.length >= 50, 'boundary test: prefix app name is 50+ chars')
  assert(boundaryApps[1].name.length >= 50 && boundaryApps[1].name.toLowerCase().indexOf('obs') >= 25, 'boundary test: substring app has late index >= 25')

  let maxFrecency = frecency.emptyState()
  for (let i = 0; i < 40; i++) {
    maxFrecency = frecency.recordUse(maxFrecency, 'app:late-substring.desktop', T0 + i)
    maxFrecency = frecency.recordUse(maxFrecency, 'app:short-fuzzy.desktop', T0 + i)
  }

  const ranked = search.sortedEntries(boundaryApps, 'obs', null, { frecency: maxFrecency, now: T0 + 40 }).map(r => r.entry.id)
  assertDeepEqual(
    ranked,
    ['long-prefix.desktop', 'late-substring.desktop', 'short-fuzzy.desktop'],
    'AppSearch: unused long prefix > max-frecency late substring > max-frecency short fuzzy'
  )
}
JS
