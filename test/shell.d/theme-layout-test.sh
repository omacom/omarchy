#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const strict = require('assert/strict')
const { lay, split } = requireFromRoot('shell/services/ThemeLayout.js')
const copy = value => JSON.parse(JSON.stringify(value))

const own = {
  version: 1, idle: { lock: 300 }, plugins: [{ id: 'acme.panel' }],
  bar: { id: 'acme.bar', position: 'top', transparent: false, layout: {
    left: ['omarchy.menu', { id: 'acme.vpn' }],
    center: [{ id: 'omarchy.clock', format: 'HH:mm', weekStartDay: 1 }],
    right: [{ id: 'omarchy.elsewhen', cities: ['Oslo'] }, { id: 'omarchy.weather', source: '~/x.qml' }],
  } },
  dock: { position: 'left', autohide: true, pinned: ['a'] },
}
const theme = {
  bar: { id: null, position: 'bottom', background: 'opaque', transparent: null, layout: {
    left: [{ id: 'omarchy.menu', label: 'Start' }, { id: 'omarchy.weather' }], center: [],
    right: [{ id: 'omarchy.elsewhen' }, { id: 'omarchy.clock', format: 'h:mm AP' }],
  } },
  dock: { visibility: 'off', autohide: null },
  desktop: { side: 'left' },
}
const before = copy([own, theme])
const shown = lay(own, theme)
strict.deepEqual(shown, {
  version: 1, idle: { lock: 300 }, plugins: [{ id: 'acme.panel' }],
  bar: { position: 'bottom', background: 'opaque', layout: {
    left: [{ id: 'omarchy.menu', label: 'Start' }, { id: 'omarchy.weather' }], center: [],
    right: [{ id: 'omarchy.elsewhen', cities: ['Oslo'] }, { id: 'omarchy.clock', format: 'h:mm AP', weekStartDay: 1 }],
  } },
  dock: { position: 'left', pinned: ['a'], visibility: 'off' },
  desktop: { side: 'left' },
})
strict.deepEqual(lay(own, {}), own)
strict.deepEqual(split(shown, own, theme), { own, edits: { bar: {}, dock: {}, desktop: {} } })

const pinned = copy(shown)
pinned.dock.pinned.push('b'); pinned.dock.visibility = 'always'; pinned.idle.lock = 9
strict.deepEqual(split(pinned, own, theme), {
  own: { ...own, idle: { lock: 9 }, dock: { ...own.dock, pinned: ['a', 'b'] } }, edits: { bar: {}, dock: { visibility: 'always' }, desktop: {} },
})

// A theme's other mode can leave out what the user changed in this one.
const edits = { bar: { position: 'left' } }
const light = { dock: { visibility: 'off' } }
strict.deepEqual(lay(own, light, edits).bar, own.bar)
strict.deepEqual(split(lay(own, light, edits), own, light, edits), { own, edits: { ...edits, dock: {} } })

// Any run of edits shows as made, and leaves what the theme covers alone.
let seed = 7
const pick = n => (seed = (seed * 48271) % 2147483647) % n
for (let run = 0; run < 2000; run++) {
  let parts = { own, edits: {} }
  for (let step = 0; step < 5; step++) {
    const next = lay(parts.own, theme, parts.edits)
    const sections = Object.values(next.bar.layout)
    const section = sections[pick(sections.length)]
    const at = pick(section.length + 1)
    ;[
      () => { next.bar.position = ['top', 'left', 'bottom'][pick(3)] },
      () => { delete next.bar.background },
      () => { next.bar.id = 'acme.bar' },
      () => { section.splice(at, 1) },
      () => { const [w] = section.splice(at, 1); if (w) sections[pick(sections.length)].push(w) },
      () => { if (section[at]) section[at][['format', 'cities', 'label'][pick(3)]] = pick(9) },
      () => { if (section[at]) delete section[at][['format', 'cities', 'label'][pick(3)]] },
      () => { section.push({ id: ['acme.0', 'omarchy.clock', 'omarchy.audio'][pick(3)] }) },
      () => { next.dock.pinned = [String(pick(9))]; next.dock.visibility = 'always' },
      () => { next.desktop = { side: 'right' } },
    ][pick(10)]()
    parts = split(next, parts.own, theme, parts.edits)
    strict.deepEqual(lay(parts.own, theme, parts.edits), next, `run ${run}, step ${step}`)
  }
  strict.deepEqual({ ...parts.own, dock: { ...parts.own.dock, pinned: ['a'] } }, own)
}
strict.deepEqual([own, theme], before, 'nothing is changed in place')
pass("a theme's layout goes over the user's and comes off again")
JS
