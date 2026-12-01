#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const picker = requireFromRoot('shell/plugins/image-picker/ImagePickerModel.js')

assertEqual(picker.nameForPath('/themes/nord-river.png'), 'nord-river', 'image picker strips directory and extension')
assertEqual(picker.labelForPath('/themes/nord_river.png'), 'Nord River', 'image picker builds display labels')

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
  revealWhenSettled() {}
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
    selectedIndex: 0,
    filterText: '',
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
  themeRows: 'old', themeOpenPending: false, themeMode: true, themeDeleteMode: false, opened: true,
  awaitingDeleteRefresh: false, themeRowsProc: { queued: false },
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
function applyContext(awaiting, overrides = {}) {
  const ctx = {
    themeMode: true, themeDeleteMode: false, backgroundMode: false, opened: true, awaitingDeleteRefresh: awaiting,
    requestSerial: 1, applySerial: 0, requestActive: false, selectionFile: '', doneFile: '',
    deleteThemeProc: { running: false },
    applyProc: { running: false, command: [] },
    currentPath() { return '/p/fjord.jpg' },
    nameForPath: picker.nameForPath,
    cancel() { ctx.canceled = true },
    Util: { execArgv(argv) { ctx.applied = argv }, shellQuote(v) { return `'${v}'` } },
    ...overrides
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

updateCtx.awaitingDeleteRefresh = true
updateCtx.deleteSelectionPath = '/p/alpha.png'
updateCtx.themeRows = 'new-rows'
updateCtx.updateThemeRows('after-delete-rows')
assertEqual(updateCtx.awaitingDeleteRefresh, false, 'the post-delete refresh loading rows releases the apply guard')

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
  filterText: '', releasedDoneFiles: [],
  themeRows: '', backgroundRows: '', themeOpenPending: false, backgroundOpenPending: false,
  themeMode: false, themeDeleteMode: false, opened: true, deleteSelectionPath: '', selectedImage: '', imageRows: '',
  awaitingDeleteRefresh: false, themeRowsProc: { queued: false }, openedThemes: 0,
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
  filterText: '', selectedImage: '', requestSerial: 1, backgroundMode: true,
  initialBackgroundSelection: '',
  indexForSelectedImage(images) { return picker.indexForSelectedImage(images, this.selectedImage) },
  currentPath() { return this.imageArray[this.selectedIndex]?.filePath || '' },
  enableNeighborsWhenReady() {}, revealWhenSettled() {}
}
const bgLoadCtx = { root: bgLoadRoot, ImagePickerModel: picker, Qt: { callLater(cb) { cb() } } }
require('vm').runInNewContext(`${refreshHandler}; loadRows`, bgLoadCtx)
bgLoadCtx.loadRows('/bg/first.png\n/bg/active.png', false)
assertEqual(bgLoadRoot.initialBackgroundSelection, '/bg/first.png', 'cold background load records initial selection so a late current-background lookup can still jump')

const themeDir = '/home/u/.cache/omarchy/theme-selector/previews'
assert(
  picker.isThemePreviewSource('', `${themeDir}/nord.png\t/c/1.jpg\n${themeDir}/mygruv.png\t/c/2.jpg`, themeDir),
  'generic rows from the theme preview directory are recognized as a theme picker'
)
assert(
  picker.isThemePreviewSource('', `/home/u/.cache//omarchy/theme-selector/previews/mygruv.png\t/c/2.jpg`, `${themeDir}/`),
  'theme preview source check normalizes repeated and trailing slashes'
)
assert(
  !picker.isThemePreviewSource('', '/home/u/.cache/omarchy/icons-selector/previews/arcade.png\t/c/1.jpg', themeDir),
  'icon switcher rows are not recognized as a theme picker'
)
assert(
  !picker.isThemePreviewSource('', '/tmp/other/theme-selector/previews/mygruv.png\t/c/1.jpg', themeDir),
  'an unrelated directory named theme-selector/previews is not recognized as a theme picker'
)
assert(
  !picker.isThemePreviewSource('', `${themeDir}/nord.png\n/home/u/Pictures/a.png`, themeDir),
  'mixed rows including non-theme images are not recognized as a theme picker'
)
assert(
  !picker.isThemePreviewSource('', `${themeDir}/nested/mygruv.png`, themeDir),
  'nested subdirectories under theme previews are not recognized as a theme picker'
)
assert(
  picker.isThemePreviewSource(themeDir, '', themeDir),
  'a dir-only open of the theme preview directory is recognized as a theme picker'
)
assert(
  !picker.isThemePreviewSource(`${themeDir}\n/tmp/other`, '', themeDir),
  'a dir-only open mixing another directory is not recognized as a theme picker'
)

deletion = deleteContext(`${themeDir}/mygruv.png`, ['mygruv'], false, true)
deletion.stockThemeNames = ['nord']
deletion.requestDeleteSelectedTheme()
assert(deletion.deleteConfirmOpen && deletion.pendingDeleteTheme === 'mygruv', 'Delete asks to confirm an extra theme in the generic theme picker')
deletion.confirmDeleteTheme()
assertDeepEqual(deletion.deleteThemeProc.command, ['omarchy-theme-remove', 'mygruv'], 'confirming deletion in the generic theme picker removes the selected theme')

deletion = deleteContext(`${themeDir}/nord.png`, ['nord', 'mygruv'], false, true)
deletion.stockThemeNames = ['nord']
deletion.requestDeleteSelectedTheme()
assert(!deletion.deleteConfirmOpen, 'Delete stays disabled for a stock override in the generic theme picker')

application = applyContext(true, { themeMode: false, themeDeleteMode: true, requestActive: true, selectionFile: '/tmp/sel', doneFile: '/tmp/done' })
application.applySelected()
assert(!application.applyProc.running && application.opened, 'Enter cannot return a deleted theme in the generic theme picker before rows reload')

application = applyContext(false, { themeMode: false, themeDeleteMode: true, requestActive: true, selectionFile: '/tmp/sel', doneFile: '/tmp/done' })
application.applySelected()
assert(application.applyProc.running && application.applied === undefined && !application.themeDeleteMode, 'Enter in the generic theme picker writes selectionFile instead of calling omarchy-theme-set')

const genericUpdateCtx = {
  themeRows: `${themeDir}/nord.png`,
  imageRows: `${themeDir}/nord.png\n${themeDir}/mygruv.png`,
  themeOpenPending: false, themeMode: false, themeDeleteMode: true, opened: true,
  awaitingDeleteRefresh: true, themeRowsProc: { queued: false },
  deleteSelectionPath: `${themeDir}/nord.png`, selectedImage: '', loaded: null,
  currentPath() { return '' },
  currentThemePreview() { return '' },
  openThemeRows() {},
  loadRows(rows, reveal) { genericUpdateCtx.loaded = [rows, reveal] }
}
require('vm').runInNewContext(updateFn, genericUpdateCtx)
genericUpdateCtx.updateThemeRows(`${themeDir}/nord.png`)
assertDeepEqual(genericUpdateCtx.loaded, [`${themeDir}/nord.png`, false], 'generic theme picker reloads after deletion even when themeRows already matched the post-delete list and currentPath is empty')
assertEqual(genericUpdateCtx.awaitingDeleteRefresh, false, 'generic theme picker clears awaitingDeleteRefresh once post-delete rows load')

genericUpdateCtx.awaitingDeleteRefresh = true
genericUpdateCtx.themeRowsProc.queued = true
genericUpdateCtx.loaded = null
genericUpdateCtx.updateThemeRows(`${themeDir}/nord.png`)
assertEqual(genericUpdateCtx.awaitingDeleteRefresh, true, 'an unchanged refresh keeps awaitingDeleteRefresh while a newer refresh is queued')
genericUpdateCtx.themeRowsProc.queued = false
genericUpdateCtx.updateThemeRows(`${themeDir}/nord.png`)
assertEqual(genericUpdateCtx.awaitingDeleteRefresh, false, 'an unchanged final refresh releases awaitingDeleteRefresh instead of wedging')

const openFn = imagePickerQml.match(/function open\(payload\) \{[\s\S]*?\n  \}/)[0]
function openContext() {
  const ctx = {
    imageDirs: '/home/u/.local/state/omarchy/current/theme/backgrounds',
    selectedImage: '',
    themePreviewsDir: themeDir,
    themeDeleteMode: false,
    extraRefreshes: 0,
    stockRefreshes: 0,
    ImagePickerModel: picker,
    openThemes() {},
    openBackgrounds() {},
    openSelector() { ctx.themeDeleteMode = false },
    refreshExtraThemes() { ctx.extraRefreshes += 1 },
    refreshStockThemes() { ctx.stockRefreshes += 1 }
  }
  require('vm').runInNewContext(openFn, ctx)
  return ctx
}
let openedCtx = openContext()
openedCtx.open(JSON.stringify({ imageRows: `${themeDir}/mygruv.png\t/c/1.jpg`, selectionFile: '/tmp/s', doneFile: '/tmp/d', showLabels: true, filterable: true }))
assert(openedCtx.themeDeleteMode && openedCtx.extraRefreshes === 1 && openedCtx.stockRefreshes === 1, 'generic theme picker open enables themeDeleteMode and refreshes extra/stock themes')
openedCtx = openContext()
openedCtx.open(JSON.stringify({ imageRows: '/home/u/.cache/omarchy/icons-selector/previews/arcade.png\t/c/1.jpg', selectionFile: '/tmp/s', doneFile: '/tmp/d', showLabels: true, filterable: true }))
assert(!openedCtx.themeDeleteMode && openedCtx.extraRefreshes === 0 && openedCtx.stockRefreshes === 0, 'non-theme generic picker open leaves themeDeleteMode off and skips theme directory scans')
JS
