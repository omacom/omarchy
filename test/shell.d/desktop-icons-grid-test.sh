#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const grid = {}
vm.runInNewContext(fs.readFileSync(path.join(root, 'shell/plugins/desktop-icons/DesktopGrid.js'), 'utf8'), grid)

const items = ['one', '__proto__', 'three', 'four', 'five'].map(name => ({ name }))
const saved = [
  grid.position('__proto__', 'left', 3, 2, 2),
  grid.position('one', 'right', 2, 2, 2),
  grid.position('five', 'left', 4, 2, 2)
]
assertDeepEqual(grid.slots(items, saved, 'left', 2, 2), [0, 3, 1, 2, 4],
  'manual cells survive automatic placement and the last icon remains accessible on the next page')
assertDeepEqual(grid.slots(items, saved, 'right', 2, 2), [2, 0, 1, 3, 4],
  'each monitor restores its own positions')

const duplicate = saved.concat([grid.position('three', 'left', 3, 2, 2)])
assertDeepEqual(grid.slots(items, duplicate, 'left', 2, 2), [0, 3, 1, 2, 4],
  'two saved positions cannot hide one icon behind another')
assertDeepEqual(grid.slots(items, saved, 'left', 1, 2), [0, 1, 3, 4, 2],
  'shrinking the output reflows cells that no longer fit and keeps reachable cells')

// Drop two items at an occupied cell on the right. The watcher already
// lists one incoming item ahead of the old icons and has not seen the other.
const drop = {columns: 3, fullRows: 2, pagedRows: 2, page: 0,
  x: 200, y: 75, stepX: 100, stepY: 75,
  before: [grid.position('folder', 'right', 5, 3, 2), grid.position('notes', 'right', 0, 3, 2)]}
const listing = ['A.txt', 'folder', 'notes'].map(name => ({name}))
const stale = [grid.position('notes', 'right', 1, 3, 2)]
const placed = grid.placeDrop(listing, stale, 'right', drop, ['A.txt', 'Photos'])
assertDeepEqual(placed, [drop.before[0], drop.before[1],
  grid.position('A.txt', 'right', 4, 3, 2), grid.position('Photos', 'right', 3, 3, 2)],
  'an incoming selection takes the nearest free cells without moving existing icons')

// The pager takes one row from a full screen as the batch arrives.
const full = Array.from({length: 9}, (_, i) => ({name: String(i)}))
const crowded = {...drop, fullRows: 3, before: full.map((item, i) => grid.position(item.name, 'right', i, 3, 3))}
const overflow = grid.placeDrop(full, [], 'right', crowded, ['new folder'])
assertDeepEqual(overflow[9], grid.position('new folder', 'right', 11, 3, 2),
  'when the current page is full the item appears near the drop point on the next page')
const secondPage = {...drop, page: 1, before: overflow}
assertDeepEqual(grid.placeDrop(full.concat([{name: 'new folder'}]), [], 'right', secondPage, ['next']).pop(),
  grid.position('next', 'right', 10, 3, 2), 'a drop on the second page stays there')

// Qt can expose spaces and accents decoded in event.urls, even though the
// URI advertised by the source was fully encoded.
const calls = []
const desktop = {directory: '/Desktop'}
const outgoing = {Drag: {}}
const runtime = vm.createContext({
  desktop, outgoing, win: {desktop}, directory: desktop.directory, Util: {fileUrl: p => 'file://' + encodeURI(p)},
  internalDrop: (...args) => calls.push(args), chooseTransfer: (...args) => calls.push(args),
  acceptDesktopDrop: () => true
})
for (const [component, method] of [['DesktopSurface', 'startFileDrag'], ['DesktopIcons', 'desktopDrop']]) {
  const qml = fs.readFileSync(path.join(root, 'shell/plugins/desktop-icons', component + '.qml'), 'utf8')
  vm.runInContext(qml.match(new RegExp('  function ' + method + '\\([^]*?\\n  \\}'))[0], runtime)
  if (component === 'DesktopSurface')
    vm.runInContext('function dragFinished() ' + qml.match(/Drag\.onDragFinished:\s*(\{[^]*?\n    \})/)[1], runtime)
}
const name = 'Résumé 1.txt'
const position = {x: 100, y: 200}, hotspot = {x: 3, y: 4}
runtime.startFileDrag({name}, hotspot)
// Wayland can finish the source's native drag before it delivers the drop
// to the same process on the wallpaper surface.
runtime.dragFinished()
assertEqual(desktop.draggingIcon, false, 'finishing a native drag releases the wallpaper input mask')
runtime.dragItem = desktop.dragItem
runtime.desktopDrop('left', '', position, {
  formats: Object.keys(outgoing.Drag.mimeData),
  urls: ['file:///Desktop/' + name], getDataAsString: format => outgoing.Drag.mimeData[format]
})
assertDeepEqual(calls, [['left', name, position, hotspot]], 'an escaped desktop file reorders on an internal drop')
const previousFormats = Object.keys(outgoing.Drag.mimeData)
runtime.startFileDrag({name}, hotspot)
runtime.dragFinished()
runtime.dragItem = desktop.dragItem
const url = 'file:///Files/R%C3%A9sum%C3%A9%201.txt'
runtime.desktopDrop('left', 'folder', position, {
  formats: previousFormats, urls: ['file:///Files/' + name], getDataAsString: () => '# comment\r\n' + url + '\r\n'
})
assertDeepEqual(calls[1], ['left', {directory: '/Desktop', target: 'folder', urls: [url]}, position],
  'an external drop keeps the encoded file name for the transfer')
JS
