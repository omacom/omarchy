#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const picker = requireFromRoot('shell/plugins/image-picker/ImagePickerModel.js')

assertEqual(picker.nameForPath('/themes/nord-river.png'), 'nord-river', 'image picker strips directory and extension')
assertEqual(picker.labelForPath('/themes/nord_river.png'), 'Nord River', 'image picker builds display labels')
assertEqual(picker.labelForPath('/themes/forêt-d\'été.png'), 'Forêt D\'été', 'image picker capitalizes only the start of a word')
assertEqual(picker.labelForPath('/themes/nord-(river).png'), 'Nord (River)', 'image picker capitalizes a word in brackets')
assertEqual(picker.labelForPath('/themes/omac-os-x.png'), 'Omac OS X', 'image picker writes OS in capitals')
assertEqual(picker.labelForPath('/themes/omarchy-xp.png'), 'Omarchy XP', 'image picker writes XP in capitals')

const rows = [
  '/themes/a/nord-river.png\t/cache/nord-river.jpg',
  '/themes/b/nord-river.png\t/cache/duplicate.jpg',
  '/themes/a/gruvbox-dark.jpeg',
  '',
  '\t/cache/no-path.jpg',
  '/themes/a/plain'
].join('\n')

const images = picker.loadRows(rows)
assertDeepEqual(
  images,
  [
    { filePath: '/themes/a/nord-river.png', fileName: 'nord-river.png', thumbnailPath: '/cache/nord-river.jpg' },
    { filePath: '/themes/a/gruvbox-dark.jpeg', fileName: 'gruvbox-dark.jpeg', thumbnailPath: '/themes/a/gruvbox-dark.jpeg' },
    { filePath: '/themes/a/plain', fileName: 'plain', thumbnailPath: '/themes/a/plain' }
  ],
  'image picker parses rows and dedupes by file name'
)

assert(picker.itemMatches(images, 0, 'river'), 'image picker matches file names')
assert(picker.itemMatches(images, 1, 'Gruvbox Dark'), 'image picker matches labels case-insensitively')
assert(!picker.itemMatches(images, 2, 'river'), 'image picker rejects non-matching filters')
assertEqual(picker.firstMatchingIndex(images, 'plain'), 2, 'image picker finds first matching index')
assertEqual(picker.indexForSelectedImage(images, '/themes/a/gruvbox-dark.jpeg'), 1, 'image picker finds selected image')
assertEqual(picker.indexForSelectedImage(images, '/missing.png'), 0, 'image picker defaults selected image to first row')

assertEqual(picker.filteredPosition(images, 2, 'dark'), 1, 'image picker computes filtered position')
assertEqual(picker.selectedFilteredPosition(images, 2, 'dark'), 0, 'image picker selected filtered position falls back when selected is hidden')
assertEqual(picker.nextSelectedIndexForFilter(images, 0, 'dark'), 1, 'image picker moves selection to first match when filter hides current item')

class WindowModel {
  constructor() { this.items = []; this.insertions = 0 }
  get count() { return this.items.length }
  get(i) { return this.items[i] }
  remove(i) { this.items.splice(i, 1) }
  insert(i, item) { this.items.splice(i, 0, { ...item }); this.insertions++ }
  move(from, to) { this.items.splice(to, 0, this.items.splice(from, 1)[0]) }
  setProperty(i, key, value) { this.items[i][key] = value }
}

for (const count of [0, 1, 200, 530, 10000]) {
  const collection = Array.from({ length: count }, (_, i) => ({ filePath: `/themes/theme-${i}.png` }))
  const indices = picker.matchingIndices(collection, '')
  const model = new WindowModel()
  for (const selected of [0, Math.min(1, count - 1), Math.floor(count / 2), count - 1]) {
    const window = picker.visibleWindow(indices, selected, 16)
    picker.syncWindow(model, window)
    assertDeepEqual(model.items, window, `carousel window reconciles ${count} images at ${selected}`)
    assert(model.count <= 33, `carousel bounds delegates for ${count} images`)
    if (count) assert(window.some(item => item.imageIndex === selected && item.relativeIndex === 0), `carousel includes selection in ${count} images`)
  }
  const matches = picker.matchingIndices(collection, 'theme-19')
  picker.syncWindow(model, picker.visibleWindow(matches, matches[0], 16))
  assert(model.items.every(item => collection[item.imageIndex].filePath.includes('theme-19')), `carousel filters ${count} images`)
  picker.syncWindow(model, picker.visibleWindow([], 0, 16))
  assertEqual(model.count, 0, `carousel clears ${count} images when there are no matches`)
}

const windowModel = new WindowModel()
const allIndices = Array.from({ length: 200 }, (_, i) => i)
picker.syncWindow(windowModel, picker.visibleWindow(allIndices, 100, 16))
const retained = windowModel.get(17)
picker.syncWindow(windowModel, picker.visibleWindow(allIndices, 101, 16))
assertEqual(windowModel.get(16), retained, 'carousel retains overlapping delegates when navigating')
assertEqual(windowModel.insertions, 34, 'carousel creates only one new delegate for an adjacent selection')
for (const radius of [1, 8, 16]) {
  assertEqual(picker.visibleWindow(allIndices, 100, radius).length, radius * 2 + 1, `carousel scales its window to radius ${radius}`)
}

const imagePickerQml = fs.readFileSync(path.join(root, 'shell/plugins/image-picker/ImagePicker.qml'), 'utf8')
// Exercise the actual QML refresh handler: model-only filtering tests cannot
// catch a row refresh selecting an image outside the active filter.
const refreshHandler = imagePickerQml.match(/function loadRows\(rows, reveal\) \{[\s\S]*?\n  \}/)[0]
const refreshRoot = {
  filterText: 'dark',
  selectedImage: '/themes/removed-dark.png',
  requestSerial: 1,
  indexForSelectedImage(images) { return picker.indexForSelectedImage(images, this.selectedImage) },
  enableNeighborsWhenReady() {},
  revealWhenSettled() {},
  ensureMatchingSelection() {}
}
const refreshContext = {
  root: refreshRoot,
  ImagePickerModel: picker,
  Qt: { callLater(callback) { callback() } }
}
require('vm').runInNewContext(`${refreshHandler}; loadRows`, refreshContext)
const refreshRows = '/themes/light.png\n/themes/remaining-dark.png\n/themes/other-dark.png'
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, 1, 'filtered refresh selects a visible row after the selected theme is removed')
assert(picker.visibleWindow(picker.matchingIndices(refreshRoot.imageArray, 'dark'), refreshRoot.selectedIndex, 8)
  .some(item => item.imageIndex === refreshRoot.selectedIndex), 'filtered refresh has a selected delegate to start preview loading')
refreshRoot.selectedImage = '/themes/other-dark.png'
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, 2, 'filtered refresh preserves a selected theme that still matches')
refreshRoot.selectedImage = '/themes/light.png'
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, 1, 'filtered refresh moves a hidden selection to the first match')
refreshRoot.filterText = 'missing'
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, -1, 'filtered refresh leaves no selection when nothing matches')
refreshRoot.filterText = ''
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, 0, 'unfiltered refresh retains its first-row fallback')
refreshContext.loadRows('', false)
assertEqual(refreshRoot.selectedIndex, -1, 'empty refresh has no selected image')

const sourceWidth = imagePickerQml.match(/sourceSize\.width: ([^\n]+)/)[1]
const sourceHeight = imagePickerQml.match(/sourceSize\.height: ([^\n]+)/)[1]
const decodeSize = new Function('root', 'Screen', `return [${sourceWidth}, ${sourceHeight}]`)
for (const [scale, expected] of [
  [1, [768, 475]],
  [1.25, [960, 594]],
  [1.5, [1152, 713]],
  [2, [1536, 950]]
]) {
  assertDeepEqual(
    decodeSize({ expandedWidth: 768, expandedHeight: 475 }, { devicePixelRatio: scale }),
    expected,
    `image picker decodes enough physical pixels at ${scale}x display scale`
  )
}

// Run the QML reveal guards themselves, the way the loadRows handler above
// runs, against mocked delegates in each state the gate must decide.
const revealFns = [
  imagePickerQml.match(/function allPreviewsSettled\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function settleReveal\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function maybeReveal\(\) \{[\s\S]*?\n  \}/)[0]
].join('\n')
function revealContext(settledFlags, frames) {
  const ctx = {
    opened: true,
    imagesLoaded: true,
    layoutSettled: false,
    renderedFrames: frames,
    imageArray: settledFlags.map(() => ({})),
    focused: 0,
    Qt: { callLater(callback) { callback() } }
  }
  const items = settledFlags.map(previewSettled => ({ previewSettled }))
  ctx.imageCards = { count: items.length, itemAt(i) { return items[i] } }
  ctx.focusPicker = () => { ctx.focused += 1 }
  ctx.root = ctx
  require('vm').runInNewContext(revealFns, ctx)
  return ctx
}
let reveal = revealContext([true, true], 2)
reveal.maybeReveal()
assert(reveal.layoutSettled && reveal.focused === 1, 'reveal settles and focuses once every preview is settled and frames presented')
reveal = revealContext([true, false], 2)
reveal.maybeReveal()
assert(!reveal.layoutSettled, 'an unsettled preview holds the reveal')
reveal = revealContext([true, true], 1)
reveal.maybeReveal()
assert(!reveal.layoutSettled, 'reveal waits for presented frames')
reveal = revealContext([], 2)
reveal.maybeReveal()
assert(!reveal.layoutSettled, 'reveal waits while no cards are rendered')
reveal = revealContext([false], 0)
reveal.settleReveal()
assert(reveal.layoutSettled, 'fallback settle reveals despite a stalled preview')
reveal = revealContext([true], 2)
reveal.opened = false
reveal.settleReveal()
assert(!reveal.layoutSettled, 'settle does nothing once the picker is closed')

assertEqual(typeof picker.parseThemeNames, 'function', 'image picker model parses extra theme listings')
assertDeepEqual(picker.parseThemeNames('fjord\ngiants\n\nspace\n'), ['fjord', 'giants', 'space'], 'image picker parses extra theme names one per line')
assertDeepEqual(picker.parseThemeNames(''), [], 'image picker parses an empty extra theme listing')
assert(picker.canDeleteTheme('fjord', ['fjord', 'giants']), 'an extra theme can be deleted from the picker')
assert(!picker.canDeleteTheme('nord', ['fjord', 'giants']), 'a stock theme cannot be deleted from the picker')
assert(!picker.canDeleteTheme('', ['fjord']), 'no selection cannot be deleted from the picker')
assert(!picker.canDeleteTheme('fjord', []), 'nothing can be deleted before extra themes are known')
assert(!picker.canDeleteTheme('nord', ['nord', 'fjord'], ['nord']), 'a user override of a stock theme is not deleted from the picker')
assert(picker.canDeleteTheme('fjord', ['fjord'], ['nord']), 'an extra theme beside the stock list can be deleted from the picker')

// Run the delete flow itself against a mocked selection and remove process.
const deleteFns = [
  imagePickerQml.match(/function selectedThemeName\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function canDeleteSelectedTheme\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function requestDeleteSelectedTheme\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function cancelDeleteTheme\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function confirmDeleteTheme\(\) \{[\s\S]*?\n  \}/)[0]
].join('\n')
function deleteContext(path, extras, inThemeMode, inThemeDeleteMode = false) {
  const ctx = {
    themeMode: inThemeMode,
    themeDeleteMode: inThemeDeleteMode,
    extraThemeNames: extras,
    stockThemeNames: [],
    stockThemesKnown: true,
    awaitingDeleteRefresh: false,
    pendingDeleteTheme: '',
    deleteSelectionPath: '',
    deleteConfirmOpen: false,
    imageArray: [{ filePath: path }],
    get matchingImageIndices() { return picker.matchingIndices(this.imageArray, this.filterText) },
    selectedIndex: 0,
    filterText: '', group: '',
    deleteThemeProc: { running: false, command: [] },
    deleteConfirm: { selectedIndex: 0 },
    ImagePickerModel: picker,
    nameForPath: picker.nameForPath,
    currentPath() { return path }
  }
  ctx.root = ctx
  require('vm').runInNewContext(deleteFns, ctx)
  return ctx
}
let deletion = deleteContext('/cache/previews/fjord.jpg', ['fjord', 'giants'], true)
deletion.requestDeleteSelectedTheme()
assert(deletion.deleteConfirmOpen && deletion.pendingDeleteTheme === 'fjord', 'Delete asks to confirm the selected extra theme')
deletion.cancelDeleteTheme()
assert(!deletion.deleteConfirmOpen && deletion.pendingDeleteTheme === '' && deletion.deleteThemeProc.command.length === 0, 'canceling deletion removes nothing')
deletion.requestDeleteSelectedTheme()
deletion.confirmDeleteTheme()
assertDeepEqual(deletion.deleteThemeProc.command, ['omarchy-theme-remove', 'fjord'], 'confirming deletion removes exactly the selected theme')
assert(deletion.deleteThemeProc.running && !deletion.deleteConfirmOpen, 'confirming deletion runs the removal and closes the dialog')
deletion = deleteContext('/cache/previews/nord.png', ['fjord'], true)
deletion.requestDeleteSelectedTheme()
assert(!deletion.deleteConfirmOpen, 'Delete does nothing on a stock theme')
deletion = deleteContext('/cache/previews/fjord.jpg', ['fjord'], false)
deletion.requestDeleteSelectedTheme()
assert(!deletion.deleteConfirmOpen, 'Delete does nothing in the background picker')
deletion = deleteContext('/cache/previews/fjord.jpg', ['fjord'], true)
deletion.requestDeleteSelectedTheme()
deletion.deleteThemeProc.running = true
deletion.confirmDeleteTheme()
assertEqual(deletion.deleteThemeProc.command.length, 0, 'a second removal cannot start while one is running')

// omarchy-theme-switcher opens the generic picker with --theme-delete, which
// arrives as themeDelete and turns on deletion; no other generic open does.
const openFn = imagePickerQml.match(/function open\(payload\) \{[\s\S]*?\n  \}/)[0]
const openCtx = {
  themeDeleteMode: false, imageDirs: '', selectedImage: '', refreshed: 0,
  openSelector(dirs, rows) { openCtx.themeDeleteMode = false; openCtx.rows = rows },
  withMoreThemes(rows) { return rows + '\nmore:' },
  refreshExtraThemes() { openCtx.refreshed += 1 },
  refreshStockThemes() {}
}
require('vm').runInNewContext(openFn, openCtx)
openCtx.open(JSON.stringify({ imageRows: '/c/p/fjord.jpg', themeDelete: 'true' }))
assert(openCtx.themeDeleteMode && openCtx.refreshed === 1, 'a generic open with themeDelete allows deletion and lists the deletable themes')
assertEqual(openCtx.rows, '/c/p/fjord.jpg\nmore:', 'themes opened from a terminal end in the card for more')
openCtx.open(JSON.stringify({ imageRows: '/c/p/fjord.jpg', themeDelete: 'false' }))
assert(!openCtx.themeDeleteMode, 'a generic open without themeDelete never allows deletion')
assertEqual(openCtx.rows, '/c/p/fjord.jpg', 'other pictures have no card for more')
deletion = deleteContext('/cache/previews/fjord.jpg', ['fjord'], false, true)
deletion.requestDeleteSelectedTheme()
assert(deletion.deleteConfirmOpen && deletion.pendingDeleteTheme === 'fjord', 'Delete asks to confirm an extra theme in the theme switcher\'s generic picker')

assertEqual(typeof picker.replacementSelectionPath, 'function', 'image picker model finds where to land after a deletion')
const siblings = ['/p/alpha.png', '/p/bravo.png', '/p/charlie.png'].map(filePath => ({ filePath }))
assertEqual(picker.replacementSelectionPath(siblings, 1, ''), '/p/alpha.png', 'deleting a theme lands on the one before it')
assertEqual(picker.replacementSelectionPath(siblings, 2, ''), '/p/bravo.png', 'deleting the last theme lands on the one before it')
assertEqual(picker.replacementSelectionPath(siblings, 0, ''), '/p/bravo.png', 'deleting the first theme lands on the new first theme')
assertEqual(picker.replacementSelectionPath(siblings.slice(0, 1), 0, ''), '', 'deleting the only theme has nowhere to land')
assertEqual(picker.replacementSelectionPath(siblings, 9, ''), '', 'a stale selection has nowhere to land')
const mixed = ['/p/dark-a.png', '/p/light-b.png', '/p/dark-c.png', '/p/dark-d.png'].map(filePath => ({ filePath }))
assertEqual(picker.replacementSelectionPath(mixed, 2, 'dark'), '/p/dark-a.png', 'deleting a filtered theme lands on the previous match')
assertEqual(picker.replacementSelectionPath(mixed, 0, 'dark'), '/p/dark-c.png', 'deleting the first match lands on the next match')

function retentionContext(paths, selected, filter) {
  const ctx = deleteContext(paths[selected], paths.map(filePath => picker.nameForPath(filePath)), true)
  ctx.imageArray = paths.map(filePath => ({ filePath }))
  ctx.selectedIndex = selected
  ctx.filterText = filter
  ctx.deleteSelectionPath = ''
  return ctx
}
const trio = ['/p/alpha.png', '/p/bravo.png', '/p/charlie.png']
let retention = retentionContext(trio, 1, '')
retention.requestDeleteSelectedTheme()
retention.confirmDeleteTheme()
assertEqual(retention.deleteSelectionPath, '/p/alpha.png', 'confirming a deletion remembers the theme before it')
retention = retentionContext(trio, 0, '')
retention.requestDeleteSelectedTheme()
retention.confirmDeleteTheme()
assertEqual(retention.deleteSelectionPath, '/p/bravo.png', 'confirming the first theme remembers the one after it')
retention = retentionContext(trio, 1, '')
retention.requestDeleteSelectedTheme()
retention.currentPath = () => '/p/charlie.png'
retention.confirmDeleteTheme()
assertEqual(retention.deleteSelectionPath, '', 'no landing is remembered when the selection moved off the deleted theme')
assertDeepEqual(retention.deleteThemeProc.command, ['omarchy-theme-remove', 'bravo'], 'the confirmed theme is still the one removed')

const alternating = ['/p/alpha.png', '/p/bravo.png', '/p/charlie.png', '/p/delta.png', '/p/echo.png']
retention = retentionContext(alternating, 4, '')
Object.defineProperty(retention, 'matchingImageIndices', { value: [0, 2, 4] })
retention.requestDeleteSelectedTheme()
retention.confirmDeleteTheme()
assertEqual(retention.deleteSelectionPath, '/p/charlie.png', 'deleting a favourite skips hidden non-favourites and preserves the previous visible theme')
retention = retentionContext(alternating, 0, '')
Object.defineProperty(retention, 'matchingImageIndices', { value: [0, 2, 4] })
retention.requestDeleteSelectedTheme()
retention.confirmDeleteTheme()
assertEqual(retention.deleteSelectionPath, '/p/charlie.png', 'deleting the first favourite selects the next visible favourite')
assertEqual(picker.replacementSelectionPath(alternating.map(filePath => ({ filePath })), 2, '', '', [2]), '', 'deleting the only visible favourite does not select a hidden theme')

deletion = deleteContext('/cache/previews/nord.png', ['nord', 'fjord'], true)
deletion.stockThemeNames = ['nord']
deletion.requestDeleteSelectedTheme()
assert(!deletion.deleteConfirmOpen, 'Delete does nothing on a stock theme override')
deletion = deleteContext('/cache/previews/fjord.jpg', ['fjord'], true)
deletion.stockThemeNames = ['nord']
deletion.deleteThemeProc.running = true
deletion.requestDeleteSelectedTheme()
assert(!deletion.deleteConfirmOpen, 'Delete does not ask while a removal is running')

const refreshFn = imagePickerQml.match(/function refreshThemeRows\(\) \{[\s\S]*?\n  \}/)[0]
const refreshCtx = { themeRowsProc: { running: true, queued: false } }
require('vm').runInNewContext(refreshFn, refreshCtx)
refreshCtx.refreshThemeRows()
assert(refreshCtx.themeRowsProc.queued && refreshCtx.themeRowsProc.running, 'a refresh asked mid-refresh queues behind it')
refreshCtx.themeRowsProc.running = false
refreshCtx.themeRowsProc.queued = false
refreshCtx.refreshThemeRows()
assert(refreshCtx.themeRowsProc.running, 'a refresh asked while idle starts at once')

const updateFn = imagePickerQml.match(/function updateThemeRows\(rows\) \{[\s\S]*?\n  \}/)[0]
const updateCtx = {
  themeRows: 'old', themeOpenPending: false, themeMode: true, opened: true,
  deleteSelectionPath: '/p/alpha.png', selectedImage: '', imageRows: '', loaded: null,
  currentPath() { return '/p/bravo.png' },
  currentThemePreview() { return '' },
  openThemeRows() {},
  loadRows(rows, reveal) { updateCtx.loaded = [rows, reveal] }
}
require('vm').runInNewContext(updateFn, updateCtx)
updateCtx.updateThemeRows('new-rows')
assertEqual(updateCtx.selectedImage, '/p/alpha.png', 'a row refresh after deletion selects the remembered previous theme')
assertEqual(updateCtx.deleteSelectionPath, '', 'the remembered landing is spent by the refresh using it')
assertDeepEqual(updateCtx.loaded, ['new-rows', false], 'the refresh reloads rows without reopening the picker')
updateCtx.themeRows = 'new-rows'
updateCtx.loaded = null
updateCtx.updateThemeRows('new-rows')
assertEqual(updateCtx.selectedImage, '/p/alpha.png', 'an unchanged refresh leaves the selection alone')

deletion = deleteContext('/cache/previews/nord.png', ['nord', 'fjord'], true)
deletion.stockThemeNames = []
deletion.stockThemesKnown = false
deletion.requestDeleteSelectedTheme()
assert(!deletion.deleteConfirmOpen, 'Delete does nothing before stock themes are known')
deletion = deleteContext('/cache/previews/fjord.jpg', ['fjord'], true)
deletion.stockThemeNames = ['nord']
deletion.awaitingDeleteRefresh = true
deletion.requestDeleteSelectedTheme()
assert(!deletion.deleteConfirmOpen, 'Delete does not ask while the post-delete refresh is pending')

const applyFn = imagePickerQml.match(/function applySelected\(\) \{[\s\S]*?\n  \}/)[0]
function applyContext(awaiting, path = '/p/fjord.jpg') {
  const ctx = {
    themeMode: true, opened: true, awaitingDeleteRefresh: awaiting,
    deleteThemeProc: { running: false },
    currentPath() { return path },
    nameForPath: picker.nameForPath,
    ImagePickerModel: picker,
    cancel() { ctx.opened = false },
    shell: { summon(...call) { ctx.summoned = call } },
    Util: { execArgv(argv) { ctx.applied = argv } }
  }
  ctx.root = ctx
  require('vm').runInNewContext(applyFn, ctx)
  return ctx
}
let application = applyContext(true)
application.applySelected()
assert(application.applied === undefined && application.opened, 'Enter cannot apply a deleted theme before rows reload')
application = applyContext(false)
application.applySelected()
assertDeepEqual(application.applied, ['omarchy-theme-set', 'fjord'], 'Enter applies the selected theme once no deletion is pending')
application = applyContext(false, '')
application.applySelected()
assert(application.applied === undefined && application.opened, 'Enter in an empty favourites list neither applies nor closes the picker')
application = applyContext(false, 'more:')
application.applySelected()
assertDeepEqual([application.opened, application.applied, application.summoned],
  [false, undefined, ['omarchy.theme-browser', '{}']], 'Enter on the last card opens the theme browser with an empty search')
const withMore = picker.loadRows('/p/nord.png\nmore:')
assertDeepEqual([picker.matchingIndices(withMore, 'nord'), picker.matchingIndices(withMore, 'dune')], [[0, 1], [1]],
  'the last card stays whatever is typed')

const previews = '/c/theme-selector/previews'
const grouped = picker.loadRows([`${previews}/nord.png`, `${previews}/zen.png`, `${previews}/groups/Lone/solo.png`,
  `${previews}/groups/Vintage Machines/amiga.png`, `${previews}/groups/Vintage Machines/c64.png`, 'more:'].join('\n'))
const shown = (filter, group) => picker.matchingIndices(grouped, filter, group).map(index => picker.labelForPath(grouped[index].filePath))
assertDeepEqual(shown('', '').slice(0, -1), ['Nord', 'Zen', 'Solo', 'Vintage Machines'], 'a group of themes is one card, and a theme alone in one is listed with the others')
assertDeepEqual(shown('', 'Vintage Machines'), ['Amiga', 'C64'], 'an open group shows its themes alone')
assertDeepEqual(shown('group', ''), ['More:'], 'the card of a group is found by its name alone')
assertEqual(picker.loadRows(['a', 'b'].map(name => `${previews}/groups/constructor/${name}.png`).join('\n')).length, 3, 'a group can have any name')
assertEqual(shown('c64', '')[0], 'C64', 'typing finds a theme inside a group')
assertEqual(grouped[picker.nextSelectedIndexForFilter(grouped, 4, '', '')].filePath, 'group:Vintage Machines', 'a theme in use inside a group selects the card of the group')
assertEqual(picker.replacementSelectionPath(grouped, 3, '', 'Vintage Machines'), grouped[4].filePath, 'deletion stays inside the open group')

updateCtx.awaitingDeleteRefresh = true
updateCtx.deleteSelectionPath = '/p/alpha.png'
updateCtx.themeRows = 'new-rows'
updateCtx.updateThemeRows('after-delete-rows')
assertEqual(updateCtx.awaitingDeleteRefresh, false, 'the post-delete refresh loading rows releases the apply guard')

// The theme switcher's generic picker shows its own rows; a themeRows cached by
// an earlier menu open can already equal the post-delete list.
updateCtx.themeMode = false
updateCtx.themeDeleteMode = true
updateCtx.awaitingDeleteRefresh = true
updateCtx.themeRows = '/p/alpha.png'
updateCtx.imageRows = '/p/alpha.png\n/p/extra.png'
updateCtx.loaded = null
updateCtx.updateThemeRows('/p/alpha.png')
assertDeepEqual(updateCtx.loaded, ['/p/alpha.png', false], 'a deletion in the generic picker reloads the rows it shows though they match the cached theme rows')
assertEqual(updateCtx.awaitingDeleteRefresh, false, 'the generic picker\'s post-delete refresh releases the apply guard')

const favourites = requireFromRoot('shell/plugins/image-picker/ThemeFavourites.js')
const handmadeNames = ['Gruvbox', 'Tokyo Night']
let handmadeSaved = []
for (const name of handmadeNames) handmadeSaved = favourites.toggle(handmadeSaved, name)
const handmadeState = favourites.parseState(favourites.serializeState(handmadeSaved, true))
assertDeepEqual(handmadeState, { themes: handmadeNames, favouritesOnly: true }, 'handmade theme names retain capitals and spaces across save and load')
assertDeepEqual(favourites.filterIndices(picker.loadRows('/p/Gruvbox.png\n/p/Tokyo Night.png'), [0, 1], handmadeState.themes, true),
  [0, 1], 'handmade theme previews remain visible in favourites-only mode')
for (const name of ['', '.', '..', '../escape', 'a/b', 'a\\b', 'a\nb', '<img src=x>']) {
  assert(!favourites.validName(name), `unsafe theme identifier is rejected: ${JSON.stringify(name)}`)
}
assertDeepEqual(favourites.parseState('{bad json'), { themes: [], favouritesOnly: false }, 'malformed favourites state falls back safely')
assertDeepEqual(favourites.parseState(JSON.stringify({ version: 1, themes: ['nord', 'nord', '../escape', '<img src=x>', 'gruvbox'], favouritesOnly: true })),
  { themes: ['nord', 'gruvbox'], favouritesOnly: true }, 'favourites state validates and deduplicates theme identifiers')
assertDeepEqual(favourites.parseState(' '.repeat(131073) + JSON.stringify({ version: 1, themes: ['nord'], favouritesOnly: true })),
  { themes: [], favouritesOnly: false }, 'oversized favourites state is ignored')
assertDeepEqual(favourites.parseState(JSON.stringify({ version: 2, themes: ['nord'] })), { themes: [], favouritesOnly: false }, 'unknown favourites versions are ignored')
let saved = favourites.toggle([], 'nord')
assertDeepEqual(favourites.parseState(favourites.serializeState(saved, true)), { themes: ['nord'], favouritesOnly: true }, 'favourites and filter preference survive a storage round trip')
const largestFavourites = Array.from({ length: 512 }, (_, i) => `Theme ${i}`.padEnd(160, 'x'))
for (const favouritesOnly of [false, true]) {
  assertDeepEqual(favourites.parseState(favourites.serializeState(largestFavourites, favouritesOnly)),
    { themes: largestFavourites, favouritesOnly }, `512 maximum-length favourites survive save and load with filter ${favouritesOnly}`)
}
assertDeepEqual(favourites.toggle(saved, 'nord'), [], 'toggling a favourite removes it')
const favouriteImages = picker.loadRows('/p/nord.png\n/p/gruvbox.png\n/p/tokyo.png')
assertDeepEqual(favourites.filterIndices(favouriteImages, [0, 1, 2], ['tokyo', 'nord', 'uninstalled'], true), [0, 2], 'favourites retain carousel order and ignore absent themes')
assertDeepEqual(favourites.filterIndices(favouriteImages, [1], ['nord'], true), [], 'favourites intersect text search rather than replacing it')
assertDeepEqual(favourites.filterIndices(favouriteImages, [0, 1, 2], ['nord'], false), [0, 1, 2], 'disabled favourite filtering leaves background and theme order unchanged')

// Run the actual QML selection reconciliation after a filtered row refresh.
const favouriteRefresh = { ...refreshRoot, group: '', themeMode: true, favouritesOnly: true, favouriteThemes: ['remaining-dark'] }
const visibleIndices = imagePickerQml.match(/readonly property var matchingImageIndices: (\{[\s\S]*?\n  \})/)[1]
Object.defineProperty(favouriteRefresh, 'matchingImageIndices', { get: require('vm').runInNewContext(`(function() ${visibleIndices})`, favouriteRefresh) })
const favouriteContext = { root: favouriteRefresh, ImagePickerModel: picker, Favourites: favourites, Qt: refreshContext.Qt }
for (const name of ['itemMatches', 'firstMatchingIndex', 'ensureMatchingSelection', 'updateFilter']) {
  const fn = imagePickerQml.match(new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`))[0]
  require('vm').runInNewContext(fn, favouriteRefresh)
}
favouriteRefresh.root = favouriteRefresh
favouriteRefresh.ImagePickerModel = picker
favouriteRefresh.Favourites = favourites
favouriteRefresh.nameForPath = picker.nameForPath
require('vm').runInNewContext(`${refreshHandler}; loadRows`, favouriteContext)
favouriteRefresh.filterText = ''
favouriteRefresh.selectedImage = '/themes/light.png'
favouriteContext.loadRows(refreshRows, false)
assertEqual(favouriteRefresh.selectedIndex, 1, 'row refresh selects a favourite instead of an excluded first row')
favouriteRefresh.favouriteThemes = []
favouriteRefresh.ensureMatchingSelection()
assertEqual(favouriteRefresh.selectedIndex, -1, 'removing the final favourite leaves no hidden selection to apply')
favouriteRefresh.favouritesOnly = false
favouriteRefresh.ensureMatchingSelection()
assertEqual(favouriteRefresh.selectedIndex, 0, 'turning the favourites filter off recovers from an empty list')
favouriteRefresh.disarmPointer = () => {}
favouriteRefresh.favouritesOnly = true
favouriteRefresh.favouriteThemes = ['nord', 'c64']
favouriteRefresh.selectedImage = grouped[4].filePath
favouriteContext.loadRows(grouped.filter(image => !picker.isGroup(image.filePath)).map(image => image.filePath).join('\n'), false)
assertDeepEqual(favouriteRefresh.matchingImageIndices, [0, 4], 'favourites include grouped themes without group or browser cards')
assertEqual(favouriteRefresh.selectedIndex, 4, 'refresh keeps the selected grouped favourite')
favouriteRefresh.updateFilter('zen')
assertEqual(favouriteRefresh.selectedIndex, -1, 'a search matching only non-favourites leaves no selection')
favouriteRefresh.updateFilter('c64')
assertEqual(favouriteRefresh.selectedIndex, 4, 'search restores a matching grouped favourite')
for (const name of ['openThemeRows', 'indexForSelectedImage', 'select', 'selectAdjacent']) {
  const fn = imagePickerQml.match(new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`))[0]
  require('vm').runInNewContext(fn, favouriteRefresh)
}
favouriteRefresh.filterText = ''
favouriteRefresh.themeRows = refreshRows
favouriteRefresh.currentThemePreview = () => grouped[4].filePath
favouriteRefresh.openSelector = () => { favouriteRefresh.selectedIndex = 5 }
favouriteRefresh.openThemeRows()
assertEqual(favouriteRefresh.selectedIndex, 4, 'a cached open selects the active favourite inside a group')
favouriteRefresh.selectAdjacent(1)
assertEqual(favouriteRefresh.selectedIndex, 0, 'navigation wraps from the grouped favourite to the first favourite')

const favouriteActions = { opened: true, themeMode: false, favouritesLoaded: true, layoutSettled: true,
  favouriteThemes: ['nord'], favouritesOnly: false, saves: 0,
  scrubAnchor: picker.createScrubAnchor(20, 9, 720, 1440),
  pointerGate: { reset() {} },
  currentPath() { return '/p/nord.png' }, selectedThemeName() { return 'nord' },
  saveFavourites() { favouriteActions.saves++ }, focusPicker() {}, Favourites: favourites }
for (const name of ['toggleSelectedFavourite', 'toggleFavouritesFilter', 'disarmPointer']) {
  require('vm').runInNewContext(imagePickerQml.match(new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`))[0], favouriteActions)
}
favouriteActions.toggleSelectedFavourite()
favouriteActions.toggleFavouritesFilter()
assertEqual(favouriteActions.saves, 0, 'favourites shortcuts cannot modify state in the background picker')
assertDeepEqual(favouriteActions.favouriteThemes, ['nord'], 'background shortcuts leave saved themes unchanged')
favouriteActions.themeMode = true
favouriteActions.layoutSettled = false
favouriteActions.toggleSelectedFavourite()
favouriteActions.toggleFavouritesFilter()
assertEqual(favouriteActions.saves, 0, 'hidden opening controls cannot save favourites or their filter')
assertDeepEqual(favouriteActions.favouriteThemes, ['nord'], 'opening clicks cannot toggle an unseen theme')
assertEqual(favouriteActions.favouritesOnly, false, 'opening clicks cannot toggle the saved filter')
favouriteActions.layoutSettled = true
favouriteActions.toggleFavouritesFilter()
assertEqual(favouriteActions.scrubAnchor, null, 'switching the favourites filter discards the old carousel scrub anchor')
favouriteActions.scrubAnchor = picker.createScrubAnchor(1, 0, 720, 1440)
favouriteActions.toggleSelectedFavourite()
assertEqual(favouriteActions.scrubAnchor, null, 'removing a visible favourite discards the old carousel scrub anchor')
assertEqual(favouriteActions.saves, 2, 'favourites controls resume saving once the picker is visible')
assertDeepEqual(favouriteActions.favouriteThemes, [], 'visible favourite control removes the selected favourite')
assertEqual(favouriteActions.favouritesOnly, true, 'visible filter control toggles favourites mode')

const iconAnchor = picker.createScrubAnchor(3, 1, 720, 1440)
assertEqual(iconAnchor.leftPitch, 96, 'small collection clamps left scrub pitch to maxPitch')
assertEqual(iconAnchor.rightPitch, 96, 'small collection clamps right scrub pitch to maxPitch')
assertEqual(picker.scrubPosition(3, 1, iconAnchor, 780), 2, 'moving slightly right inside the preview frame advances to the next icon')
assertEqual(picker.scrubPosition(3, 2, iconAnchor, 766), 2, 'small jitter inside boundary hysteresis keeps current icon')
assertEqual(picker.scrubPosition(3, 2, iconAnchor, 760), 1, 'reversing back across the boundary returns to the previous icon immediately')
assertEqual(picker.scrubPosition(3, 1, iconAnchor, 660), 0, 'moving slightly left inside the preview frame selects the previous icon')

const themeAnchor = picker.createScrubAnchor(23, 10, 720, 1440)
let pos = 10
const visitedRight = new Set([pos])
for (let x = 720; x <= 1400; x += 4) {
  pos = picker.scrubPosition(23, pos, themeAnchor, x)
  visitedRight.add(pos)
}
assertEqual(pos, 22, 'sweeping right to the margin reaches the last theme')
assertEqual(visitedRight.size, 13, 'sweeping right visits every theme from 10 through 22 without skipping')
const visitedLeft = new Set([pos])
for (let x = 1400; x >= 40; x -= 4) {
  pos = picker.scrubPosition(23, pos, themeAnchor, x)
  visitedLeft.add(pos)
}
assertEqual(pos, 0, 'sweeping left to the margin reaches the first theme')
assertEqual(visitedLeft.size, 23, 'sweeping across the screen visits all 23 themes smoothly in order')
assertEqual(picker.createScrubAnchor(23, 10, 1320, 1440).rightPitch, 32, 'anchoring near the right edge clamps pitch to minPitch')

const updateVisibleFn = imagePickerQml.match(/function updateVisibleItems\(\) \{[\s\S]*?\n  \}/)[0]
const visibleModel = new WindowModel()
const visibleCtx = {
  previewHold: { held: true },
  visibleImages: visibleModel,
  matchingImageIndices: [0, 1, 2, 3, 4],
  selectedIndex: 2,
  previewRadius: 1,
  ImagePickerModel: picker
}
require('vm').runInNewContext(updateVisibleFn, visibleCtx)
visibleCtx.updateVisibleItems()
assertEqual(visibleModel.count, 3, 'updateVisibleItems populates delegates while previews are held')
visibleCtx.previewHold.held = false
visibleCtx.updateVisibleItems()
assertEqual(visibleModel.count, 0, 'updateVisibleItems releases delegates once preview hold expires')
visibleCtx.previewHold.held = true
visibleCtx.updateVisibleItems()
assertEqual(visibleModel.count, 3, 'updateVisibleItems restores delegates when previews are held again')

const coldOpenFns = [
  imagePickerQml.match(/function closeSelector\(nextDoneFile\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function openThemes\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function openBackgrounds\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function updateThemeRows\(rows\) \{[\s\S]*?\n  \}/)[0]
].join('\n')
const coldCtx = {
  requestSerial: 0, requestActive: true, selectionFile: '/tmp/sel', doneFile: '/tmp/done',
  filterText: '', group: '', releasedDoneFiles: [],
  themeRows: '', backgroundRows: '', themeOpenPending: false, backgroundOpenPending: false,
  themeMode: false, themeDeleteMode: false, opened: true, deleteSelectionPath: '', selectedImage: '', imageRows: '',
  awaitingDeleteRefresh: false, openedThemes: 0,
  finishDoneFile(path) { coldCtx.releasedDoneFiles.push(path) },
  openThemeRows() { coldCtx.openedThemes += 1 },
  openBackgroundRows() {},
  refreshThemeRows() {}, refreshExtraThemes() {}, refreshStockThemes() {},
  refreshCurrentBackground() {}, refreshBackgroundRows() {},
  currentPath() { return '' }, currentThemePreview() { return '' }, loadRows() {}
}
coldCtx.root = coldCtx
require('vm').runInNewContext(coldOpenFns, coldCtx)
coldCtx.openThemes()
assert(coldCtx.themeOpenPending && !coldCtx.backgroundOpenPending && !coldCtx.opened, 'cold theme open closes any active picker and marks theme open pending')
assertDeepEqual(coldCtx.releasedDoneFiles, ['/tmp/done'], 'cold theme open releases any superseded caller doneFile')
coldCtx.openBackgrounds()
assert(!coldCtx.themeOpenPending && coldCtx.backgroundOpenPending, 'a newer cold background open supersedes a pending theme open')
coldCtx.updateThemeRows('/themes/a.png')
assertEqual(coldCtx.openedThemes, 0, 'a superseded theme scan caches rows without opening over pending backgrounds')

const bgLoadRoot = {
  filterText: '', group: '', selectedImage: '', requestSerial: 1, backgroundMode: true,
  initialBackgroundSelection: '',
  indexForSelectedImage(images) { return picker.indexForSelectedImage(images, this.selectedImage) },
  currentPath() { return this.imageArray[this.selectedIndex]?.filePath || '' },
  enableNeighborsWhenReady() {}, revealWhenSettled() {}, ensureMatchingSelection() {}
}
const bgLoadCtx = { root: bgLoadRoot, ImagePickerModel: picker, Qt: { callLater(cb) { cb() } } }
require('vm').runInNewContext(`${refreshHandler}; loadRows`, bgLoadCtx)
bgLoadCtx.loadRows('/bg/first.png\n/bg/active.png', false)
assertEqual(bgLoadRoot.initialBackgroundSelection, '/bg/first.png', 'cold background load records initial selection so a late current-background lookup can still jump')

const cardAtFn = imagePickerQml.match(/function imageCardAt\(x, y\) \{[\s\S]*?\n  \}/)[0]
const skew = 28
const card = (imageIndex, relativeIndex, selected, visible, x, y, width, height, z) => ({
  imageIndex, relativeIndex, selected, visible, x, y, width, height, z,
  topLeft: skew, topRight: width, bottomRight: width - skew, bottomLeft: 0
})
const cardItems = [
  card(0, -1, false, true, 429, 21.5, 108, 432, 49),
  card(1, 0, true, true, 507, 0, 768, 475, 100),
  card(2, 1, false, true, 1245, 21.5, 108, 432, 49),
  card(3, 2, false, true, 1323, 21.5, 108, 432, 48),
  card(4, 3, false, false, 1245, 21.5, 108, 432, 200)
]
const cardAtCtx = { imageCards: { count: cardItems.length, itemAt(i) { return cardItems[i] } } }
require('vm').runInNewContext(cardAtFn, cardAtCtx)
assertEqual(cardAtCtx.imageCardAt(1260, 200), cardItems[1], 'right-edge interior resolves to the selected preview')
assertEqual(cardAtCtx.imageCardAt(1249, 420), cardItems[1], 'right-edge slanted overlap resolves to the selected preview by z-order')
assertEqual(cardAtCtx.imageCardAt(1265, 420), cardItems[2], 'right neighbor outside the selected preview slant resolves to the neighbor')
assertEqual(cardAtCtx.imageCardAt(1340, 200), cardItems[2], 'right neighbor overlap resolves to the nearer slice by z-order')
assertEqual(cardAtCtx.imageCardAt(1340, 420), cardItems[3], 'second right neighbor outside the first slice slant resolves to the second slice')
assertEqual(cardAtCtx.imageCardAt(524, 200), cardItems[1], 'left-edge slanted overlap resolves to the selected preview by z-order')
assertEqual(cardAtCtx.imageCardAt(520, 200), cardItems[0], 'left neighbor outside the selected preview slant resolves to the neighbor')
assertEqual(cardAtCtx.imageCardAt(450, 200), cardItems[0], 'visible left neighbor resolves to that slice')
assertEqual(cardAtCtx.imageCardAt(1255, 460), null, 'empty space outside the selected preview slant returns null')
assertEqual(cardAtCtx.imageCardAt(10, 200), null, 'empty space outside carousel slices returns null')
const negSkewCard = {
  imageIndex: 0, relativeIndex: 0, selected: true, visible: true, x: 100, y: 0, width: 200, height: 100, z: 100,
  topLeft: 0, topRight: 172, bottomRight: 200, bottomLeft: 28
}
const negSkewCtx = { imageCards: { count: 1, itemAt() { return negSkewCard } } }
require('vm').runInNewContext(cardAtFn, negSkewCtx)
assertEqual(negSkewCtx.imageCardAt(120, 90), null, 'negative skew excludes empty bottom-left corner')
assertEqual(negSkewCtx.imageCardAt(290, 90), negSkewCard, 'negative skew includes filled bottom-right corner')
JS
