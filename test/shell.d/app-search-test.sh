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

const fm = requireFromRoot('shell/Commons/FuzzyMatch.js')
const frecency = requireFromRoot('shell/Commons/Frecency.js')

// --- FuzzyMatch.js ---
{
  const long = 'a'.repeat(2500)
  assertEqual(fm.fuzzyMatch(long + long, long), fm.fuzzyMatch(long, long), 'a long pasted prefix keeps its best score')
  assert(fm.fuzzyMatch(long + 'x' + long, long + 'b') < 0, 'a long paste still requires every character')
  assert(fm.fuzzyMatch(long + 'x' + long, long + 'aaa') > 0, 'a long paste can match beyond a gap')
  for (const typo of ['firfeox', 'firefoxx', 'firefx', 'firefex'])
    assert(fm.oneEdit(typo, 'firefox'), 'recognizes one edit in ' + typo)
  for (const [a, b] of [['firefox', 'firefox'], ['firefzz', 'firefox'], ['app', 'apps'], ['fire', 'firefox']])
    assert(!fm.oneEdit(a, b), 'rejects a short, identical or distant word ' + a)

  const ladder = ['Firefox', 'Open Files', 'open-files', 'myFile', 'abfixyz', 'axfxxxi'].map(s => fm.fuzzyMatch(s, 'fi'))
  assert(
    ladder[0] >= ladder[1] && ladder[1] > ladder[2] && ladder[2] > ladder[3] && ladder[3] > ladder[4] && ladder[4] > ladder[5] && ladder[5] > 0,
    'fuzzy: prefix >= white > delim > camelCase > consecutive > scattered > 0',
    ladder.join(', ')
  )
  assertEqual(fm.fuzzyMatch('sxxxxxt s-t', 'st'), fm.fuzzyMatch('s-t', 'st'), 'fuzzy: DP beats greedy left-to-right')
  assertEqual(fm.fuzzyMatch('dxxexxsxxk RustDesk', 'desk'), fm.fuzzyMatch('RustDesk', 'desk'), 'fuzzy: DP skips scattered prefix for camelCase')
  for (const [text, pat] of [['Google Contacts', 'gc'], ['Grok Bot', 'gb'], ['RustDesk', 'rstdsk'], ['Visual Studio Code', 'vsc']]) {
    assert(fm.fuzzyMatch(text, pat) > 0, `fuzzy: ${pat} matches ${text}`)
  }
  assert(fm.fuzzyMatch('Visual Studio Code', 'vsc') > fm.fuzzyMatch('vxxxsxxxc', 'vsc'), 'fuzzy: acronym beats scattered')
  for (const [input, expected] of [['ASCII123', 'ASCII123'], ['Café', 'Cafe'], ['Økonomi Plan', 'Okonomi Plan'], ['øłđßæ', 'oldsa'], ['ØŁĐÆ', 'OLDA'], [0, '0'], [null, ''], [undefined, '']]) {
    assertEqual(fm.foldDiacritics(input), expected, `foldDiacritics(${JSON.stringify(input)})`)
  }
  assertEqual(fm.fuzzyMatch('Café', 'cafe'), fm.fuzzyMatch('Cafe', 'cafe'), 'fuzzy: folded match equals ASCII score')
  assert(fm.fuzzyMatch('Økonomi Plan', 'okonomi') > 0, 'fuzzy: okonomi matches Økonomi Plan')
  assertDeepEqual(fm.uniqueTerms('  Foo   bar foo  BAR baz  '), ['foo', 'bar', 'baz'], 'uniqueTerms lowercases and dedups')
  assertDeepEqual(fm.uniqueTerms('toString constructor toString'), ['tostring', 'constructor'], 'uniqueTerms handles Object.prototype keys')
  assertDeepEqual(fm.uniqueTerms(0), ['0'], 'uniqueTerms preserves falsy 0')
  assert(fm.fuzzyMatchTerms('Google Contacts', 'goog cont') > 0 && fm.fuzzyMatchTerms('Google Contacts', 'goog missing') === -1, 'fuzzyMatchTerms AND semantics')
  assertEqual(fm.fuzzyMatchTerms('Google Contacts', 'goog goog cont cont'), fm.fuzzyMatchTerms('Google Contacts', 'goog cont'), 'fuzzyMatchTerms deduplicates terms')
  assert(
    fm.fuzzyMatch('Firefox', '') === 0 && fm.fuzzyMatchTerms('Firefox', '   ') === 0 &&
    fm.fuzzyMatch('', 'a') === -1 && fm.fuzzyMatch('ab', 'abc') === -1 && fm.fuzzyMatch('Firefox', 'xyz') === -1,
    'fuzzy: empty/blank/non-match edge cases'
  )
}

// --- Frecency.js ---
const T0 = 1700000000
const DAY = 24 * 60 * 60
const recordN = (st, key, n, start = T0, step = 1) => { for (let i = 0; i < n; i++) st = frecency.recordUse(st, key, start + i * step); return st }
{
  const s1 = frecency.recordUse(frecency.emptyState(), 'app:firefox.desktop', T0)
  assert(
    Math.abs(frecency.decayedScore(s1, 'app:firefox.desktop', T0) - 1) < 1e-9 &&
    Math.abs(frecency.decayedScore(s1, 'app:firefox.desktop', T0 + 7 * DAY) - 0.5) < 1e-9 &&
    Math.abs(frecency.decayedScore(s1, 'app:firefox.desktop', T0 + 14 * DAY) - 0.25) < 1e-9,
    'frecency: exact 7-day half-life decay'
  )
  const recencySt = frecency.recordUse(frecency.recordUse(frecency.emptyState(), 'app:stale', T0), 'app:recent', T0 + 10 * DAY)
  assert(frecency.decayedScore(recencySt, 'app:recent', T0 + 10 * DAY) > frecency.decayedScore(recencySt, 'app:stale', T0 + 10 * DAY), 'frecency: recent beats stale')
  const daily = frecency.recordUse(recordN(frecency.emptyState(), 'app:daily', 10, T0, DAY), 'app:oneoff', T0 + 10 * DAY)
  assert(frecency.decayedScore(daily, 'app:daily', T0 + 10 * DAY) > frecency.decayedScore(daily, 'app:oneoff', T0 + 10 * DAY), 'frecency: daily driver beats one-off')

  const skew = frecency.decayedScore(frecency.recordUse(frecency.emptyState(), 'app:skew', T0 + 3600), 'app:skew', T0)
  assert(Number.isFinite(skew) && skew > 0 && skew <= 1, 'frecency: backward clock skew safe')

  assertDeepEqual(frecency.parseState(frecency.serializeState(s1)), s1, 'frecency: serialize/parse round-trip')
  for (const bad of ['', '   ', '{bad', 'null', '[]', '"str"', '42', '{"version":99}', '{"version":1,"entries":null}']) {
    assertDeepEqual(frecency.parseState(bad), frecency.emptyState(), `frecency: hostile JSON ${JSON.stringify(bad)}`)
  }
  const filtered = frecency.parseState(JSON.stringify({
    version: 1,
    entries: {
      good: { score: 2.5, lastUsed: T0 }, epochZero: { score: 1.5, lastUsed: 0 },
      negScore: { score: -5, lastUsed: T0 }, zeroScore: { score: 0, lastUsed: T0 },
      badScore: { score: 'abc', lastUsed: T0 }, negTime: { score: 1, lastUsed: -10 },
      nullItem: null, arrayItem: [], '': { score: 1, lastUsed: T0 }
    }
  }))
  assertDeepEqual(Object.keys(filtered.entries).sort(), ['epochZero', 'good'], 'frecency: parseState accepts epoch 0 and filters invalid shapes')

  const pruned = frecency.recordUse(frecency.recordUse(frecency.emptyState(), 'app:old', T0), 'app:fresh', T0 + 100 * DAY)
  assert(!pruned.entries['app:old'] && !!pruned.entries['app:fresh'], 'frecency: prunes below MIN_SCORE')
  let crowded = frecency.emptyState()
  for (let i = 0; i < 520; i++) crowded = frecency.recordUse(crowded, `app:item-${String(i).padStart(3, '0')}`, T0 + i)
  assert(Object.keys(crowded.entries).length === 500 && !crowded.entries['app:item-000'] && !!crowded.entries['app:item-519'], 'frecency: caps at 500 keeping highest decayed scores')

  const parsedProto = frecency.parseState('{"version":1,"entries":{"__proto__":{"score":5,"lastUsed":1700000000},"toString":{"score":2,"lastUsed":1700000000}}}')
  const recordedProto = frecency.recordUse(parsedProto, '__proto__', T0 + 10)
  assert(
    ({}).score === undefined && Object.getPrototypeOf(parsedProto.entries) === null &&
    frecency.serializeState(recordedProto).includes('"__proto__"'),
    'frecency: __proto__ keys stay null-prototype and serialize cleanly'
  )
  assert(
    frecency.decayedScore({ version: 1, entries: {} }, 'toString', T0) === 0 &&
    frecency.decayedScore({ version: 1, entries: Object.create({ inherited: { score: 5, lastUsed: T0 } }) }, 'inherited', T0) === 0,
    'frecency: decayedScore ignores inherited prototype keys'
  )

  for (const badMax of [Infinity, NaN, -100, '100']) assertEqual(frecency.boost(s1, 'app:firefox.desktop', T0, badMax), 0, `frecency: boost rejects ${badMax}`)
  const ten = recordN(s1, 'app:firefox.desktop', 9, T0 + 1)
  const fifty = recordN(ten, 'app:firefox.desktop', 40, T0 + 10)
  const [b1, b10, b50] = [frecency.boost(s1, 'app:firefox.desktop', T0, 1200), frecency.boost(ten, 'app:firefox.desktop', T0 + 10, 1200), frecency.boost(fifty, 'app:firefox.desktop', T0 + 50, 1200)]
  assert(b1 > 0 && b1 < b10 && b10 < 1200 && b50 === 1200, 'frecency: boost scales and saturates at maxBoost')

  const snap = JSON.stringify(s1)
  assert(!!frecency.recordUse(s1, 'app:b.desktop', T0 + 10).entries['app:b.desktop'] && JSON.stringify(s1) === snap, 'frecency: recordUse is immutable')
}

// --- AppSearch.js: precedence, diacritics, frecency, opt-outs, stability, direct-hit fast path ---
{
  const order = search.sortedEntries([
    { name: 'Alpha', id: 'alpha.desktop', comment: 'Uses zebra tools' },
    { name: 'Beta', id: 'beta.desktop', genericName: 'Zebra Suite' },
    { name: 'Gamma', id: 'gamma.desktop', keywords: ['zebra'] },
    { name: 'Delta', id: 'org.example.zebra.desktop' },
    { name: 'Zebra', id: 'other.desktop' }
  ], 'zebra').map(r => r.entry.name)
  assert(order[0] === 'Zebra' && order[1] === 'Delta' && order[order.length - 1] === 'Alpha', 'AppSearch: name > id > meta > comment precedence')

  const intlApps = [{ name: 'Café Notes', id: 'cafe-notes.desktop' }, { name: 'Økonomi Plan', id: 'okonomi.desktop' }]
  for (const opts of [{}, { fuzzy: false }]) {
    assertEqual(search.sortedEntries(intlApps, 'cafe', null, opts)[0].entry.name, 'Café Notes', `AppSearch diacritics cafe (${opts.fuzzy === false ? 'legacy' : 'fuzzy'})`)
    assertEqual(search.sortedEntries(intlApps, 'okonomi', null, opts)[0].entry.name, 'Økonomi Plan', `AppSearch diacritics okonomi (${opts.fuzzy === false ? 'legacy' : 'fuzzy'})`)
  }

  const launcherApps = [
    { name: 'Files', id: 'org.gnome.Nautilus.desktop', genericName: 'File Manager' },
    { name: 'Firefox', id: 'firefox.desktop', genericName: 'Web Browser', keywords: ['browser'] },
    { name: 'OBS Studio', id: 'com.obsproject.Studio.desktop', genericName: 'Streaming' },
    { name: 'Obsidian', id: 'obsidian.desktop', genericName: 'Knowledge Base', keywords: ['notes'] }
  ]
  assertEqual(search.sortedEntries(launcherApps, 'fi')[0].entry.name, 'Files', 'AppSearch: shorter prefix beats without frecency')
  const mixedApps = launcherApps.concat({ name: 'Tor Browser Launcher Settings', id: 'org.torproject.torbrowser-launcher.settings' }, { name: 'Bitwig Studio', id: 'com.bitwig.BitwigStudio' })
  assertDeepEqual(search.sortedEntries(mixedApps, 'bwig').map(r => r.entry.name), ['Bitwig Studio'], 'AppSearch: bwig ignores letters scattered across a long name or ID')
  assertDeepEqual(search.sortedEntries(mixedApps, 'obs').map(r => r.entry.name), ['OBS Studio', 'Obsidian'], 'AppSearch: obs ignores letters scattered across unrelated words')
  assertEqual(search.fuzzyScore(launcherApps[2], 'obs   studio'), search.fuzzyScore(launcherApps[2], 'obs studio'), 'AppSearch: extra spaces preserve an exact name match')
  for (const count of [1, 8]) {
    const recent = recordN(frecency.emptyState(), 'app:obsidian.desktop', count)
    assertEqual(search.sortedEntries(mixedApps, 'obs', null, { frecency: recent, now: T0 + 10 })[0].entry.name, count === 1 ? 'OBS Studio' : 'Obsidian', `AppSearch: obs after ${count} Obsidian launches`)
  }
  const fState = recordN(recordN(frecency.emptyState(), 'app:firefox.desktop', 5), 'app:obsidian.desktop', 10)
  const typo = 'firfeox'
  assertDeepEqual(search.sortedEntries(launcherApps, typo).map(r => r.entry.name), ['Firefox'], 'AppSearch: a transposition finds a complete app name')
  assertDeepEqual(search.sortedEntries(launcherApps, typo, null, { fuzzy: false }), [], 'AppSearch: disabling fuzzy also disables typo recovery')
  assertEqual(search.sortedEntries(launcherApps.concat({ name: 'Firfeox Notes', id: 'example' }), typo, null, { frecency: fState, now: T0 + 10 })[0].entry.name, 'Firfeox Notes', 'AppSearch: even a favorite typo stays behind a literal match')
  assertEqual(search.sortedEntries(launcherApps, 'fi', null, { frecency: fState, now: T0 + 10 })[0].entry.name, 'Firefox', 'AppSearch: frecency promotes Firefox for fi')
  assertEqual(search.sortedEntries(launcherApps, 'obs', null, { frecency: fState, now: T0 + 10 })[0].entry.name, 'Obsidian', 'AppSearch: frecency promotes Obsidian for obs')
  assertDeepEqual(search.sortedEntries(launcherApps, '', null, { frecency: fState, now: T0 + 10 }).map(r => r.entry.name), ['Files', 'Firefox', 'OBS Studio', 'Obsidian'], 'AppSearch: empty query stays alphabetical with frecency')

  // Independent opt-outs: fuzzy and frecency toggle separately.
  assertEqual(search.sortedEntries(launcherApps, 'frfx', null, { frecency: null })[0].entry.name, 'Firefox', 'AppSearch: fuzzy works with frecency: null')
  assertEqual(search.sortedEntries(launcherApps, 'fi', null, { frecency: null, now: T0 + 10 })[0].entry.name, 'Files', 'AppSearch: frecency: null disables boost')
  assertDeepEqual(search.sortedEntries(launcherApps, 'frfx', null, { fuzzy: false, frecency: fState, now: T0 + 10 }), [], 'AppSearch: fuzzy: false rejects frfx even with frecency')
  assertEqual(search.sortedEntries(launcherApps, 'fi', null, { fuzzy: false, frecency: fState, now: T0 + 10 })[0].entry.name, 'Firefox', 'AppSearch: fuzzy: false still honors frecency independently')
  assertEqual(search.sortedEntries(launcherApps, 'fire', null, { fuzzy: false })[0].entry.name, 'Firefox', 'AppSearch: fuzzy: false preserves substring search')
  assertEqual(search.sortedEntries(entries, 'gc', null, { fuzzy: false })[0].entry.name, 'Google Contacts', 'AppSearch: fuzzy: false preserves legacy acronym search')

  // Tier bounds under max frecency, extreme lengths, comment protection, and legacy tier separation.
  const idPrefix = { name: 'Unrelated App', id: 'obs-tool.desktop' }
  const maxF = ['late-sub.desktop', 'short-fm.desktop', 'obs-tool.desktop'].reduce((s, id) => recordN(s, `app:${id}`, 40), frecency.emptyState())
  assertDeepEqual(
    search.sortedEntries([
      { name: 'Obsidian Long Prefix Application Name Exceeding Fifty Five Characters', id: 'long-prefix.desktop' },
      { name: 'Enterprise Desktop Utility Workspace Manager obs Edition Long Name', id: 'late-sub.desktop' },
      { name: 'O B S', id: 'short-fm.desktop' }
    ], 'obs', null, { frecency: maxF, now: T0 + 40 }).map(r => r.entry.id),
    ['long-prefix.desktop', 'late-sub.desktop', 'short-fm.desktop'],
    'AppSearch: unused long prefix > max-frecency late substring > max-frecency fuzzy'
  )
  assert(
    search.fuzzyScore({ name: 'obs' + 'x'.repeat(5000), id: 'a.desktop' }, 'obs') > search.fuzzyScore(idPrefix, 'obs') &&
    search.fuzzyScore(idPrefix, 'obs') > search.fuzzyScore({ name: 'x'.repeat(5000) + 'obs', id: 'b.desktop' }, 'obs') &&
    search.fuzzyScore({ name: 'x'.repeat(5000) + 'obs', id: 'b.desktop' }, 'obs') > search.fuzzyScore({ name: 'O B S', id: 'c.desktop' }, 'obs') &&
    search.fuzzyScore({ name: 'Calculator', id: 'calc.desktop', comment: 'Perform scientific calculations' }, 'scntfc') < 0 &&
    search.fuzzyScore({ name: 'Obsidian', id: 'notes.desktop' }, 'obs', { fuzzy: false, frecency: frecency.emptyState(), now: T0 + 40 }) >
      search.fuzzyScore(idPrefix, 'obs', { fuzzy: false, frecency: maxF, now: T0 + 40 }),
    'AppSearch: extreme-length caps, comment substring-only, and legacy bounded frecency'
  )

  // Stable deterministic ordering for equal names regardless of input order.
  const dupA = { name: 'Browser', id: 'org.alpha.browser.desktop' }, dupB = { name: 'Browser', id: 'org.zeta.browser.desktop' }
  for (const q of ['', 'browser']) {
    assertDeepEqual(search.sortedEntries([dupB, dupA], q).map(r => r.entry.id), ['org.alpha.browser.desktop', 'org.zeta.browser.desktop'], `AppSearch: equal names sort deterministically by id for ${JSON.stringify(q)}`)
    assertDeepEqual(search.sortedEntries([dupA, dupB], q).map(r => r.entry.id), ['org.alpha.browser.desktop', 'org.zeta.browser.desktop'], `AppSearch: equal names preserve id order for ${JSON.stringify(q)}`)
  }

  // Direct app-name hits avoid metadata prep and redundant fuzzyMatch calls.
  let metaReads = 0, fmCalls = 0
  const instrumented = {
    name: 'OBS Studio',
    get id() { metaReads++; return 'com.obsproject.Studio.desktop' },
    get genericName() { metaReads++; return 'Streaming Software' },
    get comment() { metaReads++; return 'Free recording software' },
    get keywords() { metaReads++; return ['streaming', 'recording', 'capture'] }
  }
  const spyFm = {
    ...fm,
    fuzzyMatch: (t, p) => { fmCalls++; return fm.fuzzyMatch(t, p) },
    fuzzyMatchTerms: (t, q) => {
      let total = 0
      for (const term of fm.uniqueTerms(q)) { fmCalls++; const s = fm.fuzzyMatch(t, term); if (s < 0) return -1; total += s }
      return total
    }
  }
  assertEqual(search.fuzzyScore(instrumented, 'obs studio', { fuzzyMatch: spyFm }), 30000, 'AppSearch: exact name hit scores 30000')
  assert(metaReads === 0 && fmCalls === 0, 'AppSearch: exact name hit does zero metadata prep and zero fuzzyMatch calls', `meta=${metaReads} fm=${fmCalls}`)
  assert(search.fuzzyScore(instrumented, 'obs', { fuzzyMatch: spyFm }) > 27000 && metaReads === 0 && fmCalls === 1, 'AppSearch: direct name prefix does zero metadata prep and 1 fuzzyMatch call', `meta=${metaReads} fm=${fmCalls}`)
  fmCalls = 0
  assert(search.fuzzyScore(entries[2], 'studio', { fuzzyMatch: spyFm }) > 21000 && fmCalls === 1, 'AppSearch: direct name substring does 1 fuzzyMatch call', `fm=${fmCalls}`)
  fmCalls = 0
  assert(search.fuzzyScore(entries[0], 'google-contacts', { fuzzyMatch: spyFm }) > 23000 && fmCalls === 0, 'AppSearch: direct id prefix does zero fuzzyMatch calls', `fm=${fmCalls}`)
}

// ============================================================================
// Formal Verification: BFS Model Checker, Brute-Force DP Oracle, Property Tests
// ============================================================================
function mulberry32(seed) {
  let a = seed >>> 0
  return () => { a = (a + 0x6d2b79f5) | 0; let t = Math.imul(a ^ (a >>> 15), 1 | a); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296 }
}

// --- 1. Exhaustive BFS Model Checker for Frecency Store Lifecycle ---
{
  const diskText = frecency.serializeState(frecency.recordUse(frecency.recordUse(frecency.emptyState(), 'app:disk.desktop', T0), 'app:k1.desktop', T0 - 7 * DAY))
  const T_CHECK = T0 + 10 * DAY
  const replay = (src, pre, post) => [...pre, ...post].reduce((s, r) => frecency.recordUse(s, r.key, r.now), src === 'disk' ? frecency.parseState(diskText) : frecency.emptyState())

  function checkStore(store, sh, trace) {
    if (frecency.storeCanFlush(store) && (!store.ready || !store.loaded)) fail('BFS Safety 1 (Load Before Save)', trace)
    if (store.ready !== sh.ready || store.loaded !== sh.loaded) fail('BFS ready/loaded', trace)
    const exp = replay(sh.loadSource, sh.preLoad, sh.postLoad)
    if (JSON.stringify(store.state) !== JSON.stringify(exp)) fail('BFS Safety 2 (Zero Data Loss)', trace)
    if (sh.loadSource === 'disk') {
      for (const k of new Set(['app:disk.desktop', 'app:k1.desktop', ...sh.preLoad.map(r => r.key), ...sh.postLoad.map(r => r.key)])) {
        if (!Object.prototype.hasOwnProperty.call(store.state.entries, k) || Math.abs(frecency.decayedScore(store.state, k, T_CHECK) - frecency.decayedScore(exp, k, T_CHECK)) > 1e-12) {
          fail('BFS Safety 2 (decayed equivalence)', `${trace} key=${k}`)
        }
      }
    }
    if (store.loaded) {
      const snap = JSON.stringify(store)
      if (JSON.stringify(frecency.storeCompleteLoad(store, diskText)) !== snap || JSON.stringify(frecency.storeCompleteLoad(store, null)) !== snap) fail('BFS Safety 3 (Idempotent Load)', trace)
    }
    if (frecency.storeCanFlush(store) !== Boolean(sh.ready && sh.loaded && sh.dirtySinceFlush)) fail('BFS Liveness (storeCanFlush)', trace)
  }

  const MAX_DEPTH = 7, initStore = frecency.emptyStore()
  const initSh = { ready: false, loaded: false, loadSource: 'none', preLoad: [], postLoad: [], dirtySinceFlush: false }
  const keyOf = (s, sh) => `${+s.ready}|${+s.loaded}|${+s.dirty}|${sh.loadSource}|${+sh.dirtySinceFlush}|${JSON.stringify(s.pending)}|${JSON.stringify(s.state)}`
  const visited = new Set([keyOf(initStore, initSh)]), queue = [{ store: initStore, sh: initSh, depth: 0, trace: '' }]
  checkStore(initStore, initSh, 'init')

  let transitions = 0
  for (let head = 0; head < queue.length; head++) {
    const { store, sh, depth, trace } = queue[head]
    if (depth >= MAX_DEPTH) continue
    for (const act of ['markReady', 'loadDisk', 'loadFail', 'record1', 'record2', 'flush']) {
      let ns = store
      const nsh = { ...sh, preLoad: sh.preLoad.slice(), postLoad: sh.postLoad.slice() }
      if (act === 'markReady') { ns = frecency.storeMarkReady(store); nsh.ready = true }
      else if (act === 'loadDisk' || act === 'loadFail') {
        ns = frecency.storeCompleteLoad(store, act === 'loadDisk' ? diskText : null)
        if (nsh.ready && !nsh.loaded) { nsh.loaded = true; nsh.loadSource = act === 'loadDisk' ? 'disk' : 'fail'; nsh.dirtySinceFlush = nsh.preLoad.length > 0 }
      } else if (act === 'record1' || act === 'record2') {
        const key = act === 'record1' ? 'app:k1.desktop' : 'app:k2.desktop', ts = T0 + (depth + 1) * 3600 + (act === 'record2' ? 1800 : 0)
        ns = frecency.storeRecord(store, key, ts)
        if (!nsh.loaded) nsh.preLoad.push({ key, now: ts })
        else { nsh.postLoad.push({ key, now: ts }); nsh.dirtySinceFlush = true }
      } else if (frecency.storeCanFlush(store)) { ns = frecency.storeMarkFlushed(store); nsh.dirtySinceFlush = false }
      transitions++
      const nt = trace ? `${trace}->${act}` : act
      checkStore(ns, nsh, nt)
      const k = keyOf(ns, nsh)
      if (!visited.has(k)) { visited.add(k); queue.push({ store: ns, sh: nsh, depth: depth + 1, trace: nt }) }
    }
  }
  assert(visited.size >= 1000 && transitions >= 5000, `frecency BFS verified ${visited.size} states and ${transitions} transitions to depth ${MAX_DEPTH}`)

  const blank = frecency.emptyStore(), corrupt = frecency.storeCompleteLoad(frecency.storeMarkReady(blank), '{corrupt')
  assert(
    !blank.dirty && frecency.storeRecord(blank, '   ', T0) === blank &&
    JSON.stringify(corrupt.state) === JSON.stringify(frecency.emptyState()) && corrupt.loaded && !frecency.storeCanFlush(corrupt) &&
    !frecency.storeCanFlush({ ready: false, loaded: true, dirty: true, state: frecency.emptyState(), pending: [] }) &&
    !frecency.storeCanFlush({ ready: true, loaded: false, dirty: true, state: frecency.emptyState(), pending: [] }) &&
    !frecency.storeMarkFlushed({ ready: true, loaded: true, dirty: true, state: frecency.emptyState(), pending: [] }).dirty,
    'frecency store edge cases and defensive guards'
  )
}

// --- 2. FuzzyMatch.js Exhaustive Brute-Force DP Equivalence Oracle ---
{
  const BF = { MATCH: 16, GAP0: -3, GAP: -1, BOUND: 8, NONW: 8, CAMEL: 7, CONS: 4, FIRST: 2, WHITE: 10, DELIM: 9 }
  const CC = { WHITE: 0, NONW: 1, DELIM: 2, LOWER: 3, UPPER: 4, NUM: 5 }
  const bfClass = ch => /[a-z]/.test(ch) ? CC.LOWER : /[A-Z]/.test(ch) ? CC.UPPER : /[0-9]/.test(ch) ? CC.NUM : /\s/.test(ch) ? CC.WHITE : '/,:;|-_.'.includes(ch) ? CC.DELIM : ch.toLowerCase() !== ch.toUpperCase() ? (ch === ch.toUpperCase() ? CC.UPPER : CC.LOWER) : CC.NONW
  const bfBonus = (p, c) => c > CC.NONW && p === CC.WHITE ? BF.WHITE : c > CC.NONW && p === CC.DELIM ? BF.DELIM : c > CC.NONW && p === CC.NONW ? BF.BOUND : (p === CC.LOWER && c === CC.UPPER) || (p !== CC.NUM && c === CC.NUM) ? BF.CAMEL : c === CC.NONW || c === CC.DELIM ? BF.NONW : c === CC.WHITE ? BF.WHITE : 0

  function bruteForceFzfV2(text, pattern) {
    const rt = fm.foldDiacritics(text), rp = fm.foldDiacritics(pattern), tl = rt.toLowerCase(), pl = rp.toLowerCase()
    if (!pl.length) return 0
    if (!tl.length || pl.length > tl.length) return -1
    const ct = tl.length === rt.length ? rt : tl
    const bonuses = Array.from(tl, (_, i) => bfBonus(i ? bfClass(ct[i - 1]) : CC.WHITE, bfClass(ct[i])))
    let best = -Infinity
    const idx = new Array(pl.length)
    ;(function dfs(pi, start) {
      if (pi === pl.length) {
        let score = BF.MATCH + bonuses[idx[0]] * BF.FIRST, run = bonuses[idx[0]]
        for (let r = 1; r < idx.length; r++) {
          if (idx[r] === idx[r - 1] + 1) { run = Math.max(BF.CONS, bonuses[idx[r]], run); score += BF.MATCH + run }
          else { score += BF.GAP0 + (idx[r] - idx[r - 1] - 2) * BF.GAP + BF.MATCH + (run = bonuses[idx[r]]) }
        }
        if (score > best) best = score
        return
      }
      const want = pl.charCodeAt(pi), limit = tl.length - (pl.length - pi)
      for (let ti = start; ti <= limit; ti++) if (tl.charCodeAt(ti) === want) { idx[pi] = ti; dfs(pi + 1, ti + 1) }
    })(0, 0)
    return best === -Infinity ? -1 : best > 1 ? best : 1
  }

  assertEqual(fm.fuzzyMatch('acaAaabc', 'acaaabc'), bruteForceFzfV2('acaAaabc', 'acaaabc'), 'DP: lower-scoring prefix can win after longer consecutive run')
  const rng = mulberry32(0xF2F2026), alpha = [...'abcAB -/01!é']
  const randStr = (a, lo, hi) => Array.from({ length: lo + Math.floor(rng() * (hi - lo + 1)) }, () => a[Math.floor(rng() * a.length)]).join('')

  let matched = 0, unmatched = 0
  for (let i = 0; i < 600; i++) {
    const text = randStr(alpha, 1, 12)
    let pat
    if (i % 4 === 0) pat = randStr(alpha, 1, 5)
    else {
      const pLen = 1 + Math.floor(rng() * Math.min(5, text.length)), picks = Array.from({ length: text.length }, (_, k) => k)
      for (let k = 0; k < pLen; k++) { const j = k + Math.floor(rng() * (picks.length - k)); [picks[k], picks[j]] = [picks[j], picks[k]] }
      pat = picks.slice(0, pLen).sort((a, b) => a - b).map(pos => rng() < 0.3 ? text[pos].toUpperCase() : text[pos].toLowerCase()).join('')
    }
    const got = fm.fuzzyMatch(text, pat), exp = bruteForceFzfV2(text, pat)
    if (got !== exp) fail('FuzzyMatch DP oracle mismatch', `case=${i} text=${JSON.stringify(text)} pat=${JSON.stringify(pat)} got=${got} exp=${exp}`)
    if (got >= 0) matched++; else unmatched++
  }
  assert(matched > 400 && unmatched > 50, `FuzzyMatch brute-force DP oracle matched 600 cases (${matched} matches, ${unmatched} non-matches)`)
  assertEqual(fm.fuzzyMatch('a' + 'x'.repeat(100) + 'b', 'ab'), 1, 'fuzzy: huge-gap match clamps floor to 1')
}

// --- 3. FuzzyMatch.js Property Tests (1,000 + 500 cases) ---
{
  const rng = mulberry32(0x1337BEEF), alpha = [...'abcxyzABC019 -_/.:éÉñüÅøØłŁđĐßæÆ']
  const randStr = (lo, hi) => Array.from({ length: lo + Math.floor(rng() * (hi - lo + 1)) }, () => alpha[Math.floor(rng() * alpha.length)]).join('')
  const isSubseq = (t, p) => { let pi = 0; for (let ti = 0; ti < t.length && pi < p.length; ti++) if (t.charCodeAt(ti) === p.charCodeAt(pi)) pi++; return pi === p.length }

  for (let i = 0; i < 1000; i++) {
    const t = randStr(0, 20), p = randStr(0, 6), folded = fm.foldDiacritics(t)
    if ((fm.fuzzyMatch(t, p) >= 0) !== isSubseq(folded.toLowerCase(), fm.foldDiacritics(p).toLowerCase())) fail('FuzzyMatch subsequence-iff', `case=${i}`)
    if (fm.foldDiacritics(folded) !== folded || folded.length !== t.length) fail('foldDiacritics idempotence/1:1 length', `case=${i}`)
  }
  pass('FuzzyMatch subsequence-iff, foldDiacritics idempotence & 1:1 length verified over 1000 cases')

  const words = ['foo', 'bar', 'baz', 'qux', 'a', 'ab', 'bc', 'ca', 'é', 'Ø']
  for (let i = 0; i < 500; i++) {
    const t = randStr(1, 24), q = Array.from({ length: 1 + Math.floor(rng() * 4) }, () => words[Math.floor(rng() * words.length)]).join(' '), dupQ = q + '   ' + q.toUpperCase()
    if (JSON.stringify(fm.uniqueTerms(q)) !== JSON.stringify(fm.uniqueTerms(dupQ)) || fm.fuzzyMatchTerms(t, q) !== fm.fuzzyMatchTerms(t, dupQ)) fail('uniqueTerms/fuzzyMatchTerms dedup', `case=${i}`)
  }
  pass('FuzzyMatch uniqueTerms & fuzzyMatchTerms deduplication verified over 500 cases')
}

// --- 4. Frecency.js Closed-Form Mathematical Equivalence Oracle (500 timelines) ---
{
  const rng = mulberry32(0xC0FFEE42)
  for (let i = 0; i < 500; i++) {
    const times = Array.from({ length: 1 + Math.floor(rng() * 30) }, () => T0 + Math.floor(rng() * 60 * DAY)).sort((a, b) => a - b)
    const T = times[times.length - 1] + Math.floor(rng() * 14 * DAY)
    const st = times.reduce((s, ts) => frecency.recordUse(s, 'app:oracle.desktop', ts), frecency.emptyState())
    const got = frecency.decayedScore(st, 'app:oracle.desktop', T)
    const closed = times.reduce((sum, ts) => sum + Math.pow(2, -(T - ts) / frecency.HALF_LIFE_SECONDS), 0)
    if (Math.abs(got - closed) > 1e-9) fail('Frecency closed-form oracle', `case=${i} got=${got} exp=${closed}`)

    const stMore = frecency.recordUse(st, 'app:oracle.desktop', T)
    if (!(frecency.decayedScore(stMore, 'app:oracle.desktop', T) > got)) fail('Frecency frequency monotonicity', `case=${i}`)

    const tLate = T0 + 1 + Math.floor(rng() * 30 * DAY), tQuery = tLate + Math.floor(rng() * 10 * DAY)
    if (!(frecency.decayedScore(frecency.recordUse(frecency.emptyState(), 'app:r', tLate), 'app:r', tQuery) > frecency.decayedScore(frecency.recordUse(frecency.emptyState(), 'app:r', T0), 'app:r', tQuery))) fail('Frecency recency monotonicity', `case=${i}`)

    const maxB = 100 + Math.floor(rng() * 5000), b1 = frecency.boost(st, 'app:oracle.desktop', T, maxB), b2 = frecency.boost(stMore, 'app:oracle.desktop', T, maxB)
    if (!(b1 >= 0 && b1 <= maxB && b2 >= b1 && b2 <= maxB)) fail('Frecency boost bounds', `case=${i}`)

    const rt = frecency.parseState(frecency.serializeState(st)), keys = Object.keys(rt.entries)
    if (JSON.stringify(rt) !== JSON.stringify(st) || keys.length > frecency.MAX_ENTRIES || keys.some(k => !Number.isFinite(rt.entries[k].score) || rt.entries[k].score < frecency.MIN_SCORE)) fail('Frecency round-trip/invariants', `case=${i}`)
  }
  pass('Frecency closed-form oracle, monotonicity, boost bounds & serialization verified over 500 timelines')
}

// --- 5. AppSearch.js All-10-Tier & Empty-Query Property Tests (500 + 200 cases) ---
{
  const rng = mulberry32(0xA995EA12)
  const rc = (chars, lo, hi) => Array.from({ length: lo + Math.floor(rng() * (hi - lo + 1)) }, () => chars[Math.floor(rng() * chars.length)]).join('')
  const rf = (lo, hi) => rc('acdefghijklmnpqrtuvwxy0123456789 ', lo, hi), rid = (lo, hi) => rc('acdefghijklmnpqrtuvwxy0123456789-', lo, hi)

  const needle = 'ob sz'
  for (let i = 0; i < 500; i++) {
    const fCount = Math.min(Math.floor(rng() * 1001), 60)
    const tiers = [
      { name: 'OB SZ', id: 'exact.desktop' },
      { name: 'ob sz' + rf(1, 95), id: 'prefix.desktop' },
      { name: rf(5, 40), id: 'ob sz' + rid(1, 40) + '.desktop' },
      { name: rf(1, 50) + 'ob sz' + rf(1, 45), id: 'name-mid.desktop' },
      { name: rf(1, 10) + 'o' + rf(1, 8) + 'b ' + rf(1, 8) + 's' + rf(1, 8) + 'z' + rf(1, 8), id: 'name-fm.desktop' },
      { name: rf(5, 40), id: rid(1, 20) + 'ob sz' + rid(1, 20) + '.desktop' },
      { name: rf(5, 40), id: rid(1, 8) + 'o' + rid(1, 8) + 'b' + rid(1, 8) + 's' + rid(1, 8) + 'z.desktop' },
      { name: rf(5, 40), id: 'meta.desktop', genericName: rf(1, 10) + 'ob sz' + rf(1, 10) },
      { name: rf(5, 40), id: 'cmnt.desktop', comment: rf(0, 30) + ' ob sz ' + rf(0, 30) },
      { name: rf(1, 15) + 'ob' + rf(1, 15), id: 'fall.desktop', comment: rf(1, 15) + ' sz ' + rf(1, 15) }
    ]
    for (let t = 0; t < tiers.length - 1; t++) {
      const sHi = search.fuzzyScore(tiers[t], needle, { frecency: frecency.emptyState(), now: T0 + 100 })
      const sLo = search.fuzzyScore(tiers[t + 1], needle, { frecency: recordN(frecency.emptyState(), `app:${tiers[t + 1].id}`, fCount), now: T0 + 100 })
      if (!(sHi > sLo && sLo > 0)) fail(`AppSearch tier ${t} > ${t + 1}`, `case=${i} hi=${sHi} lo=${sLo}`)
    }
  }
  pass('AppSearch all-10-tier invariants verified over 500 random cases')

  for (let i = 0; i < 200; i++) {
    const apps = []
    let fState = frecency.emptyState()
    for (let j = 0; j < 3 + Math.floor(rng() * 12); j++) {
      const id = `app-${j}.desktop`
      apps.push({ name: rf(1, 10).trim() || `App${j}`, id })
      fState = recordN(fState, `app:${id}`, Math.floor(rng() * 10))
    }
    const result = search.sortedEntries(apps, '', null, { frecency: fState, now: T0 + 20 })
    for (let j = 1; j < result.length; j++) if (result[j - 1].entry.name.toLowerCase() > result[j].entry.name.toLowerCase()) fail('AppSearch empty-query alphabetical', `case=${i}`)
  }
  pass('AppSearch empty-query alphabetical invariant verified over 200 random frecency states')
}
JS

require_quickshell "launcher history lifecycle"
qml_fixture_scratch
state_dir="$QML_FIXTURE_TMP/home/.local/state/omarchy"
history="$state_dir/launcher-frecency.json"

run_app_search_qml() { rm -rf "$QML_FIXTURE_TMP/app-search"; OMARCHY_APP_SEARCH_MODE="$1" run_qml_fixture app-search "$2" Ui Commons services; }
stop_app_search_qml() { timeout 10 quickshell kill --pid "$QML_FIXTURE_PID"; wait "$QML_FIXTURE_PID"; QML_FIXTURE_PID=""; }

run_app_search_qml opt-out "startup frecency opt-out avoids history IO"
stop_app_search_qml
[[ ! -e $state_dir ]] || fail "startup frecency opt-out does not create state dir" "$(ls -la "$state_dir")"
pass "startup frecency opt-out does not create state dir"

mkdir -p "$state_dir"
printf '{"version":1,"entries":{"app:existing.desktop":{"score":5,"lastUsed":%s}}}\n' "$(date +%s)" >"$history"
chmod 644 "$history"
run_app_search_qml enable "enabling frecency at runtime loads existing history and records new usage"
stop_app_search_qml
[[ $(stat -c %a "$history") == 600 ]] || fail "launcher history is private after saving" "$(stat -c %a "$history")"
pass "launcher history is private after saving"
jq -e '.entries["app:existing.desktop"].score >= 4 and .entries["app:enabled.desktop"].score == 1 and .entries["app:ignored.desktop"] == null' "$history" >/dev/null ||
  fail "runtime-enabled frecency persists merged history" "$(cat "$history")"
pass "runtime-enabled frecency persists merged history"

# The fixture temporarily puts a directory in the file's place after loading.
rm -f "$history"
run_app_search_qml retry "the launcher encounters a real save failure"
# A missing file tells the running shell to clear history. Swap it back atomically.
mv -T --exchange -- "$history.saved" "$history"
rmdir "$history.saved"
stop_app_search_qml
[[ $(stat -c %a "$history") == 600 ]] || fail "new launcher history is private" "$(stat -c %a "$history")"
pass "new launcher history is private"
jq -e '.entries["app:firefox"].score == 1' "$history" >/dev/null ||
  fail "shutdown retries the failed save without another launch" "$(cat "$QML_FIXTURE_LOG")"
pass "shutdown retries the failed save without another launch"

run_app_search_qml clear "remove the history during a session and choose another app"
stop_app_search_qml
[[ $(stat -c %a "$history") == 600 ]] && jq -e '(.entries | keys) == ["app:after"]' "$history" >/dev/null ||
  fail "a cleared history starts fresh and private" "$(stat -c %a "$history") $(cat "$history")"
pass "a cleared history starts fresh and private"

mv "$history" "$history.target"
chmod 644 "$history.target"
ln -s "$history.target" "$history"
run_app_search_qml blocked "a symlink cannot redirect launch history"
stop_app_search_qml
[[ -L $history && $(stat -c %a "$history.target") == 644 ]] || fail "history startup leaves the link and its target alone"
pass "history startup leaves the link and its target alone"

mv "$state_dir" "$state_dir.saved"
touch "$state_dir"
run_app_search_qml blocked "an unavailable state directory does not start a history read"
stop_app_search_qml
