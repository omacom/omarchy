#!/bin/bash
source "$(dirname "$0")/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const style = fs.readFileSync(path.join(root, 'shell/Commons/Style.qml'), 'utf8')
const context = { cornerRadius: 0, cornerRoundingPower: 2, gapsOut: 0, hyprlandReduceMotion: false }
context.root = context
vm.createContext(context)
for (const name of ['applyRoundingOption', 'applyRoundingPowerOption', 'applyGapsOutOption', 'applyBatchOptionsJson']) {
  const fn = style.match(new RegExp(`  function ${name}\\([^]*?\\n  \\}`))
  if (!fn) fail(`Style.qml provides ${name}`)
  vm.runInContext(fn[0], context)
}
for (const power of [1, 1.5, 2, 4, 10]) {
  context.applyRoundingPowerOption({ float: power })
  assertEqual(context.cornerRoundingPower, power, `Style accepts rounding power ${power}`)
}
for (const [power, expected] of [[0, 1], [0.5, 1], [11, 10]]) {
  context.applyRoundingPowerOption({ float: power })
  assertEqual(context.cornerRoundingPower, expected, `Style clamps out-of-range power ${power}`)
}
for (const json of [null, {}, { float: null }, { float: '1' }, { int: 1 }]) {
  context.applyRoundingPowerOption(json)
  assertEqual(context.cornerRoundingPower, 10, `Style preserves previous power for ${JSON.stringify(json)}`)
}
context.applyBatchOptionsJson(
  JSON.stringify({ option: 'decoration:rounding', int: 8 }) + '\n\n' +
  JSON.stringify({ option: 'decoration:rounding_power', float: 3.5 }) + '\n\n' +
  JSON.stringify({ option: 'animations:enabled', bool: false })
)
assertEqual(context.cornerRadius, 8, 'batch refresh applies rounding')
assertEqual(context.cornerRoundingPower, 3.5, 'batch refresh applies rounding_power')
assertEqual(context.hyprlandReduceMotion, true, 'batch refresh applies animations:enabled')

const geometry = {}
vm.runInNewContext(
  fs.readFileSync(path.join(root, 'shell/Commons/BorderGeometry.js'), 'utf8').replace(/^\.pragma library\n/, ''),
  geometry
)
assertEqual(geometry.surfacePath(100, 50, 10, 1),
  'M 10 0 L 90 0 L 100 10 L 100 40 L 90 50 L 10 50 L 0 40 L 0 10 L 10 0 Z',
  'power one produces exact chamfers')
for (const power of [1, 3]) {
  const inner = geometry.surfacePath(100, 50, 10, power, 2)
  assert(geometry.borderPaths(100, 50, 10, { top: 2, right: 2, bottom: 2, left: 2 }, power)[0]
    .startsWith(geometry.surfacePath(100, 50, 10, power)), `power ${power} fill meets the border's outer edge`)
  assert(inner.startsWith('M ') && !inner.includes('NaN') && inner !== geometry.surfacePath(100, 50, 10, power),
    `power ${power} fill can stop at a translucent border's inner edge`)
}
// 100x24 leaves no room for the chamfer correction. The last border covers everything.
for (const [width, height, radius, power, inset] of [[100, 50, 10, 1, 2], [100, 50, 10, 3, 2], [100, 24, 11, 1, 3]]) {
  const corner = geometry.surfacePath(width, height, radius, power, inset).split(' ').slice(1, 3).join(' ')
  const hole = geometry.borderPaths(width, height, radius, { top: inset, right: inset, bottom: inset, left: inset }, power)[0].split('Z M ')[1]
  assert(hole.includes(corner), `power ${power} fill meets the hole in a ${inset}px border on ${width}x${height}`)
}
for (const [value, rings, why] of [
  ['bevel(#fff #000)', [{ light: '#fff', dark: '#000' }], 'two colors make one ring'],
  ['bevel(#fff #ddd #888 #000)', [{ light: '#fff', dark: '#000' }, { light: '#ddd', dark: '#888' }], 'four colors make an outer and an inner ring'],
  ['bevel(#fff #888 #000)', [], 'three colors are not a bevel'],
  ['#fff #000 45deg', [], 'a gradient is not a bevel']
]) assertEqual(JSON.stringify(geometry.bevelRings(geometry.bevelColors(value))), JSON.stringify(rings), why)
for (const [value, size] of [['stripes(#ffffff #eeeeee)', 1], ['stripes(#ffffff #eeeeee 2)', 2], ['stripes(#ffffff red 2)', undefined], ['stripes(#ffffff #eeeeee 0)', undefined]]) {
  assertEqual(geometry.stripes(value)?.size, size, `${value} is ${size ? size + 'px lines' : 'refused'}`)
}
assertEqual(geometry.surfacePath(20, 20, 4, 1, 10), '', 'a border that covers the surface leaves no fill')
assertEqual(geometry.surfacePath(100, 50, 10), geometry.surfacePath(100, 50, 10, 2),
  'default power retains circular arc geometry')
for (const [radius, power, expected] of [[10, 1, 5], [10, 2, 10], [6, 3, 9], [10, 4, 20]]) {
  assertEqual(geometry.effectiveRadius(radius, power), expected, `power ${power} matches Hyprland's effective radius`)
}
assertEqual(geometry.effectiveRadius(10, 0.5), 5, 'out-of-range power clamps to the compositor minimum')
for (const power of [1.5, 3, 4, 10]) {
  const boundary = geometry.borderBoundary(0, 0, 100, 50,
    { tlrx: 10, tlry: 10, trrx: 10, trry: 10, brrx: 10, brry: 10, blrx: 10, blry: 10 }, power)
  const points = geometry.cornerPoints(boundary, 0)
  assert(points.every(p => Math.abs(Math.pow((p.x - 90) / 10, power) + Math.pow((10 - p.y) / 10, power) - 1) < 1e-8),
    `power ${power} samples match Hyprland's superellipse equation`)
  assert(points.length < 100, `power ${power} has bounded practical geometry size`)
}
JS
