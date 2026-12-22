#!/bin/bash
# omarchy:exclusive

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"

require_command lua

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

ROOT="$ROOT" run_node_test <<'JS'
const dock = requireFromRoot('shell/plugins/dock/DockModel.js')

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
  dock.pinnedIds({ pinned: ['chromium', 'org.gnome.Nautilus.desktop', 'chromium', ''] }, { pinned: ['spotify'] }, id => id === 'org.gnome.Nautilus'),
  ['chromium', 'org.gnome.Nautilus'],
  'dock pins each desktop id once, without its .desktop suffix'
)
assertDeepEqual(
  dock.pinnedIds({ pinned: ['ai.opencode.desktop', 'foot.desktop'] }, {}, id => id === 'foot'),
  ['ai.opencode.desktop', 'foot'],
  'dock keeps a pin whose id itself ends in .desktop, installed or not'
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
assertEqual(dock.slotSize(48, 1360, 9), 48, 'dock keeps full slots when they fit')
assertEqual(dock.slotSize(48, 1360, 46), 29, 'dock shrinks its slots until they all fit')
assertEqual(dock.slotSize(48, 0, 9), 48, 'dock keeps full slots before it knows its room')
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

assertEqual(dock.workspaceLabel(2, ''), 'Workspace 2', 'workspaceLabel formats numbered workspaces')
assertEqual(dock.workspaceLabel(2, '2'), 'Workspace 2', 'workspaceLabel omits a workspace name equal to its id')
assertEqual(dock.workspaceLabel(2, 'Code'), 'Workspace 2 · Code', 'workspaceLabel includes a custom workspace name')
assertEqual(dock.workspaceLabel(2, '2:Code'), 'Workspace 2 · Code', 'workspaceLabel strips a leading id-colon prefix from the workspace name')
assertEqual(dock.workspaceLabel(2, '2 Design'), 'Workspace 2 · Design', 'workspaceLabel strips a leading id-space prefix from the workspace name')
assertEqual(dock.workspaceLabel(2, '2: '), 'Workspace 2', 'workspaceLabel falls back when only the id prefix was present')
assertEqual(dock.workspaceLabel(2, '20'), 'Workspace 2 · 20', 'workspaceLabel does not strip a numeric prefix that is a different number')
assertEqual(dock.workspaceLabel(-98, 'special:scratchpad'), 'special:scratchpad', 'workspaceLabel keeps non-regular workspace names')
assertEqual(dock.workspaceLabel(-1, ''), '', 'workspaceLabel returns empty for nameless non-regular workspaces')
assertEqual(
  dock.workspaceLabel(3, 'Docs', (key) => key === 'dock.workspaceNamed' ? '%2 (%1)' : 'WS %1', () => '۳'),
  'Docs (۳)',
  'workspaceLabel honors custom translator and number formatter callbacks'
)

assertEqual(dock.cleanWindowTitle('', 'Browser'), '', 'cleanWindowTitle handles empty titles')
assertEqual(dock.cleanWindowTitle('Browser', 'browser'), '', 'cleanWindowTitle drops a title identical to the app name')
assertEqual(dock.cleanWindowTitle('Release Notes - Browser', 'Browser'), 'Release Notes', 'cleanWindowTitle strips a trailing hyphen app suffix')
assertEqual(dock.cleanWindowTitle('Settings — browser', 'Browser'), 'Settings', 'cleanWindowTitle strips a trailing em-dash app suffix case-insensitively')
assertEqual(dock.cleanWindowTitle('Pull Requests – Browser', 'Browser'), 'Pull Requests', 'cleanWindowTitle strips a trailing en-dash app suffix')
assertEqual(dock.cleanWindowTitle('Inbox | Browser', 'Browser'), 'Inbox', 'cleanWindowTitle strips a trailing pipe app suffix')
assertEqual(dock.cleanWindowTitle('Release Notes', 'Browser'), 'Release Notes', 'cleanWindowTitle preserves titles without an app suffix')

const hoverWindows = [
  { address: '0x5', workspaceId: 5, workspaceName: '5', title: 'Backlog - Browser', minimized: false, focused: false },
  { address: '0x2', workspaceId: 2, workspaceName: '2:Code', title: 'Pull Requests — Browser', minimized: false, focused: false },
  { address: '0x9', workspaceId: -99, workspaceName: 'special:minimized', title: 'Archived - Browser', minimized: true, focused: false },
  { address: '0x1b', workspaceId: 1, workspaceName: '1', title: 'Settings - Browser', minimized: false, focused: false },
  { address: '0x1a', workspaceId: 1, workspaceName: '1', title: 'Browser', minimized: false, focused: true },
  { address: '0x3', workspaceId: 3, workspaceName: 'Review', title: 'Diff | Browser', minimized: false, focused: false },
  { address: '0x4', workspaceId: 4, workspaceName: '4', title: 'Notes - Browser', minimized: false, focused: false }
]
const hoverSnapshot = hoverWindows.map(w => w.address)
const summary = dock.hoverSummary('Browser', hoverWindows, 1)
assertDeepEqual(hoverWindows.map(w => w.address), hoverSnapshot, 'hoverSummary does not mutate its input array')
assertEqual(summary.name, 'Browser', 'hoverSummary preserves the app name')
assertEqual(summary.total, 7, 'hoverSummary reports total window count')
assertEqual(summary.overflow, 1, 'hoverSummary caps rows at six by default and reports overflow')
assertDeepEqual(
  summary.rows.map(r => [r.address, r.workspace, r.title, r.here, r.minimized, r.focused]),
  [
    ['0x1a', 'Workspace 1', '', true, false, true],
    ['0x1b', 'Workspace 1', 'Settings', true, false, false],
    ['0x9', 'Minimized', 'Archived', false, true, false],
    ['0x2', 'Workspace 2 · Code', 'Pull Requests', false, false, false],
    ['0x3', 'Workspace 3 · Review', 'Diff', false, false, false],
    ['0x4', 'Workspace 4', 'Notes', false, false, false]
  ],
  'hoverSummary orders focused here, other here, minimized, then other workspaces ascending'
)
const customSummary = dock.hoverSummary('Browser', hoverWindows, 1, {
  maxRows: 3,
  tr: (key, english) => ({ 'dock.workspace': 'WS %1', 'dock.minimized': 'Hidden' })[key] || english,
  formatNumber: n => '#' + n
})
assertEqual(customSummary.rows.length, 3, 'hoverSummary respects a custom maxRows limit')
assertEqual(customSummary.overflow, 4, 'hoverSummary computes overflow against custom maxRows')
assertEqual(customSummary.rows[0].workspace, 'WS #1', 'hoverSummary passes translator and number formatter to workspace labels')
assertEqual(customSummary.rows[2].workspace, 'Hidden', 'hoverSummary translates the minimized row label')
assertDeepEqual(
  dock.hoverSummary('Browser', [], 1),
  { name: 'Browser', total: 0, rows: [], overflow: 0 },
  'hoverSummary returns an empty row list for a pinned app with no windows'
)

const fs = require('fs')
const vm = require('vm')
const dockQml = fs.readFileSync(path.join(root, 'shell/plugins/dock/Dock.qml'), 'utf8')
const bringForwardFn = dockQml.match(/function bringForward\(window\) \{[\s\S]*?\n  \}/)[0]
const dispatches = []
const unsets = []
const dockCtx = {
  Hyprland: {
    focusedMonitor: { activeWorkspace: { id: 2 } },
    dispatch(expr) { dispatches.push(expr) }
  },
  scheduleNoAnimUnset(addr) { unsets.push(addr) }
}
vm.runInNewContext(bringForwardFn, dockCtx)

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

const activateWindowFn = dockQml.match(/function activateWindow\(item, address\) \{[\s\S]*?\n  \}/)[0]
const broughtForward = []
let launchedCount = 0
const activateCtx = {
  root: {
    bringForward(win) { broughtForward.push(win) },
    launch() { launchedCount += 1 }
  }
}
vm.runInNewContext(activateWindowFn, activateCtx)
const wA = { address: '0xabc123', workspaceId: 2 }
const wB = { address: 'DEADBEEF', workspaceId: 3 }
const itemWithWindows = { key: 'browser', windows: [wA, wB] }
assertEqual(activateCtx.activateWindow(itemWithWindows, '0xabc123'), true, 'dock activateWindow focuses an exact matching window address')
assertEqual(broughtForward.at(-1), wA, 'dock activateWindow passes the matching window to bringForward')
assertEqual(activateCtx.activateWindow(itemWithWindows, ' 0xdeadbeef '), true, 'dock activateWindow matches addresses case-insensitively with optional 0x prefix')
assertEqual(broughtForward.at(-1), wB, 'dock activateWindow resolves prefixed lookup against an unprefixed window address')
assertEqual(activateCtx.activateWindow(itemWithWindows, 'ABC123'), true, 'dock activateWindow resolves unprefixed lookup against a prefixed window address')
assertEqual(broughtForward.at(-1), wA, 'dock activateWindow picks the right window without 0x prefix')
broughtForward.length = 0
assertEqual(activateCtx.activateWindow(itemWithWindows, '0x999999'), false, 'dock activateWindow returns false when the window is no longer present')
assertEqual(activateCtx.activateWindow(itemWithWindows, '0x'), false, 'dock activateWindow ignores a bare 0x address')
assertEqual(activateCtx.activateWindow(null, '0xabc123'), false, 'dock activateWindow handles a null item safely')
assert(broughtForward.length === 0 && launchedCount === 0, 'dock activateWindow is a safe no-op without launching when the window is gone')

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
libState.iconIndex = null
let themedLookups = 0
libCtx.Quickshell.iconPath = () => { themedLookups++; return '' }
iconDockCtx.iconFor({ key: 'xeyes' })
assertEqual(themedLookups, 0, 'dock leaves the themed lookup alone until the icons are indexed')

// The root menu and the app grid never stack: opening one closes the other.
const appGrid = { opened: false, open(search) { this.opened = true; this.search = search }, close() { this.opened = false } }
const hidden = []
const appsCtx = { appGrid, root: { shell: { hide(id) { hidden.push(id) } } } }
vm.runInNewContext(['openApps', 'closeApps'].map(name =>
  dockQml.match(new RegExp(`function ${name}\\(\\w*\\) \\{[\\s\\S]*?\\n  \\}`))[0]).join('\n'), appsCtx)
appsCtx.openApps()
assert(appGrid.opened && hidden[0] === 'omarchy.menu', 'opening the app grid hides the root menu')
appsCtx.openApps('google')
assert(appGrid.search === 'google', 'the app grid opens with a search typed in')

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

home="$TMPDIR/home"
mkdir -p "$home/.config/omarchy"
mock_bin="$TMPDIR/bin"
mkdir -p "$mock_bin"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-shell"
printf '#!/bin/bash\nprintf "reload\\n" >>"$HOME/reloads"\n' >"$mock_bin/omarchy-restart-hyprctl"
printf '#!/bin/bash\nprintf "[]\\n"\n' >"$mock_bin/hyprctl"
chmod +x "$mock_bin/omarchy-shell" "$mock_bin/omarchy-restart-hyprctl" "$mock_bin/hyprctl"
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
jq '.dock.visibility = " Off "' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
[[ $(omarchy_dock visibility) == "off" ]] || fail "saved dock visibility is normalized the same way as the shell"
omarchy_dock sync-glass
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a glassy dock turned off keeps its blur, for when a minimized window brings it out"
cp "$home/.config/omarchy/shell.json" "$TMPDIR/good.json" && echo '{' >"$home/.config/omarchy/shell.json"
omarchy_dock sync-glass 2>/dev/null && fail "syncing an unreadable shell.json reports the failure"
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "syncing an unreadable shell.json leaves the blur as it was"
mv "$TMPDIR/good.json" "$home/.config/omarchy/shell.json"
omarchy_dock background none >/dev/null
pass "dock visibility is set and read through omarchy-dock"

desktop_icons() { HOME="$home" XDG_STATE_HOME="$home/state" PATH="$mock_bin:$ROOT/bin:$PATH" omarchy-desktop-icons "$@"; }
[[ $(desktop_icons) == "off" ]] || fail "there are no desktop icons as Omarchy comes"
desktop_icons right home trash
desktop_icons left
[[ $(desktop_icons) == "left" && $(jq -c .desktop.icons "$home/.config/omarchy/shell.json") == '["home","trash"]' ]] ||
  fail "moving the desktop icons keeps the picked ones"
if desktop_icons left sofa 2>/dev/null; then
  fail "desktop icons rejects one that does not exist"
fi
pass "desktop icons are picked and moved through omarchy-desktop-icons"

lock_screen() { HOME="$home" XDG_STATE_HOME="$home/state" PATH="$mock_bin:$ROOT/bin:$PATH" omarchy-lock-screen "$@"; }
[[ $(lock_screen layout) == "field" && $(lock_screen blur) == "on" ]] || fail "the lock screen starts as the blurred field"
lock_screen layout clock
lock_screen blur off
[[ $(lock_screen layout) == "clock" && $(lock_screen blur) == "off" ]] || fail "the lock screen's layout and blur are kept together"
if lock_screen layout sofa 2>/dev/null || lock_screen blur 2 2>/dev/null; then
  fail "omarchy-lock-screen rejects what does not exist"
fi
lock_screen defaults
[[ $(jq .lock "$home/.config/omarchy/shell.json") == "null" ]] || fail "the lock screen goes back to its defaults"
jq '.lock = false' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
[[ $(lock_screen layout) == "field" && $(lock_screen blur) == "on" ]] || fail "a lock that is no table reads as the defaults"
lock_screen defaults
pass "the lock screen is set and read through omarchy-lock-screen"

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

mkdir -p "$TMPDIR/data/applications"
touch "$TMPDIR/data/applications/ai.opencode.desktop.desktop"
XDG_DATA_HOME="$TMPDIR/data" omarchy_dock pin ai.opencode.desktop >/dev/null
[[ $(omarchy_dock pinned | tail -1) == "ai.opencode.desktop" ]] || fail "an app id ending in .desktop is pinned whole" "$(omarchy_dock pinned)"
rm "$TMPDIR/data/applications/ai.opencode.desktop.desktop"
omarchy_dock unpin ai.opencode.desktop >/dev/null
! omarchy_dock pinned | grep -q "ai.opencode" || fail "an app id ending in .desktop is unpinned once its app is gone" "$(omarchy_dock pinned)"
pass "an app id ending in .desktop is pinned and unpinned whole"

omarchy_dock pinned signal chromium.desktop signal >/dev/null
[[ $(omarchy_dock pinned | paste -sd ' ') == "signal chromium" ]] ||
  fail "dock pin order is set in one go" "$(cat "$home/.config/omarchy/shell.json")"
pass "dock pin order is set through omarchy-dock pinned"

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
unset OMARCHY_TINY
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

: >"$TMPDIR/hyprctl.log"
OMARCHY_TINY=1 minimize 0xabc
[[ ! -s $TMPDIR/hyprctl.log ]] || fail "Tiny has no dock to minimize to" "$(cat "$TMPDIR/hyprctl.log")"
pass "nothing minimizes in Tiny, which has no dock"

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

require_quickshell "app grid context menu test"
qml_fixture_scratch
trap 'qml_fixture_cleanup; rm -rf "$TMPDIR"' EXIT
run_qml_fixture dock-menu "clicking another app dismisses the open context menu without launching" Ui Commons
run_qml_fixture dock-position "moving the dock across edges reanchors without Wayland errors" Ui Commons
run_qml_fixture launch-panel "a bar panel opening ends the launch OSD and the dock pulse" Ui Commons
