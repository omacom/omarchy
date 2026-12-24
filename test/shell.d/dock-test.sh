#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"

require_command lua

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

ROOT="$ROOT" run_node_test <<'JS'
const dock = requireFromRoot('shell/plugins/dock/DockModel.js')
const badgeDockQml = require('fs').readFileSync(process.env.ROOT + '/shell/plugins/dock/Dock.qml', 'utf8')
const badgeMethod = name => badgeDockQml.match(new RegExp('function ' + name + '\\([^)]*\\) \\{([\\s\\S]*?)\\n  \\}'))[1]
const badgeMemory = {windowWorkspaces: {}}
const rememberLiveWorkspace = new Function('root', 'toplevel', badgeMethod('rememberWindowWorkspace'))
const rememberedBadgeWorkspace = new Function('root', 'toplevel', badgeMethod('rememberedWorkspace'))
const badgeNative = {address: 'abc', workspace: {id: 2}, lastIpcObject: {tags: ['omarchy-minimized-from-2']}}
rememberLiveWorkspace(badgeMemory, badgeNative)
badgeNative.workspace = {id: 11}; rememberLiveWorkspace(badgeMemory, badgeNative)
badgeNative.workspace = {id: -98}; rememberLiveWorkspace(badgeMemory, badgeNative)
assertEqual(rememberedBadgeWorkspace(badgeMemory, badgeNative), 11, 'minimizing on monitor two ignores a stale monitor-one origin tag')
badgeNative.lastIpcObject.tags = ['omarchy-minimized-from-11']
assertEqual(rememberedBadgeWorkspace(badgeMemory, badgeNative), 11, 'the refreshed minimize tag does not change the badge')
const badgeStartup = {address: 'new', workspace: {id: -98}, lastIpcObject: {tags: ['omarchy-minimized-from-3']}}
assertEqual(rememberedBadgeWorkspace(badgeMemory, badgeStartup), 3, 'already minimized windows still use their persisted origin at startup')
const badgeReusedAddress = {address: 'abc', workspace: {id: -98}, lastIpcObject: {tags: ['omarchy-minimized-from-4']}}
assertEqual(rememberedBadgeWorkspace(badgeMemory, badgeReusedAddress), 4, 'a reused window address never borrows the previous window badge')
new Function('root', 'Hyprland', badgeMethod('pruneWindowWorkspaces'))(badgeMemory, {toplevels: {values: []}})
assertDeepEqual(badgeMemory.windowWorkspaces, {}, 'closed windows release remembered workspace state')
const badgeWindowQml = require('fs').readFileSync(process.env.ROOT + '/shell/plugins/dock/DockWindow.qml', 'utf8')
const badgeValue = new Function('modelData', 'minimized', badgeWindowQml.match(/readonly property int otherWorkspace: \{([\s\S]*?)\n    \}/)[1])
assertEqual(badgeValue({windows: [{workspaceId: -98, sortWorkspaceId: 11, minimized: true}]}, false), 11, 'badge selection uses one window snapshot while the delegate minimized flag catches up')


for (const [icon, count, length, extra] of [[66, 12, 742, 0], [36, 29, 1280, 24], [36, 120, 742, 24]]) {
  const fit = dock.fitSlots(icon, 6, count, length, extra)
  assert((fit.iconSize + fit.inset * 2) * count + extra <= length + 0.0001, 'all dock slots fit the available edge: ' + count + ' slots on ' + length)
  assert(fit.iconSize > 0 && fit.iconSize <= icon, 'fitting keeps every icon visible without enlarging requested icons')
}
const dragQml = require('fs').readFileSync(process.env.ROOT + '/shell/plugins/dock/DockWindow.qml', 'utf8')
const method = name => dragQml.match(new RegExp('function ' + name + '\\([^)]*\\) \\{([\\s\\S]*?)\\n  \\}'))[1]
const dropWindow = { position: 'left', vertical: true, width: 240, height: 742, gap: 3, shown: true, autohide: false, insertIndex: -1, externalDropArea: null,
  origin: () => ({x: 0, y: 0}), slotIndexAt: () => 5, settleShifts: () => {}, dock: {pinAt: key => { pinnedDrop = key }} }
Object.defineProperty(dropWindow, 'slotSize', {get() { const fit = dock.fitSlots(66, 6, 12 + (this.insertIndex >= 0 ? 1 : 0), 736, 0); return fit.iconSize + fit.inset * 2 }})
const dropBody = { x: 3, get y() { return (742 - this.height) / 2 }, get width() { return dropWindow.slotSize }, get height() { return dropWindow.slotSize * (12 + (dropWindow.insertIndex >= 0 ? 1 : 0)) } }
const moveDrop = new Function('window', 'body', 'Qt', 'screenX', 'screenY', method('moveExternalDrag'))
dropWindow.moveExternalDrag = (x, y) => moveDrop(dropWindow, dropBody, {point: (x,y) => ({x,y})}, x, y)
const initialSlot = dropWindow.slotSize
dropWindow.moveExternalDrag(120, 371)
assert(dropWindow.insertIndex >= 0 && dropWindow.slotSize < initialSlot, 'a crowded dock shows a fitted app-drop preview')
dropWindow.moveExternalDrag(120, 371)
assert(dropWindow.insertIndex >= 0, 'preview shrink cannot reject the stationary drag pointer')
let pinnedDrop = null
const timer = {restart() {}}
dropWindow.endExternalDrag = () => new Function('window', 'collapseTimer', 'hideTimer', method('endExternalDrag'))(dropWindow, timer, timer)
new Function('window', 'screenX', 'screenY', 'key', method('dropExternalDrag'))(dropWindow, 120, 371, 'org.example.Drop')
assertEqual(pinnedDrop, 'org.example.Drop', 'releasing a crowded preview pins the app')
assertEqual(dropWindow.externalDropArea, null, 'the next drag starts with fresh acceptance bounds')

const roomy = dock.fitSlots(36, 6, 4, 1280, 0)
assertEqual(roomy.iconSize, 36, 'a dock that already fits keeps its normal icon size')
assertEqual(roomy.inset, 6, 'a dock that already fits keeps its normal spacing')

const roomyBadge = dock.badgeMetrics(roomy.iconSize, 36, 11, 7, 3)
assert(roomyBadge.visible && roomyBadge.scale === 1 && roomyBadge.fontSize === 11 && roomyBadge.padX === 7 && roomyBadge.padY === 3, 'a roomy dock keeps full workspace badge size and padding')
const crowdedSlots = dock.fitSlots(36, 6, 35, 1280, 24)
const crowdedBadge = dock.badgeMetrics(crowdedSlots.iconSize, 36, 11, 7, 3)
assert(crowdedBadge.visible && crowdedBadge.fontSize < 11 && crowdedBadge.padX < 7 && crowdedBadge.scale < 1, 'a moderately crowded dock scales workspace badge text and padding with its fitted slots')
const crampedSlots = dock.fitSlots(36, 6, 60, 742, 24)
const crampedBadge = dock.badgeMetrics(crampedSlots.iconSize, 36, 11, 7, 3)
assert(!crampedBadge.visible && crampedBadge.fontSize >= 1, 'a severely crowded dock omits workspace badges instead of overlapping neighboring slots')
const scaledBox = dock.fitBadgeBox(44, 24, 36, 36, 18, 7)
assert(scaledBox.visible && 44 * scaledBox.scale <= 36 + 0.0001 && 24 * scaledBox.scale <= 36 + 0.0001, 'an oversized badge scales to stay within its icon bounds')
const illegibleBox = dock.fitBadgeBox(28, 12, 16, 16, 7, 7)
assert(!illegibleBox.visible, 'a badge that cannot fit its icon legibly is hidden instead of spilling into neighbors')

const dockSource = require('fs').readFileSync(process.env.ROOT + '/shell/plugins/dock/Dock.qml', 'utf8')
const keyBody = dockSource.match(/function appKey\(key\) \{([^}]+)\}/)[1]
const pulseBody = dockSource.match(/function isLaunching\(key\) \{([^}]+)\}/)[1]
const launchingRoot = { appKey: new Function('key', keyBody), launches: { 'org.example.App': {} } }
const isLaunching = new Function('root', 'key', pulseBody)
assert(isLaunching(launchingRoot, 'org.example.App::window::0xabc'), 'window-instance launch feedback resolves the shared app identity')
assert(!isLaunching(launchingRoot, 'org.example.Other::window::0xdef'), 'launch feedback does not pulse another app')

assertEqual(dock.workspaceBadgeNumber(1), 1, 'first-monitor workspace badges keep their number')
assertEqual(dock.workspaceBadgeNumber(10), 10, 'the tenth workspace never becomes a zero badge')
assertEqual(dock.workspaceBadgeNumber(11), 21, 'monitor two workspace one is labelled 21')
assertEqual(dock.workspaceBadgeNumber(12), 22, 'monitor two workspace two is labelled 22')
assertEqual(dock.workspaceBadgeNumber(20), 30, 'the second block keeps the previous complete numbering')

assertEqual(dock.normalizePosition('left'), 'left', 'dock accepts a valid position')
assertEqual(dock.normalizePosition(' Top '), 'top', 'dock reads a position loosely')
assertEqual(dock.normalizePosition('diagonal'), 'bottom', 'dock falls back to the bottom')
assertEqual(dock.normalizePosition(undefined), 'bottom', 'dock sits at the bottom by default')
assert(dock.isVertical('right') && !dock.isVertical('top'), 'dock runs vertically on the left and right')
assertEqual(dock.normalizeVisibility(undefined), 'first-app', 'dock hides once its workspace has a window by default')
assertEqual(dock.normalizeVisibility('always'), 'always', 'dock accepts a valid visibility')
assertEqual(dock.normalizeVisibility('off'), 'off', 'dock can be turned off')
assertEqual(dock.normalizeVisibility('sometimes'), 'first-app', 'dock falls back from an unknown visibility')
assertEqual(dock.normalizeVisibility(undefined, true), 'hidden', 'a config that auto-hid the dock keeps it hidden')
assertEqual(dock.normalizeVisibility('always', true), 'always', 'a visibility wins over the old auto-hide')
assertEqual(dock.nearestEdge(100, 500, 1600, 1000, 'top'), 'left', 'a dock dragged near the left edge moves there')
assertEqual(dock.nearestEdge(800, 40, 1600, 1000, 'top'), 'left', "a dock dragged to the bar's edge goes to the next closest one")
assertEqual(dock.nearestEdge(800, 40, 1600, 1000, ''), 'top', 'without a bar every edge is open to the dock')

assertDeepEqual(
  dock.pinnedIds({ pinned: ['chromium', 'org.gnome.Nautilus.desktop', 'chromium', ''] }, { pinned: ['spotify'] }),
  ['chromium', 'org.gnome.Nautilus'],
  'dock pins each desktop id once, without its .desktop suffix'
)
assertDeepEqual(dock.pinnedIds({}, { pinned: ['spotify'] }), ['spotify'], 'dock falls back to the default pins')
assertDeepEqual(dock.pinnedIds({ pinned: [] }, { pinned: ['spotify'] }), [], 'dock keeps an emptied pin list empty')

const app = (key, id, extra) => Object.assign({ key, id, hasEntry: true, workspaceId: 3 }, extra)
const items = dock.buildItems(['chromium', 'Alacritty'], [
  app('signal', 1),
  app('chromium', 2),
  app('signal', 3),
  app('org.omarchy.agent', 4, { hasEntry: false }),
  app('foot', 5, { workspaceId: -98 })
])
assertDeepEqual(
  items.map(item => [item.key, item.pinned, item.windows.map(window => window.id)]),
  [
    ['chromium', true, [2]],
    ['Alacritty', true, []],
    ['signal', false, [1, 3]]
  ],
  'dock lists pinned apps first, then running apps grouped by app, leaving out helpers and special workspaces'
)

assert(!dock.isDockWindow(app('foot', 6, { workspaceId: 0 })), 'dock leaves out windows without a regular workspace')
assert(
  dock.isDockWindow(app('xeyes', 7, { hasEntry: false, workspaceId: -99, minimized: true })),
  'dock keeps a minimized window without a desktop entry, so it can come back'
)
assertEqual(dock.dropIndex(2, 0, 40, 6), 2, 'dock keeps a barely dragged app in its slot')
assertEqual(dock.dropIndex(2, 85, 40, 6), 4, 'dock lands a dragged app as many slots on as the pointer went')
assertEqual(dock.dropIndex(2, -500, 40, 6), 0, 'dock lands an app dragged past the start in the first slot')
assertEqual(dock.dropIndex(2, 500, 40, 6), 5, 'dock lands an app dragged past the end in the last slot')

const allPins = ['chromium', 'Alacritty', 'spotify-not-installed', 'signal']
const pinned = { chromium: true, Alacritty: true, signal: true }
assertDeepEqual(
  dock.pinsInOrder(['signal', 'chromium', 'Alacritty', 'slack'], pinned, allPins),
  ['signal', 'chromium', 'Alacritty', 'spotify-not-installed'],
  'dock saves pins in its order, keeping pins it does not show'
)
assertDeepEqual(
  dock.pinsInOrder(['chromium', 'slack', 'Alacritty', 'signal'], Object.assign({ slack: true }, pinned), allPins),
  ['chromium', 'slack', 'Alacritty', 'signal', 'spotify-not-installed'],
  'dock pins a running app dragged in among the pins'
)

assertDeepEqual(
  dock.orderWithKeyAt(['chromium', 'Alacritty', 'signal'], 'obsidian', 1),
  ['chromium', 'obsidian', 'Alacritty', 'signal'],
  'dock puts an app dropped from the app grid where it lands'
)
assertDeepEqual(
  dock.orderWithKeyAt(['chromium', 'Alacritty', 'signal'], 'chromium', 2),
  ['Alacritty', 'signal', 'chromium'],
  'dock moves an app it already shows to where it is dropped'
)
assertDeepEqual(
  dock.orderWithKeyAt(['chromium', 'slack', 'signal'], 'slack', 3),
  ['chromium', 'signal', 'slack'],
  'dock puts an app kept in the dock at the end'
)

const terminalEntries = [
  { id: 'nvim', execString: 'nvim %F', command: ['nvim', '%F'], runInTerminal: true },
  { id: 'HEY TUI', execString: 'xdg-terminal-exec --app-id=org.omarchy.hey -e hey tui', command: ['xdg-terminal-exec', '--app-id=org.omarchy.hey', '-e', 'hey', 'tui'], runInTerminal: false },
  { id: 'btop', execString: '/usr/bin/btop', command: ['/usr/bin/btop'], runInTerminal: true }
]
assertEqual(dock.claimingEntryId('org.omarchy.nvim', terminalEntries), 'nvim', 'dock gives Neovim launched by the TUI launcher its own entry')
assertEqual(dock.claimingEntryId('org.omarchy.btop', terminalEntries), 'btop', 'dock matches a terminal entry by its program name')

const standIns = ['omarchy-terminal', 'omarchy-browser']
assertEqual(dock.standInKey('foot', ['System', 'TerminalEmulator'], standIns), 'omarchy-terminal', 'a pinned Terminal claims the terminal it opened')
assertEqual(dock.standInKey('google-chrome', ['Network', 'WebBrowser'], standIns), 'omarchy-browser', 'a pinned Browser claims the browser it opened')
assertEqual(dock.standInKey('foot', ['TerminalEmulator'], ['foot', 'omarchy-terminal']), 'foot', 'a terminal pinned itself keeps its own windows')
assertEqual(dock.standInKey('foot', ['TerminalEmulator'], []), 'foot', 'an unpinned Terminal claims nothing')
assertEqual(dock.standInKey('YouTube', ['Network'], standIns), 'YouTube', 'a web app keeps its own windows')
assertEqual(dock.claimingEntryId('org.omarchy.hey', terminalEntries), 'HEY TUI', 'dock matches an entry that hands the terminal its app id')
assertEqual(dock.claimingEntryId('org.omarchy.agent', terminalEntries), '', 'dock leaves an app id no entry claims unclaimed')
assertEqual(dock.claimingEntryId('Alacritty', terminalEntries), '', 'dock leaves a terminal of its own to its own entry')

const webAppEntries = [
  { id: 'Zoom', startupClass: 'chrome-app.zoom.us__wc_home-Default' },
  { id: 'HEY', startupClass: 'chrome-app.hey.com__-Default' }
]
assertEqual(dock.webAppEntryId('chrome-app.hey.com__messages_new-Default', webAppEntries), 'HEY', 'dock gives a window opened further into a web app to that app')
assertEqual(dock.webAppEntryId('chrome-app.zoom.us__wc_join_123-Default', webAppEntries), 'Zoom', 'dock gives a web app window on another path to the app on its host')
assertEqual(dock.webAppEntryId('chrome-hey.com__-Default', webAppEntries), '', 'dock leaves a web app on another host unclaimed')
assertEqual(dock.webAppEntryId('google-chrome', webAppEntries), '', 'dock leaves a browser window to the browser')

assertDeepEqual(dock.iconCandidates('omarchy-agent', 'omarchy-agent'), ['omarchy-agent'], 'dock uses the claiming entry icon when it has one')
assertDeepEqual(dock.iconCandidates('', 'org.omarchy.terminal'), ['org.omarchy.terminal', 'terminal', 'omarchy'], 'dock tries the suffix then Omarchy icon for unclaimed org.omarchy windows')
assertDeepEqual(dock.iconCandidates('', 'org.omarchy.omarchy'), ['org.omarchy.omarchy', 'omarchy'], 'dock does not repeat omarchy when the suffix is omarchy')
assertDeepEqual(dock.iconCandidates('', 'Omarchy'), ['Omarchy', 'omarchy'], 'dock falls back to the omarchy icon for Omarchy windows')
assertDeepEqual(dock.iconCandidates('', 'xeyes'), ['xeyes'], 'dock leaves other unclaimed windows with their app id')
assertDeepEqual(dock.iconCandidates('', ''), [], 'dock yields no candidates for an empty key')

assertDeepEqual(
  dock.orderItems([{ key: 'chromium' }, { key: 'signal' }, { key: 'slack' }, { key: 'foot' }], ['slack', 'gone', 'chromium']).map(item => item.key),
  ['slack', 'chromium', 'signal', 'foot'],
  'dock keeps its own order, with apps that join going at the end'
)

assert(dock.orderKeepsPins(['slack', 'foot', 'chromium'], ['slack', 'chromium', 'signal']), 'dock order holds while the saved pins follow it')
assert(dock.orderKeepsPins([], ['slack', 'chromium']), 'dock without an order of its own follows the saved pins')
assert(!dock.orderKeepsPins(['slack', 'chromium'], ['chromium', 'slack']), 'dock order gives way to pins saved in another order')
assert(!dock.orderKeepsPins(['slack', 'chromium'], ['signal', 'slack', 'chromium']), 'dock order gives way to a pin saved ahead of it')
const foot = [
  { workspaceId: 2, minimized: false, activated: false },
  { workspaceId: -99, minimized: true, activated: false },
  { workspaceId: 4, minimized: false, activated: false }
]
assertEqual(dock.pickWindow(foot, 4), 2, 'dock brings forward the window on the workspace in front of the user first')
assertEqual(dock.pickWindow(foot, 3), 1, 'dock restores a minimized window before leaving for another workspace')
assertEqual(dock.pickWindow(foot.map((w, i) => Object.assign({}, w, { activated: i === 2 })), 4), 1, 'dock cycles from the window here to the minimized one')
assertEqual(dock.pickWindow([], 4), -1, 'dock has no window to pick for an app that is not running')
assertEqual(dock.pickClickWindow('', foot, 3), 1, 'a click on a running app brings a window forward')
assertEqual(dock.pickClickWindow('new', foot, 4), 1, 'a click on an app that asks for new windows restores a minimized one first')
assertEqual(dock.pickClickWindow('new', [foot[0], foot[2]], 4), -1, 'a click on an app that asks for new windows starts another')
assertEqual(dock.pickClickWindow('workspace', foot, 4), 2, 'a click on a workspace app brings forward the one on this workspace')
assertEqual(dock.pickClickWindow('workspace', foot, 3), 1, 'a click on a workspace app restores a minimized one rather than leaving for another workspace')
assertEqual(dock.pickClickWindow('workspace', [foot[0], foot[2]], 3), -1, 'a click on a workspace app opens another when none is on this workspace')

const fs = require('fs')
const vm = require('vm')
const dockQml = fs.readFileSync(path.join(root, 'shell/plugins/dock/Dock.qml'), 'utf8')
const bringForwardGroupedFn = dockQml.match(/function bringForwardGrouped\(window\) \{[\s\S]*?\n  \}/)[0]
const bringForwardFn = dockQml.match(/function bringForward\(win\) \{[\s\S]*?\n  \}/)[0]
const dispatches = []
const unsets = []
const dockCtx = {
  Hyprland: {
    focusedMonitor: { activeWorkspace: { id: 2 } },
    dispatch(expr) { dispatches.push(expr) }
  },
  scheduleNoAnimUnset(addr) { unsets.push(addr) }
}
dockCtx.root = dockCtx
dockCtx.instances = false
vm.runInNewContext(bringForwardGroupedFn + '\n' + bringForwardFn, dockCtx)

let fallbackActivated = 0
dockCtx.bringForward({ address: '0x1" }); os.execute("id"); --', minimized: false, toplevel: { activate() { fallbackActivated += 1 } } })
assertEqual(dispatches.length, 0, 'dock bringForward rejects non-hex window addresses before Lua dispatch')
assertEqual(fallbackActivated, 1, 'dock bringForward falls back to toplevel.activate on invalid address')

dockCtx.bringForward({ address: 'deadbeef', minimized: false, toplevel: { activate() {} } })
assert(dispatches.length === 2 && dispatches.every(d => d.includes('address:0xdeadbeef')), 'dock bringForward dispatches valid hex addresses in-process')
const { spawnSync } = require('child_process')
const raiseTest = spawnSync('lua', ['-'], { encoding: 'utf8', input: `
local window = { floating = false }
local raises = 0
local hl = {
  get_window = function(address)
    assert(address == "address:0xdeadbeef")
    return window
  end,
  dispatch = function(action) action() end,
  dsp = { window = { alter_zorder = function(args)
    assert(args.mode == "top" and (args.window == window or args.window == "address:0xdeadbeef"))
    return function() raises = raises + 1 end
  end } }
}
hl.dispatch(${dispatches[1]})
assert(raises == 0, "a tiled window keeps its cycle position")
window.floating = true
hl.dispatch(${dispatches[1]})
assert(raises == 1, "the same window is raised after it becomes floating")
` })
assert(raiseTest.status === 0, 'dock raises only floating windows', raiseTest.stderr)

dispatches.length = 0
dockCtx.bringForward({ address: '0xabcd', minimized: true, toplevel: { activate() {} } })
assertEqual(dispatches.length, 4, 'dock bringForward restores minimized windows and brings them forward in-process')
assertDeepEqual(unsets, ['0xabcd'], 'dock bringForward schedules no_anim unset after restoring a minimized window')

const instances = dock.buildItems(['chromium'], [
  app('chromium', 1, { address: 'a', workspaceId: 2 }),
  app('chromium', 2, { address: 'b', workspaceId: 1 })
], true)
assertEqual(instances.length, 3, 'instances keep the pinned launcher and both window identities')
assertDeepEqual(dock.orderItems(instances, [], true).map(i => i.windows.map(w => w.id)), [[], [2], [1]], 'instances sort by workspace')
const minimized = instances[1]
minimized.windows[0].minimized = true
assertDeepEqual(dock.orderItems(instances, instances.map(i => i.key), true).map(i => i.key), instances.map(i => i.key), 'minimizing alone does not rearrange instances')

const held = { key: 'M', windows: [{ minimized: true, workspaceId: -99 }] }
const liveA = { key: 'A', windows: [{ workspaceId: 5 }] }
const liveB = { key: 'B', windows: [{ workspaceId: 3 }] }
assertDeepEqual(dock.orderItems([liveA, held, liveB], ['A', 'M', 'B'], true).map(i => i.key), ['B', 'M', 'A'], 'workspace changes sort live windows around a fixed minimized slot')
assert(instances[1].appPinned && !instances[1].pinned, 'a pinned app instance keeps its menu pin state separate from launcher placement')

assert(dock.isMinimizedWorkspace('special:minimized'), 'legacy minimized windows remain recognized')
assert(dock.isMinimizedWorkspace('special:minimized-output-1'), 'a staged restore stays in the dock')
assert(!dock.isMinimizedWorkspace('special:scratchpad'), 'other special workspaces stay excluded')

const appLibraryQml = fs.readFileSync(path.join(root, 'shell/services/AppLibrary.qml'), 'utf8')
const iconSourceFn = appLibraryQml.match(/function iconSource\(icon\) \{[\s\S]*?\n  \}/)[0]
const iconForFn = dockQml.match(/function iconFor\(item\) \{[\s\S]*?\n  \}/)[0]
const libState = {
  iconIndex: {
    omarchy: '/user/icons/hicolor/scalable/apps/omarchy.svg',
    cliamp: '/user/icons/hicolor/scalable/apps/cliamp.svg',
    'application-x-executable': '/user/icons/hicolor/scalable/apps/application-x-executable.svg'
  },
  themeRevision: 3,
  userIconsPath: '/user/icons/'
}
const libCtx = {
  root: libState,
  Util: { fileUrl: p => 'file://' + p },
  Quickshell: { iconPath: name => name === 'application-x-executable' ? 'image://icon/' + name : '' }
}
vm.runInNewContext(iconSourceFn, libCtx)
const iconDockCtx = {
  DockModel: dock,
  root: { appLibrary: { iconSource: libCtx.iconSource } },
  entryFor: item => item && item.key === 'omarchy-agent' ? { icon: 'omarchy-agent' } : null,
  Quickshell: libCtx.Quickshell
}
vm.runInNewContext(iconForFn, iconDockCtx)
assertEqual(
  iconDockCtx.iconFor({ key: 'org.omarchy.terminal' }),
  'file:///user/icons/hicolor/scalable/apps/omarchy.svg?theme=3',
  'dock gives an unclaimed org.omarchy.terminal window the themed omarchy icon'
)
assertEqual(
  iconDockCtx.iconFor({ key: 'org.omarchy.cliamp' }),
  'file:///user/icons/hicolor/scalable/apps/cliamp.svg?theme=3',
  'dock prefers a matching suffix icon for an unclaimed org.omarchy TUI window'
)
assertEqual(
  iconDockCtx.iconFor({ key: 'Omarchy' }),
  'file:///user/icons/hicolor/scalable/apps/omarchy.svg?theme=3',
  'dock gives an unclaimed Omarchy window the themed omarchy icon'
)
assertEqual(
  iconDockCtx.iconFor({ key: 'xeyes' }),
  'file:///user/icons/hicolor/scalable/apps/application-x-executable.svg?theme=3',
  'dock falls back to the indexed application-x-executable icon for unknown apps'
)
delete libState.iconIndex['application-x-executable']
assertEqual(
  iconDockCtx.iconFor({ key: 'xeyes' }),
  'image://icon/application-x-executable',
  'dock falls back to Quickshell.iconPath when application-x-executable is not indexed yet'
)

// The root menu and the app grid never stack: opening one closes the other.
const appGrid = { opened: false, open() { this.opened = true }, close() { this.opened = false } }
const hidden = []
const appsCtx = { appGrid, root: { shell: { hide(id) { hidden.push(id) } } } }
vm.runInNewContext(['openApps', 'closeApps'].map(name =>
  dockQml.match(new RegExp(`function ${name}\\(\\) \\{[\\s\\S]*?\\n  \\}`))[0]).join('\n'), appsCtx)
appsCtx.openApps()
assert(appGrid.opened && hidden[0] === 'omarchy.menu', 'opening the app grid hides the root menu')

const shellQml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const scopedHide = shellQml.match(/_hide: (function\(requestedId\) \{[\s\S]*?\n      \}),/)[1]
const hideCtx = {
  key: 'local.dock',
  currentManifest: () => ({}),
  shell: {
    pluginRegistry: { resolveEnabledId: id => ({ 'omarchy.dock': 'local.dock', 'omarchy.menu': 'local.menu' })[id] || id },
    barPluginMayControl: () => false,
    hide(id) { hidden.push(id); return true }
  }
}
vm.runInNewContext(shellQml.match(/  function pluginOwnsTarget\(pluginId, requestedId\) \{[\s\S]*?\n  \}/)[0], hideCtx)
hideCtx.shell.pluginOwnsTarget = hideCtx.pluginOwnsTarget
const hideFromPlugin = vm.runInNewContext(`(${scopedHide})`, hideCtx)
assert(hideFromPlugin('omarchy.menu') && hidden.at(-1) === 'local.menu', 'the active dock clone dismisses the enabled menu clone')
assert(!hideFromPlugin('omarchy.osd'), 'the active dock clone cannot dismiss another plugin')
hideCtx.key = 'local.other'
assert(!hideFromPlugin('omarchy.menu'), 'an unrelated plugin cannot dismiss the menu')

const summonCtx = {
  startupDeferring: false,
  deferredStartupTimer: { running: false },
  openPanelIds: {},
  pendingPayloads: {},
  deliverIfLoaded() {},
  firstPartyServiceFor: id => id === 'omarchy.dock' ? appsCtx : null,
  isBarWidgetPanelPlugin: () => false,
  pluginRegistry: {
    installedPlugins: { 'omarchy.menu': {} },
    resolveEnabledId: id => id,
    isEnabled: () => true
  }
}
summonCtx.shell = summonCtx
vm.runInNewContext(shellQml.match(/  function summon\(pluginId, payloadJson\) \{[\s\S]*?\n  \}/)[0], summonCtx)
assert(summonCtx.summon('omarchy.menu', '{}') && !appGrid.opened, 'summoning the root menu closes the open app grid')

JS

# Exercise the action decision against live-state shaped Lua objects. Dispatch
# clicks focus existing windows and can restore windows minimized elsewhere.
ROOT="$ROOT" lua - <<'LUA'
local windows = {
  ["address:0xa"] = { mapped = true, hidden = false, active = true, workspace = { id = 2, name = "2" }, tags = {} },
  ["address:0xb"] = { mapped = true, hidden = false, active = false, workspace = { id = 3, name = "3" }, tags = {} },
}
local calls, timers = {}, {}
local function dispatch(kind) return function(args) return { kind = kind, args = args } end end
hl = {
  get_window = function(target) return windows[target] end,
  get_workspace = function() return nil end,
  window_rule = function() end,
  workspace_rule = function() end,
  dispatch = function(call) table.insert(calls, call) end,
  timer = function(callback) table.insert(timers, callback) end,
  dsp = { workspace = { move = dispatch("workspace-move") }, focus = dispatch("focus"), window = { move = dispatch("move"), tag = dispatch("tag"), alter_zorder = dispatch("raise") } },
}
o = {}
dofile(os.getenv("ROOT") .. "/default/hypr/dock.lua")
o.dock.activate("0xa", 2, "focus")
assert(calls[1].kind == "focus" and calls[2].kind == "raise", "active click keeps the window focused without minimizing")
calls = {}
o.dock.activate("0xb", 2, "focus")
assert(calls[1].kind == "focus" and calls[1].args.workspace == "3", "remote click switches workspace before focusing")
windows["address:0xa"].workspace = { id = -99, name = "special:minimized" }
calls = {}
o.dock.activate("0xa", 2, "focus")
assert(calls[1].kind == "move" and calls[1].args.workspace == "2", "minimized click restores to the clicked workspace")
o.dock.activate("0xb", 3, "focus")
local count = #calls
timers[1]()
assert(#calls == count, "a stale restore callback cannot steal focus from a newer click")

-- Cross-monitor restores settle while hidden, then use the normal reveal.
calls, timers = {}, {}
local destination = { id = 1, name = "eDP-1" }
hl.get_workspace = function() return { monitor = destination } end
windows["address:0xa"].monitor = { id = 2, name = "DP-2" }
hl.dispatch = function(call)
  table.insert(calls, call)
  if call.kind == "move" then
    windows[call.args.window].workspace = { name = call.args.workspace }
  end
end
o.dock.activate("0xa", 2, "focus")
assert(calls[1].kind == "tag" and calls[1].args.tag == "+omarchy-dock-restore", "placement disables motion only for the restoring window")
assert(calls[2].kind == "tag" and calls[2].args.tag == "+omarchy-dock-restore-to-2", "cross-monitor placement records its destination for reload recovery")
assert(calls[3].args.workspace == "special:minimized-output-1", "cross-monitor placement happens on a hidden destination workspace")
timers[1]()
assert(calls[4].args.tag == "-omarchy-dock-restore-to-2" and calls[5].args.tag == "-omarchy-dock-restore" and calls[6].args.workspace == "2", "normal animations return before the window is revealed")
timers[2]()
assert(calls[7].kind == "focus" and calls[8].kind == "raise", "restored window receives focus after placement")

calls, timers = {}, {}
windows["address:0xa"].workspace = { name = "special:minimized" }
o.dock.activate("0xa", 2, "focus")
o.dock.activate("0xa", 3, "focus")
local before = #calls
timers[1]()
assert(#calls == before, "an older placement cannot override a second restore click")
timers[2]()
assert(calls[#calls].args.workspace == "3", "the latest restore destination wins")

calls, timers = {}, {}
windows["address:0xa"].workspace = { name = "special:minimized" }
o.dock.activate("0xa", 2, "focus")
windows["address:0xa"].workspace = { name = "4" }
timers[1]()
assert(calls[#calls].args.tag == "-omarchy-dock-restore", "a manual move cancels placement and restores animation rules")

-- Reloading Hyprland recovers windows stranded on staging workspaces and clears stale restore tags.
calls, timers = {}, {}
hl.get_windows = function()
  return {
    { address = "0xa", mapped = true, workspace = { name = "special:minimized-output-1" }, tags = { "omarchy-dock-restore*", "omarchy-dock-restore-to-5*", "omarchy-minimized-from-2*" } },
    { address = "0xb", mapped = true, workspace = { name = "3" }, tags = { "omarchy-dock-restore*" } },
  }
end
dofile(os.getenv("ROOT") .. "/default/hypr/dock.lua")
assert(calls[1].kind == "tag" and calls[1].args.tag == "-omarchy-dock-restore-to-5", "reload recovery clears the destination tag")
assert(calls[2].kind == "tag" and calls[2].args.tag == "-omarchy-dock-restore", "reload recovery clears the no-anim restore tag")
assert(calls[3].kind == "move" and calls[3].args.workspace == "5" and calls[3].args.window == "address:0xa", "reload recovery finishes moving staged windows to their destination")
assert(calls[4].kind == "tag" and calls[4].args.tag == "-omarchy-dock-restore" and calls[4].args.window == "address:0xb", "reload recovery clears stale restore tags on visible windows without moving them")
assert(#calls == 4, "reload recovery touches only staged or restore-tagged windows")


LUA
pass "dock clicks use compositor state and discard stale focus callbacks"

home="$TMPDIR/home"
mkdir -p "$home/.config/omarchy"
mock_bin="$TMPDIR/bin"
mkdir -p "$mock_bin"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-shell"
cp "$mock_bin/omarchy-shell" "$mock_bin/omarchy-restart-hyprctl"
chmod +x "$mock_bin/omarchy-shell" "$mock_bin/omarchy-restart-hyprctl"
omarchy_dock() { HOME="$home" XDG_STATE_HOME="$home/state" OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" omarchy-dock "$@"; }

[[ $(omarchy_dock position) == "bottom" ]] || fail "dock position defaults to bottom"
omarchy_dock position left >/dev/null
jq -e '.dock.position == "left" and .version == 1' "$home/.config/omarchy/shell.json" >/dev/null ||
  fail "dock position is saved" "$(cat "$home/.config/omarchy/shell.json")"
[[ $(omarchy_dock position) == "left" ]] || fail "dock position reads back"
if omarchy_dock position diagonal 2>/dev/null; then
  fail "dock position rejects anything but top, bottom, left, and right"
fi
pass "dock position is set and read through omarchy-dock"

[[ $(omarchy_dock visibility) == "first-app" ]] || fail "dock visibility defaults to first-app"
omarchy_dock visibility always >/dev/null
jq -e '.dock.visibility == "always"' "$home/.config/omarchy/shell.json" >/dev/null ||
  fail "dock visibility is saved" "$(cat "$home/.config/omarchy/shell.json")"
[[ $(omarchy_dock visibility) == "always" ]] || fail "dock visibility reads back"
if omarchy_dock visibility sometimes 2>/dev/null; then
  fail "dock visibility rejects anything but always, first-app, hidden, and off"
fi
omarchy_dock visibility first-app >/dev/null

jq 'del(.dock.background) | .dock.backdrop = false' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
[[ $(omarchy_dock background) == "none" ]] || fail "a dock whose backdrop was turned off stays clear"
jq 'del(.dock.backdrop)' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
[[ $(omarchy_dock background) == "auto" ]] || fail "a dock that never chose a background is auto"
jq '.dock.backdrop = true' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
[[ $(omarchy_dock background) == "glassy" ]] || fail "a dock whose backdrop was turned on stays glassy"
omarchy_dock background none >/dev/null
[[ $(omarchy_dock background) == "none" ]] || fail "dock background turns clear and reads back"
if omarchy_dock background fog 2>/dev/null; then
  fail "dock background rejects anything but auto, glassy, and none"
fi
omarchy_dock background glassy >/dev/null
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a glassy dock turns on Hyprland's blur behind it, where Hyprland reads it"
omarchy_dock background none >/dev/null
[[ ! -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a clear dock turns the blur behind it off"
jq 'del(.dock.background)' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock sync-glass
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "syncing a dock that never chose a background turns its blur on"
jq '.dock.background = "none"' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock sync-glass
[[ ! -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "syncing a hand-edited clear dock turns its blur off"
omarchy_dock background glassy >/dev/null
jq '.dock.visibility = "off"' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock sync-glass
[[ ! -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a dock turned off leaves Hyprland's blur off"
jq '.dock.visibility = "first-app"' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock sync-glass
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a glassy dock turned back on gets its blur back"
cp "$home/.config/omarchy/shell.json" "$TMPDIR/good.json" && echo '{' >"$home/.config/omarchy/shell.json"
omarchy_dock sync-glass 2>/dev/null && fail "syncing an unreadable shell.json reports the failure"
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "syncing an unreadable shell.json leaves the blur as it was"
mv "$TMPDIR/good.json" "$home/.config/omarchy/shell.json"
omarchy_dock background none >/dev/null
pass "dock visibility is set and read through omarchy-dock"

default_pins=$(jq -r '.dock.pinned[]' "$ROOT/config/omarchy/shell.json" | paste -sd " ")
[[ -n $default_pins && $(omarchy_dock pinned | paste -sd " ") == "$default_pins" ]] || fail "dock pins start from the defaults"
omarchy_dock unpin spotify >/dev/null
omarchy_dock pin com.example.App.desktop >/dev/null
omarchy_dock pin com.example.App >/dev/null
jq -e '
  .dock.pinned[-1] == "com.example.App" and
  (.dock.pinned | index("spotify")) == null and
  (.dock.pinned | map(select(. == "com.example.App")) | length) == 1 and
  .dock.position == "left"
' "$home/.config/omarchy/shell.json" >/dev/null ||
  fail "dock pins and unpins apps once each" "$(cat "$home/.config/omarchy/shell.json")"
pass "dock pins and unpins apps through omarchy-dock"

omarchy_dock pinned signal chromium.desktop signal >/dev/null
[[ $(omarchy_dock pinned | paste -sd ' ') == "signal chromium" ]] ||
  fail "dock pin order is set in one go" "$(cat "$home/.config/omarchy/shell.json")"
pass "dock pin order is set through omarchy-dock pinned"

omarchy_dock instances on >/dev/null
[[ $(omarchy_dock instances) == "on" ]] || fail "instances preference persists"
omarchy_dock position left >/dev/null
omarchy_dock visibility always >/dev/null
omarchy_dock reset >/dev/null
[[ $(omarchy_dock instances) == "off" ]] || fail "instances reset restores grouping"
[[ $(omarchy_dock position) == "bottom" && $(omarchy_dock visibility) == "first-app" ]] || fail "dock reset restores native position and visibility defaults"
pass "instance preference persists and resets"

(
  home="$TMPDIR/sparse-home"
  mkdir -p "$home/.config/omarchy"
  config="$home/.config/omarchy/shell.json"
  printf '%s\n' '{"version":1,"dock":{"pinned":["foot"]}}' >"$config"

  omarchy_dock pin signal >/dev/null
  jq -e '.dock.pinned == ["foot", "signal"] and (has("bar") | not)' "$config" >/dev/null ||
    fail "pinning keeps the shell's fallback bar" "$(cat "$config")"
  omarchy_dock position left >/dev/null
  jq -e '.dock.position == "left" and (has("bar") | not)' "$config" >/dev/null ||
    fail "moving the dock keeps the shell's fallback bar" "$(cat "$config")"
)
pass "dock edits keep the shell's fallback bar"

dotfiles="$TMPDIR/dotfiles"
mkdir -p "$dotfiles"
mv "$home/.config/omarchy/shell.json" "$dotfiles/shell.json"
ln -s "$dotfiles/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock position right >/dev/null
[[ -L $home/.config/omarchy/shell.json ]] || fail "a linked shell.json stays a link"
jq -e '.dock.position == "right"' "$dotfiles/shell.json" >/dev/null ||
  fail "a linked shell.json is written where it points" "$(cat "$dotfiles/shell.json")"
rm "$home/.config/omarchy/shell.json"
mv "$dotfiles/shell.json" "$home/.config/omarchy/shell.json"
pass "dock settings write through a linked shell.json"

omarchy_dock visibility always >/dev/null
HOME="$home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" omarchy-refresh-dock >/dev/null
jq -e --slurpfile defaults "$ROOT/config/omarchy/shell.json" '.dock == $defaults[0].dock' "$home/.config/omarchy/shell.json" >/dev/null ||
  fail "dock refresh restores the default dock" "$(cat "$home/.config/omarchy/shell.json")"
[[ $(omarchy_dock position) == "bottom" && $(omarchy_dock visibility) == "first-app" && $(omarchy_dock pinned | paste -sd " ") == "$default_pins" ]] ||
  fail "dock refresh restores position, visibility, and pins"
compgen -G "$home/.config/omarchy/shell.json.bak.*" >/dev/null || fail "dock refresh backs up the previous shell.json"
pass "dock settings and pins are restored through omarchy-refresh-dock"
# Minimizing moves a window to the dock's hidden workspace without following
# it, then focuses the workspace it left, so the next window opens there and
# not beside the minimized one.
cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  clients) printf '[{"address":"0xabc","workspace":{"id":3}}]\n' ;;
  activewindow) printf '{"address":"0xdef","workspace":{"id":5}}\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
  eval) printf 'eval %s\n' "\$2" | paste -sd ' ' >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
chmod +x "$mock_bin/hyprctl"
minimize() { HOME="$home" PATH="$mock_bin:$ROOT/bin:$PATH" omarchy-hyprland-window-minimize "$@"; }

focuses_workspace_last() {
  local workspace=$1
  [[ $(tail -1 "$TMPDIR/hyprctl.log") == "eval "*"hl.dsp.focus({ workspace = \"$workspace\" })"* ]]
}

minimize 0xabc
grep -qxF 'hl.dsp.window.tag({ tag = "+omarchy-minimized-from-3", window = "address:0xabc" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize remembers the workspace the window left" "$(cat "$TMPDIR/hyprctl.log")"
grep -qxF 'hl.dsp.window.move({ workspace = "special:minimized", follow = false, window = "address:0xabc" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize moves the window to the dock's hidden workspace" "$(cat "$TMPDIR/hyprctl.log")"
focuses_workspace_last 3 ||
  fail "minimize focuses the workspace the window left" "$(cat "$TMPDIR/hyprctl.log")"
: >"$TMPDIR/hyprctl.log"
minimize
grep -qF 'hl.dsp.window.tag({ tag = "+omarchy-minimized-from-5", window = "address:0xdef" })' "$TMPDIR/hyprctl.log" &&
  grep -qxF 'hl.dsp.window.move({ workspace = "special:minimized", follow = false, window = "address:0xdef" })' "$TMPDIR/hyprctl.log" &&
  focuses_workspace_last 5 ||
  fail "minimize takes the active window when given none" "$(cat "$TMPDIR/hyprctl.log")"
pass "minimize sends a window to the dock and keeps focus on its workspace"

cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  clients) printf '[{"address":"0xabc","workspace":{"id":7},"tags":["omarchy-minimized-from-3"]}]\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
: >"$TMPDIR/hyprctl.log"
minimize 0xabc
grep -qxF 'hl.dsp.window.tag({ tag = "-omarchy-minimized-from-3", window = "address:0xabc" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize forgets the previous workspace" "$(cat "$TMPDIR/hyprctl.log")"
grep -qxF 'hl.dsp.window.tag({ tag = "+omarchy-minimized-from-7", window = "address:0xabc" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize remembers the workspace it leaves this time" "$(cat "$TMPDIR/hyprctl.log")"
pass "minimize remembers only the workspace the window is leaving"

# With the dock off there is nowhere to bring a window back from, so nothing is
# minimized.
cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  activewindow) printf '{"address":"0x999","workspace":{"id":9}}\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
: >"$TMPDIR/hyprctl.log"
minimize
grep -qxF 'hl.dsp.window.move({ workspace = "special:minimized", follow = false, window = "address:0x999" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize sends a window to the dock while it is on" "$(cat "$TMPDIR/hyprctl.log")"
omarchy_dock visibility off >/dev/null
: >"$TMPDIR/hyprctl.log"
minimize
[[ ! -s $TMPDIR/hyprctl.log ]] || fail "minimize leaves windows alone while the dock is off" "$(cat "$TMPDIR/hyprctl.log")"
omarchy_dock visibility first-app >/dev/null
pass "minimize works only while the dock is on"

cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  clients) printf '[{"address":"0xabc","workspace":{"name":"special:minimized"},"tags":["omarchy-minimized-from-3"]},{"address":"0xdef","workspace":{"name":"2"},"tags":[]}]\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
: >"$TMPDIR/hyprctl.log"
omarchy_dock visibility off >/dev/null
[[ $(cat "$TMPDIR/hyprctl.log") == 'hl.dsp.window.move({ workspace = "3", follow = false, window = "address:0xabc" })' ]] ||
  fail "turning the dock off returns minimized windows to their workspaces" "$(cat "$TMPDIR/hyprctl.log")"
omarchy_dock visibility first-app >/dev/null
pass "turning the dock off brings minimized windows back"

cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  clients) printf '[{"address":"0xstaged","workspace":{"name":"special:minimized-output-1"},"tags":["omarchy-dock-restore*","omarchy-dock-restore-to-4*","omarchy-minimized-from-2*"]}]\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
: >"$TMPDIR/hyprctl.log"
omarchy_dock visibility off >/dev/null
grep -qxF 'hl.dsp.window.tag({ window = "address:0xstaged", tag = "-omarchy-dock-restore-to-4" })' "$TMPDIR/hyprctl.log" ||
  fail "turning the dock off clears staged destination tags" "$(cat "$TMPDIR/hyprctl.log")"
grep -qxF 'hl.dsp.window.tag({ window = "address:0xstaged", tag = "-omarchy-dock-restore" })' "$TMPDIR/hyprctl.log" ||
  fail "turning the dock off clears staged restore tags" "$(cat "$TMPDIR/hyprctl.log")"
grep -qxF 'hl.dsp.window.move({ workspace = "4", follow = false, window = "address:0xstaged" })' "$TMPDIR/hyprctl.log" ||
  fail "turning the dock off recovers windows from staging workspaces" "$(cat "$TMPDIR/hyprctl.log")"
omarchy_dock visibility first-app >/dev/null
pass "turning the dock off recovers staged cross-monitor restores"

# Exercise the production release handler and model synchronization against a
# real Qt Quick Grid: deferred model moves must not replay after a manual drop.
# /usr/bin/qmltestrunner may be Qt 5; use the same Qt 6 lookup as other shell tests.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "qt6 qmltestrunner not found; skipping dock release and workspace badge tests"
else
  ROOT="$ROOT" TEST_TMP="$TMPDIR" python - <<'PY'
from pathlib import Path
import os,re
root=Path(os.environ['ROOT']);dest=Path(os.environ['TEST_TMP'])
window=(root/'shell/plugins/dock/DockWindow.qml').read_text()
dock=(root/'shell/plugins/dock/Dock.qml').read_text()
def method(source,name):
  return re.search(r'  function '+name+r'\([^)]*\) \{[\s\S]*?\n  \}',source).group()
release=window.split('  component AppSlot:',1)[1].split('    mouse.onReleased: function(event) {',1)[1].split('\n    }',1)[0]
qml='''import QtQuick
import QtTest
Item {
  id: window
  width: 240; height: 60
  property var dock: root
  property bool animateShifts: true
  property bool hoverStale: false
  property int dragIndex: -1
  property int dropIndex: -1
  property real dragOffset: 0
  property point dropPoint
  property bool pinPressActive: false
  readonly property bool dragging: dragIndex >= 0
  METHODS
  Item { id: body }
  function release() { var appSlot=appRepeater.itemAt(0); var event={x:0,y:0}; HANDLER }
  Item {
    id: root
    property var items: [{key:"a"},{key:"b"},{key:"c"},{key:"d"}]
    property bool instances: false
    property var order: []
    property alias itemModel: itemModel
    ListModel {id:itemModel}
    onItemsChanged: Qt.callLater(root.syncItemModel)
    function settleLaunches() {}
    function pruneWindowWorkspaces() {}
    function moveItem(from,to) {
      var next=items.slice(); next.splice(to,0,next.splice(from,1)[0]); items=next
    }
    SYNC
  }
  Grid {
    id: slots
    columns: 4
    move: Transition {
      enabled: !window.dragging && window.animateShifts
      NumberAnimation {properties:"x,y"; duration:250}
    }
    Repeater {
      id: appRepeater
      model: root.itemModel
      delegate: Item {
        required property int index
        required property string key
        readonly property bool lifted: window.dragIndex===index
        property bool dragged: false
        property var mouse: QtObject {function mapToItem(item,x,y) {return Qt.point(x,y)}}
        width:40; height:40
      }
    }
  }
  TestCase {
    name: "DockRelease"
    when: windowShown
    function test_drop_commits_before_animations_resume() {
      root.syncItemModel(); slots.forceLayout(); wait(300)
      window.dragIndex=0; window.dropIndex=3; window.dragOffset=120
      window.release()
      compare(root.itemModel.get(3).key,"a")
      compare(appRepeater.itemAt(3).x,120)
      wait(50)
      compare(appRepeater.itemAt(3).x,120)
      compare(appRepeater.itemAt(0).x,0)
      wait(300)
      compare(appRepeater.itemAt(3).x,120)
    }
  }
}
'''
qml=qml.replace('METHODS',method(window,'settleShifts')+'\n'+method(window,'endDrag')).replace('HANDLER',release).replace('SYNC',method(dock,'syncItemModel'))
(dest/'tst_dock_release.qml').write_text(qml)
PY
  QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software "$qml_test_runner" -input "$TMPDIR/tst_dock_release.qml"
  pass "manual dock release commits grid positions before deferred motion resumes"

  ROOT="$ROOT" TEST_TMP="$TMPDIR" python - <<'PY'
from pathlib import Path
import os, re
root = Path(os.environ['ROOT'])
dest = Path(os.environ['TEST_TMP'])
stubs = dest / 'Stubs'
stubs.mkdir(exist_ok=True)
(stubs / 'qmldir').write_text(
    'singleton Style 1.0 Style.qml\n'
    'singleton Color 1.0 Color.qml\n'
    'singleton I18n 1.0 I18n.qml\n'
)
(stubs / 'Style.qml').write_text('''pragma Singleton
import QtQuick
QtObject {
  property int cornerRadius: 4
  property var spacing: ({ sm: 4 })
  property var font: ({ family: "monospace", bodySmall: 11 })
  function space(n) { return n }
}
''')
(stubs / 'Color.qml').write_text('''pragma Singleton
import QtQuick
QtObject {
  property color background: Qt.rgba(0, 0, 0, 1)
  property color foreground: Qt.rgba(1, 1, 1, 1)
}
''')
(stubs / 'I18n.qml').write_text('''pragma Singleton
import QtQuick
QtObject {
  function formatNumber(n) { return String(n) }
}
''')
window = (root / 'shell/plugins/dock/DockWindow.qml').read_text()
badge_metrics_prop = re.search(r'  readonly property var badgeMetrics:[^\n]+', window).group()
badge_item = re.search(r'    Item \{\n      id: workspaceBadge[\s\S]*?\n    \}', window).group()
dock_model_url = (root / 'shell/plugins/dock/DockModel.js').resolve().as_uri()
qml = f'''import QtQuick
import QtTest
import "Stubs"
import "Stubs" as Commons
import "{dock_model_url}" as DockModel

Item {{
  id: window
  width: 240; height: 80
  property var dock: ({{ instances: true }})
  property bool vertical: false
  property bool contentShown: true
  property int popOrigin: Item.Bottom
  property real requestedIconSize: 36
  property real iconSize: 36
  property real iconInset: 6
  property real slotSize: iconSize + iconInset * 2
{badge_metrics_prop}
  Item {{
    id: appSlot
    width: window.slotSize; height: window.slotSize
    property int otherWorkspace: 11
    property real displayedShift: 0
    Item {{
      id: appIcon
      x: (appSlot.width - width) / 2
      y: window.iconInset
      width: window.iconSize
      height: window.iconSize
      scale: 1
    }}
{badge_item}
  }}
  TestCase {{
    name: "DockWorkspaceBadge"
    when: windowShown
    function test_workspace_badge_scales_and_never_overflows_crowded_slots() {{
      var roomyFit = DockModel.fitSlots(36, 6, 4, 1280, 24)
      window.iconSize = roomyFit.iconSize
      window.iconInset = roomyFit.inset
      wait(0)
      verify(workspaceBadge.visible)
      var roomyWidth = badgePill.width * badgePill.scale
      var roomyHeight = badgePill.height * badgePill.scale
      verify(roomyWidth <= appIcon.width + 0.001)
      verify(roomyHeight <= appIcon.height + 0.001)

      var crowdedFit = DockModel.fitSlots(36, 6, 38, 1280, 24)
      window.iconSize = crowdedFit.iconSize
      window.iconInset = crowdedFit.inset
      wait(0)
      verify(workspaceBadge.visible)
      var crowdedWidth = badgePill.width * badgePill.scale
      var crowdedHeight = badgePill.height * badgePill.scale
      verify(crowdedWidth < roomyWidth)
      verify(crowdedWidth <= appIcon.width + 0.001)
      verify(crowdedHeight <= appIcon.height + 0.001)

      var crampedFit = DockModel.fitSlots(36, 6, 60, 742, 24)
      window.iconSize = crampedFit.iconSize
      window.iconInset = crampedFit.inset
      wait(0)
      verify(!workspaceBadge.visible)

      window.iconSize = 36
      window.iconInset = 6
      appSlot.otherWorkspace = 9999
      Style.font = {{ family: "monospace", bodySmall: 20 }}
      wait(0)
      verify(workspaceBadge.visible)
      verify(badgePill.scale < 1)
      verify(badgePill.width * badgePill.scale <= appIcon.width + 0.001)
      verify(badgePill.height * badgePill.scale <= appIcon.height + 0.001)
    }}
  }}
}}
'''
(dest / 'tst_dock_badge.qml').write_text(qml)
PY
  QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software "$qml_test_runner" -input "$TMPDIR/tst_dock_badge.qml"
  pass "crowded dock workspace badges scale within icon bounds and hide when cramped"
fi

require_quickshell "app grid context menu test"
qml_fixture_scratch
trap 'qml_fixture_cleanup; rm -rf "$TMPDIR"' EXIT
run_qml_fixture dock-menu "clicking another app dismisses the open context menu without launching" Ui Commons
run_qml_fixture launch-panel "a bar panel opening ends the launch OSD and the dock pulse" Ui Commons
