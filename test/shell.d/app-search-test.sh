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
const hermesEntries = [{ name: 'Hermes', id: 'hermes' }, { name: 'Hermes', id: 'com.nousresearch.hermes' }, { name: 'Hermes', id: 'hermes-desktop' }]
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
const fm = requireFromRoot('shell/Commons/FuzzyMatch.js')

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
const frecency = requireFromRoot('shell/Commons/Frecency.js')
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
      epochZero: { score: 1.5, lastUsed: 0 },
      negScore: { score: -5, lastUsed: T0 },
      zeroScore: { score: 0, lastUsed: T0 },
      badScore: { score: 'abc', lastUsed: T0 },
      negTime: { score: 1, lastUsed: -10 },
      nullItem: null,
      arrayItem: [],
      '': { score: 1, lastUsed: T0 }
    }
  }))
  assertDeepEqual(Object.keys(hostileEntries.entries).sort(), ['epochZero', 'good'], 'frecency: parseState accepts epoch 0 and filters out invalid entry shapes and non-positive scores')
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
  assertEqual(keys.length, 500, 'frecency: table is capped at 500 entries')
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
  assertEqual(
    frecency.decayedScore({ version: 1, entries: Object.create({ inherited: { score: 5, lastUsed: T0 } }) }, 'inherited', T0),
    0,
    'frecency: decayedScore ignores inherited entries on custom prototypes'
  )

  const validState = frecency.recordUse(frecency.emptyState(), 'app:ok.desktop', T0)
  assertEqual(frecency.boost(validState, 'app:ok.desktop', T0, Infinity), 0, 'frecency: boost returns 0 for Infinity maxBoost')
  assertEqual(frecency.boost(validState, 'app:ok.desktop', T0, NaN), 0, 'frecency: boost returns 0 for NaN maxBoost')
  assertEqual(frecency.boost(validState, 'app:ok.desktop', T0, -100), 0, 'frecency: boost returns 0 for negative maxBoost')
  assertEqual(frecency.boost(validState, 'app:ok.desktop', T0, '100'), 0, 'frecency: boost returns 0 for non-number maxBoost')
  const boost1 = frecency.boost(validState, 'app:ok.desktop', T0, 1200)
  let tenUses = validState
  for (let i = 1; i < 10; i++) tenUses = frecency.recordUse(tenUses, 'app:ok.desktop', T0 + i)
  const boost10 = frecency.boost(tenUses, 'app:ok.desktop', T0 + 10, 1200)
  let fiftyUses = tenUses
  for (let i = 10; i < 50; i++) fiftyUses = frecency.recordUse(fiftyUses, 'app:ok.desktop', T0 + i)
  const boost50 = frecency.boost(fiftyUses, 'app:ok.desktop', T0 + 50, 1200)
  assert(boost1 > 0 && boost1 < boost10 && boost10 < 1200 && boost50 === 1200, 'frecency: boost scales smoothly from 1 use and saturates at maxBoost', `${boost1}, ${boost10}, ${boost50}`)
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

  // Extreme-length name & late substring index caps, id-prefix precedence, and comment substring-only enforcement.
  const hugePrefix = { name: 'obs' + 'x'.repeat(5000), id: 'huge-prefix.desktop', genericName: '', comment: '', keywords: [] }
  const idPrefix = { name: 'Unrelated App', id: 'obs-tool.desktop', genericName: '', comment: '', keywords: [] }
  const hugeLateSub = { name: 'x'.repeat(5000) + 'obs', id: 'huge-late-sub.desktop', genericName: '', comment: '', keywords: [] }
  const shortFuzzy = { name: 'O B S', id: 'short-fuzzy2.desktop', genericName: '', comment: '', keywords: [] }
  assert(
    search.fuzzyScore(hugePrefix, 'obs') > search.fuzzyScore(idPrefix, 'obs')
      && search.fuzzyScore(idPrefix, 'obs') > search.fuzzyScore(hugeLateSub, 'obs')
      && search.fuzzyScore(hugeLateSub, 'obs') > search.fuzzyScore(shortFuzzy, 'obs'),
    'AppSearch: extreme-length caps preserve prefix > id-prefix > late-substring > fuzzy'
  )
  assert(
    search.fuzzyScore({ name: 'Calculator', id: 'calc.desktop', genericName: '', comment: 'Perform scientific calculations', keywords: [] }, 'scntfc') < 0,
    'AppSearch: comment prose rejects loose fuzzy subsequence'
  )

  // Legacy fuzzy: false mode keeps frecency bounded inside its 400-point tier gaps.
  let legacyFrecency = frecency.emptyState()
  for (let i = 0; i < 40; i++) legacyFrecency = frecency.recordUse(legacyFrecency, 'app:obs-tool.desktop', T0 + i)
  assert(
    search.fuzzyScore({ name: 'Obsidian', id: 'notes.desktop', genericName: '', comment: '', keywords: [] }, 'obs', { fuzzy: false, frecency: frecency.emptyState(), now: T0 + 40 })
      > search.fuzzyScore(idPrefix, 'obs', { fuzzy: false, frecency: legacyFrecency, now: T0 + 40 }),
    'AppSearch legacy: unused name prefix STILL beats max-frecency id prefix'
  )
}

// ============================================================================
// Formal Verification: Exhaustive State-Machine Model Checker, Brute-Force
// Equivalence Oracles, and Seeded Property-Based Tests
// ============================================================================

function mulberry32(seed) {
  let a = seed >>> 0
  return function() {
    a |= 0
    a = (a + 0x6d2b79f5) | 0
    let t = Math.imul(a ^ (a >>> 15), 1 | a)
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296
  }
}

// --- 1. Exhaustive BFS Model Checker for Frecency Store Lifecycle ---
{
  const existingDiskState = frecency.recordUse(
    frecency.recordUse(frecency.emptyState(), 'app:disk.desktop', T0),
    'app:k1.desktop',
    T0 - 7 * DAY
  )
  const diskText = frecency.serializeState(existingDiskState)
  const T_CHECK = T0 + 10 * DAY

  function computeExpectedState(loadSource, preLoad, postLoad) {
    let st = loadSource === 'disk' ? frecency.parseState(diskText) : frecency.emptyState()
    for (let i = 0; i < preLoad.length; i++) {
      st = frecency.recordUse(st, preLoad[i].key, preLoad[i].now)
    }
    for (let i = 0; i < postLoad.length; i++) {
      st = frecency.recordUse(st, postLoad[i].key, postLoad[i].now)
    }
    return st
  }

  function assertStoreInvariants(store, shadow, trace) {
    // Safety 1 (Load Before Save): storeCanFlush is NEVER true before loaded && ready.
    if (frecency.storeCanFlush(store) && (!store.ready || !store.loaded)) {
      fail('model-checker Safety 1 (Load Before Save)', `trace=${trace}`)
    }
    if (store.ready !== shadow.ready || store.loaded !== shadow.loaded) {
      fail('model-checker ready/loaded matches shadow model', `trace=${trace} store=${JSON.stringify({ ready: store.ready, loaded: store.loaded })} shadow=${JSON.stringify({ ready: shadow.ready, loaded: shadow.loaded })}`)
    }

    // Safety 2 (Zero Data Loss): exact state equivalence with independent replay.
    const expected = computeExpectedState(shadow.loadSource, shadow.preLoad, shadow.postLoad)
    const expectedJson = JSON.stringify(expected)
    const actualJson = JSON.stringify(store.state)
    if (actualJson !== expectedJson) {
      fail('model-checker Safety 2 (Zero Data Loss)', `trace=${trace}\nexpected=${expectedJson}\nactual=${actualJson}`)
    }
    if (shadow.loadSource === 'disk') {
      const mustHave = new Set(['app:disk.desktop', 'app:k1.desktop'])
      for (const r of shadow.preLoad) mustHave.add(r.key)
      for (const r of shadow.postLoad) mustHave.add(r.key)
      for (const k of mustHave) {
        if (!Object.prototype.hasOwnProperty.call(store.state.entries, k)) {
          fail('model-checker Safety 2 (missing key after disk load)', `trace=${trace} missing=${k}`)
        }
        const gotDecayed = frecency.decayedScore(store.state, k, T_CHECK)
        const expDecayed = frecency.decayedScore(expected, k, T_CHECK)
        if (Math.abs(gotDecayed - expDecayed) > 1e-12) {
          fail('model-checker Safety 2 (decayed score mismatch)', `trace=${trace} key=${k} got=${gotDecayed} exp=${expDecayed}`)
        }
      }
    }

    // Safety 3 (Idempotent Load): a second storeCompleteLoad after loaded === true is a strict no-op.
    if (store.loaded) {
      const snap = JSON.stringify(store)
      const afterDisk = frecency.storeCompleteLoad(store, diskText)
      const afterNull = frecency.storeCompleteLoad(store, null)
      if (JSON.stringify(afterDisk) !== snap || JSON.stringify(afterNull) !== snap) {
        fail('model-checker Safety 3 (Idempotent Load)', `trace=${trace}`)
      }
    }

    // Liveness: whenever ready && loaded && dirtySinceFlush, storeCanFlush is true; otherwise false.
    const expectCanFlush = Boolean(shadow.ready && shadow.loaded && shadow.dirtySinceFlush)
    if (frecency.storeCanFlush(store) !== expectCanFlush) {
      fail('model-checker Liveness (storeCanFlush)', `trace=${trace} expected=${expectCanFlush} actual=${frecency.storeCanFlush(store)}`)
    }
  }

  const MAX_DEPTH = 7
  const initStore = frecency.emptyStore()
  const initShadow = {
    ready: false,
    loaded: false,
    loadSource: 'none',
    preLoad: [],
    postLoad: [],
    dirtySinceFlush: false
  }

  const stateKey = (store, shadow) =>
    `${store.ready ? 1 : 0}|${store.loaded ? 1 : 0}|${store.dirty ? 1 : 0}|${shadow.loadSource}|${shadow.dirtySinceFlush ? 1 : 0}|${JSON.stringify(store.pending)}|${JSON.stringify(store.state)}`

  const visited = new Set()
  const queue = [{ store: initStore, shadow: initShadow, depth: 0, trace: '' }]
  visited.add(stateKey(initStore, initShadow))
  assertStoreInvariants(initStore, initShadow, 'init')

  let transitionsChecked = 0
  let head = 0
  const actions = ['markReady', 'loadDisk', 'loadFail', 'record1', 'record2', 'flush']

  while (head < queue.length) {
    const { store, shadow, depth, trace } = queue[head++]
    if (depth >= MAX_DEPTH) continue

    for (let a = 0; a < actions.length; a++) {
      const act = actions[a]
      let nextStore
      const nextShadow = {
        ready: shadow.ready,
        loaded: shadow.loaded,
        loadSource: shadow.loadSource,
        preLoad: shadow.preLoad.slice(),
        postLoad: shadow.postLoad.slice(),
        dirtySinceFlush: shadow.dirtySinceFlush
      }

      if (act === 'markReady') {
        nextStore = frecency.storeMarkReady(store)
        nextShadow.ready = true
      } else if (act === 'loadDisk') {
        nextStore = frecency.storeCompleteLoad(store, diskText)
        if (nextShadow.ready && !nextShadow.loaded) {
          nextShadow.loaded = true
          nextShadow.loadSource = 'disk'
          nextShadow.dirtySinceFlush = nextShadow.preLoad.length > 0
        }
      } else if (act === 'loadFail') {
        nextStore = frecency.storeCompleteLoad(store, null)
        if (nextShadow.ready && !nextShadow.loaded) {
          nextShadow.loaded = true
          nextShadow.loadSource = 'fail'
          nextShadow.dirtySinceFlush = nextShadow.preLoad.length > 0
        }
      } else if (act === 'record1') {
        const ts = T0 + (depth + 1) * 3600
        nextStore = frecency.storeRecord(store, 'app:k1.desktop', ts)
        if (!nextShadow.loaded) {
          nextShadow.preLoad.push({ key: 'app:k1.desktop', now: ts })
        } else {
          nextShadow.postLoad.push({ key: 'app:k1.desktop', now: ts })
          nextShadow.dirtySinceFlush = true
        }
      } else if (act === 'record2') {
        const ts = T0 + (depth + 1) * 3600 + 1800
        nextStore = frecency.storeRecord(store, 'app:k2.desktop', ts)
        if (!nextShadow.loaded) {
          nextShadow.preLoad.push({ key: 'app:k2.desktop', now: ts })
        } else {
          nextShadow.postLoad.push({ key: 'app:k2.desktop', now: ts })
          nextShadow.dirtySinceFlush = true
        }
      } else if (act === 'flush') {
        if (frecency.storeCanFlush(store)) {
          nextStore = frecency.storeMarkFlushed(store)
          nextShadow.dirtySinceFlush = false
        } else {
          nextStore = store
        }
      }

      transitionsChecked++
      const nextTrace = trace ? `${trace}->${act}` : act
      assertStoreInvariants(nextStore, nextShadow, nextTrace)

      const k = stateKey(nextStore, nextShadow)
      if (!visited.has(k)) {
        visited.add(k)
        queue.push({ store: nextStore, shadow: nextShadow, depth: depth + 1, trace: nextTrace })
      }
    }
  }

  assert(
    visited.size >= 1000 && transitionsChecked >= 5000,
    `frecency store BFS model checker verified ${visited.size} unique states and ${transitionsChecked} transitions up to depth ${MAX_DEPTH}`
  )

  // Direct edge cases for store helpers (including synthetic defensive-guard states).
  const blankStore = frecency.emptyStore()
  assertEqual(blankStore.dirty, false, 'emptyStore starts with dirty=false')
  assertEqual(frecency.storeRecord(blankStore, '   ', T0), blankStore, 'storeRecord ignores blank keys')
  const corruptLoaded = frecency.storeCompleteLoad(frecency.storeMarkReady(blankStore), '{corrupt')
  assertDeepEqual(corruptLoaded.state, frecency.emptyState(), 'storeCompleteLoad falls back to emptyState on corrupt JSON')
  assertEqual(corruptLoaded.loaded, true, 'storeCompleteLoad marks loaded=true on corrupt JSON')
  assertEqual(frecency.storeCanFlush(corruptLoaded), false, 'storeCanFlush is false when loaded with no pending records')
  assertEqual(frecency.storeCanFlush({ ready: false, loaded: true, dirty: true, state: frecency.emptyState(), pending: [] }), false, 'storeCanFlush requires ready=true')
  assertEqual(frecency.storeCanFlush({ ready: true, loaded: false, dirty: true, state: frecency.emptyState(), pending: [] }), false, 'storeCanFlush requires loaded=true')
  const flushedStore = frecency.storeMarkFlushed({ ready: true, loaded: true, dirty: true, state: frecency.emptyState(), pending: [] })
  assertEqual(flushedStore.dirty, false, 'storeMarkFlushed clears dirty to false')
}

// --- 2. FuzzyMatch.js Exhaustive Brute-Force DP Equivalence Oracle ---
{
  // Independent fzf V2 constants and char-class / bonus reference (never read from FuzzyMatch.js).
  const BF_SCORE_MATCH = 16
  const BF_SCORE_GAP_START = -3
  const BF_SCORE_GAP_EXTENSION = -1
  const BF_BONUS_BOUNDARY = 8
  const BF_BONUS_NON_WORD = 8
  const BF_BONUS_CAMEL_123 = 7
  const BF_BONUS_CONSECUTIVE = 4
  const BF_BONUS_FIRST_CHAR_MULTIPLIER = 2
  const BF_BONUS_BOUNDARY_WHITE = 10
  const BF_BONUS_BOUNDARY_DELIMITER = 9
  const BF_CHAR_WHITE = 0
  const BF_CHAR_NON_WORD = 1
  const BF_CHAR_DELIMITER = 2
  const BF_CHAR_LOWER = 3
  const BF_CHAR_UPPER = 4
  const BF_CHAR_NUMBER = 5

  function bfCharClass(ch) {
    if (/[a-z]/.test(ch)) return BF_CHAR_LOWER
    if (/[A-Z]/.test(ch)) return BF_CHAR_UPPER
    if (/[0-9]/.test(ch)) return BF_CHAR_NUMBER
    if (/\s/.test(ch)) return BF_CHAR_WHITE
    if ('/,:;|-_.'.indexOf(ch) >= 0) return BF_CHAR_DELIMITER
    const lo = ch.toLowerCase(), up = ch.toUpperCase()
    if (lo !== up) return ch === up ? BF_CHAR_UPPER : BF_CHAR_LOWER
    return BF_CHAR_NON_WORD
  }

  function bfBonusFor(prevCls, currCls) {
    if (currCls > BF_CHAR_NON_WORD) {
      if (prevCls === BF_CHAR_WHITE) return BF_BONUS_BOUNDARY_WHITE
      if (prevCls === BF_CHAR_DELIMITER) return BF_BONUS_BOUNDARY_DELIMITER
      if (prevCls === BF_CHAR_NON_WORD) return BF_BONUS_BOUNDARY
    }
    if ((prevCls === BF_CHAR_LOWER && currCls === BF_CHAR_UPPER) ||
        (prevCls !== BF_CHAR_NUMBER && currCls === BF_CHAR_NUMBER)) {
      return BF_BONUS_CAMEL_123
    }
    if (currCls === BF_CHAR_NON_WORD || currCls === BF_CHAR_DELIMITER) return BF_BONUS_NON_WORD
    if (currCls === BF_CHAR_WHITE) return BF_BONUS_BOUNDARY_WHITE
    return 0
  }

  function bruteForceFzfV2(text, pattern) {
    const rawText = fm.foldDiacritics(text)
    const rawPattern = fm.foldDiacritics(pattern)
    const n = rawPattern.length
    if (n === 0) return 0
    const m = rawText.length
    if (m === 0 || n > m) return -1

    const tLower = rawText.toLowerCase()
    const pLower = rawPattern.toLowerCase()
    const classText = tLower.length === m ? rawText : tLower
    if (pLower.length === 0) return 0
    if (pLower.length > tLower.length) return -1

    const bonuses = new Array(tLower.length)
    let prevCls = BF_CHAR_WHITE
    for (let i = 0; i < tLower.length; i++) {
      const cls = bfCharClass(classText.charAt(i))
      bonuses[i] = bfBonusFor(prevCls, cls)
      prevCls = cls
    }

    let best = -Infinity
    const idx = new Array(pLower.length)

    function dfs(pi, startTi) {
      if (pi === pLower.length) {
        let score = BF_SCORE_MATCH + bonuses[idx[0]] * BF_BONUS_FIRST_CHAR_MULTIPLIER
        let runBonus = bonuses[idx[0]]
        for (let r = 1; r < idx.length; r++) {
          if (idx[r] === idx[r - 1] + 1) {
            runBonus = Math.max(BF_BONUS_CONSECUTIVE, bonuses[idx[r]], runBonus)
            score += BF_SCORE_MATCH + runBonus
          } else {
            const gap = idx[r] - idx[r - 1] - 1
            score += BF_SCORE_GAP_START + (gap - 1) * BF_SCORE_GAP_EXTENSION
            runBonus = bonuses[idx[r]]
            score += BF_SCORE_MATCH + runBonus
          }
        }
        if (score > best) best = score
        return
      }
      const needed = pLower.length - pi
      const limit = tLower.length - needed
      const want = pLower.charCodeAt(pi)
      for (let ti = startTi; ti <= limit; ti++) {
        if (tLower.charCodeAt(ti) === want) {
          idx[pi] = ti
          dfs(pi + 1, ti + 1)
        }
      }
    }

    dfs(0, 0)
    if (best === -Infinity) return -1
    return best > 1 ? best : 1
  }

  // Skipping the third character preserves a larger bonus for the final run.
  assertEqual(fm.fuzzyMatch('acaAaabc', 'acaaabc'), bruteForceFzfV2('acaAaabc', 'acaaabc'),
    'a lower-scoring prefix can win after a longer consecutive run')

  const rng = mulberry32(0xF2F2026)
  const alphabet = ['a', 'b', 'c', 'A', 'B', ' ', '-', '/', '0', '1', '!', 'é']
  const randStr = (minLen, maxLen) => {
    const len = minLen + Math.floor(rng() * (maxLen - minLen + 1))
    let s = ''
    for (let i = 0; i < len; i++) s += alphabet[Math.floor(rng() * alphabet.length)]
    return s
  }

  const ORACLE_CASES = 600
  let matchedCases = 0
  let unmatchedCases = 0
  for (let i = 0; i < ORACLE_CASES; i++) {
    const text = randStr(1, 12)
    // Mix random patterns and guaranteed subsequences so most cases exercise full DP alignments.
    let pattern
    if (i % 4 === 0) {
      pattern = randStr(1, 5)
    } else {
      const pLen = 1 + Math.floor(rng() * Math.min(5, text.length))
      const picks = []
      for (let k = 0; k < text.length; k++) picks.push(k)
      // Fisher-Yates partial shuffle then sort indices to form a true subsequence.
      for (let k = 0; k < pLen; k++) {
        const swapIdx = k + Math.floor(rng() * (picks.length - k))
        const tmp = picks[k]; picks[k] = picks[swapIdx]; picks[swapIdx] = tmp
      }
      const chosen = picks.slice(0, pLen).sort((a, b) => a - b)
      pattern = chosen.map(pos => (rng() < 0.3 ? text[pos].toUpperCase() : text[pos].toLowerCase())).join('')
    }

    const got = fm.fuzzyMatch(text, pattern)
    const exp = bruteForceFzfV2(text, pattern)
    if (got !== exp) {
      fail('FuzzyMatch brute-force oracle mismatch', `case=${i} text=${JSON.stringify(text)} pattern=${JSON.stringify(pattern)} got=${got} exp=${exp}`)
    }
    if (got >= 0) matchedCases++
    else unmatchedCases++
  }
  assert(
    matchedCases > 400 && unmatchedCases > 50,
    `FuzzyMatch brute-force DP equivalence oracle matched 100% of ${ORACLE_CASES} cases (${matchedCases} matches, ${unmatchedCases} non-matches)`
  )

  // Floor clamping: huge gap penalizes raw score below 1, must clamp to 1 (never <= 0 for a valid match).
  assertEqual(fm.fuzzyMatch('a' + 'x'.repeat(100) + 'b', 'ab'), 1, 'fuzzy: huge-gap match clamps score floor to 1')
}

// --- 3. FuzzyMatch.js Property Tests (1,000+ cases) ---
{
  const rng = mulberry32(0x1337BEEF)
  const fullAlphabet = [
    'a', 'b', 'c', 'x', 'y', 'z', 'A', 'B', 'C', '0', '1', '9',
    ' ', '-', '_', '/', '.', ':', 'é', 'É', 'ñ', 'ü', 'Å', 'ø', 'Ø', 'ł', 'Ł', 'đ', 'Đ', 'ß', 'æ', 'Æ'
  ]
  const randFrom = (arr, minLen, maxLen) => {
    const len = minLen + Math.floor(rng() * (maxLen - minLen + 1))
    let s = ''
    for (let i = 0; i < len; i++) s += arr[Math.floor(rng() * arr.length)]
    return s
  }
  function isSubsequence(text, pat) {
    let pi = 0
    for (let ti = 0; ti < text.length && pi < pat.length; ti++) {
      if (text.charCodeAt(ti) === pat.charCodeAt(pi)) pi++
    }
    return pi === pat.length
  }

  const PROP_CASES = 1000
  for (let i = 0; i < PROP_CASES; i++) {
    const t = randFrom(fullAlphabet, 0, 20)
    const p = randFrom(fullAlphabet, 0, 6)
    const score = fm.fuzzyMatch(t, p)
    const sub = isSubsequence(fm.foldDiacritics(t).toLowerCase(), fm.foldDiacritics(p).toLowerCase())
    if ((score >= 0) !== sub) {
      fail('FuzzyMatch subsequence-iff property', `case=${i} t=${JSON.stringify(t)} p=${JSON.stringify(p)} score=${score} sub=${sub}`)
    }

    const folded = fm.foldDiacritics(t)
    if (fm.foldDiacritics(folded) !== folded) {
      fail('foldDiacritics idempotence', `t=${JSON.stringify(t)} folded=${JSON.stringify(folded)}`)
    }
    if (folded.length !== t.length) {
      fail('foldDiacritics length preservation', `t=${JSON.stringify(t)} len=${t.length} folded=${JSON.stringify(folded)} len=${folded.length}`)
    }
  }
  pass(`FuzzyMatch property tests verified subsequence-iff, foldDiacritics idempotence & 1:1 length over ${PROP_CASES} cases`)

  const TERMS_CASES = 500
  const termWords = ['foo', 'bar', 'baz', 'qux', 'a', 'ab', 'bc', 'ca', 'é', 'Ø']
  for (let i = 0; i < TERMS_CASES; i++) {
    const t = randFrom(fullAlphabet, 1, 24)
    const nTerms = 1 + Math.floor(rng() * 4)
    const parts = []
    for (let j = 0; j < nTerms; j++) parts.push(termWords[Math.floor(rng() * termWords.length)])
    const q = parts.join(' ')
    const dupQ = q + '   ' + q.toUpperCase()
    const u1 = fm.uniqueTerms(q)
    const u2 = fm.uniqueTerms(dupQ)
    if (JSON.stringify(u1) !== JSON.stringify(u2)) {
      fail('uniqueTerms deduplication property', `q=${JSON.stringify(q)} u1=${JSON.stringify(u1)} u2=${JSON.stringify(u2)}`)
    }
    const s1 = fm.fuzzyMatchTerms(t, q)
    const s2 = fm.fuzzyMatchTerms(t, dupQ)
    if (s1 !== s2) {
      fail('fuzzyMatchTerms duplicate-query invariance', `t=${JSON.stringify(t)} q=${JSON.stringify(q)} s1=${s1} s2=${s2}`)
    }
  }
  pass(`FuzzyMatch uniqueTerms & fuzzyMatchTerms deduplication verified over ${TERMS_CASES} cases`)
}

// --- 4. Frecency.js Closed-Form Mathematical Equivalence Oracle (500+ timelines) ---
{
  const rng = mulberry32(0xC0FFEE42)
  const TIMELINE_CASES = 500
  const MAX_SPAN = 60 * DAY

  for (let i = 0; i < TIMELINE_CASES; i++) {
    const k = 1 + Math.floor(rng() * 30)
    const times = []
    for (let j = 0; j < k; j++) times.push(T0 + Math.floor(rng() * MAX_SPAN))
    times.sort((a, b) => a - b)
    const T = times[times.length - 1] + Math.floor(rng() * (14 * DAY))

    let st = frecency.emptyState()
    for (let j = 0; j < times.length; j++) {
      st = frecency.recordUse(st, 'app:oracle.desktop', times[j])
    }

    const got = frecency.decayedScore(st, 'app:oracle.desktop', T)
    let closedForm = 0
    for (let j = 0; j < times.length; j++) {
      closedForm += Math.pow(2, -(T - times[j]) / frecency.HALF_LIFE_SECONDS)
    }
    if (Math.abs(got - closedForm) > 1e-9) {
      fail('Frecency closed-form equivalence oracle', `case=${i} got=${got} closedForm=${closedForm} diff=${Math.abs(got - closedForm)}`)
    }

    // Frequency monotonicity: one more use at T strictly increases decayedScore.
    const stMore = frecency.recordUse(st, 'app:oracle.desktop', T)
    const gotMore = frecency.decayedScore(stMore, 'app:oracle.desktop', T)
    if (!(gotMore > got)) {
      fail('Frecency frequency monotonicity', `case=${i} got=${got} gotMore=${gotMore}`)
    }

    // Recency monotonicity: a single use at tLate > tEarly has strictly higher score at T >= tLate.
    const tEarly = T0
    const tLate = T0 + 1 + Math.floor(rng() * (30 * DAY))
    const tQuery = tLate + Math.floor(rng() * (10 * DAY))
    const sEarly = frecency.recordUse(frecency.emptyState(), 'app:r.desktop', tEarly)
    const sLate = frecency.recordUse(frecency.emptyState(), 'app:r.desktop', tLate)
    if (!(frecency.decayedScore(sLate, 'app:r.desktop', tQuery) > frecency.decayedScore(sEarly, 'app:r.desktop', tQuery))) {
      fail('Frecency recency monotonicity', `case=${i} tEarly=${tEarly} tLate=${tLate} tQuery=${tQuery}`)
    }

    // Boost boundedness and monotonicity.
    const maxBoost = 100 + Math.floor(rng() * 5000)
    const b1 = frecency.boost(st, 'app:oracle.desktop', T, maxBoost)
    const b2 = frecency.boost(stMore, 'app:oracle.desktop', T, maxBoost)
    if (!(b1 >= 0 && b1 <= maxBoost && b2 >= b1 && b2 <= maxBoost)) {
      fail('Frecency boost bounded & monotonic', `case=${i} maxBoost=${maxBoost} b1=${b1} b2=${b2}`)
    }

    // Round-trip serialization and state invariants.
    const rt = frecency.parseState(frecency.serializeState(st))
    if (JSON.stringify(rt) !== JSON.stringify(st)) {
      fail('Frecency serialize/parse round-trip', `case=${i}`)
    }
    const keys = Object.keys(rt.entries)
    if (keys.length > frecency.MAX_ENTRIES) {
      fail('Frecency MAX_ENTRIES invariant', `case=${i} count=${keys.length}`)
    }
    for (const ek of keys) {
      const e = rt.entries[ek]
      if (!Number.isFinite(e.score) || e.score < frecency.MIN_SCORE) {
        fail('Frecency MIN_SCORE/finite invariant', `case=${i} key=${ek} score=${e.score}`)
      }
    }
  }
  pass(`Frecency closed-form oracle, monotonicity, boost bounds & serialization verified over ${TIMELINE_CASES} random timelines`)
}

// --- 5. AppSearch.js Tier-Invariant & Empty-Query Property Tests (500+ cases) ---
{
  const rng = mulberry32(0xA995EA12)
  const fillerChars = 'acdefghijklmnpqrtuvwxy0123456789 '
  const idFillerChars = 'acdefghijklmnpqrtuvwxy0123456789-'
  const randChars = (chars, minLen, maxLen) => {
    const len = minLen + Math.floor(rng() * (maxLen - minLen + 1))
    let s = ''
    for (let i = 0; i < len; i++) s += chars[Math.floor(rng() * chars.length)]
    return s
  }
  const randFiller = (minLen, maxLen) => randChars(fillerChars, minLen, maxLen)
  const randIdFiller = (minLen, maxLen) => randChars(idFillerChars, minLen, maxLen)
  const boostStateFor = (id, count) => {
    let st = frecency.emptyState()
    // Cap loop iterations while still reaching full saturation (>= 40 uses).
    const uses = Math.min(count, 60)
    for (let i = 0; i < uses; i++) st = frecency.recordUse(st, `app:${id}`, T0 + i)
    return st
  }

  const TIER_CASES = 500
  const needle = 'ob sz'
  for (let i = 0; i < TIER_CASES; i++) {
    const fCount = Math.floor(rng() * 1001)
    const exactName = { name: 'OB SZ', id: 'exact.desktop', genericName: '', comment: '', keywords: [] }
    const namePrefix = { name: 'ob sz' + randFiller(1, 95), id: 'prefix.desktop', genericName: '', comment: '', keywords: [] }
    const idPrefix = { name: randFiller(5, 40), id: 'ob sz' + randIdFiller(1, 40) + '.desktop', genericName: '', comment: '', keywords: [] }
    const nameSubstr = { name: randFiller(1, 50) + 'ob sz' + randFiller(1, 45), id: 'name-mid.desktop', genericName: '', comment: '', keywords: [] }
    const nameFuzzy = { name: randFiller(1, 10) + 'o' + randFiller(1, 8) + 'b ' + randFiller(1, 8) + 's' + randFiller(1, 8) + 'z' + randFiller(1, 8), id: 'name-fm.desktop', genericName: '', comment: '', keywords: [] }
    const idSubstr = { name: randFiller(5, 40), id: randIdFiller(1, 20) + 'ob sz' + randIdFiller(1, 20) + '.desktop', genericName: '', comment: '', keywords: [] }
    const idFuzzy = { name: randFiller(5, 40), id: randIdFiller(1, 8) + 'o' + randIdFiller(1, 8) + 'b' + randIdFiller(1, 8) + 's' + randIdFiller(1, 8) + 'z' + '.desktop', genericName: '', comment: '', keywords: [] }
    const meta = { name: randFiller(5, 40), id: 'meta.desktop', genericName: randFiller(1, 10) + 'ob sz' + randFiller(1, 10), comment: '', keywords: [] }
    const comment = { name: randFiller(5, 40), id: 'cmnt.desktop', genericName: '', comment: randFiller(0, 30) + ' ob sz ' + randFiller(0, 30), keywords: [] }
    const fallback = { name: randFiller(1, 15) + 'ob' + randFiller(1, 15), id: 'fall.desktop', genericName: '', comment: randFiller(1, 15) + ' sz ' + randFiller(1, 15), keywords: [] }

    // Ensure strict separation across ALL 10 tiers: higher tier has ZERO frecency, lower tier has random (up to max) frecency.
    const pairs = [
      ['exactName > namePrefix', exactName, namePrefix],
      ['namePrefix > idPrefix', namePrefix, idPrefix],
      ['idPrefix > nameSubstr', idPrefix, nameSubstr],
      ['nameSubstr > nameFuzzy', nameSubstr, nameFuzzy],
      ['nameFuzzy > idSubstr', nameFuzzy, idSubstr],
      ['idSubstr > idFuzzy', idSubstr, idFuzzy],
      ['idFuzzy > meta', idFuzzy, meta],
      ['meta > comment', meta, comment],
      ['comment > fallback', comment, fallback]
    ]
    for (const [label, hi, lo] of pairs) {
      const loState = boostStateFor(lo.id, fCount)
      const sHi = search.fuzzyScore(hi, needle, { frecency: frecency.emptyState(), now: T0 + 100 })
      const sLo = search.fuzzyScore(lo, needle, { frecency: loState, now: T0 + 100 })
      if (!(sHi > sLo && sLo > 0)) {
        fail(`AppSearch tier invariant (${label})`, `case=${i} fCount=${fCount} hi=${JSON.stringify(hi.name)} (${sHi}) lo=${JSON.stringify(lo.name)} (${sLo})`)
      }
    }
  }
  pass(`AppSearch all-10-tier invariants (exactName > namePrefix > idPrefix > nameSubstr > nameFuzzy > idSubstr > idFuzzy > meta > comment > fallback) verified over ${TIER_CASES} random cases`)

  // Empty query is ALWAYS strictly alphabetical for any random frecency state.
  const ALPHA_CASES = 200
  for (let i = 0; i < ALPHA_CASES; i++) {
    const count = 3 + Math.floor(rng() * 12)
    const apps = []
    let fState = frecency.emptyState()
    for (let j = 0; j < count; j++) {
      const id = `app-${j}.desktop`
      const name = randFiller(1, 10).trim() || `App${j}`
      apps.push({ name, id, genericName: '', comment: '', keywords: [] })
      const uses = Math.floor(rng() * 10)
      for (let u = 0; u < uses; u++) fState = frecency.recordUse(fState, `app:${id}`, T0 + u)
    }
    const result = search.sortedEntries(apps, '', null, { frecency: fState, now: T0 + 20 })
    for (let j = 1; j < result.length; j++) {
      const prev = result[j - 1].entry.name.toLowerCase()
      const curr = result[j].entry.name.toLowerCase()
      if (prev > curr) {
        fail('AppSearch empty query strictly alphabetical', `case=${i} prev=${prev} curr=${curr}`)
      }
    }
  }
  pass(`AppSearch empty-query alphabetical invariant verified over ${ALPHA_CASES} random frecency states`)
}
JS

require_quickshell "launcher history recovery"
qml_fixture_scratch
history="$QML_FIXTURE_TMP/home/.local/state/omarchy/launcher-frecency.json"
# A directory in place of the file makes the first write fail even as root.
mkdir -p "$history"
run_qml_fixture app-search "the launcher encounters a real save failure" Ui Commons services
rmdir "$history"
timeout 10 quickshell kill --pid "$QML_FIXTURE_PID"
wait "$QML_FIXTURE_PID"
QML_FIXTURE_PID=""
jq -e '.entries["app:firefox"].score == 1' "$history" >/dev/null ||
  fail "shutdown retries the failed save without another launch" "$(cat "$QML_FIXTURE_LOG")"
pass "shutdown retries the failed save without another launch"
