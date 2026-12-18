#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const emojiSearch = requireFromRoot('shell/plugins/emojis/EmojiSearch.js')

const catalog = [
  { e: '😀', k: 'grinning face' },
  { e: '🔥', k: 'fire flame' },
  { e: '👍', k: 'thumbs up' },
  { e: '🎉', k: 'party popper' },
  { e: '🚀', k: 'rocket' },
  { e: '❤️', k: 'red heart' },
  { e: '🤔', k: 'thinking face' },
  { e: '😎', k: 'sunglasses' },
  { e: '✨', k: 'sparkles' },
  { e: '🙏', k: 'folded hands' }
]

assertDeepEqual(
  emojiSearch.parseFavorites(''),
  { ok: true, items: [] },
  'parseFavorites treats empty text as an empty writable list'
)

assertDeepEqual(
  emojiSearch.parseFavorites(JSON.stringify(['🔥', ' 👍 ', '', 42, null, '🔥', '🎉'])),
  { ok: true, items: ['🔥', '👍', '🎉'] },
  'parseFavorites trims, deduplicates, and drops non-string or empty entries'
)

assertDeepEqual(
  emojiSearch.parseFavorites('{ broken json'),
  { ok: false, items: [] },
  'parseFavorites marks malformed JSON as not writable'
)

assertDeepEqual(
  emojiSearch.parseFavorites('{"favorites":["🔥"]}'),
  { ok: false, items: [] },
  'parseFavorites marks non-array JSON as not writable'
)

assertDeepEqual(
  emojiSearch.recordFavorite(['👍', '🎉'], '🔥', 16),
  ['🔥', '👍', '🎉'],
  'recordFavorite prepends newly picked emojis'
)

assertDeepEqual(
  emojiSearch.recordFavorite(['🔥', '👍', '🎉'], '🎉', 16),
  ['🎉', '🔥', '👍'],
  'recordFavorite bumps an existing favorite to the front without duplicating'
)

assertDeepEqual(
  emojiSearch.recordFavorite(['🔥', '👍', '🎉'], '🚀', 3),
  ['🚀', '🔥', '👍'],
  'recordFavorite enforces the favorites cap'
)

assertDeepEqual(
  emojiSearch.recordFavorite(['🔥'], '👍', 0),
  [],
  'recordFavorite supports a zero cap'
)

const originalFavorites = ['🔥', '👍', '🎉']
assertDeepEqual(
  emojiSearch.removeFavorite(originalFavorites, '👍'),
  ['🔥', '🎉'],
  'removeFavorite removes the requested emoji'
)

assertDeepEqual(
  originalFavorites,
  ['🔥', '👍', '🎉'],
  'removeFavorite does not mutate its input'
)

assertDeepEqual(
  emojiSearch.removeFavorite(originalFavorites, '🚀'),
  ['🔥', '👍', '🎉'],
  'removeFavorite leaves the list unchanged when the emoji is absent'
)

assertDeepEqual(
  emojiSearch.resolveFavorites(catalog, ['🎉', '🦄', '🔥', '🎉']).map((item) => item.e),
  ['🎉', '🔥'],
  'resolveFavorites preserves favorite order and skips emojis absent from the catalog'
)

assertDeepEqual(
  emojiSearch.resolveFavorites([], ['🔥']),
  [],
  'resolveFavorites returns an empty list before the catalog loads'
)

assertEqual(
  emojiSearch.moveRow(1, 1, 3, 10, 8),
  4,
  'moveRow steps down from a short favorites row into the same catalog column'
)

assertEqual(
  emojiSearch.moveRow(7, -1, 3, 10, 8),
  2,
  'moveRow steps up from a wide catalog column to the last item of a short favorites row'
)

assertEqual(
  emojiSearch.moveRow(5, 1, 10, 10, 8),
  9,
  'moveRow clamps within a partial second favorites row'
)

assertEqual(
  emojiSearch.moveRow(9, 1, 10, 10, 8),
  11,
  'moveRow steps from the second favorites row into the matching catalog column'
)

assertEqual(
  emojiSearch.moveRow(0, -1, 3, 10, 8),
  0,
  'moveRow clamps at the top row'
)

assertEqual(
  emojiSearch.moveRow(10, 5, 3, 10, 8),
  12,
  'moveRow clamps at the bottom row'
)

assertEqual(
  emojiSearch.moveRow(1, 1, 0, 10, 8),
  9,
  'moveRow works with no favorites section'
)

// Exercise Emojis.qml's own persistence and removal functions to guard against
// async-load overwrites and off-by-one selection after deleting a favorite.
const qmlSource = fs.readFileSync(path.join(root, 'shell/plugins/emojis/Emojis.qml'), 'utf8')
function extractMethod(name) {
  const start = qmlSource.indexOf(`  function ${name}(`)
  assert(start >= 0, `Emojis.qml defines ${name}`)
  let depth = 0
  let started = false
  for (let i = start; i < qmlSource.length; i++) {
    if (qmlSource[i] === '{') { depth++; started = true }
    else if (qmlSource[i] === '}') {
      depth--
      if (started && depth === 0) return qmlSource.slice(start, i + 1)
    }
  }
  throw new Error(`unterminated function ${name}`)
}

const methodNames = ['open', 'finishDismiss', 'dismiss', 'loadFavorites', 'handleFavoritesLoadFailed', 'saveFavorites', 'recordFavorite', 'removeFavoriteAt', 'ensureSelectionVisible', 'rebuildDisplay']
const harnessCode = methodNames
  .map((m) => extractMethod(m).replace(/^  function /, 'root.').replace(/\(/, ' = function('))
  .join('\n')

function makeHarness() {
  const writes = []
  const hides = []
  const grid = {
    contentY: 0,
    originY: 0,
    height: 400,
    contentHeight: 800,
    headerItem: { favoritesGridY: 24 },
    positionViewAtIndex: () => {}
  }
  const rootObj = {
    opened: true,
    filterText: '',
    selectedIndex: 0,
    cursorActive: true,
    columns: 8,
    cellHeight: 44,
    emojis: catalog,
    emojisLoaded: true,
    filteredEmojis: catalog,
    favorites: [],
    favoriteEmojis: [],
    favoritesLoaded: false,
    favoritesWritable: false,
    savingFavorites: false,
    pendingDismiss: false,
    pendingFavorites: [],
    favoritesLimit: 16,
    manifest: { id: 'omarchy.emojis' },
    shell: { hide: (id) => hides.push(id) },
    get showFavorites() { return this.filterText.trim().length === 0 && this.favoriteEmojis.length > 0 },
    get favoriteCount() { return this.showFavorites ? this.favoriteEmojis.length : 0 },
    get totalCount() { return this.favoriteCount + this.filteredEmojis.length }
  }
  const ctx = {
    root: rootObj,
    EmojiSearch: emojiSearch,
    FileViewError: { FileNotFound: 2, PermissionDenied: 3 },
    GridView: { Contain: 0 },
    favoritesFile: { setText: (text) => writes.push(text) },
    keyCatcher: { forceActiveFocus: () => {} },
    pointerGate: { reset: () => {} },
    resultGrid: grid,
    Util: {
      clampContentY: (flick, y) => {
        const bottom = flick.originY + Math.max(0, flick.contentHeight - flick.height)
        flick.contentY = Math.max(flick.originY, Math.min(bottom, y))
      }
    },
    Qt: { callLater: (fn) => fn() },
    console: { warn: () => {} }
  }
  vm.runInNewContext(harnessCode, ctx)
  return { root: rootObj, grid, writes, hides }
}

// Picking an emoji before the initial read lands must merge with disk favorites
// rather than overwriting them with a single-item list.
{
  const h = makeHarness()
  h.root.recordFavorite('🚀')
  assertEqual(h.writes.length, 0, 'recordFavorite does not write before favorites load')
  h.root.loadFavorites(JSON.stringify(['🔥', '👍']))
  assertDeepEqual(h.root.favorites, ['🚀', '🔥', '👍'], 'queued picks merge onto loaded favorites')
  assertEqual(h.writes.length, 1, 'merged favorites are saved once after load')
  assertDeepEqual(JSON.parse(h.writes[0]), ['🚀', '🔥', '👍'], 'saved JSON preserves disk favorites plus queued pick')
}

// Malformed JSON on disk is never overwritten.
{
  const h = makeHarness()
  h.root.loadFavorites('{ not valid json')
  h.root.recordFavorite('🔥')
  assertEqual(h.writes.length, 0, 'corrupt favorites file is never overwritten')
}

// Disk favorites exceeding favoritesLimit are capped on load so memory and disk never diverge.
{
  const h = makeHarness()
  h.root.favoritesLimit = 3
  h.root.loadFavorites(JSON.stringify(['🔥', '👍', '🎉', '🚀', '😎']))
  assertDeepEqual(h.root.favorites, ['🔥', '👍', '🎉'], 'loadFavorites caps loaded favorites to favoritesLimit')
}

// A non-FileNotFound load error drains pending picks in memory without overwriting the file;
// FileNotFound allows first-run saves.
{
  const h = makeHarness()
  h.root.recordFavorite('🚀')
  h.root.handleFavoritesLoadFailed(3)
  h.root.recordFavorite('🔥')
  assertDeepEqual(h.root.favorites, ['🔥', '🚀'], 'unreadable favorites file keeps in-session picks in memory')
  assertEqual(h.writes.length, 0, 'unreadable favorites file is never overwritten')

  const fresh = makeHarness()
  fresh.root.handleFavoritesLoadFailed(2)
  fresh.root.recordFavorite('🔥')
  assertDeepEqual(JSON.parse(fresh.writes[0]), ['🔥'], 'missing favorites file on first run can be created')
}

// Removing a favorite persists the updated list and keeps selection sensible across sections.
{
  const h = makeHarness()
  h.root.loadFavorites(JSON.stringify(['🔥', '👍', '🎉', '🚀']))
  h.root.selectedIndex = 6
  h.root.removeFavoriteAt(0)
  assertEqual(h.root.selectedIndex, 5, 'removing a favorite while cursor is in the catalog keeps the same catalog emoji selected')

  h.root.selectedIndex = 2
  h.root.removeFavoriteAt(0)
  assertEqual(h.root.selectedIndex, 1, 'removing an earlier favorite keeps cursor on the same active favorite')

  h.root.selectedIndex = 1
  h.root.removeFavoriteAt(1)
  assertDeepEqual(h.root.favorites, ['🎉'], 'removeFavoriteAt drops the chosen emoji')
  assertDeepEqual(JSON.parse(h.writes[2]), ['🎉'], 'removeFavoriteAt saves the updated favorites')
  assertEqual(h.root.selectedIndex, 0, 'removing the last favorite keeps selection on the new last favorite')

  h.root.removeFavoriteAt(0)
  assertDeepEqual(h.root.favorites, [], 'removing every favorite leaves an empty list')
  assertEqual(h.root.selectedIndex, 0, 'removing the final favorite resets selection to the first catalog emoji')
}

// Early pick + dismiss keeps the overlay alive until load and save complete,
// while hiding the visual overlay immediately.
{
  const h = makeHarness()
  h.root.recordFavorite('🚀')
  h.root.dismiss()
  assertEqual(h.root.opened, false, 'dismiss closes the visible overlay immediately')
  assertEqual(h.hides.length, 0, 'host unload waits while an early pick is queued')

  h.root.loadFavorites(JSON.stringify(['🔥', '👍']))
  assertEqual(h.writes.length, 1, 'queued pick flushes to disk once favorites load')
  assertEqual(h.hides.length, 0, 'host unload waits until the async FileView save finishes')

  h.root.savingFavorites = false
  h.root.finishDismiss()
  assertDeepEqual(h.hides, ['omarchy.emojis'], 'host unloads the overlay after the save finishes')
}

// Re-opening while a save is in flight cancels the pending unload.
{
  const h = makeHarness()
  h.root.loadFavorites(JSON.stringify(['🔥']))
  h.root.recordFavorite('🚀')
  h.root.dismiss()
  assertEqual(h.hides.length, 0, 'host unload waits during save')
  h.root.open('{}')
  h.root.savingFavorites = false
  h.root.finishDismiss()
  assertEqual(h.hides.length, 0, 're-opening cancels a pending unload')
}

// Lower favorite rows scroll into view on short/scaled viewports instead of staying pinned at originY.
{
  const h = makeHarness()
  h.root.columns = 2
  h.root.cellHeight = 44
  h.grid.originY = -180
  h.grid.contentY = -180
  h.grid.height = 90
  h.grid.contentHeight = 500
  h.root.loadFavorites(JSON.stringify(['😀', '🔥', '👍', '🎉', '🚀', '😎']))
  h.root.selectedIndex = 4
  h.root.ensureSelectionVisible()
  assertEqual(h.grid.contentY, -114, 'selecting a lower favorite row scrolls it into view')

  h.root.selectedIndex = 0
  h.root.ensureSelectionVisible()
  assertEqual(h.grid.contentY, -180, 'selecting the top favorite row reveals the Favorites heading')
}
JS

require_quickshell "emoji picker scroll and pointer gate test"

run_qml_fixture emojis-scroll "emoji picker wheel scrolls by rows and gates hover under a stationary pointer" Ui Commons
run_qml_fixture emojis-favorites "emoji picker persists favorites, scrolls Favorites into view after clearing filter, and removes items" Ui Commons
