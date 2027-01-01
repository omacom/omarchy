#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The command fixture follows the runtime invariant and reads defaults through
# OMARCHY_PATH. Point it at this checkout rather than whichever install launched
# the test (or nothing at all on a non-Omarchy development machine).
export OMARCHY_PATH="$ROOT"

run_node_test <<'JS'
const fs = require('fs')
const bar = requireFromRoot('shell/plugins/bar/BarModel.js')

// Run the real [bar] parser rather than matching its text, so an allowlist
// that drops a key, or a parser that no longer stores it, fails here.
const styleVm = require('vm')
const styleSource = fs.readFileSync(root + '/shell/Commons/Style.qml', 'utf8')
function styleQmlFunction(source, name) {
  const start = source.indexOf(`function ${name}(`)
  let depth = 0
  for (let i = source.indexOf('{', start); start >= 0 && i < source.length; i++) {
    if (source[i] === '{') depth++
    else if (source[i] === '}' && --depth === 0) return source.slice(start, i + 1)
  }
  throw new Error(`Style.qml has no function ${name}`)
}
const style = styleVm.createContext({})
styleVm.runInContext(
  ['barToken', 'boolToken', 'applyShellValues'].map(name => styleQmlFunction(styleSource, name)).join('\n') +
  '\nvar fontScale = 1, barScaleWithFont = true, barOverrides = {}, themeFont = {}, themeIcons = {}',
  style
)

// Floating: bar.floating wins when set; unset, a theme margin on an edge the
// bar touches floats it. With no theme margin a floating bar takes
// Hyprland's gaps_out, and a flush bar has no margin at all.
const themeMargin = { top: 4, right: 8, bottom: 4, left: 8 }
const noMargin = { top: 0, right: 0, bottom: 0, left: 0 }
assert(Object.isFrozen(bar.NO_MARGINS) && bar.barMargins(false, noMargin, noMargin, 'top') === bar.NO_MARGINS, 'a flush bar shares one frozen margin object, which a plugin cannot change')
const gaps = { top: 12, right: 12, bottom: 12, left: 12 }
assertEqual(bar.barFloating(undefined, noMargin, 'top'), false, 'a bar with no theme margin and no setting is flush')
assertEqual(bar.barFloating(undefined, themeMargin, 'top'), true, 'a theme margin floats the bar when shell.json says nothing')
assertEqual(bar.barFloating(false, themeMargin, 'top'), false, 'bar.floating false keeps the bar flush over a theme margin')
assertEqual(bar.barFloating(true, noMargin, 'top'), true, 'bar.floating true floats the bar without a theme margin')
assertDeepEqual(bar.barMargins(false, themeMargin, gaps, 'top'), noMargin, 'a flush bar has no margin')
assertDeepEqual(bar.barMargins(true, themeMargin, gaps, 'top'), themeMargin, 'a floating bar takes the theme margin as given')
assertDeepEqual(bar.barMargins(true, noMargin, gaps, 'top'), { top: 6, right: 12, bottom: 12, left: 12 }, 'a default floating top bar sits half of gaps_out from the edge, full gaps_out at its ends')
assertDeepEqual(bar.barMargins(true, noMargin, gaps, 'left'), { top: 12, right: 12, bottom: 12, left: 6 }, 'a default floating left bar halves the left gap')
assertDeepEqual(bar.barMargins(true, noMargin, noMargin, 'top'), noMargin, 'zero gaps give a floating bar no margin')
// Uneven gaps and margins, every edge: the anchored edge takes half its own
// gap, the others keep theirs, and a theme margin is used as given.
const unevenGaps = { top: 10, right: 14, bottom: 18, left: 22 }
const unevenTheme = { top: 3, right: 7, bottom: 11, left: 13 }
for (const edge of ['top', 'right', 'bottom', 'left']) {
  const expected = Object.assign({}, unevenGaps, { [edge]: Math.round(unevenGaps[edge] / 2) })
  assertDeepEqual(bar.barMargins(true, noMargin, unevenGaps, edge), expected, `a default floating ${edge} bar halves only its own gap`)
  assertDeepEqual(bar.barMargins(true, unevenTheme, unevenGaps, edge), unevenTheme, `a floating ${edge} bar takes an uneven theme margin as given`)
}
assertEqual(bar.barRadius(false, 8, 12, 26), 0, 'a flush bar stays square whatever the theme radius')
assertEqual(bar.barRadius(true, undefined, 12, 26), 12, 'a floating bar follows Hyprland rounding when the theme sets none')
assertEqual(bar.barRadius(true, 4, 12, 26), 4, 'a theme radius overrides Hyprland rounding on a floating bar')
assertEqual(bar.barRadius(true, 0, 12, 26), 0, 'a theme radius of 0 keeps a floating bar square')
assertEqual(bar.barRadius(true, 40, 12, 26), 13, 'the radius is capped at half the bar thickness')
assertEqual(bar.floatsInGap(true, noMargin, 'top'), true, 'the default floating bar keeps the windows where they are')
assertEqual(bar.floatsInGap(true, themeMargin, 'top'), false, 'a theme margin is reserved on top of the bar')
assertEqual(bar.floatsInGap(false, noMargin, 'top'), false, 'a flush bar reserves only its own size')
// Only the edges a bar touches take a margin, so a theme margin on the far
// side alone neither floats the bar nor stops it floating in the gap.
const farOnly = { top: 0, right: 0, bottom: 10, left: 0 }
assertEqual(bar.barFloating(undefined, farOnly, 'top'), false, 'a margin only on the far side leaves a top bar flush')
assertEqual(bar.barFloating(undefined, farOnly, 'bottom'), true, 'the same margin floats a bottom bar, whose edge it is')
assertEqual(bar.barFloating(undefined, farOnly, 'left'), true, 'the same margin floats a side bar, which spans that edge')
assertEqual(bar.floatsInGap(true, farOnly, 'top'), true, 'a top bar switched to floating over a far-side margin floats in the gap')
assertDeepEqual(bar.barMargins(true, farOnly, gaps, 'top'), { top: 6, right: 12, bottom: 12, left: 12 }, 'and takes the gap margins, not the far-side theme margin')

// The strip hangs from its edge inside the margins of the edges it touches,
// not at its far face; a flush strip is the whole edge.
const inGapTop = { top: 6, right: 12, bottom: 12, left: 12 }
assertDeepEqual(bar.stripRect('top', noMargin, 26, 2000, 1250), { x: 0, y: 0, width: 2000, height: 26 }, 'a flush top strip spans the top edge')
assertDeepEqual(bar.stripRect('bottom', noMargin, 26, 2000, 1250), { x: 0, y: 1224, width: 2000, height: 26 }, 'a flush bottom strip spans the bottom edge')
assertDeepEqual(bar.stripRect('right', noMargin, 28, 2000, 1250), { x: 1972, y: 0, width: 28, height: 1250 }, 'a flush right strip spans the right edge')
assertDeepEqual(bar.stripRect('top', inGapTop, 26, 2000, 1250), { x: 12, y: 6, width: 1976, height: 26 }, 'a floating top strip is inset at its edge and both ends')
const unevenStrip = {
  top: { x: 13, y: 3, width: 1980, height: 26 },
  bottom: { x: 13, y: 1213, width: 1980, height: 26 },
  left: { x: 13, y: 3, width: 26, height: 1236 },
  right: { x: 1967, y: 3, width: 26, height: 1236 }
}
for (const edge of ['top', 'bottom', 'left', 'right']) {
  assertDeepEqual(bar.stripRect(edge, unevenTheme, 26, 2000, 1250), unevenStrip[edge], `a floating ${edge} strip takes each touching edge's own margin`)
}

// The bar window sits on the screen edge, so the zone counts from there: a
// theme margin is reserved on top of the bar, and a bar floating in the gap
// reserves what a flush bar does, so the windows stay put.
assertEqual(bar.reservedMargin(false, noMargin, 'top'), 0, 'a flush bar reserves only its size')
assertEqual(bar.reservedMargin(true, inGapTop, 'top'), 0, 'a bar floating in the gap reserves what a flush bar reserves')
for (const edge of ['top', 'right', 'bottom', 'left']) {
  assertEqual(bar.reservedMargin(false, unevenTheme, edge), unevenTheme[edge], `a theme margin is reserved on top of a ${edge} bar`)
  assertEqual(bar.reservedMargin(true, unevenTheme, edge), 0, `a ${edge} bar floating in the gap reserves what a flush bar reserves`)
}

// A theme margin sits a top bar below the edge, so the cutout reaches only the
// rest of the floor into it, and nothing once the margin clears it. A bar
// floating in the gap reserves only a flush bar's space, so it keeps the flush
// floor: a thinner bar there would move the windows when floating is toggled.
assertEqual(bar.notchReach(32, 0), 32, 'a flush top bar meets the whole cutout')
assertEqual(bar.notchReach(32, 10), 22, 'a top margin shortens how far the cutout reaches into the bar')
assertEqual(bar.notchReach(32, 32), 0, 'a top margin as tall as the cutout clears it')
assertEqual(bar.notchReach(32, 40), 0, 'a top margin past the cutout clears it')
assertEqual(bar.notchReach(0, 10), 0, 'a screen without a cutout has nothing to reach')
assertEqual(bar.notchReach(32, -4), 32, 'a negative margin counts as none')
assertEqual(bar.notchReach(32, 'x'), 32, 'an unreadable margin counts as none')
// The bar floats in the gap at the flush floor and reserves nothing past it,
// so it reserves exactly what the flush bar does.
const gapMargins = { top: 6, right: 12, bottom: 12, left: 12 }
assertEqual(Math.max(26, bar.notchReach(40, 0)) + bar.reservedMargin(true, gapMargins, 'top'), 40, 'a bar floating in the gap on a notched screen reserves what the flush bar reserves')

// gaps_out comes from hyprctl as a CSS-style list; each side is kept. Runs
// the real Style.qml function, in a block so its helpers stay local.
{
  const vm = require('vm')
  const styleFunction = name => styleQmlFunction(styleSource, name)
  const geometrySource = fs.readFileSync(root + '/shell/Commons/BorderGeometry.js', 'utf8').replace(/^\.pragma library\n/, '')
  const geometry = vm.createContext({})
  vm.runInContext(geometrySource, geometry)
  const gapsStyle = vm.createContext({ Geometry: geometry })
  vm.runInContext(['applyGapsOutOption', 'applyBatchOptionsJson'].map(styleFunction).join('\n') + '\nvar gapsOut = 5, gapsOutEdges = null', gapsStyle)
  const edges = () => JSON.parse(JSON.stringify(gapsStyle.gapsOutEdges))
  gapsStyle.applyBatchOptionsJson('{"option":"general:gaps_out","css":"10 20 30 40"}')
  assertDeepEqual(edges(), { top: 10, right: 20, bottom: 30, left: 40 }, 'per-side gaps_out reaches the floating bar')
  gapsStyle.applyBatchOptionsJson('{"option":"general:gaps_out","css":"12"}')
  assertDeepEqual(edges(), { top: 12, right: 12, bottom: 12, left: 12 }, 'a single gaps_out value applies to every side')
  // [bar] radius is a number like the sizes; margin stays a raw list.
  const parseStyle = vm.createContext({})
  vm.runInContext(['barToken', 'barInsetToken', 'boolToken', 'applyShellValues'].map(styleFunction).join('\n') + '\nvar fontScale = 1, barScaleWithFont = true, barOverrides = {}, themeFont = {}, themeIcons = {}', parseStyle)
  parseStyle.applyShellValues({ 'bar.radius': '9', 'bar.margin': '4 8' })
  assertEqual(parseStyle.barInsetToken('radius', 0), 9, '[bar] radius in shell.toml reaches the bar')
  assertEqual(parseStyle.barOverrides.margin, '4 8', '[bar] margin reaches the bar as the list it was written as')
  gapsStyle.applyBatchOptionsJson('not json')
  assertDeepEqual(edges(), { top: 12, right: 12, bottom: 12, left: 12 }, 'unreadable hyprctl output keeps the last gaps')
}

// [bar] margin and radius reach the bar through the same parser.
style.applyShellValues({ 'bar.margin': '4 8', 'bar.radius': '8' })
assertEqual(style.barOverrides.margin, '4 8', '[bar] margin in shell.toml reaches the bar as the list it was written as')
assertEqual(style.barOverrides.radius, 8, '[bar] radius in shell.toml reaches the bar')

// A widget's slot can be on the bar without being drawn (hidden by the
// widget, or folded away by a drag), so panel routing has to pick the one
// that is actually on screen, whichever registered first.
const drawn = { moduleName: 'omarchy.clock', visible: true, width: 28, height: 81 }
const undrawn = { moduleName: 'omarchy.clock', visible: true, width: 0, height: 26 }
assertEqual(bar.isDrawnSlot(drawn), true, 'bar recognises a drawn slot')
assertEqual(bar.isDrawnSlot(undrawn), false, 'bar recognises a slot with nothing drawn')
assertEqual(bar.pickDrawnSlot([undrawn, drawn]), drawn, 'bar picks the drawn slot when an undrawn one registers first')
assertEqual(bar.pickDrawnSlot([drawn, undrawn]), drawn, 'bar picks the drawn slot when it registers first')
assertEqual(bar.pickDrawnSlot([undrawn]), undrawn, 'bar falls back to an undrawn slot when nothing is drawn')
assertEqual(bar.pickDrawnSlot([]), null, 'bar reports no slot when there are none')
assertEqual(bar.pickDrawnSlot(null), null, 'bar tolerates a missing slot list')

// A described cutoutWidth, or a calibrated [bar] notch-width, splits the center
// sections around the notch instead of moving them beside the right one.
const mode = (width, height) => ({ width, height })
const wide = bar.parseCutouts(JSON.stringify({ panels: [
  { connector: 'eDP', width: 3024, height: 1964, top: 64, cutoutWidth: 370 },
  { connector: 'eDP', width: 2560, height: 1664, top: 56, cutoutWidth: 2560 }
] }))
assertEqual(wide.length, 2, 'an unusable cutoutWidth keeps its panel')
assertEqual(wide[1].cutoutWidth, undefined, 'a cutoutWidth as wide as the panel is left out')
assertEqual(bar.notchSpan(wide, 'top', 'eDP-1', 1512, 982, 2, mode(3024, 1964), 0), 185, 'the described width is in logical pixels')
assertEqual(bar.notchSpan(wide, 'top', 'eDP-1', 1890, 1228, 2, mode(3024, 1964), 0), 232, 'a fractional scale rounds the width up')
assertEqual(bar.centerBesideRight(wide, 'top', 'eDP-1', 1512, 982, 2, mode(3024, 1964), 0), false, 'a notch of known width splits the center sections')
assertEqual(bar.centerBesideRight(wide, 'top', 'eDP-1', 1280, 832, 2, mode(2560, 1664), 0), true, 'one of unknown width still moves them beside the right one')
assertEqual(bar.notchSpan(wide, 'top', 'eDP-1', 1280, 832, 2, mode(2560, 1664), 190), 190, 'a calibrated notch-width stands in for a missing one')
assertEqual(bar.centerBesideRight(wide, 'top', 'eDP-1', 1280, 832, 2, mode(2560, 1664), 190), false, 'and splits the center sections too')
assertEqual(bar.notchSpan(wide, 'top', 'DP-1', 2560, 1440, 1, mode(2560, 1440), 190), 0, 'a calibrated notch-width never reaches an external monitor')
assertEqual(bar.notchSpan(wide, 'top', 'eDP-1', 1512, 982, 2, mode(3024, 1964), 2000), 185, 'an override wider than the screen falls back to the described width')
assertEqual(bar.notchSpan(wide, 'bottom', 'eDP-1', 1512, 982, 2, mode(3024, 1964), 0), 0, 'a bottom bar has no notch to split around')

assertDeepEqual(bar.notchFit(40, 100, 40, 80, 20), { begin: true, box: true, end: true }, 'an exact fit keeps all sections')
assertDeepEqual(bar.notchFit(39, 99, 40, 80, 20), { begin: false, box: true, end: false }, 'the clock stays when only its neighbours overflow')
assertDeepEqual(bar.notchFit(40, 79, 40, 80, 20), { begin: true, box: false, end: false }, 'a crowded right side leaves the left side alone')
assertEqual(bar.pickDrawnSlot([{ ...drawn, enabled: false }, drawn]), drawn, 'a crowded copy cannot steal a panel from a visible one')
assertEqual(
  bar.pickPanelSlot([
    { slot: { ...drawn, id: 'crowded', enabled: false }, screenName: 'eDP-1', opened: false },
    { slot: { ...drawn, id: 'external' }, screenName: 'DP-1', opened: false }
  ], 'eDP-1').id,
  'external',
  'pickPanelSlot skips a crowded disabled copy on the focused screen in favour of a drawn copy'
)
assertEqual(
  bar.pickPanelSlot([
    { slot: { ...drawn, id: 'crowded-open', enabled: false }, screenName: 'eDP-1', opened: true },
    { slot: { ...drawn, id: 'external' }, screenName: 'DP-1', opened: false }
  ], 'eDP-1').id,
  'crowded-open',
  'pickPanelSlot still reaches an already open panel even if crowding later disabled its slot'
)

// The bar drops its input under a real fullscreen window on its workspace, so
// the window gets the clicks along the edge; a maximized one keeps the bar.
const output = { x: 0, y: 0, width: 1280, height: 800 }
const toplevel = (id, fullscreen, name = String(id), x = 0) => ({ workspace: { id, name }, lastIpcObject: { fullscreen, at: [x, 0], size: [1280, 800] } })
const fullscreenOn = (windows, hasFullscreen = true, special = '') => bar.fullscreenOn(windows, 4, hasFullscreen, special, output)
assertEqual(fullscreenOn([toplevel(4, 0), toplevel(4, 2)]), true, 'a fullscreen window takes the bar edge')
assertEqual(fullscreenOn([toplevel(4, 1)]), false, 'a maximized window leaves the bar clickable')
assertEqual(fullscreenOn([toplevel(9, 2)]), false, 'fullscreen on another workspace leaves the bar clickable')
assertEqual(fullscreenOn([{ workspace: null, lastIpcObject: null }]), false, 'a toplevel without a workspace is ignored')
assertEqual(fullscreenOn([toplevel(4, 2)], false), false, 'a fullscreen column out of view leaves the bar clickable')
assertEqual(fullscreenOn([toplevel(4, 2), toplevel(4, 1)], true, 'special:qconsole'), false, 'a nonfullscreen special workspace over fullscreen leaves the bar clickable')
assertEqual(fullscreenOn([toplevel(4, 2), toplevel(-1, 2, 'special:qconsole')], false, 'special:qconsole'), true, 'fullscreen in the visible special workspace takes the bar edge')
assertEqual(fullscreenOn([toplevel(-1, 2, 'special:other')], true, 'special:qconsole'), false, 'another special workspace with the same synthetic id is ignored')
assertEqual(fullscreenOn([toplevel(4, 2, '4', -1887), toplevel(4, 1)]), false, 'a maximized column does not revive an offscreen fullscreen column')
assertEqual(fullscreenOn([toplevel(4, 2)]), true, 'closing the special workspace restores fullscreen click-through')
assertEqual(bar.fullscreenOn([toplevel(4, 2, '4', -1280)], 4, true, '', { x: -1280, y: 0, width: 1280, height: 800 }), true, 'fullscreen on a monitor left of the origin takes its own bar edge')
const roundedFullscreen = toplevel(4, 2)
roundedFullscreen.lastIpcObject.size = [1279, 799]
assertEqual(fullscreenOn([roundedFullscreen]), true, 'rounded fullscreen geometry still covers the output')

// A bar surface is built per monitor, so a panel hotkey has one live copy of
// the widget per screen to choose between.
const internal = { moduleName: 'omarchy.audio', visible: true, width: 28, height: 81 }
const external = { moduleName: 'omarchy.audio', visible: true, width: 28, height: 81 }
const row = (slot, screenName, opened) => ({ slot, screenName, opened: opened === true })
const copies = [row(internal, 'eDP-1'), row(external, 'DP-1')]
assertEqual(
  bar.pickPanelSlot(copies, 'DP-1'),
  external,
  'bar summons a panel on the focused monitor'
)
assertEqual(
  bar.pickPanelSlot(copies, 'eDP-1'),
  internal,
  'bar summons a panel on the focused monitor whichever one it is'
)
assertEqual(
  bar.pickPanelSlot(copies, 'HDMI-A-1'),
  internal,
  'bar falls back to any live copy when the focused monitor has no bar'
)
assertEqual(
  bar.pickPanelSlot(copies, ''),
  internal,
  'bar falls back to any live copy before Hyprland reports a focused monitor'
)
assertEqual(
  bar.pickPanelSlot([row(internal, 'eDP-1', true), row(external, 'DP-1')], 'DP-1'),
  internal,
  'bar hides the panel that is open rather than the focused monitor copy'
)
assertEqual(
  bar.pickPanelSlot(
    [row(undrawn, 'DP-1'), row(drawn, 'DP-1'), row(internal, 'eDP-1')],
    'DP-1'
  ),
  drawn,
  'bar still picks the drawn slot among the focused monitor copies'
)
assertEqual(bar.pickPanelSlot([], 'DP-1'), null, 'bar reports no panel slot when there are none')
assertEqual(bar.pickPanelSlot(null, 'DP-1'), null, 'bar tolerates a missing panel slot list')

// The menu's hardware rows ask the shell which panels would open.
const vm = require('vm')
const qmlFunction = (file, name) => fs.readFileSync(`${root}/${file}`, 'utf8').match(new RegExp(`  function ${name}\\([\\s\\S]*?\\n  \\}`))[0]
const panelWidgets = {
  'omarchy.audio': {},
  'omarchy.bluetooth': { panelAvailable: false },
  'omarchy.power': { panelAvailable: true },
  'me.network': {}
}
const barCtx = { findPanelWidget: id => panelWidgets[id] || null }
vm.runInNewContext(qmlFunction('shell/plugins/bar/Bar.qml', 'canSummonBarWidget'), barCtx)
const panelCtx = {
  bar: { summonBarWidget() {}, canSummonBarWidget: barCtx.canSummonBarWidget },
  isBarWidgetPanelPlugin: id => id !== 'omarchy.osd',
  pluginRegistry: {
    installedPlugins: { 'omarchy.audio': 1, 'omarchy.bluetooth': 1, 'omarchy.monitor': 1, 'omarchy.network': 1, 'omarchy.osd': 1, 'omarchy.power': 1 },
    resolveEnabledId: id => id === 'omarchy.network' ? 'me.network' : id,
    isEnabled: () => true,
    inBar: id => id === 'omarchy.monitor'
  }
}
panelCtx.shell = panelCtx
vm.runInNewContext(qmlFunction('shell/shell.qml', 'openablePanels'), panelCtx)
assertDeepEqual(
  Array.from(panelCtx.openablePanels()),
  ['omarchy.audio', 'omarchy.network', 'omarchy.power'],
  'shell lists panels on the bar with their hardware present, and a clone under the built-in id'
)
delete panelCtx.bar.canSummonBarWidget
assertDeepEqual(Array.from(panelCtx.openablePanels()), ['omarchy.monitor'], 'shell goes by the widgets on a replacement bar that cannot say what opens')
panelCtx.bar = null
assertDeepEqual(Array.from(panelCtx.openablePanels()), [], 'shell lists no panels without a bar')

const clockSlot = { id: 'clock' }
const traySlot = { id: 'tray' }
const horizontalTargets = [
  { slot: clockSlot, x: 100, y: 0, width: 100, height: 26 },
  { slot: traySlot, x: 500, y: 0, width: 50, height: 26 }
]
assertDeepEqual(
  bar.nearestDropTarget(horizontalTargets, { x: 240, y: 13 }, false),
  { slot: clockSlot, after: true },
  'bar resolves free space beside a widget to its nearest insertion edge'
)
assertDeepEqual(
  bar.nearestDropTarget(horizontalTargets, { x: 460, y: 13 }, false),
  { slot: traySlot, after: false },
  'bar resolves free space before a widget to its nearest insertion edge'
)
assertDeepEqual(
  bar.nearestDropTarget(horizontalTargets, { x: 125, y: 13 }, false),
  { slot: clockSlot, after: false },
  'bar resolves the first half of a widget before it'
)
assertDeepEqual(
  bar.nearestDropTarget(horizontalTargets, { x: 175, y: 13 }, false),
  { slot: clockSlot, after: true },
  'bar resolves the second half of a widget after it'
)
assertDeepEqual(
  bar.nearestDropTarget([
    { slot: clockSlot, x: 0, y: 100, width: 26, height: 80 }
  ], { x: 13, y: 220 }, true),
  { slot: clockSlot, after: true },
  'vertical bars resolve free space along their vertical axis'
)
assertEqual(bar.nearestDropTarget([], { x: 10, y: 10 }, false), null, 'bar reports no insertion edge without targets')

// A drag moves an entry by index, as the drag found it.
const moveLayout = () => ({ bar: { layout: { left: ['a', { id: 'b', tag: 'x' }, { id: 'b', tag: 'y' }, 'c'], right: ['d'] } } })
const moved = (config) => Object.fromEntries(Object.entries(config.bar.layout).map(([region, entries]) => [region, entries.map(entry => typeof entry === 'string' ? entry : entry.id + entry.tag)]))
let moveConfig = moveLayout()
assertEqual(bar.moveEntry(moveConfig, { from: { region: 'left', index: 2, id: 'b' }, to: { region: 'left', index: 0 } }), true, 'a drag moves an entry within its section')
assertDeepEqual(moved(moveConfig), { left: ['by', 'a', 'bx', 'c'], right: ['d'] }, 'the second of two entries with one id moves when it is the one dragged')
moveConfig = moveLayout()
bar.moveEntry(moveConfig, { from: { region: 'left', index: 1, id: 'b' }, to: { region: 'left', index: 3 } })
assertDeepEqual(moved(moveConfig).left, ['a', 'by', 'bx', 'c'], 'a drop before a later widget lands just before it')
moveConfig = moveLayout()
bar.moveEntry(moveConfig, { from: { region: 'left', index: 0, id: 'a' }, to: { region: 'left', index: -1 } })
assertDeepEqual(moved(moveConfig).left, ['bx', 'by', 'c', 'a'], 'a drop at the end of the section lands after its last entry')
moveConfig = moveLayout()
bar.moveEntry(moveConfig, { from: { region: 'left', index: 2, id: 'b' }, to: { region: 'centerEnd', index: -1 } })
assertDeepEqual(moved(moveConfig), { left: ['a', 'bx', 'c'], right: ['d'], centerEnd: ['by'] }, 'a drop in a section the config lacks makes it')
moveConfig = moveLayout()
assertEqual(bar.moveEntry(moveConfig, { from: { region: 'left', index: 1, id: 'b' }, to: { region: 'left', index: 2 } }), false, 'a drop back where the entry was changes nothing')
assertEqual(bar.moveEntry(moveConfig, { from: { region: 'left', index: 0, id: 'b' }, to: { region: 'right', index: 0 } }), false, 'a layout that changed since the drag started is left alone')
assertDeepEqual(moved(moveConfig), moved(moveLayout()), 'a move that does not apply leaves the layout as it was')
assertEqual(bar.moveEntry(moveConfig, { from: { region: 'nowhere', index: 0, id: 'a' }, to: { region: 'left', index: 0 } }), false, 'a move from an unknown section changes nothing')
// The bar leaves out entries that aren't widgets, and its indexes do too.
const strayConfig = { bar: { layout: { left: [42, 'a', {}, 'b', 'c'] } } }
assertEqual(bar.moveEntry(strayConfig, { from: { region: 'left', index: 2, id: 'c' }, to: { region: 'left', index: 1 } }), true, 'a drag moves by the bar\'s indexes past entries it leaves out')
assertDeepEqual(strayConfig.bar.layout.left, [42, 'a', {}, 'c', 'b'], 'the move lands among the widgets the bar drew, leaving the rest alone')
const aliasConfig = { bar: { layout: { left: ['clock', 'b'] } } }
assertEqual(bar.moveEntry(aliasConfig, { from: { region: 'left', index: 0, id: 'omarchy.clock' }, to: { region: 'left', index: -1 } }, entry => entry === 'clock' ? { id: 'omarchy.clock' } : entry), true, 'an entry is matched by the id the bar knows it by')
assertDeepEqual(aliasConfig.bar.layout.left, ['b', 'clock'], 'and moved as it is written')

// A widget dragged off the bar leaves just its own entry, found as a move
// finds it.
let removeConfig = moveLayout()
assertEqual(bar.removeEntry(removeConfig, { region: 'left', index: 2, id: 'b' }), true, 'a widget dragged off the bar leaves the layout')
assertDeepEqual(moved(removeConfig), { left: ['a', 'bx', 'c'], right: ['d'] }, 'the second of two entries with one id goes when it is the one dragged off')
removeConfig = moveLayout()
assertEqual(bar.removeEntry(removeConfig, { region: 'left', index: 0, id: 'b' }), false, 'a layout that changed since the drag started is left alone')
assertEqual(bar.removeEntry(removeConfig, { region: 'centerEnd', index: 0, id: 'b' }), false, 'a removal from a section the config lacks changes nothing')
assertEqual(bar.removeEntry(removeConfig, { region: 'left', index: 9, id: 'b' }), false, 'a removal past the end of the section changes nothing')
assertDeepEqual(moved(removeConfig), moved(moveLayout()), 'a removal that does not apply leaves the layout as it was')
const strayRemoval = { bar: { layout: { left: [42, 'a', {}, 'b', 'c'] } } }
assertEqual(bar.removeEntry(strayRemoval, { region: 'left', index: 1, id: 'b' }), true, 'a removal counts by the bar\'s indexes past entries it leaves out')
assertDeepEqual(strayRemoval.bar.layout.left, [42, 'a', {}, 'c'], 'and leaves the entries it left out alone')

// Removal arms only once the drag is well clear of the bar strip.
assertEqual(bar.dragDistanceOutside({ x: 400, y: 12 }, 1000, 26), 0, 'a drag along the bar is no distance off it')
assertEqual(bar.dragDistanceOutside({ x: 0, y: 26 }, 1000, 26), 0, 'the strip\'s own edge still counts as on the bar')
assertEqual(bar.dragDistanceOutside({ x: 400, y: 86 }, 1000, 26), 60, 'a drag below a top bar is measured from the strip\'s inner edge')
assertEqual(bar.dragDistanceOutside({ x: 1030, y: 66 }, 1000, 26), 50, 'a drag off a corner is the straight-line distance past it')
assertEqual(bar.dragDistanceOutside({ x: -20, y: 12 }, 1000, 26), 20, 'a drag off the end of the bar counts too')
assertEqual(bar.dragDistanceOutside({ x: NaN, y: 12 }, 1000, 26), 0, 'a point with no position is no distance off')

// Horizontal bar: indicators in centerBegin, the clock alone in the center box
// at 340-400, weather in centerEnd, the menu far off in the left section.
const menuSlot = { id: 'menu' }
const indicatorsSlot = { id: 'indicators' }
const boxClock = { id: 'clock' }
const weatherSlot = { id: 'weather' }
const dropRow = (slot, region, x, width) => ({ slot, region, x, y: 0, width, height: 26 })
const menu = dropRow(menuSlot, 'left', 0, 30)
const indicators = dropRow(indicatorsSlot, 'centerBegin', 300, 40)
const clock = dropRow(boxClock, 'center', 340, 60)
const weather = dropRow(weatherSlot, 'centerEnd', 400, 40)
const box = { x: 340, y: 0, width: 60, height: 26 }
const full = [menu, indicators, clock, weather]
assertDeepEqual(bar.centerDropTarget(full, box, { x: 345 }, false), { slot: boxClock, after: false }, 'a drop over the box lands among its widgets')
assertDeepEqual(bar.centerDropTarget(full, box, { x: 395 }, false), { slot: boxClock, after: true }, 'a drop over the end of the box lands after its last widget')
assertDeepEqual(bar.centerDropTarget(full, box, { x: 338 }, false), { slot: indicatorsSlot, after: true }, 'a drop just before the box lands at the end of centerBegin')
assertDeepEqual(bar.centerDropTarget(full, box, { x: 402 }, false), { slot: weatherSlot, after: false }, 'a drop just after the box lands at the start of centerEnd')
assertDeepEqual(bar.centerDropTarget([menu, clock], box, { x: 330 }, false), { region: 'centerBegin', after: true }, 'beside the box with centerBegin empty, a drop starts centerBegin')
assertDeepEqual(bar.centerDropTarget([menu, clock], box, { x: 150 }, false, null, 150), { region: 'centerBegin', after: true }, 'across a notch, a drop at its left edge starts an empty centerBegin')
assertDeepEqual(bar.centerDropTarget([menu, clock], box, { x: 326 }, false, null, 150), { slot: boxClock, after: false }, 'a notch drop near the start of the box lands before its clock')
assertDeepEqual(bar.centerDropTarget([menu, clock], box, { x: 410 }, false), { region: 'centerEnd', after: false }, 'beside the box with centerEnd empty, a drop starts centerEnd')
// Crowded center neighbours stay out of reach so drops cannot land in hidden sections.
const trayRight = dropRow({ id: 'tray' }, 'right', 430, 40)
const notchBegin = dropRow(indicatorsSlot, 'centerBegin', 110, 40)
const notchEnd = dropRow(weatherSlot, 'centerEnd', 400, 25)
assertDeepEqual(bar.centerDropTarget([menu, clock, trayRight], box, { x: 410 }, false, null, 150, true, false), { slot: trayRight.slot, after: false }, 'a drop past the box skips a crowded centerEnd and lands on the right section')
assertDeepEqual(bar.centerDropTarget([menu, notchBegin, clock], box, { x: 410 }, false, null, 150, true, false), { slot: menuSlot, after: true }, 'a hidden centerEnd never bounces a drop across the notch into a visible centerBegin widget')
assertDeepEqual(bar.centerDropTarget([menu, clock, notchEnd, trayRight], box, { x: 140 }, false, null, 150, false, true), { slot: menuSlot, after: true }, 'a drop left of the notch skips a crowded centerBegin and never jumps to a visible centerEnd widget')
assertDeepEqual(bar.centerDropTarget([clock, notchEnd], box, { x: 140 }, false, null, 150, false, true), null, 'a hidden centerBegin with no left widgets does not jump across the notch to centerEnd')
assertDeepEqual(bar.centerDropTarget([notchBegin, clock], box, { x: 410 }, false, null, 150, true, false), null, 'a hidden centerEnd with no right widgets does not jump across the notch to centerBegin')
assertDeepEqual(bar.centerDropTarget([menu, clock, trayRight], box, { x: 320 }, false, null, 150, false, true), { slot: boxClock, after: false }, 'in the notch gap with centerBegin hidden, a drop near the box lands before its clock')
assertEqual(bar.centerDropTarget([clock], box, { x: 410 }, false, null, 150, false, false), null, 'off the box with both neighbours hidden and no outer widgets, no drop lands')
assertDeepEqual(bar.centerDropTarget([clock], box, { x: 350 }, false, null, 150, false, false), { slot: boxClock, after: false }, 'over the box with both neighbours hidden, a drop still lands in the box')
assertDeepEqual(bar.centerDropTarget([menu, notchBegin, trayRight], box, { x: 360 }, false, null, 150, true, false, false), { slot: trayRight.slot, after: false }, 'when the center box is hidden, a drop over its span lands on the right section rather than in the hidden box')
assertEqual(bar.centerDropTarget([notchBegin], box, { x: 420 }, false, null, 150, true, false, false), null, 'when the center box is hidden, a drop on the right side never crosses the notch into centerBegin')
assertDeepEqual(bar.centerDropTarget([menu, notchBegin, trayRight], box, { x: 145 }, false, null, 150, true, false, false), { slot: indicatorsSlot, after: true }, 'when only the right side is crowded out, drops left of the notch still reach centerBegin')
// The box grows to take in a widget dropped from outside; over the room it
// has opened, the drop still lands in the box.
const grown = { x: 320, y: 0, width: 100, height: 26 }
assertDeepEqual(bar.centerDropTarget(full, grown, { x: 325 }, false), { slot: boxClock, after: false }, 'a drop over the room the box has opened still lands in it')
assertDeepEqual(bar.centerDropTarget([menu, clock], grown, { x: 430 }, false), { region: 'centerEnd', after: false }, 'off the box, its widgets are out of reach')

// An empty box takes no room, so a drop reaches into it over the bar's
// thickness, centered on it, over the widgets either side of it as well.
assertDeepEqual(bar.centerDropZone({ x: 500, y: 0, width: 0, height: 26 }, 26, false), { x: 487, y: 0, width: 26, height: 26 }, 'an empty box is hit across the bar\'s thickness, centered on it')
assertDeepEqual(bar.centerDropZone(box, 26, false), box, 'a box longer than the bar is thick is hit just where it is')
assertDeepEqual(bar.centerDropZone({ x: 0, y: 300, width: 28, height: 10 }, 28, true), { x: 0, y: 291, width: 28, height: 28 }, 'a vertical bar grows the zone along y')
assertEqual(bar.centerDropZone(null, 26, false), null, 'a bar without a center box has no zone')
const empty = bar.centerDropZone({ x: 500, y: 0, width: 0, height: 26 }, 26, false)
const meeting = [menu, dropRow(indicatorsSlot, 'centerBegin', 460, 40), dropRow(weatherSlot, 'centerEnd', 500, 40)]
assertDeepEqual(bar.centerDropTarget([menu], empty, { x: 500 }, false), { region: 'center', after: true }, 'a drop on the empty box puts the widget in it')
assertDeepEqual(bar.centerDropTarget(meeting, empty, { x: 489 }, false), { region: 'center', after: true }, 'a drop over the inner end of centerBegin, near the empty box, lands in the box')
assertDeepEqual(bar.centerDropTarget(meeting, empty, { x: 511 }, false), { region: 'center', after: true }, 'a drop over the inner end of centerEnd, near the empty box, lands in the box')
assertDeepEqual(bar.centerDropTarget(meeting, empty, { x: 485 }, false), { region: 'centerBegin', after: true }, 'a drop just short of the empty box lands at the end of centerBegin')
assertDeepEqual(bar.centerDropTarget(meeting, empty, { x: 515 }, false), { region: 'centerEnd', after: false }, 'a drop just past the empty box lands at the start of centerEnd')
assertDeepEqual(bar.centerDropTarget(meeting, empty, { x: 470 }, false), { slot: indicatorsSlot, after: false }, 'further off, a drop lands by the nearest widget')
assertDeepEqual(bar.centerDropTarget([menu], empty, { x: 20 }, false), { slot: menuSlot, after: true }, 'a drop far from the box still lands by the nearest widget')
// A widget picked up beside the empty box goes back where it was while the
// pointer is over its own room, though the box reaches over it.
assertDeepEqual(bar.centerDropTarget(meeting, empty, { x: 506 }, false, weatherSlot), { slot: weatherSlot, after: false }, 'a drop over the dragged widget\'s own room puts it back, near the empty box as it is')
assertDeepEqual(bar.centerDropTarget(meeting, empty, { x: 495 }, false, weatherSlot), { region: 'center', after: true }, 'past its own room, the dragged widget goes into the box')
assertDeepEqual(bar.centerDropTarget([menu, dropRow(indicatorsSlot, 'centerBegin', 460, 40), dropRow(weatherSlot, 'centerEnd', 500, 0)], empty, { x: 500 }, false, weatherSlot), { region: 'center', after: true }, 'folded away, the dragged widget holds no room against the box')

// Vertical bars measure along y.
const vbox = { x: 0, y: 400, width: 26, height: 50 }
const vclock = { slot: boxClock, region: 'center', x: 0, y: 400, width: 26, height: 50 }
assertDeepEqual(bar.centerDropTarget([vclock], vbox, { x: 13, y: 440 }, true), { slot: boxClock, after: true }, 'vertical bars drop into the box along y')
assertDeepEqual(bar.centerDropTarget([vclock], vbox, { x: 13, y: 380 }, true), { region: 'centerBegin', after: true }, 'vertical bars drop above the box into centerBegin')
assertDeepEqual(bar.centerDropTarget([vclock], vbox, { x: 13, y: 470 }, true), { region: 'centerEnd', after: false }, 'vertical bars drop below the box into centerEnd')
assertDeepEqual(bar.centerDropTarget(full, null, { x: 345 }, false), bar.nearestDropTarget(full, { x: 345 }, false), 'a bar without a center box resolves drops as before')
assertEqual(bar.centerDropTarget(full, box, {}, false), null, 'an unreadable pointer resolves to no drop')

// A lifted widget answers at the point it left, so the pointer can put it back.
const lifted = { id: 'lifted' }
assertDeepEqual(
  bar.nearestDropTarget([{ slot: lifted, x: 200, y: 0, width: 0, height: 26 }, ...horizontalTargets], { x: 205, y: 13 }, false),
  { slot: lifted, after: false },
  'a widget with no room left still answers at its point'
)

// Where a drop opens room, by the keys each section shows: before the widget
// it lands by, or at the end of the section. In the left section a, the
// dragged b and c; the indicators alone in centerBegin.
const gapA = { widgetKey: 'a#1', region: 'left' }
const gapB = { widgetKey: 'b#2', region: 'left' }
const gapC = { widgetKey: 'c#3', region: 'left' }
const gapInd = { widgetKey: 'ind#4', region: 'centerBegin' }
const gapKeys = { left: ['a#1', 'b#2', 'c#3'], centerBegin: ['ind#4'], center: [], centerEnd: [], right: [], tray: [] }
const gapSource = { key: 'b#2', region: 'left' }
const home = { region: 'left', index: 1, home: true }
assertDeepEqual(bar.dropRoom({ slot: gapA, after: true }, gapSource, gapKeys), home, 'a drop after the widget before it puts the dragged widget back')
assertDeepEqual(bar.dropRoom({ slot: gapC, after: false }, gapSource, gapKeys), home, 'a drop before the widget after it puts the dragged widget back')
assertDeepEqual(bar.dropRoom({ slot: gapB, after: true }, gapSource, gapKeys), home, 'a drop on the dragged widget puts it back')
assertDeepEqual(bar.dropRoom(null, gapSource, gapKeys), home, 'the pointer off the bar puts the dragged widget back')
assertDeepEqual(bar.dropRoom({ slot: gapA, after: false }, gapSource, gapKeys), { region: 'left', index: 0, home: false }, 'a drop before a widget opens room before it')
assertDeepEqual(bar.dropRoom({ slot: gapC, after: true }, gapSource, gapKeys), { region: 'left', index: 3, home: false }, 'a drop after the last widget opens room at the end of the section')
assertDeepEqual(bar.dropRoom({ slot: gapInd, after: true }, gapSource, gapKeys), { region: 'centerBegin', index: 1, home: false }, 'a drop after the last widget of a section opens room at its end')
assertDeepEqual(bar.dropRoom({ region: 'centerBegin', after: true }, gapSource, gapKeys), { region: 'centerBegin', index: 1, home: false }, 'a drop at the end of a section opens the same room')
const fromElsewhere = { key: 'ind#4', region: 'centerBegin' }
assertDeepEqual(bar.dropRoom({ slot: gapA, after: true }, fromElsewhere, gapKeys), bar.dropRoom({ slot: gapB, after: false }, fromElsewhere, gapKeys), 'after one widget and before the next open the same room')
assertDeepEqual(bar.dropRoom({ region: 'centerEnd', after: false }, gapSource, gapKeys), { region: 'centerEnd', index: 0, home: false }, 'a drop in an empty section opens room in the section')
assertDeepEqual(bar.dropRoom({ region: 'center', after: true }, gapSource, gapKeys), { region: 'center', index: 0, home: false }, 'a drop in the empty box opens room in the box')
assertDeepEqual(bar.dropRoom({ region: 'center', after: true }, { key: 'clock#5', region: 'center' }, { center: ['clock#5'] }), { region: 'center', index: 0, home: true }, 'the only widget in the box dropped back on the empty box stays put')
// The drop is placed by the bar as it is now, so a widget that shows itself
// mid-drag, hidden as the drag started, can be dropped beside.
const shown = { widgetKey: 'd#6', region: 'right' }
assertDeepEqual(bar.dropRoom({ slot: shown, after: true }, gapSource, Object.assign({}, gapKeys, { right: ['d#6'] })), { region: 'right', index: 1, home: false }, 'a widget that has just shown itself can be dropped beside')
assertDeepEqual(bar.dropRoom({ slot: { widgetKey: 'gone#7', region: 'right' }, after: true }, gapSource, gapKeys), home, 'a drop by a widget the layout no longer holds puts the dragged widget back')
// A widget that draws nothing, as the keyboard layout with one layout, takes
// no place of its own: either side of it is the same place, and beside the
// dragged widget, home.
const hiddenKeys = { right: ['tray#1', 'kb#2', 'agents#3', 'net#4'] }
const drawnNow = { 'tray#1': true, 'agents#3': true, 'net#4': true }
const agents = { key: 'agents#3', region: 'right' }
assertEqual(bar.dropRoom({ slot: { widgetKey: 'tray#1', region: 'right' }, after: true }, agents, hiddenKeys, drawnNow).home, true, 'a drop after the widget before the dragged one, past a hidden one, puts it back')
const fromLeft = { key: 'menu#5', region: 'left' }
assertDeepEqual(bar.dropRoom({ slot: { widgetKey: 'tray#1', region: 'right' }, after: true }, fromLeft, hiddenKeys, drawnNow), bar.dropRoom({ slot: { widgetKey: 'agents#3', region: 'right' }, after: false }, fromLeft, hiddenKeys, drawnNow), 'after one widget and before the next drawn one are the same place')

// A move crossfades: the place left behind gives up the room as the new one
// takes it, however far apart, and the places together always hold all of it.
let crossfade = { 'right:0': 1 }
crossfade = bar.fadeShares(crossfade, 'right:3', 0.25)
assertDeepEqual(crossfade, { 'right:0': 0.75, 'right:3': 0.25 }, 'the new place takes the room as the old one gives it up, with nothing in between')
crossfade = bar.fadeShares(crossfade, 'right:3', 1)
assertDeepEqual(crossfade, { 'right:3': 1 }, 'a place that has given up all of the room is dropped')
// Moving again before the last move has finished: every place but the target
// keeps giving up the room, and the target holds the rest.
let retarget = bar.fadeShares({ 'right:0': 0.6, 'right:3': 0.4 }, 'right:1', 0.1)
assertEqual(Object.keys(retarget).length, 3, 'a place still handing over keeps handing over after the target moves on')
assert(Math.abs(Object.values(retarget).reduce((sum, share) => sum + share, 0) - 1) < 1e-9, 'the places still hold the whole room')
assert(Math.abs(retarget['right:1'] - 0.2) < 1e-9, 'the new target holds what the others have given up')
assertDeepEqual(bar.fadeShares({ 'right:0': 0.5, 'centerEnd:1': 0.5 }, 'centerEnd:1', 0), { 'right:0': 0.5, 'centerEnd:1': 0.5 }, 'a move to another section hands the room over the same way')

assertEqual(bar.normalizePosition('left'), 'left', 'bar accepts valid positions')
assertEqual(bar.normalizePosition('sideways'), 'top', 'bar defaults invalid positions')
assertDeepEqual(bar.entrySettings({ id: 'omarchy.clock', format: 'HH:mm' }), { format: 'HH:mm' }, 'bar extracts entry settings')
assertEqual(bar.entryId({ id: 'omarchy.clock' }), 'omarchy.clock', 'bar extracts object entry ids')
assertEqual(bar.entryId('omarchy.clock'), 'omarchy.clock', 'bar extracts string entry ids')

// The section list lives in Util for QML and in BarModel and TrayModel for
// plain JS; all three run the bar the same way.
const utilSource = fs.readFileSync(root + '/shell/Commons/Util.qml', 'utf8')
const utilSections = JSON.parse(utilSource.match(/readonly property var barSections: (\[[^\]]*\])/)[1])
assertDeepEqual(bar.sections, ['left', 'centerBegin', 'center', 'centerEnd', 'right', 'tray'], 'the bar runs left, centerBegin, center, centerEnd, right, with tray in the tray\'s drawer')
assertDeepEqual(utilSections, bar.sections, 'Util and BarModel list the same bar sections')
const trayModel = requireFromRoot('shell/plugins/bar/widgets/TrayModel.js')
for (const section of bar.sections)
  assert(trayModel.layoutHasWidget({ [section]: ['omarchy.dropbox'] }, 'omarchy.dropbox'), `the tray finds a widget in ${section}`)

// Panel tabbing and positional hotkeys take the center as one section.
for (const region of ['centerBegin', 'center', 'centerEnd'])
  assertDeepEqual(bar.navigationRegions(region), ['centerBegin', 'center', 'centerEnd'], `panel navigation from ${region} walks all three center sections`)
assertDeepEqual(bar.navigationRegions('left'), ['left'], 'panel navigation in the left section stays in it')
assertDeepEqual(bar.navigationRegions('right'), ['right'], 'panel navigation in the right section stays in it')

assertEqual(bar.popoutAlign('left'), 'start', 'left-section panels align to the start edge')
assertEqual(bar.popoutAlign('right'), 'end', 'right-section panels align to the end edge')
assertEqual(bar.popoutAlign('tray', 'right'), 'end', 'tray-section panels follow a right-side tray to the end edge')
assertEqual(bar.popoutAlign('tray', 'left'), 'start', 'tray-section panels follow a left-side tray to the start edge')
for (const region of ['centerBegin', 'center', 'centerEnd']) {
  assertEqual(bar.popoutAlign('tray', region), '', `tray-section panels in a ${region} tray keep icon anchoring`)
  assertEqual(bar.popoutAlign(region), '', `${region} panels keep icon anchoring`)
}

// The first and last of several widgets in the centered box grow away from
// its middle, as centerBegin's and centerEnd's do; one alone grows both ways.
assertDeepEqual([0, 1, 2].map(index => bar.slotEdge(3, index, 'center', 'end', 'start')), ['end', 'center', 'start'], 'the outer widgets of several grow away from the middle')
assertEqual(bar.slotEdge(1, 0, 'center', 'end', 'start'), 'center', 'a widget alone in the box grows both ways')
assertDeepEqual([0, 1].map(index => bar.slotEdge(2, index, 'end', '', '')), ['end', 'end'], 'a section without outer edges hands every widget its own')

// Every widget on the bar has a key it keeps wherever it moves, so each bar
// surface keeps one widget per key and hands it to whichever section shows it.
const widgetMemo = {}
const firstLayout = bar.layoutWidgets({ left: ['t.menu'], center: [{ id: 't.clock', format: 'HH:mm' }], right: [{ id: 't.audio' }] }, widgetMemo)
assertDeepEqual(Object.keys(firstLayout.sections), bar.sections, 'every section has its list of keys')
assertDeepEqual(firstLayout.keys, [...firstLayout.keys].sort(), 'the keys come in a fixed order, so a move never reorders the widgets')
assertDeepEqual(firstLayout.keys.length, 3, 'one key per entry')
const clockKey = firstLayout.sections.center[0]
assertDeepEqual(firstLayout.entries[clockKey], { id: 't.clock', format: 'HH:mm' }, 'a key\'s entry is the layout entry')
const movedLayout = bar.layoutWidgets({ left: ['t.menu', { id: 't.clock', format: 'HH:mm' }], right: [{ id: 't.audio' }] }, widgetMemo)
assertEqual(movedLayout.sections.left[1], clockKey, 'a widget moved to another section keeps its key')
assertEqual(movedLayout.entries[clockKey], firstLayout.entries[clockKey], 'and its entry object, so it hears of nothing')
assertDeepEqual(movedLayout.keys, firstLayout.keys, 'a move adds and removes no keys')
const changedLayout = bar.layoutWidgets({ left: ['t.menu'], centerEnd: [{ id: 't.clock', format: 'HH:mm:ss' }], right: [{ id: 't.audio' }] }, widgetMemo)
assertEqual(changedLayout.sections.centerEnd[0], clockKey, 'a widget moved and changed in one write keeps its key, and is updated in place')
assertDeepEqual(changedLayout.entries[clockKey], { id: 't.clock', format: 'HH:mm:ss' }, 'with its new settings')
assertEqual(changedLayout.entries[changedLayout.sections.left[0]], movedLayout.entries[movedLayout.sections.left[0]], 'an unchanged entry keeps its object')
const goneLayout = bar.layoutWidgets({ left: ['t.menu'], right: [{ id: 't.audio' }] }, widgetMemo)
assert(!goneLayout.keys.includes(clockKey), 'a widget the layout drops loses its key')
assertEqual(goneLayout.entries[clockKey], changedLayout.entries[clockKey], 'but keeps its entry for that update, so it isn\'t handed empty settings on its way out')
assertEqual(bar.layoutWidgets({ left: ['t.menu'], right: [{ id: 't.audio' }] }, widgetMemo).entries[clockKey], undefined, 'and only for that update')
const backLayout = bar.layoutWidgets({ left: ['t.menu'], center: [{ id: 't.clock', format: 'HH:mm:ss' }], right: [{ id: 't.audio' }] }, widgetMemo)
assert(backLayout.sections.center[0] !== clockKey, 'a widget added again is a new widget')

// The tray's drawer section reaches half the bar's thickness past either end,
// so an empty one is hit across the thickness, and the stretch only grows as
// room opens in the section from either end.
assertDeepEqual(bar.sectionDropZone({ x: 700, y: 3, width: 0, height: 20 }, 26, false), { x: 687, y: 3, width: 26, height: 20 }, 'an empty tray section is hit across the bar\'s thickness')
assertDeepEqual(bar.sectionDropZone({ x: 4, y: 300, width: 20, height: 30 }, 28, true), { x: 4, y: 286, width: 20, height: 58 }, 'a vertical bar reaches past the section along y')
const sectionZone = bar.sectionDropZone({ x: 700, y: 0, width: 0, height: 26 }, 26, false)
const grownLeft = bar.sectionDropZone({ x: 670, y: 0, width: 30, height: 26 }, 26, false)
const grownRight = bar.sectionDropZone({ x: 700, y: 0, width: 30, height: 26 }, 26, false)
for (const grown of [grownLeft, grownRight])
  assert(grown.x <= sectionZone.x && grown.x + grown.width >= sectionZone.x + sectionZone.width, 'room opening in the section, from either end, keeps the stretch it reached before')
const trayRows = [dropRow(weatherSlot, 'tray', 660, 40), dropRow(menuSlot, 'right', 740, 30)]
assertEqual(bar.traySectionDropTarget(trayRows, null, { x: 680 }, false), null, 'no tray section, no drop in it')
assertEqual(bar.traySectionDropTarget(trayRows, bar.sectionDropZone({ x: 660, y: 0, width: 40, height: 26 }, 26, false), { x: 720 }, false), null, 'off the section, its widgets are out of reach')
assertDeepEqual(bar.traySectionDropTarget(trayRows, bar.sectionDropZone({ x: 660, y: 0, width: 40, height: 26 }, 26, false), { x: 690 }, false), { slot: weatherSlot, after: true }, 'over the section, a drop lands among its widgets')
assertDeepEqual(bar.traySectionDropTarget([trayRows[1]], sectionZone, { x: 708 }, false), { region: 'tray', after: true }, 'over an empty section, a drop lands in it')
const besideTray = { id: 'beside' }
assertDeepEqual(bar.traySectionDropTarget([trayRows[1], dropRow(besideTray, 'right', 705, 30)], sectionZone, { x: 708 }, false, besideTray), { slot: besideTray, after: false }, 'over the dragged widget\'s own room, it goes back')
// The tray's own ends stay where a drop lands beside the tray, even where its
// section reaches them with no pinned icons between: here the tray alone in
// centerEnd, hanging off the center box, with its section first.
const trayAtBox = { id: 'tray' }
const elsewhen = { id: 'elsewhen' }
const inSection = { id: 'indicators' }
const boxRow = dropRow(elsewhen, 'center', 300, 100)
const trayRow = dropRow(trayAtBox, 'centerEnd', 400, 120)
const trayAtBoxZone = bar.sectionDropZone({ x: 400, y: 0, width: 80, height: 26 }, 26, false, { x: 400, y: 0, width: 120, height: 26 })
const dropAt = x => bar.traySectionDropTarget([boxRow, trayRow, dropRow(inSection, 'tray', 400, 80)], trayAtBoxZone, { x }, false) ||
  bar.centerDropTarget([boxRow, trayRow], { x: 300, y: 0, width: 100, height: 26 }, { x }, false)
assertDeepEqual(dropAt(405), { slot: trayAtBox, after: false }, 'just past the center box, a drop lands before a tray whose section comes first')
assertDeepEqual(dropAt(395), { slot: elsewhen, after: true }, 'over the end of the box, a drop still lands in the box')
assertDeepEqual(dropAt(425), { slot: inSection, after: false }, 'further in, a drop goes into the tray section')
assertDeepEqual(bar.sectionDropZone({ x: 480, y: 0, width: 40, height: 26 }, 26, false, { x: 400, y: 0, width: 120, height: 26 }), { x: 467, y: 0, width: 40, height: 26 }, 'a section that ends the tray stops short of its end, so a drop there lands after the tray')
assertDeepEqual(bar.sectionDropZone({ x: 400, y: 0, width: 0, height: 26 }, 26, false, { x: 400, y: 0, width: 120, height: 26 }), { x: 413, y: 0, width: 26, height: 26 }, 'an empty section at the tray\'s start is hit across the bar\'s thickness, inward')
assertDeepEqual(bar.sectionDropZone({ x: 400, y: 0, width: 0, height: 26 }, 26, false, { x: 400, y: 0, width: 40, height: 26 }), { x: 413, y: 0, width: 14, height: 26 }, 'in a tray too short for both, the tray\'s ends still come first')
assertDeepEqual(bar.sectionDropZone({ x: 4, y: 300, width: 20, height: 30 }, 28, true, { x: 0, y: 260, width: 28, height: 120 }), { x: 4, y: 286, width: 20, height: 58 }, 'a section well inside the tray reaches past it by half the bar\'s thickness as before')

// Two entries with one id keep their own widgets: by their settings first,
// then in order.
const dupeMemo = {}
const dupes = bar.layoutWidgets({ centerBegin: [{ id: 'omarchy.indicators', items: ['Dnd'] }], right: [{ id: 'omarchy.indicators', items: ['NightLight'] }] }, dupeMemo)
const dnd = dupes.sections.centerBegin[0]
const night = dupes.sections.right[0]
assert(dnd !== night, 'repeated widgets get keys of their own')
const dupesMoved = bar.layoutWidgets({ left: [{ id: 'omarchy.indicators', items: ['NightLight'] }], centerBegin: [{ id: 'omarchy.indicators', items: ['Dnd'] }] }, dupeMemo)
assertEqual(dupesMoved.sections.left[0], night, 'one of two entries with one id moved past the other keeps its own widget')
assertEqual(dupesMoved.sections.centerBegin[0], dnd, 'as does the other')
const dupesChanged = bar.layoutWidgets({ left: [{ id: 'omarchy.indicators', items: ['NightLight'] }], centerBegin: [{ id: 'omarchy.indicators', items: ['Dnd', 'Reminder'] }] }, dupeMemo)
assertDeepEqual([dupesChanged.sections.left[0], dupesChanged.sections.centerBegin[0]], [night, dnd], 'the one whose settings changed takes the widget its id has left over')
// One of two entries with one id changing, or going, leaves the other with
// its own widget, in its own section.
const pairMemo = {}
const pair = bar.layoutWidgets({ left: [{ id: 't.b', tag: 'x' }, 't.menu'], right: ['t.a', { id: 't.b', tag: 'y' }] }, pairMemo)
const pairChanged = bar.layoutWidgets({ left: [{ id: 't.b', tag: 'y' }, 't.menu'], right: ['t.a', { id: 't.b', tag: 'y' }] }, pairMemo)
assertDeepEqual([pairChanged.sections.left[0], pairChanged.sections.right[1]], [pair.sections.left[0], pair.sections.right[1]], 'an entry changed to match its twin in another section keeps its own widget')
const both = bar.layoutWidgets({ right: [{ id: 't.b', tag: 'x' }, { id: 't.b', tag: 'y' }] }, {})
const bothMemo = {}
bar.layoutWidgets({ right: [{ id: 't.b', tag: 'x' }, { id: 't.b', tag: 'y' }] }, bothMemo)
const bothMoved = bar.layoutWidgets({ left: [{ id: 't.b', tag: 'y' }, { id: 't.b', tag: 'x' }] }, bothMemo)
assertDeepEqual(bothMoved.sections.left.map(key => bothMoved.entries[key].tag + ':' + key), ['y:' + both.sections.right[1], 'x:' + both.sections.right[0]], 'two entries with one id moved to another section, and reordered, each keep their own widget')
const pairGone = bar.layoutWidgets({ left: ['t.menu'], right: ['t.a', { id: 't.b', tag: 'z' }] }, pairMemo)
assertEqual(pairGone.sections.right[1], pair.sections.right[1], 'with its twin gone, a changed entry keeps its own widget rather than the one going')
// Ids are anything a layout says.
const protoMemo = {}
for (const id of ['constructor', 'hasOwnProperty', 'toString', '__proto__']) {
  bar.layoutWidgets({ right: [{ id }] }, protoMemo)
  const twice = bar.layoutWidgets({ right: [{ id }, { id, w: 2 }] }, protoMemo)
  assertEqual(twice.sections.right.length, 2, `a widget with the id ${id} is just a widget`)
}
const twinMemo = {}
const twinsBefore = bar.layoutWidgets({ right: ['t.ind', 't.ind', 't.ind'] }, twinMemo).sections.right
const twinsAfter = bar.layoutWidgets({ right: [{ id: 't.ind', items: ['Dnd'] }, 't.ind', 't.ind'] }, twinMemo).sections.right
assertDeepEqual(twinsAfter, twinsBefore, 'one of three identical entries changing leaves every widget in its place')
const customTwinMemo = {}
const customBefore = bar.layoutWidgets({ right: [{ id: 'local.x', exec: 'date' }, { id: 'local.x', exec: 'date' }, { id: 'local.x', exec: 'date' }] }, customTwinMemo).sections.right
const customAfter = bar.layoutWidgets({ right: [{ id: 'local.x', exec: 'uptime' }, { id: 'local.x', exec: 'date' }, { id: 'local.x', exec: 'date' }] }, customTwinMemo).sections.right
assert(!customBefore.includes(customAfter[0]) && customAfter[1] === customBefore[1] && customAfter[2] === customBefore[2], 'a changed custom module among identical ones is rebuilt in its place, and the others stay put')
const sameMemo = {}
const twins = bar.layoutWidgets({ right: ['t.a', 't.a'] }, sameMemo)
assertDeepEqual(bar.layoutWidgets({ right: ['t.a', 't.a'] }, sameMemo).sections.right, twins.sections.right, 'identical entries keep their keys in order')

// One of two entries with one id changed to match the other keeps its own
// widget, as does the other.
const matchMemo = {}
const matchBefore = bar.layoutWidgets({ right: [{ id: 't.clock', format: 'A' }, { id: 't.clock', format: 'B' }] }, matchMemo).sections.right
assertDeepEqual(bar.layoutWidgets({ right: [{ id: 't.clock', format: 'B' }, { id: 't.clock', format: 'B' }] }, matchMemo).sections.right, matchBefore, 'an entry changed to match its twin keeps its own widget')

// A move the bar writes itself says which widget went where, so each of two
// widgets alike in every way keeps its own instance: the dragged one where it
// lands, the other where it was.
const dragMemo = {}
const dragFrom = bar.layoutWidgets({ left: ['t.menu'], right: ['t.a', 't.ind', 't.c', 't.ind'] }, dragMemo).sections
const [firstInd, secondInd] = [dragFrom.right[1], dragFrom.right[3]]
dragMemo.expected = { left: [dragFrom.left[0], firstInd], right: [dragFrom.right[0], dragFrom.right[2], secondInd] }
const dragTo = bar.layoutWidgets({ left: ['t.menu', 't.ind'], right: ['t.a', 't.c', 't.ind'] }, dragMemo).sections
assertEqual(dragTo.left[1], firstInd, 'the first of two identical widgets dragged to another section takes its own instance with it')
assertEqual(dragTo.right[2], secondInd, 'and the other keeps its own where it was')
assertEqual(dragMemo.expected, null, 'the bar\'s word on a move holds for that write alone')
dragMemo.expected = { left: [dragTo.left[0]], right: [secondInd, dragTo.right[0], dragTo.right[1], firstInd] }
const dragBack = bar.layoutWidgets({ left: ['t.menu'], right: ['t.ind', 't.a', 't.c', 't.ind'] }, dragMemo).sections
assertDeepEqual([dragBack.right[0], dragBack.right[3]], [secondInd, firstInd], 'one of two identical widgets dragged past the other within a section keeps its own instance')
dragMemo.expected = { left: [dragBack.right[1]], right: [] }
const notAsSaid = bar.layoutWidgets({ left: ['t.menu'], right: ['t.ind', 't.a', 't.c', 't.ind'] }, dragMemo).sections
assertDeepEqual(notAsSaid, dragBack, 'a layout that isn\'t the one the bar expected is matched by its entries, as one written from elsewhere')

const sortedMemo = {}
const unsorted = bar.layoutWidgets({ right: [{ id: 'local.status', exec: 'date', interval: 5 }] }, sortedMemo)
const resorted = bar.layoutWidgets({ right: [{ exec: 'date', id: 'local.status', interval: 5 }] }, sortedMemo)
assertEqual(resorted.sections.right[0], unsorted.sections.right[0], 'an entry written back with its keys sorted keeps its widget')
assertEqual(resorted.entries[resorted.sections.right[0]], unsorted.entries[unsorted.sections.right[0]], 'and its entry object')
const customKey = resorted.sections.right[0]
assert(bar.layoutWidgets({ right: [{ id: 'local.status', exec: 'uptime', interval: 5 }] }, sortedMemo).sections.right[0] !== customKey, 'a custom module, which reads its entry directly, gets a new widget when its entry changes')
const turnMemo = {}
const plain = bar.layoutWidgets({ right: [{ id: 'local.x' }] }, turnMemo).sections.right[0]
const turned = bar.layoutWidgets({ right: [{ id: 'local.x', exec: 'date' }] }, turnMemo).sections.right[0]
assert(turned !== plain, 'an entry that becomes a custom module gets a new widget')
assert(bar.layoutWidgets({ right: [{ id: 'local.x' }] }, turnMemo).sections.right[0] !== turned, 'as does a custom module that stops being one')

// A section's rows hold just their keys, so a row is the same object for as
// long as it is shown, and the model only adds, moves and removes rows.
const rowMemo = {}
const firstRows = bar.sectionRows(['a#1', 'b#2'], [], rowMemo)
assertDeepEqual(firstRows, [{ key: 'a#1', kind: 'widget' }, { key: 'b#2', kind: 'widget' }], 'a widget\'s row is its key')
const reordered = bar.sectionRows(['b#2', 'a#1'], [], rowMemo)
assert(reordered[0] === firstRows[1] && reordered[1] === firstRows[0], 'reordered rows are the very same objects')
assert(bar.sectionRows(['a#1', 'b#2', 'c#3'], [], rowMemo)[0] === firstRows[0], 'a row added beside others leaves theirs alone')
assertDeepEqual(
  bar.sectionRows(['a#1', 'b#2'], [2, 1], {}).map(row => row.kind + ':' + (row.place === undefined ? row.key : row.place)),
  ['widget:a#1', 'spacer:1', 'widget:b#2', 'spacer:2'],
  'a spacer sits before the widget at its index, or past the last'
)
assertDeepEqual(
  bar.sectionRows([], [0], {}).map(row => row.key),
  ['room:0'],
  'an empty section holds just the spacer'
)

// A layout places items on whole pixels, so the places get whole lengths
// that add up to the rounded room, however it is split between them.
for (const extent of [29, 30, 47]) {
  for (const shares of [{ 0: 1 }, { 0: 0.5, 3: 0.5 }, { 0: 0.33, 1: 0.33, 2: 0.34 }, { 1: 0.71, 2: 0.29 }, { 0: 0.05, 2: 0.15, 4: 0.8 }]) {
    const lengths = bar.roomLengths(extent, shares)
    assertEqual(Object.values(lengths).reduce((sum, length) => sum + length, 0), extent, `the places add up to the whole ${extent}px room for ${JSON.stringify(shares)}`)
    assert(Object.values(lengths).every(length => Number.isInteger(length)), 'every place is a whole number of pixels')
  }
}
assertDeepEqual(bar.roomLengths(40, { 2: 0.5 }), { 2: 20 }, 'a half open room is half as long')

assertEqual(bar.moduleString({ id: 'custom', label: 42 }, 'label', 'fallback'), '42', 'bar stringifies module settings')

assertEqual(bar.expandPath('~/module.qml', '/home/dhh'), '/home/dhh/module.qml', 'bar expands tilde paths')
assertEqual(bar.expandPath('$HOME/module.qml', '/home/dhh'), '/home/dhh/module.qml', 'bar expands HOME paths')
assert(bar.customModuleSafeName('local.weather'), 'bar accepts safe custom module names')
assert(!bar.customModuleSafeName('../escape'), 'bar rejects path traversal custom module names')
assertEqual(bar.customModuleType({ id: 'custom', exec: 'date' }), 'command', 'bar infers command custom modules')
assertEqual(bar.customModuleType({ id: 'custom', source: '~/Custom.qml' }), 'qml', 'bar infers qml custom modules')
assertEqual(
  bar.customModulePath({ id: 'local.weather' }, '/home/dhh', '/home/dhh/.config/omarchy'),
  '/home/dhh/.config/omarchy/bar/modules/local.weather.qml',
  'bar builds default custom module paths'
)

// Pills. A run is the DMS segment model: spacers break it, hidden widgets drop
// out of it without breaking it, and runs of one are a whole pill.
assertEqual(bar.pillMode(undefined), 'off', 'pills are off by default')
assertEqual(bar.pillMode('section'), 'section', 'pills accept section mode')
assertEqual(bar.pillMode('widget'), 'widget', 'pills accept widget mode')
assertEqual(bar.pillMode('bogus'), 'off', 'an unknown pill mode draws no pills')

assertEqual(bar.pillState({ id: 'omarchy.clock' }, true), true, 'a drawn widget joins a pill')
assertEqual(bar.pillState({ id: 'omarchy.clock' }, false), null, 'a hidden widget is skipped')
assertEqual(bar.pillState({ id: 'omarchy.spacer', size: 0 }, false), false, 'a zero-size spacer still breaks a pill')
assertEqual(bar.pillState({ id: 'omarchy.spacer', size: 8 }, true), false, 'a spacer never draws a pill')
assertEqual(bar.pillState({ id: 'omarchy.clock', pill: false }, true), false, 'pill: false opts a widget out and breaks the run')
assertEqual(bar.pillState({ id: 'omarchy.clock', pill: false }, false), null, 'a hidden opted-out widget is skipped')

const pillEntries = [{ id: 'a' }, { id: 'b' }, { id: 'c' }, { id: 'omarchy.spacer' }, { id: 'd' }, { id: 'e' }]
const pillDrawn = pillEntries.map(entry => bar.pillState(entry, true))
assertDeepEqual(bar.pillRoles(pillEntries, pillDrawn, 'off'), ['none', 'none', 'none', 'none', 'none', 'none'], 'off mode draws no pills')
assertDeepEqual(bar.pillRoles(pillEntries, pillDrawn, 'section'), ['first', 'middle', 'last', 'none', 'first', 'last'], 'section mode joins runs and a spacer splits them')
assertDeepEqual(bar.pillRoles(pillEntries, pillDrawn, 'widget'), ['solo', 'solo', 'solo', 'none', 'solo', 'solo'], 'widget mode gives each widget its own pill')
assertDeepEqual(bar.pillRoles(pillEntries, [true, null, true, false, null, true], 'section'), ['first', 'none', 'last', 'none', 'none', 'solo'], 'hidden widgets drop out of a run without breaking it')
assertDeepEqual(bar.pillRoles(pillEntries, [], 'section'), ['none', 'none', 'none', 'none', 'none', 'none'], 'widgets that have not reported draw nothing')
assertDeepEqual(bar.pillRoles([], [], 'section'), [], 'an empty section has no roles')

const groupEntries = [{ id: 'a' }, { id: 'b', group: 'net' }, { id: 'c', group: 'net' }, { id: 'd', group: 'power' }, { id: 'e' }, { id: 'f' }]
assertDeepEqual(
  bar.pillRoles(groupEntries, groupEntries.map(entry => bar.pillState(entry, true)), 'section'),
  ['solo', 'first', 'last', 'solo', 'first', 'last'],
  'a change of group key splits a run with no spacer'
)
assertDeepEqual(
  bar.pillRoles(groupEntries, [true, true, null, true, true, true], 'section'),
  ['solo', 'solo', 'none', 'solo', 'first', 'last'],
  'a group left with one drawn widget is a whole pill'
)

// Section ends: an outer pill sits pillInset from the bar end (its slot
// carries half the gap), a bare outer widget keeps the stock margin.
assertEqual(bar.sectionEndMargin([true, true], false, false, 2, 6, 8), 8, 'without pills a section keeps the stock end margin')
assertEqual(bar.sectionEndMargin([true, false], false, true, 2, 6, 8), -1, 'an outer pill carries half the gap itself')
assertEqual(bar.sectionEndMargin([null, false, true], false, true, 2, 6, 8), 8, 'a bare outer widget keeps the stock margin, hidden ones skipped')
assertEqual(bar.sectionEndMargin([true, false, null], true, true, 2, 6, 8), 8, 'the far end reads the last drawn widget')
assertEqual(bar.sectionEndMargin([], true, true, 2, 6, 8), 8, 'an empty section keeps the stock margin')
// An odd gap splits unevenly, and two neighbours still add up to it.
assertEqual(bar.pillGapLead(7), 3, 'an odd gap puts the smaller half before a pill')
assertEqual(bar.pillGapLead(6), 3, 'an even gap splits evenly')
assertDeepEqual(bar.pillEnds('solo', 4, 7), { lead: 7, trail: 8, gapLead: 3, gapTrail: 4 }, 'a pill of its own has both ends')
assertDeepEqual(bar.pillEnds('first', 4, 6, 2), { lead: 7, trail: 0, gapLead: 3, gapTrail: 3 }, 'a dragged widget in a shared pill leaves its end whole')
assertDeepEqual(bar.pillEnds('solo', 4, 6, 4), { lead: 2, trail: 2, gapLead: 2, gapTrail: 2 }, 'a dragged pill has only its share of the ends')
assertDeepEqual(bar.pillEnds('solo', 4, 6, 0), { lead: 0, trail: 0, gapLead: 0, gapTrail: 0 }, 'a dragged pill folds away whole')
assertEqual(bar.sectionEndMargin([true], false, true, 2, 7, 8), -1, 'the start of a section takes the smaller half of an odd gap')
assertEqual(bar.sectionEndMargin([true], true, true, 2, 7, 8), -2, 'the end of a section takes the larger half of an odd gap')

assertEqual(bar.blendHex('#ffffff', 0.5, '#000000'), '#808080', 'pill colour blends over its backdrop')
assertEqual(bar.blendHex('#1a1b26', 1, '#ffffff'), '#1a1b26', 'an opaque pill hides its backdrop')
assertEqual(bar.blendHex('bogus', 1, '#ffffff'), '', 'blending rejects a malformed colour')
assertEqual(bar.pickTextColor('#ffffff', '#101010', '#f5f5f5'), '#101010', 'pill text flips to the background colour on a light pill')
assertEqual(bar.pickTextColor('#ffffff', '#101010', '#202020'), '#ffffff', 'pill text keeps the bar text on a dark pill')
assertEqual(bar.pickTextColor('#ffffff', '#101010', 'bogus'), '#ffffff', 'pill text keeps the bar text when the backdrop is unknown')
assert(Math.abs(bar.contrastRatio('#ffffff', '#000000') - 21) < 1e-9, 'contrast ratio follows WCAG')
JS

put_tmp=$(mktemp -d)
trap 'rm -rf "$put_tmp"' EXIT
mkdir -p "$put_tmp/bin"
ln -s "$ROOT/bin/omarchy-shell-config" "$put_tmp/bin/omarchy-shell-config"

cat >"$put_tmp/bin/omarchy-shell" <<'STUB'
#!/bin/bash
case ${OMARCHY_TEST_SHELL_STATE:-ready} in
  missing)
    echo "omarchy-shell is not running" >&2
    exit 1
    ;;
  starting)
    echo "omarchy-shell is not ready" >&2
    exit 1
    ;;
  crashing)
    # Seen coming up, then gone.
    if [[ -e $OMARCHY_TEST_SHELL_MARKER ]]; then
      echo "omarchy-shell is not running" >&2
    else
      touch "$OMARCHY_TEST_SHELL_MARKER"
      echo "omarchy-shell is not ready" >&2
    fi
    exit 1
    ;;
  oldshell)
    # A shell from before put learned to fall back.
    if [[ $4 == *"after"* ]]; then
      echo "could not find target widget omarchy.clock"
    else
      echo "ok"
    fi
    exit 0
    ;;
  spawning)
    # Launched, but with no socket to answer on yet.
    if [[ ! -e $OMARCHY_TEST_SHELL_MARKER ]]; then
      touch "$OMARCHY_TEST_SHELL_MARKER"
      echo "omarchy-shell is not running" >&2
      exit 1
    fi
    ;;
  vanishing)
    # Answers the first ask, then is gone before the fallback lands.
    if [[ ! -e $OMARCHY_TEST_SHELL_MARKER ]]; then
      touch "$OMARCHY_TEST_SHELL_MARKER"
      echo "could not find target widget omarchy.clock"
      exit 0
    fi
    echo "omarchy-shell is not running" >&2
    exit 1
    ;;
  unsupported)
    # An older shell that predates this call.
    echo "Function not found." >&2
    exit 1
    ;;
  flapping)
    # IPC timeout on every ask: the 2s default window keeps expiring.
    echo >>"$OMARCHY_TEST_SHELL_MARKER"
    echo "omarchy-shell is not responding" >&2
    exit 1
    ;;
  slow)
    # Misses the IPC window once, then answers.
    if [[ ! -e $OMARCHY_TEST_SHELL_MARKER ]]; then
      touch "$OMARCHY_TEST_SHELL_MARKER"
      echo "omarchy-shell is not responding" >&2
      exit 1
    fi
    ;;
  scanning)
    # Answering IPC, but has not read the plugins yet.
    if [[ ! -e $OMARCHY_TEST_SHELL_MARKER ]]; then
      touch "$OMARCHY_TEST_SHELL_MARKER"
      echo "not ready"
      exit 0
    fi
    ;;
esac
echo "ok"
STUB
chmod +x "$put_tmp/bin/omarchy-shell"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=missing \
  OMARCHY_SHELL_ABSENT_ATTEMPTS=2 \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put carries on when no shell is running" "$put_output"
[[ $put_output == *"is not running"* ]] || fail "put says why it placed nothing" "$put_output"
pass "put carries on when no shell is running"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=spawning \
  OMARCHY_TEST_SHELL_MARKER="$put_tmp/spawned" \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put waits for a shell that is being spawned" "$put_output"
[[ $put_output == "omarchy.keyboard-layout is on the bar" ]] || fail "put places once the shell answers" "$put_output"
pass "put waits for a shell that is being spawned"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=starting OMARCHY_SHELL_READY_ATTEMPTS=2 \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put carries on when the shell never becomes ready" "$put_output"
[[ $put_output == *"did not become ready"* ]] || fail "put says the shell never became ready" "$put_output"
pass "put carries on when the shell never becomes ready"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=slow \
  OMARCHY_TEST_SHELL_MARKER="$put_tmp/slow" \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put asks again after a timeout" "$put_output"
[[ $put_output == *"omarchy.keyboard-layout is on the bar" ]] || fail "put places once the shell answers in time" "$put_output"
pass "put asks again when the shell misses the IPC window"

# A shell that answers nothing but IPC timeouts must be carried on from the
# same way: failing the first timeout wedges every subsequent update on a
# shell that keeps missing the 2s window (omacom/omarchy#13301), and asking
# it the full ready budget holds the update for over a minute.
put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=flapping OMARCHY_SHELL_TIMEOUT_ATTEMPTS=2 \
  OMARCHY_TEST_SHELL_MARKER="$put_tmp/timeouts" \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put carries on when the shell only times out" "$put_output"
[[ $put_output == *"did not become ready"* ]] || fail "put says the shell never settled" "$put_output"
(( $(wc -l <"$put_tmp/timeouts") == 2 )) || fail "put stops asking a shell that keeps timing out" "$put_output"
pass "put gives up on a shell that keeps timing out"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=crashing \
  OMARCHY_TEST_SHELL_MARKER="$put_tmp/started" \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put carries on when a starting shell disappears" "$put_output"
[[ $put_output == *"did not become ready"* ]] || fail "put keeps a lost shell retryable" "$put_output"
pass "put carries on when a starting shell disappears"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=oldshell \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put falls back against a shell that has not restarted yet" "$put_output"
[[ $put_output == "omarchy.keyboard-layout is on the bar" ]] || fail "put places without the missing neighbour" "$put_output"
pass "put falls back against a shell that has not restarted yet"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=vanishing \
  OMARCHY_TEST_SHELL_MARKER="$put_tmp/vanished" \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put carries on when the shell goes away mid-fallback" "$put_output"
[[ $put_output == *"did not become ready"* ]] || fail "put remembers the shell answered once" "$put_output"
pass "put carries on when the shell goes away mid-fallback"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=unsupported \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) &&
  fail "put fails when the shell cannot answer the call" "$put_output"
[[ $put_output == *"Function not found"* ]] || fail "put passes on what the shell said" "$put_output"
pass "put fails when the shell cannot answer the call"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_SHELL_STATE=scanning \
  OMARCHY_TEST_SHELL_MARKER="$put_tmp/scanned" \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put asks again while the shell is still reading its plugins" "$put_output"
[[ $put_output == "omarchy.keyboard-layout is on the bar" ]] || fail "put places once the plugins are read" "$put_output"
pass "put asks again while the shell is still reading its plugins"

put_output=$(PATH="$put_tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-bar" put omarchy.keyboard-layout --after omarchy.clock 2>&1) ||
  fail "put places a widget through a ready shell" "$put_output"
[[ $put_output == "omarchy.keyboard-layout is on the bar" ]] || fail "put reports the placed widget" "$put_output"
pass "put places a widget through a ready shell"

# Bar text color samples across the full bar strip and falls back to an opaque
# bar when neither theme color can hold readable contrast across the strip.
if command -v magick >/dev/null 2>&1; then
  color_tmp=$(mktemp -d)
  trap 'rm -rf "$put_tmp" "$color_tmp"' EXIT

  magick -size 192x108 xc:'#101315' "$color_tmp/dark.png"
  magick -size 192x108 xc:'#e8e2d5' "$color_tmp/light.png"
  magick \( -size 96x108 xc:'#101315' \) \( -size 96x108 xc:'#e8e2d5' \) +append "$color_tmp/split-h.png"
  magick \( -size 192x54 xc:'#101315' \) \( -size 192x54 xc:'#e8e2d5' \) -append "$color_tmp/split-v.png"
  magick \( -size 184x108 xc:'#101315' \) \( -size 8x108 xc:'#e8e2d5' \) +append "$color_tmp/sliver.png"
  magick -size 4x4 xc:'#101315' -fill '#e8e2d5' -draw 'rectangle 0,0 1,1 rectangle 2,2 3,3' "$color_tmp/tile.png"
  magick -size 1440x900 tile:"$color_tmp/tile.png" "$color_tmp/stipple.png"
  magick -size 2x2 xc:'#101315' -fill '#e8e2d5' -draw 'line 1,0 1,1' "$color_tmp/vstripe-tile.png"
  magick -size 1920x1080 tile:"$color_tmp/vstripe-tile.png" "$color_tmp/vstripes.png"
  magick -size 2x2 xc:'#101315' -fill '#e8e2d5' -draw 'line 0,1 1,1' "$color_tmp/hstripe-tile.png"
  magick -size 1920x1080 tile:"$color_tmp/hstripe-tile.png" "$color_tmp/hstripes.png"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/dark.png" --screen 1920x1080)
  [[ $got == "#cacccc" ]] || fail "dark strip picks light foreground" "$got"
  pass "bar-text-color picks light foreground on dark strip"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/light.png" --screen 1920x1080)
  [[ $got == "#101315" ]] || fail "light strip picks dark foreground" "$got"
  pass "bar-text-color picks dark foreground on light strip"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/light.png" --screen 1920x1080 --blend '#101315' 0.8)
  [[ $got == "#cacccc" ]] || fail "a dark pill over a light strip picks light foreground" "$got"
  pass "bar-text-color picks the text against the pill blended over the strip"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/split-h.png" --screen 1920x1080)
  [[ $got == "mist" ]] || fail "split light/dark horizontal strip falls back to mist" "$got"
  pass "bar-text-color falls back to mist on split horizontal strip"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/split-h.png" --screen 1920x1080 --inset '6 6 0 960')
  [[ $got == "#101315" ]] || fail "an inset bar samples only the strip it covers" "$got"
  pass "bar-text-color samples a floating bar's inset strip"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" left 26 '#cacccc' '#101315' --background "$color_tmp/split-v.png" --screen 1920x1080)
  [[ $got == "mist" ]] || fail "split light/dark vertical strip falls back to mist" "$got"
  pass "bar-text-color falls back to mist on split vertical strip"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/sliver.png" --screen 1920x1080)
  [[ $got == "#cacccc" ]] || fail "tiny bright sliver leaves dark strip transparent" "$got"
  pass "bar-text-color ignores tiny bright highlight under 10% of strip"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/stipple.png" --screen 1440x900)
  [[ $got == "mist" ]] || fail "high-frequency dark/light stipple falls back to mist" "$got"
  pass "bar-text-color falls back to mist on high-frequency stipple"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/vstripes.png" --screen 1920x1080)
  [[ $got == "mist" ]] || fail "1px alternating vertical stripes fall back to mist" "$got"
  pass "bar-text-color falls back to mist on 1px vertical stripes"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 28 '#cacccc' '#101315' --background "$color_tmp/hstripes.png" --screen 1920x1080)
  [[ $got == "mist" ]] || fail "1px alternating horizontal stripes fall back to mist" "$got"
  pass "bar-text-color falls back to mist on 1px horizontal stripes"

  # A busy patch too small to count across the strip still gets the mist when
  # it sits behind widgets; a flat block of the same size and place does not.
  magick -size 6x6 xc:'#101315' -fill '#e8e2d5' -draw 'rectangle 0,0 1,1' "$color_tmp/speck-tile.png"
  magick -size 1920x1080 xc:'#101315' \( -size 160x60 tile:"$color_tmp/speck-tile.png" \) -geometry +880+0 -composite "$color_tmp/specks.png"
  magick -size 1920x1080 xc:'#101315' \( -size 160x60 xc:'#e8e2d5' \) -geometry +880+0 -composite "$color_tmp/block.png"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/specks.png" --screen 1920x1080)
  [[ $got == "#cacccc" ]] || fail "small speckled patch leaves the strip clear without widget spans" "$got"
  pass "bar-text-color ignores a small speckled patch without widget spans"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/specks.png" --screen 1920x1080 --spans 0.450-0.550)
  [[ $got == "mist" ]] || fail "speckle behind widgets falls back to mist" "$got"
  pass "bar-text-color falls back to mist on speckle behind widgets"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/specks.png" --screen 1920x1080 --spans 0.000-0.100,0.850-1.000)
  [[ $got == "#cacccc" ]] || fail "speckle between widgets leaves the strip clear" "$got"
  pass "bar-text-color ignores speckle between widgets"

  got=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-bar-text-color" top 26 '#cacccc' '#101315' --background "$color_tmp/block.png" --screen 1920x1080 --spans 0.450-0.550)
  [[ $got == "#cacccc" ]] || fail "flat block behind widgets leaves the strip clear" "$got"
  pass "bar-text-color keeps a flat block behind widgets clear"
fi

require_quickshell "fallback bar widgets"
(
  setup_scratch_shell
  mkdir -p "$SCRATCH_HOME/.config/omarchy"
  printf '%s\n' '{"version":1,"dock":{"pinned":["omarchy-terminal"]}}' >"$SCRATCH_HOME/.config/omarchy/shell.json"
  start_scratch_shell
  wait_scratch_shell

  geometry=""
  for _ in {1..80}; do
    geometry=$(scratch_ipc shell debugBarGeometry 2>/dev/null || true)
    if jq -e 'any(.[]; .id == "omarchy.clock" and .visible)' <<<"$geometry" >/dev/null 2>&1; then
      break
    fi
    sleep 0.1
  done
  jq -e 'any(.[]; .id == "omarchy.clock" and .visible)' <<<"$geometry" >/dev/null ||
    fail "the fallback bar draws its clock when shell.json has no bar section" "$geometry"
  pass "the fallback bar draws its clock when shell.json has no bar section"
)
