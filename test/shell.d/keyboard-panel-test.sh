#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const panelQml = fs.readFileSync(path.join(root, 'shell/Ui/KeyboardPanel.qml'), 'utf8')

// Surface exclusion and OSK input delivery need compositor acceptance checks;
// source-string assertions cannot establish either behavior.

// Evaluate the production geometry bindings, in surface coordinates, against
// a full-screen bar window whose dimensions say nothing about the strip.
const bindings = {}
for (const [type, name] of [['var', 'reserved'], ['real', 'reservedLeft'], ['real', 'reservedTop'],
  ['bool', 'barReserved'], ['real', 'originX'], ['real', 'originY'],
  ['real', 'surfaceW'], ['real', 'surfaceH'], ['real', 'barInset'],
  ['real', 'availableCardWidth'], ['real', 'availableCardHeight']]) {
  const found = panelQml.match(new RegExp('property ' + type + ' ' + name + ': ([^\\n]+(?:\\n    [^\\n]+)*)'))
  assert(found, name + ' binding exists')
  bindings[name] = new Function('root', 'with (root) { return (' + found[1] + ') }')
}
function pointBinding(name) {
  const body = panelQml.match(new RegExp('property point ' + name + ': \\{([\\s\\S]*?)\\n  \\}'))[1]
  return new Function('root', 'Qt', 'with (root) {' + body + '}')
}
const translateAnchor = pointBinding('anchorSurfacePos')
const place = pointBinding('cardOrigin')
const grow = pointBinding('growOrigin')
const qt = {point: (x, y) => ({x, y})}
function panel(props) {
  const root = Object.assign({
    anchorItem: {}, bar: {barHidden: false}, centerOnBar: false, barPos: 'top',
    screenW: 1920, screenH: 1080, width: 1920, height: 1080, insetOverlay: false,
    contentWidth: 300, contentHeight: 200, drawnHeight: 200, barThickness: 34, gap: 12, margin: 4,
    barW: 1920, barH: 1080, anchorMonitor: null, anchorScreenPos: {x: 800, y: 400}, anchorW: 34, anchorH: 34,
    sectionAlign: '',
  }, props)
  root.root = root
  for (const name of Object.keys(bindings)) root[name] = bindings[name](root)
  root.anchorSurfacePos = translateAnchor(root, qt)
  root.cardOrigin = place(root, qt)
  root.growOrigin = grow(root, qt)
  return root
}

const right = {barPos: 'right', screenW: 1200, screenH: 1000, drawnHeight: 400, margin: 16, anchorScreenPos: {x: 1166, y: 950}}
assert(panel(right).cardOrigin.y === 584, 'fullscreen placement clamps the animated drawn height')
assert(panel({...right, insetOverlay: true, width: 1166, height: 700}).cardOrigin.y === 284,
  'OSK-inset placement also clamps the animated drawn height')

for (const inset of [false, true]) {
  for (const hidden of [false, true]) {
    for (const edge of ['top', 'left']) {
      const p = panel({barPos: edge, insetOverlay: inset, bar: {barHidden: hidden}})
      assert(p.barReserved === (inset && !hidden), 'only a visible bar reserves space on an inset surface')
      assert(p[edge === 'left' ? 'originX' : 'originY'] === (inset && !hidden ? 34 : 0), 'hiding the ' + edge + ' bar removes its offset')
    }
  }
}

// A 300px band (an OSK, a reserved area) insets the surface opposite the bar.
// The card sits a gap past the bar, or past a hidden bar's strip, wherever the
// surface's edges fall.
const expected = {top: {y: 12}, bottom: {y: 534}, left: {x: 12}, right: {x: 1274}}
for (const edge of ['top', 'bottom', 'left', 'right']) {
  const horizontal = edge === 'top' || edge === 'bottom'
  for (const hidden of [false, true]) {
    const strip = hidden ? 0 : 34
    const p = panel({barPos: edge, insetOverlay: true, bar: {barHidden: hidden},
      width: horizontal ? 1920 : 1920 - 300 - strip, height: horizontal ? 1080 - 300 - strip : 1080})
    const axis = horizontal ? 'y' : 'x'
    const want = expected[edge][axis] + (hidden && (edge === 'top' || edge === 'left') ? 34 : 0)
    assert(p.cardOrigin[axis] === want, 'card sits a gap past the ' + (hidden ? 'hidden ' : '') + edge + ' bar on an inset surface')
    assert(p.cardOrigin[horizontal ? 'x' : 'y'] === (horizontal ? 667 : 317), 'card stays under its icon along the ' + edge + ' bar')
    const budget = horizontal ? p.availableCardHeight : p.availableCardWidth
    assert(budget === (horizontal ? p.surfaceH : p.surfaceW) - (hidden ? 34 : 0) - 16, edge + ' budget leaves the strip, gap and margin')
  }
  const fullscreen = panel({barPos: edge})
  assert((horizontal ? fullscreen.availableCardHeight : fullscreen.availableCardWidth) === (horizontal ? 1080 : 1920) - 34 - 16,
    edge + ' budget keeps the strip out before the surface is inset')
}
// Asymmetric reservations distinguish the leading inset from the total loss
// of surface size. The translated anchor drives both placement and growth.
const reservations = {lastIpcObject: {reserved: [200, 120, 80, 40]}}
const top = {insetOverlay: true, width: 1640, height: 920, anchorMonitor: reservations}
assert(panel({...top, bar: {barHidden: true}}).cardOrigin.x === 467,
  'hidden top bar translates its widget by the left reservation')
assert(panel({...top, bar: {barHidden: true}}).growOrigin.x === 150,
  'hidden top bar grows toward the translated widget')
assert(panel({...top, barW: top.width}).cardOrigin.x === 667,
  'a top bar inset with the panel already shares its horizontal origin')
assert(panel({...top, barPos: 'left', barH: top.height}).cardOrigin.y === 317,
  'a left bar inset with the panel already shares its vertical origin')
assert(panel(top).cardOrigin.x === 467, 'visible top bar translates its widget by the left reservation')
assert(panel(top).growOrigin.x === 150, 'visible top bar grows toward the translated widget')
assert(panel(top).originX === 200 && panel(top).originY === 120,
  'visible top bar surface origin is the reserved start edges')
assert(panel({...top, barPos: 'left'}).cardOrigin.y === 197,
  'visible left bar translates its widget by the top reservation')
assert(panel({...top, barPos: 'bottom'}).cardOrigin.x === 467,
  'visible bottom bar translates its widget by the left reservation')
assert(panel({...top, barPos: 'right'}).cardOrigin.y === 197,
  'visible right bar translates its widget by the top reservation')
assert(panel({...top, insetOverlay: false, bar: {barHidden: true}}).cardOrigin.x === 667,
  'full-screen panel shares the hidden bar origin')
assert(panel({...top, barPos: 'left', bar: {barHidden: true}}).cardOrigin.y === 197,
  'hidden left bar translates its widget by the top reservation')
JS
